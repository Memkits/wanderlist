export default {
  base: process.env.VITE_BASE_URL ?? "./",
  build: {
    sourcemap: true,
  },
  server: {
    watch: {},
  },
};
