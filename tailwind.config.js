import { join } from 'path';

export default {
  content: [
    './src/**/*.{astro,html,js,jsx,svelte,ts,vue}',
    './public/**/*.{svg,ico,png,jpg}',
  ],
  theme: {
    extend: {
      colors: {
        // Primary brand colors
        'brand-black': '#090B10',
        'brand-dark': '#11141C',
        'brand-gray': '#A7AFBD',
        'brand-blue': '#236BFF',
        'brand-blue-hover': '#4786FF',
        'brand-border': '#252B38',
        'brand-muted': '#171C27',
      },
      fontFamily: {
        'display': ['Space Grotesk', 'Sora', 'sans-serif'],
        'body': ['Inter', 'sans-serif'],
      },
      animation: {
        ' fadeIn': 'fadeIn 0.3s ease-in-out',
        'pulse-slow': 'pulse 3s ease-in-out infinite',
      },
      keyframes: {
        fadeIn: {
          '0%': { opacity: '0', transform: 'translateY(10px)' },
          '100%': { opacity: '1', transform: 'translateY(0)' },
        },
      },
    },
  },
  plugins: [],
};