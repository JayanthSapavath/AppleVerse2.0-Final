import React from 'react';
import { Apple, Home, Package, Info, LogIn, PlusCircle } from 'lucide-react';
import { NavLink, useLocation, useNavigate } from 'react-router-dom';

const Navigation = () => {
  const navigate = useNavigate();
  const { pathname } = useLocation();

  // Helper to check if a path is active
  const isActivePath = (target) => {
    if (target === '/') return pathname === '/' || pathname === '/home';
    // treat subroutes like /library/123 as active for /library
    return pathname === target || pathname.startsWith(target + '/');
  };

  const tabs = [
    { id: 'home', label: 'Home', icon: Home, route: '/' },
    { id: 'library', label: 'Library', icon: Package, route: '/library' },
    { id: 'blogs', label: 'Blogs', icon: PlusCircle, route: '/blogs' },
    { id: 'about', label: 'About', icon: Info, route: '/about' },
  ];

  const handleSignupLogin = () => {
    navigate('/signup-login');
  };

  return (
    <nav className="navigation">
      <div className="nav-container">
        {/* Logo/Brand */}
        <div className="nav-brand">
          <Apple size={28} className="brand-icon" />
          <span className="brand-text">AppleVerse 2.0</span>
        </div>

        {/* Main Navigation Tabs */}
        <div className="nav-tabs">
          {tabs.map((tab) => {
            const IconComponent = tab.icon;
            const isActive = isActivePath(tab.route);
            return (
              <NavLink
                key={tab.id}
                to={tab.route}
                end={tab.route === '/'}
                className={`nav-tab ${isActive ? 'active' : ''}`}
                aria-current={isActive ? 'page' : undefined}
              >
                <IconComponent size={18} />
                <span>{tab.label}</span>
              </NavLink>
            );
          })}
        </div>

        {/* Signup/Login Button */}
        <div className="nav-actions">
          <button
            className="admin-login-btn"
            onClick={handleSignupLogin}
            title="Signup or Login"
          >
            <LogIn size={18} />
            <span>Signup/Login</span>
          </button>
        </div>
      </div>
    </nav>
  );
};

export default Navigation;
