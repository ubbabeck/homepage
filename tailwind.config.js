/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ["./*.html", "./templates/*.html", "./posts/*.md"],
  theme: {
    extend: {
      fontFamily: {
        mono: ['"Courier New"', "Courier", "monospace"],
      },
    },
  },
  plugins: [],
};
