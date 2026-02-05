// pages/index.js
import { useTranslation } from "next-i18next";
import { serverSideTranslations } from "next-i18next/serverSideTranslations";
import { useEffect } from "react";
import { useRouter } from "next/router";
import { fetchUserProfile } from "@/services/api";
import { AuthLoadingComponent } from "@/components/AuthLoadingComponent";

export default function Home() {
  const { t } = useTranslation("common");
  const router = useRouter();

  useEffect(() => {
    const verifyToken = async () => {
      const token = localStorage.getItem('token');
      
      if (!token) {
        router.push("/login");
        return;
      }

      try {
        const userData = await fetchUserProfile();
        
        if (!userData || !userData.user) {
          throw new Error('Invalid user data received');
        }

        localStorage.setItem('user', JSON.stringify(userData));

        console.log('User Data:', userData.user);
        const { meal_preferences, is_eligible_spouse, confirmation_spouse } = userData.user;

        if (meal_preferences === null || confirmation_spouse === null) {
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
        }
        router.push('/login');
      }
    };

    verifyToken();
  }, [router]);

  return <AuthLoadingComponent />;
}

export async function getStaticProps({ locale }) {
  return {
    props: {
      ...(await serverSideTranslations(locale, ["common"])),
    },
  };
}
