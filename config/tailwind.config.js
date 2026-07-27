// Tailwind CSS v3 configuration for Flux podcast platform
// Design: editorial, accent oklch(0.82 0.16 112) = #c7ce3e, Geist fonts

const defaultTheme = require("tailwindcss/defaultTheme");

module.exports = {
  content: [
    "./app/views/**/*.{erb,haml,html}",
    "./app/helpers/**/*.rb",
    "./app/assets/stylesheets/**/*.css",
    "./app/javascript/**/*.js",
  ],
  darkMode: "class",
  theme: {
    extend: {
      fontFamily: {
        display: ['"Geist"', ...defaultTheme.fontFamily.sans],
        body: ['"Geist"', ...defaultTheme.fontFamily.sans],
      },
      colors: {
        // Neutral ramp — calm, editorial light surface
        surface: {
          DEFAULT: "oklch(0.98 0.005 112)",
          raised: "oklch(1.00 0 0)",
          lowered: "oklch(0.95 0.008 112)",
        },
        fg: {
          DEFAULT: "oklch(0.18 0.02 112)",
          muted: "oklch(0.48 0.02 112)",
          subtle: "oklch(0.68 0.01 112)",
        },
        border: {
          DEFAULT: "oklch(0.88 0.01 112)",
          strong: "oklch(0.78 0.015 112)",
        },
        // Accent: committed oklch(0.82 0.16 112) = lime-green editorial accent
        accent: {
          DEFAULT: "oklch(0.82 0.16 112)",
          hover: "oklch(0.78 0.16 112)",
          muted: "oklch(0.92 0.08 112)",
          fg: "oklch(0.18 0.04 112)",
        },
      },
      borderRadius: {
        card: "0.5rem",
      },
      spacing: {
        "18": "4.5rem",
        "88": "22rem",
      },
      maxWidth: {
        read: "72ch",
      },
      typography: (theme) => ({
        flux: {
          css: {
            "--tw-prose-body": theme("colors.fg.DEFAULT"),
            "--tw-prose-headings": theme("colors.fg.DEFAULT"),
            "--tw-prose-links": theme("colors.accent.fg"),
            "--tw-prose-bold": theme("colors.fg.DEFAULT"),
            "--tw-prose-quotes": theme("colors.fg.muted"),
            "--tw-prose-quote-borders": theme("colors.accent.DEFAULT"),
            maxWidth: "72ch",
          },
        },
      }),
    },
  },
  plugins: [],
};
