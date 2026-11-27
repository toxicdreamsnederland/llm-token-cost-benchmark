-- Atomic PostgreSQL / Supabase Credit-Cap Pattern (used in SupaLaunch Kit V004)
CREATE TABLE IF NOT EXISTS public.tenant_credit_wallets (
  tenant_id UUID PRIMARY KEY,
  plan_code TEXT NOT NULL,
  credits_remaining BIGINT NOT NULL CHECK (credits_remaining >= 0),
  monthly_cap BIGINT NOT NULL CHECK (monthly_cap > 0),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE OR REPLACE FUNCTION public.consume_ai_credits(p_tenant_id UUID, p_cost BIGINT)
RETURNS TABLE (allowed BOOLEAN, remaining BIGINT)
LANGUAGE plpgsql
AS $$
BEGIN
  IF p_cost <= 0 THEN
    RETURN QUERY SELECT FALSE, COALESCE((SELECT credits_remaining FROM public.tenant_credit_wallets WHERE tenant_id = p_tenant_id), 0);
    RETURN;
  END IF;
  RETURN QUERY
  UPDATE public.tenant_credit_wallets
  SET credits_remaining = credits_remaining - p_cost,
      updated_at = NOW()
  WHERE tenant_id = p_tenant_id
    AND credits_remaining >= p_cost
  RETURNING TRUE, credits_remaining;
END;
$$;
