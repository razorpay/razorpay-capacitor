# Capacitor test app

Use Node.js 24 LTS and npm. This sample tracks only `package-lock.json`; do not generate a Yarn lockfile.

```sh
npm ci --legacy-peer-deps
npm run build -- --configuration ci
npm test -- --watch=false --browsers=ChromeHeadless
npx cap sync
```

The legacy peer dependency option accommodates the existing Ionic Native packages. A targeted security override updates the Angular build tool’s `http-proxy-middleware` to 3.0.11. The separate webpack dev server dependency stays on its compatible 2.x release.

The build toolchain still requires tar 7. Upgrading it to tar 8 requires upstream migrations: tar 8 replaces the Node stream APIs used by pacote and node-gyp. A global tar 8 override breaks those consumers.
