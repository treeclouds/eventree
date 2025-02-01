import { LoginForm, StandByComponent } from "@/components";
import { useEffect, useState } from "react";
import { useRouter } from "next/router";
import { fetchUserProfile } from "@/services/api";

const LoginPage = () => {
  const router = useRouter();
  const [hasToken, setHasToken] = useState(false);

  useEffect(() => {
    const token = localStorage.getItem('token');
    if (!token) {
      setHasToken(false);
      return;
    }

    const verifyToken = async () => {
      try {
        const userData = await fetchUserProfile();
        
        if (!userData || !userData.user) {
          throw new Error('Invalid user data received');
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
        // Only remove token if it's a 400 error
        if (error.status === 400) {
          localStorage.removeItem('token');
          localStorage.removeItem('user');
          setHasToken(false);
        }
      }
    };

    verifyToken();
  }, [router]);

  return (
    <div>
      <StandByComponent />
    </div>
  );
};

export default LoginPage;
