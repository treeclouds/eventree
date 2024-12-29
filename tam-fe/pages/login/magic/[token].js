// pages/login/magic/[token].js
import { useEffect } from 'react';
import { useRouter } from 'next/router';
import LoginForm from '@/components/LoginForm';
import { fetchUserProfile } from '@/services/api';

export default function MagicLinkLogin() {
  const router = useRouter();
  const { token } = router.query;

  useEffect(() => {
    if (!token) return;

    // Store the bearer token
    localStorage.setItem('token', token);
    
    // Optionally fetch user profile here using the token
    const fetchProfile = async () => {
      try {
        const userData = await fetchUserProfile();
        if (userData) {
          localStorage.setItem('user', JSON.stringify(userData));
          // Redirect based on conditions
          if (userData.user.is_eligible_spouse == true) {
            router.push('/spouse');
          } else if (userData.user.meal_preferences == null) {
            router.push('/mealplan');
          } else {
            router.push('/home');
          }
        }
      } catch (error) {
        console.error('Error fetching user profile:', error);
        router.push('/login?error=profile-fetch-failed');
      }
    };

    fetchProfile();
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