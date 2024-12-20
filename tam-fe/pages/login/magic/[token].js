// pages/login/magic/[token].js
import { useEffect } from 'react';
import { useRouter } from 'next/router';
import LoginForm from '@/components/LoginForm';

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
        router.push('/spouse');
      } catch (error) {
        console.error('Error fetching user profile:', error);
        router.push('/login?error=profile-fetch-failed');
      }
    };

    fetchUserProfile();
  }, [token, router]);

  return <LoginForm />;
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