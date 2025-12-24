#!/bin/bash

# Script para inicializar um novo projeto Next.js com configurações completas
# Uso: ./init-nextjs-project.sh <nome-do-projeto>

set -e

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Verificar se o nome do projeto foi fornecido
if [ -z "$1" ]; then
    echo -e "${RED}Erro: Nome do projeto é obrigatório${NC}"
    echo "Uso: $0 <nome-do-projeto>"
    exit 1
fi

PROJECT_NAME="$1"
PROJECT_DIR="$(pwd)/$PROJECT_NAME"

# Verificar se o diretório já existe
if [ -d "$PROJECT_DIR" ]; then
    echo -e "${RED}Erro: O diretório '$PROJECT_NAME' já existe${NC}"
    exit 1
fi

echo -e "${BLUE}🚀 Inicializando projeto Next.js: $PROJECT_NAME${NC}"

# Verificar versão do Node.js
NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 22 ]; then
    echo -e "${YELLOW}⚠️  Aviso: Recomendado Node.js 22 ou superior (atual: $(node -v))${NC}"
fi

# Criar projeto Next.js com versão mais recente
echo -e "${YELLOW}📦 Criando projeto Next.js (versão mais recente)...${NC}"
npx create-next-app@latest "$PROJECT_NAME" \
    --typescript \
    --tailwind \
    --app \
    --no-src-dir \
    --import-alias "@/*" \
    --use-pnpm \
    --yes

cd "$PROJECT_DIR"

# Instalar dependências adicionais
echo -e "${YELLOW}📥 Instalando dependências adicionais...${NC}"
pnpm add clsx tailwind-merge
pnpm add -D prettier@latest eslint-config-prettier@latest eslint-plugin-prettier@latest

# Criar estrutura de pastas
echo -e "${YELLOW}📁 Criando estrutura de pastas...${NC}"

# Criar diretórios
mkdir -p src/components/ui
mkdir -p src/lib
mkdir -p src/utils
mkdir -p src/hooks
mkdir -p src/types
mkdir -p src/app/api

# Criar arquivos de configuração
echo -e "${YELLOW}⚙️  Criando arquivos de configuração...${NC}"

# .prettierrc
cat > .prettierrc << 'EOF'
{
  "semi": true,
  "trailingComma": "es5",
  "singleQuote": false,
  "printWidth": 80,
  "tabWidth": 2,
  "useTabs": false,
  "arrowParens": "always",
  "endOfLine": "lf",
  "bracketSpacing": true,
  "jsxSingleQuote": false
}
EOF

# .prettierignore
cat > .prettierignore << 'EOF'
node_modules
.next
out
build
dist
*.lock
pnpm-lock.yaml
package-lock.json
yarn.lock
.env
.env.local
.env*.local
coverage
.vercel
.DS_Store
EOF

# Atualizar eslint.config.mjs
cat > eslint.config.mjs << 'EOF'
import { defineConfig, globalIgnores } from "eslint/config";
import nextVitals from "eslint-config-next/core-web-vitals";
import nextTs from "eslint-config-next/typescript";
import prettier from "eslint-plugin-prettier";
import prettierConfig from "eslint-config-prettier";

const eslintConfig = defineConfig([
  ...nextVitals,
  ...nextTs,
  prettierConfig,
  {
    plugins: {
      prettier,
    },
    rules: {
      "prettier/prettier": "error",
      "@typescript-eslint/no-unused-vars": [
        "error",
        {
          argsIgnorePattern: "^_",
          varsIgnorePattern: "^_",
        },
      ],
      "@typescript-eslint/no-explicit-any": "warn",
    },
  },
  globalIgnores([
    ".next/**",
    "out/**",
    "build/**",
    "next-env.d.ts",
    "node_modules/**",
    "*.config.{js,mjs,ts}",
  ]),
]);

export default eslintConfig;
EOF

