/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    './grails-app/views/**/*.gsp',
    './grails-app/views/**/*.html',
    './src/**/*.{html,js}',
  ],
  theme: {
    extend: {
      // Touch-friendly sizing for PWA
      spacing: {
        '18': '4.5rem',
        '88': '22rem',
      },
      minHeight: {
        '11': '2.75rem',
        '12': '3rem',
        '16': '4rem',
      },
      // OBT Portal brand colors
      colors: {
        primary: {
          50: '#eff6ff',
          100: '#dbeafe',
          200: '#bfdbfe',
          300: '#93c5fd',
          400: '#60a5fa',
          500: '#3b82f6',
          600: '#2563eb',
          700: '#1d4ed8',
          800: '#1e40af',
          900: '#1e3a8a',
        }
      },
      // Touch target sizing
      fontSize: {
        'base': '16px', // Minimum for mobile
      }
    },
  },
  plugins: [
    require('@tailwindcss/forms'),
    require('@tailwindcss/typography'),
  ],
}
