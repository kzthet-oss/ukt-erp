import { useState } from 'react';
export default function useAuth() {
  const [user, setUser] = useState(null);
  // login/logout logic here
  return { user, setUser };
}
