/**
 * tailwind.config.js
 */
module.exports = {
  content: [
    './pages/**/*.vue',
    './components/**/*.vue',
    './App.vue'
  ],
  theme: {
    extend: {
      colors: {
        primary: '#2E7D32',
        secondary: '#8D6E63'
      }
    }
  },
  plugins: []
}
