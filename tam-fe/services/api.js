import Cookies from "universal-cookie";

// Set per environment in .env.local / the hosting provider, e.g.
//   NEXT_PUBLIC_API_URL=http://localhost:3000/api/v1
//   NEXT_PUBLIC_CDN_URL=https://d2sohzqkgkge3s.cloudfront.net/
// The fallbacks keep the current production values.
const API_BASE_URL =
  process.env.NEXT_PUBLIC_API_URL || "https://api.toyotadealerconvention.com/api/v1";
export const IMAGE_URL_BASE =
  process.env.NEXT_PUBLIC_CDN_URL || "https://d2sohzqkgkge3s.cloudfront.net/";

// Carries the server's message so callers can show it to the user.
export class ApiError extends Error {
  constructor(message, status, data) {
    super(message);
    this.name = "ApiError";
    this.status = status;
    this.data = data;
  }
}


const getStoredToken = () => {
  try {
    return localStorage.getItem("token");
  } catch (error) {
    console.warn("Failed to access localStorage:", error);
    return null;
  }
};

const setStoredToken = (token) => {
  try {
    if (token) {
      localStorage.setItem("token", token);
    } else {
      localStorage.removeItem("token");
    }
    return true;
  } catch (error) {
    console.warn("Failed to modify localStorage:", error);
    return false;
  }
};

const handleUnauthorized = () => {
  if (typeof window !== "undefined") {
    setStoredToken(null);
    window.location.href = "/login";
  }
};

const apiClient = async (endpoint, options = {}, pageFor="") => {
  if (typeof window === "undefined") {
    return null;
  }

  try {
    const token = getStoredToken();

    if (!token) {
      handleUnauthorized();
      return null;
    }

    // Retrieve the locale from cookies
    const cookies = new Cookies();
    const locale = cookies.get("NEXT_LOCALE") || "en"; // Default to "en" if not set

    // Ensure proper formatting of the endpoint
    if (endpoint.endsWith("/")) {
      endpoint = endpoint.slice(0, -1); // Remove trailing slash
    }

    // Append the language query parameter to the endpoint
    const langQuery = `lang=${locale}`;
    endpoint += endpoint.includes("?") ? `&${langQuery}` : `?${langQuery}`;

    // Set headers
    const headers = {
      Authorization: `Bearer ${token}`,
      ...options.headers,
    };

    if (!(options.body instanceof FormData)) {
      headers["Content-Type"] = "application/json";
    }

    // Make the API call
    const response = await fetch(`${API_BASE_URL}${endpoint}`, {
      ...options,
      headers,
    });

    if (!response.ok) {
      if (response.status === 401) {
        handleUnauthorized();
        return null;
      }
      const errorData = await response.json().catch(() => ({}));
      // Previously this returned null and the server's message was lost.
      throw new ApiError(
        errorData.message || response.statusText || "Request failed",
        response.status,
        errorData
      );
    }

    // Return the response data
    const data = await response.json();
    if (pageFor === "gallery") {
      return data;
    }
    return data.result !== undefined ? data.result : data;
  } catch (error) {
    if (error instanceof ApiError) {
      throw error;
    }
    console.error("API request error:", error);
    if (
      error.name === "TypeError" &&
      error.message.includes("Failed to fetch")
    ) {
      console.error("Network error: Please check your internet connection.");
    }
    // Optionally, you can return a fallback response for better UI experience
    return { error: "An error occurred while fetching data." };
  }
};

export const fetchUserProfile = async () => {
  try {
    return await apiClient("/user/profile/", {
      method: "GET",
    });
  } catch (error) {
    console.error("Error fetching profile:", error);
    return null;
  }
};

export const updateMealPreference = async (preference) => {
  try {
    const formData = new FormData();
    // Send the preference value with single quotes as required by the API
    formData.append("preference", preference);

    const response = await apiClient("/user/update-meal-preferences", {
      method: "POST",
      body: formData,
    });

    return response;
  } catch (error) {
    console.error("Error updating meal preference:", error);
    throw error;
  }
};

export const inviteSpouse = async (spouseId) => {
  try {
    return await apiClient("/user/invite-spouse", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        spouse_id: spouseId,
      }),
    });
  } catch (error) {
    console.error("Error inviting spouse:", error);
    throw error;
  }
};

export const updateSpouseConfirmation = async (spouseId, confirmationSpouse) => {
  try {
    return await apiClient("/user/update-spouse-confirmation", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        spouse_id: spouseId,
        confirmation_spouse: confirmationSpouse,
      }),
    });
  } catch (error) {
    console.error("Error updating spouse confirmation:", error);
    throw error;
  }
};

export const fetchMyProgramList = async () => {
  try {
    return await apiClient("/programs/my-program", {
      method: "GET",
    });
  } catch (error) {
    console.error("Error fetching profile:", error);
    return null;
  }
};

export const fetchMyProgramDetail = async (id) => {
  try {
    return await apiClient(`/programs/detail/${id}`, {
      method: "GET",
    });
  } catch (error) {
    console.error("Error fetchMyProgramDetail :", error);
    return null;
  }
};

