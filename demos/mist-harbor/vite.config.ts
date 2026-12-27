import { defineConfig } from 'vite'
import { fileURLToPath } from 'node:url'
import { fixture, sampleBundle } from './tools/sample.mjs'

const film = 'virtual:saltport'
export default defineConfig({
  base: './',
  plugins: [{
    name:'astra-story',
    resolveId(id) { if (id === film) return '\0' + id },
    load(id) {
      if (id === '\0' + film) {
        this.addWatchFile(fileURLToPath(fixture))
        return 'export default ' + JSON.stringify(sampleBundle())
      }
    },
  }],
  optimizeDeps: { include: ['three', 'three/addons/loaders/GLTFLoader.js', 'three/addons/utils/SkeletonUtils.js'] },
  build: {
    target:'es2022', cssCodeSplit:false, modulePreload:false, chunkSizeWarningLimit:1100,
    rollupOptions:{ output:{ inlineDynamicImports:true } },
  },
  server:{ fs: { deny: ['.env', '.env.*', '*.{crt,pem}', '**/.git/**', '**/.work/**'] } },
})