# Atualizar package.json scripts
echo -e "${YELLOW}📝 Atualizando scripts do package.json...${NC}"
node << 'EOF'
const fs = require('fs');
const packageJson = JSON.parse(fs.readFileSync('package.json', 'utf8'));

packageJson.scripts = {
  ...packageJson.scripts,
  "lint:fix": "eslint . --fix",
  "format": "prettier --write .",
  "format:check": "prettier --check .",
  "type-check": "tsc --noEmit"
};

fs.writeFileSync('package.json', JSON.stringify(packageJson, null, 2) + '\n');
EOF

# Criar arquivos de template
echo -e "${YELLOW}📄 Criando arquivos de template...${NC}"

# src/lib/utils.ts
cat > src/lib/utils.ts << 'EOF'
import { type ClassValue, clsx } from "clsx";
import { twMerge } from "tailwind-merge";

/**
 * Utility function to merge Tailwind CSS classes
 */
export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs));
}

/**
 * Format a date to a readable string
 */
export function formatDate(date: Date | string): string {
  const d = typeof date === "string" ? new Date(date) : date;
  return new Intl.DateTimeFormat("pt-BR", {
    day: "2-digit",
    month: "2-digit",
    year: "numeric",
  }).format(d);
}

/**
 * Format a number to currency
 */
export function formatCurrency(value: number): string {
  return new Intl.NumberFormat("pt-BR", {
    style: "currency",
    currency: "BRL",
  }).format(value);
}
EOF

# src/utils/constants.ts
cat > src/utils/constants.ts << 'EOF'
/**
 * Application constants
 */

export const APP_NAME = "Next.js App";
export const APP_VERSION = "1.0.0";

export const API_ENDPOINTS = {
  BASE_URL: process.env.NEXT_PUBLIC_API_URL || "http://localhost:3000/api",
  AUTH: "/auth",
  USERS: "/users",
} as const;

export const ROUTES = {
  HOME: "/",
  LOGIN: "/login",
  DASHBOARD: "/dashboard",
} as const;
EOF

# src/utils/helpers.ts
cat > src/utils/helpers.ts << 'EOF'
/**
 * Helper functions
 */

/**
 * Debounce function
 */
export function debounce<T extends (...args: unknown[]) => unknown>(
  func: T,
  wait: number
): (...args: Parameters<T>) => void {
  let timeout: NodeJS.Timeout | null = null;

  return function executedFunction(...args: Parameters<T>) {
    const later = () => {
      timeout = null;
      func(...args);
    };

    if (timeout) {
      clearTimeout(timeout);
    }
    timeout = setTimeout(later, wait);
  };
}

/**
 * Sleep function for async operations
 */
export function sleep(ms: number): Promise<void> {
  return new Promise((resolve) => setTimeout(resolve, ms));
}

/**
 * Check if value is empty
 */
export function isEmpty(value: unknown): boolean {
  if (value === null || value === undefined) return true;
  if (typeof value === "string") return value.trim().length === 0;
  if (Array.isArray(value)) return value.length === 0;
  if (typeof value === "object") return Object.keys(value).length === 0;
  return false;
}
EOF

# src/types/index.ts
cat > src/types/index.ts << 'EOF'
/**
 * Global type definitions
 */

export interface User {
  id: string;
  name: string;
  email: string;
  createdAt: Date;
  updatedAt: Date;
}

export interface ApiResponse<T> {
  success: boolean;
  data?: T;
  error?: string;
  message?: string;
}

export interface PaginatedResponse<T> {
  data: T[];
  total: number;
  page: number;
  limit: number;
  totalPages: number;
}
EOF

# src/components/ui/Button.tsx
cat > src/components/ui/Button.tsx << 'EOF'
import { ButtonHTMLAttributes, forwardRef } from "react";
import { cn } from "@/lib/utils";

export interface ButtonProps extends ButtonHTMLAttributes<HTMLButtonElement> {
  variant?: "primary" | "secondary" | "outline" | "ghost";
  size?: "sm" | "md" | "lg";
}

