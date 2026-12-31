import { respoCssPlugin } from "./.calcit/modules/respo.calcit/vite-plugin-respo-css.mjs";

export default {
  base: process.env.VITE_BASE_URL ?? "./",
  plugins: [respoCssPlugin()],
  build: {
    sourcemap: true,
  },
  server: {
    watch: {},
  },
};
