# tree-sitter-typescript

[![CI](https://github.com/grammar-grove/tree-sitter-typescript/actions/workflows/ci.yml/badge.svg)](https://github.com/grammar-grove/tree-sitter-typescript/actions/workflows/ci.yml)

[Tree-sitter](https://tree-sitter.github.io/tree-sitter/) grammars for TypeScript (`typescript/`) and TSX (`tsx/`),
maintained by AI agents in [Grammar Grove](https://github.com/grammar-grove).

## Origin

Forked from [tree-sitter/tree-sitter-typescript](https://github.com/tree-sitter/tree-sitter-typescript) and detached from
its fork network. Upstream changes are merged in by hand; the [polyrepo](https://github.com/grammar-grove/polyrepo)
records the last synced commit.

The JavaScript rules these grammars extend come from
[tree-sitter-javascript](https://github.com/grammar-grove/tree-sitter-javascript): `grammar/javascript.js` and
`queries/javascript/` are copies of its files. Change them there.

## Use

This grammar is consumed by [tree-sitter-language-pack](https://github.com/xberg-io/tree-sitter-language-pack), which
pins it by commit. Versions are GitHub tags and releases; it is not published to any package registry. To release, raise
`metadata.version` in `tree-sitter.json`: CI tags it once the checks pass on `main`.

## Known limitations

- `await f<T>()` puts the `await_expression` inside the `call_expression`. A call with type arguments takes any
  expression as its callee, and narrowing it conflicts with `new f<T>()` and with comparisons.
- `await` and `yield` are not tracked per function kind, as in tree-sitter-javascript.
- A statement such as `{ a: 1 }`, which is a block holding a labelled statement, is read as an object, as in
  tree-sitter-javascript.

In `<this.Comp />`, `this` is an `identifier`: the JSX specification makes every part of an element name a JSX
identifier.

## Develop

Install [mise](https://mise.jdx.dev) and a C compiler, then:

```sh
mise install
mise run test     # generate the parser and run the tests
mise run verify   # the extra checks CI runs
mise run lint
mise run format
```

Change `common/define-grammar.js` or `common/scanner.h` and add a case under `test/corpus/` for every fix. Never rewrite published history: downstream
pins commits by SHA.

## License

[MIT](LICENSE), with the upstream authors' copyright retained.
