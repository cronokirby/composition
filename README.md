# Composition

A PureScript canvas library with static Vite demo pages.

```sh
nix develop
npm ci
npm run dev
```

If you use direnv, run `direnv allow` to load the shell automatically. The shell
provides Node.js, Git, Prettier, `purescript-language-server`, and `purs-tidy`.
After `npm ci`, the project's pinned `purs` and `spago` commands are also
available on `PATH`.

Run `purs-tidy format-in-place 'src/**/*.purs'` to format the PureScript sources.
For editor formatting through the language server, set `purescript.formatter`
to `purs-tidy` in your editor's PureScript settings.

The homepage links to the Circles demo, which renders a circle using
`renderToCanvas` from `src/Composition.purs`. Its PureScript entry point is
`src/Demo/Circles.purs`.

`npm run check` compiles PureScript into `output/`. The dev server compiles on
startup. Run `npm run check` again after editing PureScript for Vite to pick up
the generated JavaScript. `npm run build` builds the library as an ES module in
`dist/lib/` and the static site in `dist/site/`. `npm run preview` serves the built
site locally.

To add a demo, define a `main :: Effect Unit` in `src/Demo/`. Create a page and a
JavaScript entry point in `site/demos/<name>/` that imports and calls the compiled
`main`. Add the page to `vite.config.js` and link it from `site/index.html`.
