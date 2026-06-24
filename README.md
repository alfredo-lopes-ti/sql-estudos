# sql-estudos 🗄️

> Estudos progressivos de SQL com PostgreSQL — do básico ao avançado, com foco em contextos reais de ERP e sistemas corporativos.

![Status](https://img.shields.io/badge/status-em%20progresso-blue)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15+-316192?logo=postgresql&logoColor=white)

---

## Objetivo

Este repositório documenta minha evolução em SQL como parte do plano de transição para **consultoria corporativa e suporte a ERPs** (Senior Sistemas, Benner, WK Sistemas).

Cada módulo combina teoria, exemplos comentados e exercícios práticos.

---

## Conteúdo

```
sql-estudos/
├── 01-fundamentos/
│   ├── 01-select-basico.sql
│   ├── 02-filtros-where.sql
│   ├── 03-ordenacao-limit.sql
│   └── README.md
├── 02-intermediario/
│   ├── 01-joins.sql
│   ├── 02-agregacoes.sql
│   ├── 03-subqueries.sql
│   └── README.md
├── 03-avancado/
│   ├── 01-window-functions.sql
│   ├── 02-ctes.sql
│   ├── 03-indices-performance.sql
│   └── README.md
├── 04-erp-cenarios/
│   ├── vendas-relatorios.sql
│   ├── estoque-consultas.sql
│   └── financeiro-queries.sql
└── schema-exemplos/
    └── empresa-demo.sql
```

---

## Módulos

### ✅ Módulo 1 — Fundamentos
SELECT, WHERE, ORDER BY, LIMIT, tipos de dados, aliases

### 🔄 Módulo 2 — Intermediário
JOINs (INNER, LEFT, RIGHT, FULL), GROUP BY, HAVING, subqueries

### ⏳ Módulo 3 — Avançado
Window Functions, CTEs, índices, EXPLAIN ANALYZE, performance

### ⏳ Módulo 4 — Cenários ERP
Queries voltadas a módulos reais: Vendas, Estoque, Financeiro, RH

---

## Como usar

Cada arquivo `.sql` contém comentários explicando o conceito e o raciocínio. Recomendo executar no **pgAdmin** ou **DBeaver** conectado a um PostgreSQL local.

```bash
# Criar o banco de exemplo
psql -U postgres -f schema-exemplos/empresa-demo.sql
```

---

## Autor

**Alfredo Lopes** — [@alfredo-lopes-ti](https://github.com/alfredo-lopes-ti)

[![LinkedIn](https://img.shields.io/badge/LinkedIn-alfredolopes--ti-0077B5?logo=linkedin)](https://linkedin.com/in/alfredolopes-ti)
