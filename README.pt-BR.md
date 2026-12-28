# 🏔️ ARA 5561 · Organizador · Cachoeiras e Trilhas Aquáticas

[![CI](https://github.com/allyxzs/ara5561/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5561/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5561/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5561/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5561/)

## Sobre
Agent local-first e trilíngue para **Cachoeiras e Trilhas Aquáticas** no papel de **Organizador**. Organize convidados, confirmações, mesas e responsabilidades.

- 🏔️ Fundamentos de cachoeiras e trilhas aquáticas
- 🏔️ Plano semanal de cachoeiras e trilhas aquáticas
- 🏔️ Checklist de cachoeiras e trilhas aquáticas
- 🏔️ Notas de cachoeiras e trilhas aquáticas

## Print
![ARA 5561 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5561 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: orientações gerais, sem substituir órgãos oficiais e profissionais.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5561.cr` with specs in `spec/ara5561_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
