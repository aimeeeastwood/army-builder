/** @type {import('tailwindcss').Config} */
export default {
  content: ['./index.html', './src/**/*.{js,ts,jsx,tsx}'],
  theme: {
    extend: {
      colors: {
        // Oceanic Federal Navy
        ofn: {
          base: '#7A8B8B', // blue-grey
          accent: '#C2B280', // earthy highlight
          olive: '#708238', // olive drab
          sand: '#D6C5A6', // desert tone
        },
        // Crusaders of the Cleansing Light
        cleansing: {
          base: '#8B0000', // deep blood red
          light: '#E63946', // brighter red
          steel: '#A9A9A9', // steel grey
          glow: '#FFD700', // golden highlight
        },
      },
      fontFamily: {
        // Optional: military/cyberpunk style
        heading: ['"Orbitron"', 'sans-serif'],
        body: ['"Roboto Mono"', 'monospace'],
      },
      boxShadow: {
        card: '0 4px 6px rgba(0,0,0,0.3)',
      },
      borderRadius: {
        card: '1rem',
      },
    },
  },
  plugins: [],
}
