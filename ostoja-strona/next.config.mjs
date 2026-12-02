/** @type {import('next').NextConfig} */
const nextConfig = {
  // Strona jest w pełni statyczna — `next build` generuje gotowe pliki do out/,
  // które serwuje bezpośrednio nginx (bez procesu Node). Zob. ../deploy.sh.
  output: "export",
  images: { unoptimized: true },
  logging: {
    fetches: {
      fullUrl: true,
    },
  },
  typescript: {
    tsconfigPath: "./tsconfig.json",
    ignoreBuildErrors: true,
  },
};

export default nextConfig;
