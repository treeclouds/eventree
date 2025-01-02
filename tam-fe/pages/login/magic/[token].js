// pages/login/magic/[token].js
import { useEffect } from 'react';
import { useRouter } from 'next/router';
import { StandByComponent } from '@/components';
import { fetchUserProfile, validateToken } from '@/services/api';
import { AuthLoadingComponent } from '@/components/AuthLoadingComponent';

export default function MagicLinkLogin() {
  const router = useRouter();
  const { token } = router.query;

  useEffect(() => {
    if (!token) {
      // If no token in URL, check localStorage
      const storedToken = localStorage.getItem('token');
      if (storedToken) {
        verifyToken(storedToken);
      }
      return;
    }

    // New token from URL, store and verify it
    localStorage.setItem('token', token);
    verifyToken(token);
  }, [token, router]);

  const verifyToken = async (tokenToVerify) => {
    try {
      // First validate the token
      const isValidToken = await validateToken(tokenToVerify);
      if (!isValidToken) {
        localStorage.removeItem('token');
        localStorage.removeItem('user');
        router.push('/login');
        return;
      }

      const userData = await fetchUserProfile();
      
      if (!userData || !userData.user) {
        localStorage.removeItem('token');
        localStorage.removeItem('user');
        router.push('/login');
        return;
      }

      localStorage.setItem('user', JSON.stringify(userData));

      const { meal_preferences, is_eligible_spouse } = userData.user;

      if (meal_preferences === null) {
        if (is_eligible_spouse) {
          router.push('/spouse');
        } else {
          router.push('/mealplan');
        }
      } else {
        router.push('/home');
      }
    } catch (error) {
      console.error('Error fetching user profile:', error);
      // Only remove token if it's a 400 error
      if (error.status === 400) {
      localStorage.removeItem('token');
      localStorage.removeItem('user');
      }
      const errorMessage = error.message || 'profile-fetch-failed';
      router.push(`/login?error=${encodeURIComponent(errorMessage)}`);
    }
  };

  // Show AuthLoadingComponent when we have a token to verify
  return token ? <AuthLoadingComponent /> : <StandByComponent />;
}