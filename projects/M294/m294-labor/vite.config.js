import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

// Das Labor läuft auf Port 5174, die Quiz-App auf 5173
export default defineConfig({
  plugins: [react()],
  server: { port: 5174 },
});
