# LLM Token Cost Benchmark & Atomic AI Credit Caps (V002 · V004)

[![TokenLedger Live](https://img.shields.io/badge/TokenLedger-tokenledger.dynonode.com-10b981)](https://tokenledger.dynonode.com)
[![SupaLaunch Kit](https://img.shields.io/badge/SupaLaunch-supalaunch.dynonode.com-059669)](https://supalaunch.dynonode.com)
[![License: MIT](https://img.shields.io/badge/License-MIT-10b981.svg)](./LICENSE)

Deterministic tools to model AI inference burn and eliminate race-condition bill shock in multi-tenant SaaS apps:

1. **`sql/atomic_ai_credit_caps.sql`**: Race-free PostgreSQL / Supabase RLS atomic `UPDATE ... WHERE credits_remaining >= p_cost` ledger guard.
2. **`bin/cli.mjs`**: Zero-dependency spend & 75%+ gross-margin floor estimator.

## Usage
```bash
npx -y github:toxicdreamsnederland/llm-token-cost-benchmark --input-tokens=100000 --output-tokens=25000 --in-rate=0.25 --out-rate=1.25 --calls-per-day=500
```

## Live Benchmarks & Production Boilerplate
- **TokenLedger Benchmarks & FinOps Spend Guard:** [https://tokenledger.dynonode.com](https://tokenledger.dynonode.com)
- **SupaLaunch Kit (Next.js 15 + Supabase RLS + Stripe Webhooks + Credit Caps · €69):** [https://supalaunch.dynonode.com](https://supalaunch.dynonode.com)
