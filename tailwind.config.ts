import type { Config } from "tailwindcss";

const config: Config = {
  content: [
    "./src/pages/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/components/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/app/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {
      colors: {
        primary: {
          DEFAULT: "#00adbb", // Cyan
          50: "#e6f9fb",
          100: "#ccf3f7",
          200: "#99e7ef",
          300: "#66dbe7",
          400: "#33cfdf",
          500: "#00adbb",
          600: "#008a96",
          700: "#006871",
          800: "#00454b",
          900: "#002326",
        },
        secondary: {
          DEFAULT: "#262260", // Deep Purple
          50: "#e8e7f0",
          100: "#d1cfe1",
          200: "#a39fc3",
          300: "#756fa5",
          400: "#473f87",
          500: "#262260",
          600: "#1e1b4d",
          700: "#17143a",
          800: "#0f0e26",
          900: "#080713",
        },
        accent: {
          DEFAULT: "#FF6B9D", // Pinkish for sale badges
          50: "#fff0f5",
          100: "#ffe1eb",
          200: "#ffc3d7",
          300: "#ffa5c3",
          400: "#ff87af",
          500: "#FF6B9D",
          600: "#ff3d7d",
          700: "#ff0f5d",
          800: "#d10048",
          900: "#a30038",
        },
      },
      animation: {
        'fade-in': 'fadeIn 0.5s ease-in-out',
        'slide-up': 'slideUp 0.5s ease-out',
        'slide-down': 'slideDown 0.3s ease-out',
        'scale-in': 'scaleIn 0.3s ease-out',
        'bounce-slow': 'bounce 2s infinite',
      },
      keyframes: {
        fadeIn: {
          '0%': { opacity: '0' },
          '100%': { opacity: '1' },
        },
        slideUp: {
          '0%': { transform: 'translateY(20px)', opacity: '0' },
          '100%': { transform: 'translateY(0)', opacity: '1' },
        },
        slideDown: {
          '0%': { transform: 'translateY(-10px)', opacity: '0' },
          '100%': { transform: 'translateY(0)', opacity: '1' },
        },
        scaleIn: {
          '0%': { transform: 'scale(0.95)', opacity: '0' },
          '100%': { transform: 'scale(1)', opacity: '1' },
        },
      },
      boxShadow: {
        'soft': '0 2px 15px rgba(0, 0, 0, 0.08)',
        'medium': '0 4px 25px rgba(0, 0, 0, 0.1)',
        'large': '0 10px 40px rgba(0, 0, 0, 0.15)',
        'colored': '0 8px 30px rgba(37, 99, 235, 0.25)',
        'pink': '0 8px 30px rgba(236, 72, 153, 0.25)',
      },
    },
  },
  plugins: [],
};
export default config;
