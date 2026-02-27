import type { Config } from "tailwindcss";

const config: Config = {
  darkMode: "class",
  content: [
    "./pages/**/*.{js,ts,jsx,tsx,mdx}",
    "./components/**/*.{js,ts,jsx,tsx,mdx}",
    "./app/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {
      fontFamily: {
        sans: ["var(--font-syne)", "sans-serif"],
        mono: ["var(--font-space-mono)", "monospace"],
      },
      colors: {
        bg: {
          DEFAULT: "#0B0F1A",
          secondary: "#111827",
          tertiary: "#161D2B",
        },
        border: {
          DEFAULT: "#1E2A3A",
          hover: "#2D3E52",
        },
        foreground: {
          DEFAULT: "#F9FAFB",
          muted: "#6B7280",
          subtle: "#374151",
        },
        accent: {
          DEFAULT: "#F59E0B",
          hover: "#D97706",
          dim: "#78350F",
          glow: "#F59E0B33",
        },
        success: {
          DEFAULT: "#10B981",
          dim: "#064E3B",
          glow: "#10B98133",
        },
        danger: {
          DEFAULT: "#EF4444",
          dim: "#450A0A",
          glow: "#EF444433",
        },
        info: {
          DEFAULT: "#3B82F6",
          dim: "#1E3A5F",
          glow: "#3B82F633",
        },
      },
      borderRadius: {
        "2xl": "14px",
        "3xl": "20px",
      },
      boxShadow: {
        "accent-glow": "0 0 20px rgba(245, 158, 11, 0.15)",
        "card": "0 4px 24px rgba(0, 0, 0, 0.4)",
        "modal": "0 20px 60px rgba(0, 0, 0, 0.6)",
      },
      animation: {
        "fade-in": "fadeIn 0.3s ease-out",
        "slide-up": "slideUp 0.3s ease-out",
        "slide-in-left": "slideInLeft 0.3s ease-out",
      },
      keyframes: {
        fadeIn: {
          "0%": { opacity: "0" },
          "100%": { opacity: "1" },
        },
        slideUp: {
          "0%": { opacity: "0", transform: "translateY(10px)" },
          "100%": { opacity: "1", transform: "translateY(0)" },
        },
        slideInLeft: {
          "0%": { opacity: "0", transform: "translateX(-10px)" },
          "100%": { opacity: "1", transform: "translateX(0)" },
        },
      },
    },
  },
  plugins: [],
};

export default config;
