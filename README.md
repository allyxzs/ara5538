# 🪣 ARA 5538 · Guide · Wells & Cisterns

[![CI](https://github.com/allyxzs/ara5538/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5538/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5538/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5538/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5538/)

## About
A local-first, trilingual water agent for **Wells & Cisterns** in the **Guide** role. Record moments and build the retrospective.

- 🪣 Wells & Cisterns map
- 🪣 Wells & Cisterns diary
- 🪣 Wells & Cisterns questions
- 🪣 Wells & Cisterns next steps

## Screenshot
![ARA 5538 screenshot](docs/screenshot.png)

## Demo
![ARA 5538 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. Educational tool only: general guidance that does not replace official agencies and professionals.

## Development
Crystal is the primary language: the tested core lives in `src/ara5538.cr` with specs in `spec/ara5538_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
