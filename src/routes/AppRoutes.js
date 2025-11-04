import React from 'react';
import { BrowserRouter as Router, Routes, Route } from 'react-router-dom';
import Dashboard from '../pages/Dashboard';
function AppRoutes() {
  return <Router>
    <Routes>
      <Route path='/' element={<Dashboard />} />
      {/* Other pages */}
    </Routes>
  </Router>;
}
export default AppRoutes;
