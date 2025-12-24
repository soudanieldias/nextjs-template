import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  /* config options here */
  reactCompiler: true,
  // Otimizações para produção
  compress: true,
  poweredByHeader: false,
  // Configurações de imagens
  images: {
    formats: ["image/avif", "image/webp"],
  },
};

export default nextConfig;