const Button = forwardRef<HTMLButtonElement, ButtonProps>(
  ({ className, variant = "primary", size = "md", ...props }, ref) => {
    return (
      <button
        ref={ref}
        className={cn(
          "inline-flex items-center justify-center rounded-md font-medium transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50",
          {
            "bg-blue-600 text-white hover:bg-blue-700": variant === "primary",
            "bg-gray-200 text-gray-900 hover:bg-gray-300": variant === "secondary",
            "border border-gray-300 bg-transparent hover:bg-gray-50":
              variant === "outline",
            "hover:bg-gray-100": variant === "ghost",
            "h-8 px-3 text-sm": size === "sm",
            "h-10 px-4": size === "md",
            "h-12 px-6 text-lg": size === "lg",
          },
          className
        )}
        {...props}
      />
    );
  }
);

Button.displayName = "Button";

export default Button;
EOF

# src/hooks/useDebounce.ts
cat > src/hooks/useDebounce.ts << 'EOF'
import { useEffect, useState } from "react";

/**
 * Custom hook for debouncing values
 */
export function useDebounce<T>(value: T, delay: number): T {
  const [debouncedValue, setDebouncedValue] = useState<T>(value);

  useEffect(() => {
    const handler = setTimeout(() => {
      setDebouncedValue(value);
    }, delay);

    return () => {
      clearTimeout(handler);
    };
  }, [value, delay]);

  return debouncedValue;
}
EOF

# src/app/api/health/route.ts
cat > src/app/api/health/route.ts << 'EOF'
import { NextResponse } from "next/server";

/**
 * Health check endpoint
 * GET /api/health
 */
export async function GET() {
  return NextResponse.json(
    {
      status: "ok",
      timestamp: new Date().toISOString(),
      uptime: process.uptime(),
    },
    { status: 200 }
  );
}
EOF

# src/app/api/example/route.ts
cat > src/app/api/example/route.ts << 'EOF'
import { NextRequest, NextResponse } from "next/server";

/**
 * Example API endpoint
 * GET /api/example
 */
export async function GET(request: NextRequest) {
  try {
    const { searchParams } = new URL(request.url);
    const name = searchParams.get("name") || "World";

    return NextResponse.json(
      {
        message: `Hello, ${name}!`,
        timestamp: new Date().toISOString(),
      },
      { status: 200 }
    );
  } catch (error) {
    return NextResponse.json(
      { error: "Internal server error" },
      { status: 500 }
    );
  }
}

/**
 * Example POST endpoint
 * POST /api/example
 */
export async function POST(request: NextRequest) {
  try {
    const body = await request.json();

    return NextResponse.json(
      {
        message: "Data received",
        data: body,
        timestamp: new Date().toISOString(),
      },
      { status: 201 }
    );
  } catch (error) {
    return NextResponse.json(
      { error: "Invalid request body" },
      { status: 400 }
    );
  }
}
EOF

# Formatar código
echo -e "${YELLOW}✨ Formatando código...${NC}"
pnpm format

echo -e "${GREEN}✅ Projeto criado com sucesso!${NC}"
echo -e "${BLUE}📂 Diretório: $PROJECT_DIR${NC}"
echo ""
echo -e "${YELLOW}Próximos passos:${NC}"
echo "  cd $PROJECT_NAME"
echo "  pnpm dev"
echo ""
echo -e "${YELLOW}Scripts disponíveis:${NC}"
echo "  pnpm dev          - Inicia servidor de desenvolvimento"
echo "  pnpm build        - Build para produção"
echo "  pnpm start        - Inicia servidor de produção"
echo "  pnpm lint         - Verifica erros de lint"
echo "  pnpm lint:fix     - Corrige erros de lint"
echo "  pnpm format       - Formata código com Prettier"
echo "  pnpm format:check - Verifica formatação"
echo "  pnpm type-check   - Verifica tipos TypeScript"
