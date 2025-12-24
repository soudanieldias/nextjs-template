# Next.js Template

Template completo para projetos Next.js com configurações de desenvolvimento otimizadas.

## 🚀 Tecnologias

- **Next.js 15.1.6** - Framework React (versão mais recente)
- **React 19** - Biblioteca UI
- **TypeScript 5.7** - Tipagem estática
- **Tailwind CSS 4** - Estilização
- **ESLint 9** - Linter
- **Prettier 3** - Formatador de código
- **pnpm 10+** - Gerenciador de pacotes
- **Node.js 22+** - Runtime JavaScript (recomendado)

## 📋 Requisitos

- Node.js 22.0.0 ou superior
- pnpm 10.0.0 ou superior

Para usar a versão correta do Node.js, você pode usar:
- **nvm**: `nvm use` (arquivo `.nvmrc` incluído)
- **fnm**: `fnm use` (arquivo `.node-version` incluído)

## 📁 Estrutura do Projeto

```
src/
├── app/              # App Router (Next.js 13+)
│   ├── api/          # API Routes
│   ├── layout.tsx    # Layout principal
│   └── page.tsx      # Página inicial
├── components/       # Componentes React
│   └── ui/          # Componentes UI reutilizáveis
├── hooks/           # Custom hooks
├── lib/             # Bibliotecas e utilitários
├── types/           # Definições de tipos TypeScript
└── utils/           # Funções utilitárias
```

## 🛠️ Scripts Disponíveis

```bash
# Desenvolvimento
pnpm dev              # Inicia servidor de desenvolvimento

# Build
pnpm build            # Build para produção
pnpm start            # Inicia servidor de produção

# Qualidade de Código
pnpm lint             # Verifica erros de lint
pnpm lint:fix          # Corrige erros de lint automaticamente
pnpm format            # Formata código com Prettier
pnpm format:check      # Verifica formatação sem alterar arquivos
pnpm type-check        # Verifica tipos TypeScript
```

## 📦 Inicializar Novo Projeto

Use o script de inicialização para criar novos projetos Next.js com todas as configurações:

```bash
./init-nextjs-project.sh meu-projeto
```

Este script irá:
- ✅ Criar projeto Next.js com TypeScript e Tailwind
- ✅ Configurar Prettier e ESLint
- ✅ Criar estrutura de pastas completa
- ✅ Adicionar componentes e utilitários de exemplo
- ✅ Configurar scripts do package.json

## 🎨 Componentes

### Button

Componente de botão reutilizável com variantes:

```tsx
import Button from "@/components/ui/Button";

<Button variant="primary" size="md">
  Clique aqui
</Button>
```

**Variantes**: `primary`, `secondary`, `outline`, `ghost`
**Tamanhos**: `sm`, `md`, `lg`

## 🔧 Configurações

### Prettier

Configuração em `.prettierrc`. Para formatar:

```bash
pnpm format
```

### ESLint

Configuração em `eslint.config.mjs`. Integrado com Prettier.

### TypeScript

Configuração em `tsconfig.json` com path aliases (`@/*`).

## 📝 Convenções

- Use TypeScript para todos os arquivos
- Componentes em PascalCase
- Hooks customizados começam com `use`
- Utilitários em camelCase
- Arquivos de tipos em `src/types/`

## 🌐 API Routes

Exemplos de API routes em `src/app/api/`:

- `/api/health` - Health check
- `/api/example` - Exemplo de GET e POST

## 🔗 Links Úteis

- [Next.js Documentation](https://nextjs.org/docs)
- [Tailwind CSS](https://tailwindcss.com/docs)
- [TypeScript](https://www.typescriptlang.org/docs)