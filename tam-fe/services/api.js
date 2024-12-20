const API_BASE_URL = 'https://dev.toyotadealerconvention.com/api/v1';

const handleUnauthorized = () => {
  if (typeof window !== 'undefined') {
    localStorage.removeItem('token');
    window.location.href = '/login';
  }
};

const apiClient = async (endpoint, options = {}) => {
  if (typeof window === 'undefined') {
    return null;
  }

  try {
    const token = localStorage.getItem('token');
    
    if (!token) {
      handleUnauthorized();
      return null;
    }

    const response = await fetch(`${API_BASE_URL}${endpoint}`, {
      ...options,
      headers: {
        'Authorization': `Bearer ${token}`,
        'Content-Type': 'application/json',
        ...options.headers,
      }
    });

    if (!response.ok) {
      if (response.status === 401) {
        handleUnauthorized();
        return null;
      }
      const errorData = await response.json().catch(() => ({}));
      throw new Error(errorData.message || `API request failed: ${response.statusText}`);
    }

    const data = await response.json();
    return data.result;
  } catch (error) {
    console.error('API request error:', error);
    throw error;
  }
};

export const fetchUserProfile = async () => {
  try {
    return await apiClient('/user/profile/', {
      method: 'GET'
    });
  } catch (error) {
    console.error('Error fetching profile:', error);
    return null;
  }
};
