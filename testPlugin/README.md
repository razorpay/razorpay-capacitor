# Capacitor test app

Use Node.js 24 LTS and npm. This sample tracks only `package-lock.json`; do not generate a Yarn lockfile.

```sh
npm ci --legacy-peer-deps
npm run build -- --configuration ci
npm test -- --watch=false --browsers=ChromeHeadless
npx cap sync
```

The legacy peer dependency option accommodates the existing Ionic Native packages.

The sample uses Angular 22.3.2, CLI/build tooling 22.3.0, and TypeScript 6.0.3. Use Node 24.15 or later within the Node 24 LTS line (other supported versions are listed in `package.json`). Angular CLI 22 no longer brings in pacote or node-gyp, removing their dependency on tar 7’s Node stream API.

A sample-only override pins Capacitor CLI’s tar dependency to 8.1.0. Capacitor CLI 7 uses the compatible promise-based `extract({ file, cwd })` API for its templates. A separate patch override keeps Angular tooling’s http-proxy-middleware on 4.2.2.
