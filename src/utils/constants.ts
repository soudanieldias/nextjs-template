/**
 * Application constants
 */

export const APP_NAME = "Next.js Template";
export const APP_VERSION = "0.1.0";

export const API_ENDPOINTS = {
  BASE_URL: process.env.NEXT_PUBLIC_API_URL || "http://localhost:3000/api",
  AUTH: "/auth",
  USERS: "/users",
} as const;

export const ROUTES = {
  HOME: "/",
  LOGIN: "/login",
  DASHBOARD: "/dashboard",
} as const;
