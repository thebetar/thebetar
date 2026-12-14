## About me

Full-stack engineer with a focus on web development. I started out on the frontend, where I made a point of becoming framework agnostic with **Vue**, **React**, **Lit** and **Angular**. During three years as a freelancer I moved more towards the backend with **Laravel**, **Django** and **Express.js**. Now I work at **Lab Digital**, building with **Next.js**, **GraphQL** and **Fastify**.

- Full-stack engineer at [**Lab Digital**](https://www.labdigital.nl/)
- Graduated from **Windesheim Flevoland** Majored in **HBO-ICT** (Bachelor's degree)
- Graduated from **Politechnika Warszawska** Majored in **Computer Systems and Networks** (Master's degree)
- Owner at [**VonkProgramming**](https://vonkprogramming.nl/), where I write about what I learn
- Publisher of multiple apps in the **Play store**
- Running Ubuntu and macOS as my daily drivers
- Amplenote enjoyer
- I like to help developers on **StackOverflow**.
- Overall nerd

## Dotfiles & Setup

This repository contains my personal dotfiles and machine setup scripts.

### Quick start

```bash
chmod +x install.sh install-desktop.sh

# Server: base tools only
./install.sh

# Desktop: base tools + my dev setup
./install-desktop.sh
```

Run the scripts as your normal user (not with `sudo`); they call `sudo` themselves where needed.

- **Server** (`install.sh`) installs base dependencies (tmux, zsh, vim, curl, git), copies over the dotfile configs and sets up oh-my-zsh.
- **Desktop** (`install-desktop.sh`) runs the server setup and then adds my daily dev setup:
  - [herdr](https://herdr.dev) as the terminal workspace / agent multiplexer (with a lazygit popup on `prefix+shift+d`)
  - [Claude Code](https://claude.com/claude-code)
  - [LazyVim](https://www.lazyvim.org) (installs the latest Neovim release as its runtime, plus ripgrep, fd and a C compiler)
  - [lazygit](https://github.com/jesseduffield/lazygit)
  - My desktop zsh config (oh-my-zsh, agnoster, autosuggestions, syntax highlighting, nvm, pyenv, bun)

### Contents

- `install.sh` — Base/server setup script
- `install-desktop.sh` — Desktop setup script (base setup + herdr, Claude Code, LazyVim, lazygit)
- `dotfiles/` — Base configuration files for vim, zsh and tmux
- `dotfiles/desktop/` — Desktop configs: `.zshrc`, LazyVim (`nvim/`) and herdr (`herdr/`)

[![Thebetar's Stack Overflow Reputation](https://img.shields.io/stackexchange/stackoverflow/r/10104786?color=orange&label=reputation&logo=stackoverflow&style=for-the-badge)](https://stackoverflow.com/users/10104786 "Thebetar's Stack Overflow Reputation")

## Contact

- Email: info@vonkprogramming.nl
- Website: https://vonkprogramming.nl

## Current Skills

![Thebetar's most used languages](https://github-readme-stats.vercel.app/api/top-langs?username=thebetar&show_icons=true&locale=en&layout=compact&theme=chartreuse-dark)

### Languages

[![typescript](https://img.shields.io/badge/TypeScript-007ACC?style=for-the-badge&logo=typescript&logoColor=white)](https://www.typescriptlang.org)
[![javascript](https://img.shields.io/badge/javascript-%23323330.svg?style=for-the-badge&logo=javascript&logoColor=%23F7DF1E)](https://www.ecma-international.org)
[![python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://www.python.org)
[![php](https://img.shields.io/badge/PHP-777BB4?style=for-the-badge&logo=php&logoColor=white)](https://www.php.net)
[![nodejs](https://img.shields.io/badge/Node.js-43853D?style=for-the-badge&logo=node.js&logoColor=white)](https://nodejs.org/en)
[![css](https://img.shields.io/badge/css3-%231572B6.svg?style=for-the-badge&logo=css3&logoColor=white)](https://www.w3.org/Style/CSS/Overview.en.html)

### Frontend

[![nextjs](https://img.shields.io/badge/Next.js-000000?style=for-the-badge&logo=nextdotjs&logoColor=white)](https://nextjs.org)
[![react](https://img.shields.io/badge/React-20232A?style=for-the-badge&logo=react&logoColor=61DAFB)](https://reactjs.org)
[![vuejs](https://img.shields.io/badge/Vue.js-35495E?style=for-the-badge&logo=vue.js&logoColor=4FC08D)](https://vuejs.org)
[![angular](https://img.shields.io/badge/Angular-DD0031?style=for-the-badge&logo=angular&logoColor=white)](https://angular.dev)
[![lit](https://img.shields.io/badge/Lit-324FFF?style=for-the-badge&logo=lit&logoColor=white)](https://lit.dev)

### Backend

[![graphql](https://img.shields.io/badge/GraphQL-E10098?style=for-the-badge&logo=graphql&logoColor=white)](https://graphql.org)
[![fastify](https://img.shields.io/badge/Fastify-000000?style=for-the-badge&logo=fastify&logoColor=white)](https://fastify.dev)
[![express](https://img.shields.io/badge/Express.js-404D59?style=for-the-badge&logo=express&logoColor=white)](https://expressjs.com)
[![laravel](https://img.shields.io/badge/Laravel-FF2D20?style=for-the-badge&logo=laravel&logoColor=white)](https://laravel.com)
[![django](https://img.shields.io/badge/Django-092E20?style=for-the-badge&logo=django&logoColor=white)](https://www.djangoproject.com)

### Testing & tooling

[![jest](https://img.shields.io/badge/Jest-323330?style=for-the-badge&logo=Jest&logoColor=white)](https://jestjs.io)
[![vitest](https://img.shields.io/badge/Vitest-6E9F18?style=for-the-badge&logo=vitest&logoColor=white)](https://vitest.dev)
[![cypress](https://img.shields.io/badge/-cypress-%23E5E5E5?style=for-the-badge&logo=cypress&logoColor=058a5e)](https://www.cypress.io)
[![pytest](https://img.shields.io/badge/Pytest-0A9EDC?style=for-the-badge&logo=pytest&logoColor=white)](https://pytest.org)
[![ESLint](https://img.shields.io/badge/ESLint-4B3263?style=for-the-badge&logo=eslint&logoColor=white)](https://eslint.org)

### Databases

[![postgres](https://img.shields.io/badge/postgres-%23316192.svg?style=for-the-badge&logo=postgresql&logoColor=white)](https://www.postgresql.org)
[![mysql](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com)
[![mongodb](https://img.shields.io/badge/MongoDB-4EA94B?style=for-the-badge&logo=mongodb&logoColor=white)](https://www.mongodb.com)
[![firebase](https://img.shields.io/badge/Firebase-039BE5?style=for-the-badge&logo=Firebase&logoColor=white)](https://firebase.google.com)

### OPS

[![aws](https://img.shields.io/badge/AWS-232F3E?style=for-the-badge&logo=amazonwebservices&logoColor=white)](https://aws.amazon.com)
[![docker](https://img.shields.io/badge/docker-%230db7ed.svg?style=for-the-badge&logo=docker&logoColor=white)](https://www.docker.com)
[![github](https://img.shields.io/badge/github-%23121011.svg?style=for-the-badge&logo=github&logoColor=white)](https://github.com)
[![nginx](https://img.shields.io/badge/nginx-%23009639.svg?style=for-the-badge&logo=nginx&logoColor=white)](https://nginx.org)

## Personal website

[![Personal website](https://github-readme-stats.vercel.app/api/pin/?username=thebetar&repo=VonkProgrammingSolid)](https://github.com/thebetar/VonkProgrammingSolid)
