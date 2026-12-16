import { defineConfig, loadEnv } from "vite";
import react from "@vitejs/plugin-react";
import tailwindcss from "@tailwindcss/vite";

// https://vitejs.dev/config/
export default defineConfig(({ mode }) => {
  const env = loadEnv(mode, process.cwd(), "");
  return {
  plugins: [react(), tailwindcss()],
  server: {
    proxy: {
      // Setiap request yang diawali '/api' akan diteruskan ke server backend
      "/api": {
        target: env.VITE_API_URL || "http://localhost:5000", // Alamat server Express
        changeOrigin: true,
      },
    },
  },
  build: {
    outDir: "dist",
    sourcemap: false,
    rollupOptions: {
      output: {
        manualChunks: {
          vendor: ["react", "react-dom"],
          router: ["react-router-dom"],
        },
      },
    },
  },
  // Untuk SPA routing di production
  preview: {
    historyApiFallback: true,
  },
};
});
