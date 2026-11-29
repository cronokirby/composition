import { resolve } from 'node:path';
import { defineConfig } from 'vite';

export default defineConfig({
  build: {
    outDir: 'dist/lib',
    emptyOutDir: true,
    lib: {
      entry: resolve(import.meta.dirname, 'output/Composition/index.js'),
      formats: ['es'],
      fileName: 'index',
    },
  },
});