export const getScanQRCode = async (qrCode, programId) => {
  if (typeof window === "undefined") {
    return null;
  }

  try {
    const token = getStoredToken();
    if (!token) {
      handleUnauthorized();
      return null;
    }

    // QR content is arbitrary text: encode it so '/', '?' or '#' stay in the path segment.
    // programId lets the server reject a QR from another program; the access
    // pass itself is no longer sent to the app.
    const query = programId ? `?program_id=${encodeURIComponent(programId)}` : "";
    const endpoint = `/programs/check-in/${encodeURIComponent(qrCode)}${query}`;

    const response = await fetch(`${API_BASE_URL}${endpoint}`, {
      method: "GET",
      headers: {
        Authorization: `Bearer ${token}`,
        "Content-Type": "application/json",
      },
    });

    const data = await response.json();

    // Return the full response including status field
    return data;
  } catch (error) {
    console.error("Error scanning QR code:", error);
    return null;
  }
};

// Kept for existing callers; identical to getScanQRCode.
export const getScanQRCodeWinVersion = (qrCode, programId) => getScanQRCode(qrCode, programId);


export const fetchAccommodation = async () => {
  try {
    return await apiClient(`/accommodation/`, {
      method: "GET",
    });
  } catch (error) {
    console.error("Error fetchAccommodation :", error);
    return null;
  }
};

export const fetchAccommodationDetail = async (id) => {
  try {
    return await apiClient(`/accommodation/detail/${id}`, {
      method: "GET",
    });
  } catch (error) {
    console.error("Error fetchAccommodation :", error);
    return null;
  }
};
export const validateToken = async (token) => {
  try {
    const response = await fetch(`${API_BASE_URL}/user/validate-token`, {
      method: "GET",
      headers: {
        Authorization: `Bearer ${token}`,
      },
    });
    return response.status === 200;
  } catch (error) {
    console.error("Token validation failed:", error);
    return false;
  }
};

export const fetchGalleryNews = async () => {
  try {
    return await apiClient("/news_gallery", {
      method: "GET",
    });
  } catch (error) {
    console.error("Error fetching profile:", error);
    return null;
  }
};

export const fetchGalleryDetail = async (id, page = 1,selectCategory) => {
  try {
    return await apiClient(`/news_gallery/detail/${id}?page=${page}&category=${selectCategory}`, {
      method: "GET",
    },"gallery");
  } catch (error) {
    console.error("Error fetching profile:", error);
    return null;
  }
};

export const downloadImageGallery = async (url) => {
    if (!url) return;

  const downloadUrl =
    `${API_BASE_URL}/news_gallery/download` +
    `?url=${encodeURIComponent(url)}`;

  window.location.href = downloadUrl;
};

export const fetchSurveyAvailable = async () => {
  try {
    return await apiClient(`/survey/available`, {
      method: "GET",
    });
  } catch (error) {
    console.error("Error fetching profile:", error);
    return null;
  }
};

export const fetchSurveyList = async () => {
  try {
    return await apiClient(`/survey/list`, {
      method: "GET",
    });
  } catch (error) {
    console.error("Error fetching profile:", error);
    return null;
  }
};
export const fetchSurveyDetail = async (id) => {
  try {
    return await apiClient(`/survey/detail/${id}`, {
      method: "GET",
    });
  } catch (error) {
    console.error("Error fetching profile:", error);
    return null;
  }
};

export const postSurvey = async (id, payload) => {
  try {
    return await apiClient(`/survey/answer/${id}`, {
      method: "POST",
      body: JSON.stringify(payload),
    });
  } catch (error) {
    console.error("Error submitting survey:", error);
    throw error;
  }
};
export const fetchProgress = async () => {
  try {
    return await apiClient(`/survey/progress`, {
      method: "GET",
    });
  } catch (error) {
    console.error("Error fetching profile:", error);
    return null;
  }
};

const apiClient2 = async (endpoint, options = {}) => {
  if (typeof window === "undefined") {
    return null;
  }

  try {
    const token = getStoredToken();

    if (!token) {
      handleUnauthorized();
      return null;
    }

    // Retrieve the locale from cookies
    const cookies = new Cookies();
    const locale = cookies.get("NEXT_LOCALE") || "en"; // Default to "en" if not set

    // Ensure proper formatting of the endpoint
    if (endpoint.endsWith("/")) {
      endpoint = endpoint.slice(0, -1); // Remove trailing slash
    }

    // Append the language query parameter to the endpoint
    const langQuery = `lang=${locale}`;
    endpoint += endpoint.includes("?") ? `&${langQuery}` : `?${langQuery}`;

    // Set headers
    const headers = {
      Authorization: `Bearer ${token}`,
      ...options.headers,
    };

    if (!(options.body instanceof FormData)) {
      headers["Content-Type"] = "application/json";
    }

    // Make the API call
    const response = await fetch(`${API_BASE_URL}${endpoint}`, {
      ...options,
      headers,
    });

    if (!response.ok) {
      const errorData = await response.json().catch(() => ({
        message: "Unknown error",
        status: false,
      })); // Fallback error structure
      // Throw an error object containing the response and custom message
      throw { status: response.status, ...errorData };
    }

    // Return the response data
    const data = await response.json();
    return data.result !== undefined ? data.result : data;
  } catch (error) {
    console.error("API request error:", error);
    throw error; // Re-throw the error to handle it in the calling function
  }
};

export const claimSouvenir = async () => {
  try {
    return await apiClient2(`/souvenir/claim`, {
      method: "POST", // No body is needed
    });
  } catch (error) {
    console.error("Error claiming souvenir:", error);
    return null;
  }
};

export { apiClient };
