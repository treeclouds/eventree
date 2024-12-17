// pages/login/magic/[token].js
import { useEffect } from 'react';
import { useRouter } from 'next/router';

export default function MagicLinkLogin() {
  const router = useRouter();
  const { token } = router.query;

  useEffect(() => {
    if (!token) return;

    // Store the bearer token
    localStorage.setItem('token', token);
    
    // Optionally fetch user profile here using the token
    const fetchUserProfile = async () => {
      try {
        const response = await fetch('/api/user/profile', {
          headers: {
            'Authorization': `Bearer ${token}`
          }
        });
        
        if (response.ok) {
          const userData = await response.json();
          localStorage.setItem('user', JSON.stringify(userData));
        }
        
        // Redirect to home or dashboard
        router.push('/');
      } catch (error) {
        console.error('Error fetching user profile:', error);
        router.push('/login?error=profile-fetch-failed');
      }
    };

    fetchUserProfile();
  }, [token, router]);

  return (
    <div className="min-h-screen flex items-center justify-center">
      <div className="bg-white p-8 rounded-lg shadow-md">
        <h1 className="text-xl font-semibold mb-4">Logging you in...</h1>
        <p>Please wait...</p>
      </div>
    </div>
  );
}

// You can then create a utility function to use in your API calls:
export const fetchWithAuth = async (url, options = {}) => {
  const token = localStorage.getItem('token');
  
  return fetch(url, {
    ...options,
    headers: {
      ...options.headers,
      'Authorization': `Bearer ${token}`
    }
  });
};