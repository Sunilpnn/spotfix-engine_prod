
import type { NextConfig } from "next";
import os from "os";

// Automatically grab the local network IP address
function getLocalIP() {
  const interfaces = os.networkInterfaces();
  for (const name of Object.keys(interfaces)) {
    for (const net of interfaces[name] || []) {
      // Look for an IPv4 address that is internal (false) and not localhost
      if (net.family === "IPv4" && !net.internal) {
        return net.address;
      }
    }
  }
  return "localhost";
}

const localIP = getLocalIP();
const BACKEND_PORT = process.env.BACKEND_PORT || "8081";

const nextConfig: NextConfig = {
  allowedDevOrigins: [localIP, 'localhost', '127.0.0.1'],
  async rewrites() {
    return [
      {
        source: '/api/:path*',
        destination: `http://localhost:${BACKEND_PORT}/api/:path*`,
      },
    ];
  },
};

export default nextConfig;