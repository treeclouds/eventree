import { useEffect, useState } from 'react';
import { useRouter } from 'next/router';

const PUBLIC_PATHS = ['/login', '/login/magic/[token]'];

const AuthGuard = ({ children }) => {
  const router = useRouter();
  const [authorized, setAuthorized] = useState(false);

  useEffect(() => {
    // Check if the current path is public
    const isPublicPath = PUBLIC_PATHS.some(path => {
      if (path.includes('[') && path.includes(']')) {
        // Handle dynamic routes
        const pathPattern = path.replace(/\[.*?\]/g, '[^/]+');
        const regex = new RegExp(`^${pathPattern}$`);
        return regex.test(router.pathname);
      }
      return path === router.pathname;
    });

    // Get auth token
    const token = localStorage.getItem('token');

    if (!isPublicPath && !token) {
      setAuthorized(false);
      router.push('/login');
    } else {
      setAuthorized(true);
    }
  }, [router.pathname]);

  // Show loading or nothing while checking auth
  if (!authorized) {
    return null;
  }

  // If authorized, render children
  return <>{children}</>;
};

export default AuthGuard;
