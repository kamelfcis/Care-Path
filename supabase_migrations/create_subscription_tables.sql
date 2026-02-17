-- ============================================================
-- SUBSCRIPTION TABLES FOR CAREPATH
-- Run this SQL in your Supabase SQL Editor
-- ============================================================

-- 1. Create subscriptions table
CREATE TABLE IF NOT EXISTS public.subscriptions (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  doctor_id uuid NOT NULL,
  plan text NOT NULL DEFAULT 'free', -- 'free', 'advanced', 'premium'
  start_date timestamp with time zone NOT NULL DEFAULT now(),
  end_date timestamp with time zone NULL,
  is_active boolean NOT NULL DEFAULT true,
  stripe_payment_id text NULL,
  CONSTRAINT subscriptions_pkey PRIMARY KEY (id),
  CONSTRAINT fk_doctor_subscription FOREIGN KEY (doctor_id) REFERENCES doctors (id) ON DELETE CASCADE
) TABLESPACE pg_default;

-- 2. Create daily_usage table for tracking scan and chat usage
CREATE TABLE IF NOT EXISTS public.daily_usage (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  doctor_id uuid NOT NULL,
  usage_type text NOT NULL, -- 'scan' or 'chat'
  CONSTRAINT daily_usage_pkey PRIMARY KEY (id),
  CONSTRAINT fk_doctor_usage FOREIGN KEY (doctor_id) REFERENCES doctors (id) ON DELETE CASCADE
) TABLESPACE pg_default;

-- 3. Create indexes for faster queries
CREATE INDEX IF NOT EXISTS idx_subscriptions_doctor_id ON public.subscriptions (doctor_id);
CREATE INDEX IF NOT EXISTS idx_subscriptions_active ON public.subscriptions (doctor_id, is_active);
CREATE INDEX IF NOT EXISTS idx_daily_usage_doctor_date ON public.daily_usage (doctor_id, created_at);
CREATE INDEX IF NOT EXISTS idx_daily_usage_type ON public.daily_usage (doctor_id, usage_type, created_at);

-- 4. Enable Row Level Security (RLS)
ALTER TABLE public.subscriptions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.daily_usage ENABLE ROW LEVEL SECURITY;

-- 5. RLS Policies for subscriptions
CREATE POLICY "Doctors can view their own subscriptions"
  ON public.subscriptions
  FOR SELECT
  USING (auth.uid() = doctor_id);

CREATE POLICY "Doctors can insert their own subscriptions"
  ON public.subscriptions
  FOR INSERT
  WITH CHECK (auth.uid() = doctor_id);

CREATE POLICY "Doctors can update their own subscriptions"
  ON public.subscriptions
  FOR UPDATE
  USING (auth.uid() = doctor_id);

-- 6. RLS Policies for daily_usage
CREATE POLICY "Doctors can view their own usage"
  ON public.daily_usage
  FOR SELECT
  USING (auth.uid() = doctor_id);

CREATE POLICY "Doctors can insert their own usage"
  ON public.daily_usage
  FOR INSERT
  WITH CHECK (auth.uid() = doctor_id);

