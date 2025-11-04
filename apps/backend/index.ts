import express, { Application, Request, Response } from 'express';
import cors from 'cors';
import helmet from 'helmet';
import morgan from 'morgan';
import dotenv from 'dotenv';

dotenv.config();

const app: Application = express();
const PORT = process.env.PORT || 3001;

// Middleware
app.use(cors());
app.use(helmet());
app.use(morgan('dev'));
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Health check route
app.get('/health', (req: Request, res: Response) => {
  res.json({ status: 'OK', message: 'UKT ERP API is running' });
});

// API Routes
app.get('/api', (req: Request, res: Response) => {
  res.json({ 
    message: 'UKT ERP API v1.0',
    endpoints: {
      auth: '/api/auth',
      users: '/api/users',
      products: '/api/products',
      orders: '/api/orders',
      deliveries: '/api/deliveries',
      purchases: '/api/purchases',
      expenses: '/api/expenses',
      payments: '/api/payments',
      reports: '/api/reports'
    }
  });
});

// Import routes (to be created)
// import authRoutes from './routes/auth.routes';
// import productRoutes from './routes/product.routes';
// app.use('/api/auth', authRoutes);
// app.use('/api/products', productRoutes);

// Error handling
app.use((err: any, req: Request, res: Response, next: any) => {
  console.error(err.stack);
  res.status(500).json({ 
    error: 'Something went wrong!',
    message: process.env.NODE_ENV === 'development' ? err.message : undefined
  });
});

// Start server
app.listen(PORT, () => {
  console.log(`🚀 UKT ERP API Server running on port ${PORT}`);
  console.log(`📍 Environment: ${process.env.NODE_ENV}`);
});

export default app;
