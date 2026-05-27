# Claude Code — Next.js Specialist Agents

> 🇧🇷 [Português](#português) | 🇺🇸 [English](#english)

---

## Português

Ecossistema portátil de agentes especialistas para desenvolvimento Next.js no Claude Code. Clone e instale para ter 6 agentes com documentação local completa.

### Agentes disponíveis

| Agente | Slash Command | Cobre |
|--------|--------------|-------|
| `axios-specialist` | `/axios` | Axios v1.x — interceptors, cancelamento, multipart, retry |
| `next-intl-specialist` | `/intl` | next-intl v4 — roteamento, traduções, formatação |
| `nextauth-v4-specialist` | `/nextauth` | NextAuth.js v4 — providers, callbacks, JWT, adapters |
| `authjs-v5-specialist` | `/authjs` | Auth.js v5 beta — nova API, Edge runtime, migração v4→v5 |
| `nextjs-v14-specialist` | `/nextjs14` | Next.js 14 + NextAuth v4 + Axios + next-intl |
| `nextjs-v16-specialist` | `/nextjs16` | Next.js 16 + Auth.js v5 + Axios + next-intl |

### Versões da documentação

- **Next.js** 14.2.35 e 16.2.6 (extraído das tags do GitHub)
- **next-intl** 4.x
- **Axios** 1.x
- **NextAuth.js** v4.24.x
- **Auth.js** v5.0.0-beta.x

### Instalação

```bash
git clone https://github.com/joaovbr0/docs-IA.git
cd docs-IA
./install.sh
```

O script copia os agentes, slash commands e docs para `~/.claude/`.

### Como usar

#### Automático

O Claude Code detecta o contexto e seleciona o especialista automaticamente.

#### Slash commands (após `./install.sh`)

```
/axios como adicionar retry em interceptor?
/nextjs16 como usar Server Actions com Auth.js v5?
/authjs o que mudou do NextAuth v4 para v5?
/intl como configurar locale routing no App Router?
```

#### @-mention

> **Atenção:** o @-mention só funciona se os arquivos de agentes estiverem na pasta `.claude/agents/` **dentro do projeto**. Após `./install.sh`, os agentes ficam em `~/.claude/agents/` (global). Para usar @-mention em um projeto específico, copie a pasta `agents/` deste repo para `.claude/agents/` na raiz do seu projeto.

```bash
# No seu projeto Next.js:
mkdir -p .claude/agents
cp /caminho/para/docs-IA/agents/*.md .claude/agents/
```

Depois:
```
@axios-specialist como adicionar retry em interceptor?
@nextjs-v16-specialist como usar Server Actions com Auth.js v5?
```

### Estrutura

```
docs-IA/
├── agents/          # Definições dos agentes (.md)
├── commands/        # Slash commands (.md)
├── docs/
│   ├── axios/
│   ├── next-intl/
│   ├── nextauth-v4/
│   ├── authjs-v5/
│   ├── nextjs-v14/
│   └── nextjs-v16/
└── install.sh
```

### Requisitos

- [Claude Code](https://claude.ai/code) instalado

---

## English

Portable Claude Code agent ecosystem for Next.js development. Clone and install to get 6 specialist agents with full local documentation.

### Available agents

| Agent | Slash Command | Covers |
|-------|--------------|--------|
| `axios-specialist` | `/axios` | Axios v1.x — interceptors, cancellation, multipart, retry |
| `next-intl-specialist` | `/intl` | next-intl v4 — routing, translations, formatting |
| `nextauth-v4-specialist` | `/nextauth` | NextAuth.js v4 — providers, callbacks, JWT, adapters |
| `authjs-v5-specialist` | `/authjs` | Auth.js v5 beta — new API, Edge runtime, v4→v5 migration |
| `nextjs-v14-specialist` | `/nextjs14` | Next.js 14 + NextAuth v4 + Axios + next-intl |
| `nextjs-v16-specialist` | `/nextjs16` | Next.js 16 + Auth.js v5 + Axios + next-intl |

### Documentation versions

- **Next.js** 14.2.35 and 16.2.6 (sourced from GitHub tags)
- **next-intl** 4.x
- **Axios** 1.x
- **NextAuth.js** v4.24.x
- **Auth.js** v5.0.0-beta.x

### Installation

```bash
git clone https://github.com/joaovbr0/docs-IA.git
cd docs-IA
./install.sh
```

The script copies agents, slash commands, and docs into `~/.claude/`.

### Usage

#### Automatic

Claude Code detects context and picks the right specialist automatically.

#### Slash commands (after `./install.sh`)

```
/axios how do I add a retry interceptor?
/nextjs16 how do I use Server Actions with Auth.js v5?
/authjs what changed from NextAuth v4 to v5?
/intl how do I set up locale routing with App Router?
```

#### @-mention

> **Important:** @-mention only works if agent files are inside `.claude/agents/` **within your project**. After `./install.sh`, agents are installed globally at `~/.claude/agents/`. To use @-mention in a specific project, copy the `agents/` folder into `.claude/agents/` at your project root.

```bash
# In your Next.js project:
mkdir -p .claude/agents
cp /path/to/docs-IA/agents/*.md .claude/agents/
```

Then:
```
@axios-specialist how do I add a retry interceptor?
@nextjs-v16-specialist how do I use Server Actions with Auth.js v5?
```

### Structure

```
docs-IA/
├── agents/          # Agent definition files (.md)
├── commands/        # Slash command shortcuts (.md)
├── docs/
│   ├── axios/
│   ├── next-intl/
│   ├── nextauth-v4/
│   ├── authjs-v5/
│   ├── nextjs-v14/
│   └── nextjs-v16/
└── install.sh
```

### Requirements

- [Claude Code](https://claude.ai/code) installed
