# 🏠 ARA 4138 · Chronicler · Responsible Adoption

[![CI](https://github.com/allyxzs/ara4138/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4138/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4138/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4138/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4138/)

## About
A local-first, trilingual pet care agent for **Responsible Adoption** in the **Chronicler** role. Record moments and build the retrospective.

- 🏠 Home readiness
- 🏠 First week plan
- 🏠 Vet visit booking
- 🏠 ID and microchip

## Screenshot
![ARA 4138 screenshot](docs/screenshot.png)

## Demo
![ARA 4138 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: pet and guardian data stays in your browser (localStorage), with no accounts and no tracking. Health content is educational and does not replace a veterinarian.

## Development
Crystal is the primary language: the tested core lives in `src/ara4138.cr` with specs in `spec/ara4138_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
