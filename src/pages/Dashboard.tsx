import React from 'react';

const Dashboard: React.FC = () => (
  <div>
    <h2>Dashboard</h2>
    <div style={{ display: 'flex', gap: '2rem', marginTop: '2rem' }}>
      <div style={{ border: '1px solid #ccc', padding: '1rem', borderRadius: '8px' }}>
        <h4>Total Products</h4>
        <p>123</p>
      </div>
      <div style={{ border: '1px solid #ccc', padding: '1rem', borderRadius: '8px' }}>
        <h4>Total Orders</h4>
        <p>56</p>
      </div>
      <div style={{ border: '1px solid #ccc', padding: '1rem', borderRadius: '8px' }}>
        <h4>Total Deliveries</h4>
        <p>19</p>
      </div>
      {/* More widgets can be added here */}
    </div>
    <div style={{ marginTop: '2rem' }}>
      <h4>Recent Activity</h4>
      <ul>
        <li>Order #ORD101 assigned to driver Ko Mg Mg</li>
        <li>Product SKU001 stock updated</li>
        <li>Expense: Fuel entry added</li>
      </ul>
    </div>
  </div>
);

export default Dashboard;
