-- Supabase Migration: Promotional Campaigns & Analytics
-- Run this in your Supabase SQL Editor

-- 1. Campaigns Table
CREATE TABLE IF NOT EXISTS public.campaigns (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    slug VARCHAR(100) UNIQUE NOT NULL,
    campaign_type VARCHAR(50) NOT NULL, -- 'consultation', 'audit', 'discount', 'startup'
    headline TEXT NOT NULL,
    description TEXT NOT NULL,
    cta_text VARCHAR(100) NOT NULL,
    cta_link VARCHAR(255) NOT NULL,
    target_page VARCHAR(100) DEFAULT 'all', -- 'all', '/', '/services', '/packages', etc.
    delay_seconds INTEGER DEFAULT 10,
    is_active BOOLEAN DEFAULT true,
    start_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('Asia/Kolkata'::text, now()),
    expires_at TIMESTAMP WITH TIME ZONE,
    discount_percent INTEGER DEFAULT 0,
    eligible_services TEXT[] DEFAULT ARRAY['Social Media Management', 'Website Design and Development', 'SEO Services', 'Content Marketing', 'Digital Marketing Strategy', 'Branding and Creative Design'],
    excluded_expenses TEXT DEFAULT 'Advertising media spend, taxes, and third-party expenses',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('Asia/Kolkata'::text, now()) NOT NULL
);

-- 2. Campaign Analytics Table
CREATE TABLE IF NOT EXISTS public.campaign_analytics (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    campaign_id UUID REFERENCES public.campaigns(id) ON DELETE CASCADE,
    event_type VARCHAR(50) NOT NULL, -- 'impression', 'click', 'dismissal', 'enquiry'
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('Asia/Kolkata'::text, now()) NOT NULL
);

-- 3. Inquiries Table Enhancement (for campaign attribution)
ALTER TABLE IF EXISTS public.inquiries
ADD COLUMN IF NOT EXISTS campaign_id UUID REFERENCES public.campaigns(id) ON DELETE SET NULL,
ADD COLUMN IF NOT EXISTS selected_service VARCHAR(255);

-- 4. Row Level Security (RLS) Policies
ALTER TABLE public.campaigns ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.campaign_analytics ENABLE ROW LEVEL SECURITY;

-- Public can read active campaigns whose time window is valid
CREATE POLICY "Public can read active campaigns" ON public.campaigns
    FOR SELECT
    USING (
        is_active = true
        AND (start_at IS NULL OR start_at <= timezone('Asia/Kolkata'::text, now()))
        AND (expires_at IS NULL OR expires_at >= timezone('Asia/Kolkata'::text, now()))
    );

-- Authorized admin staff can perform all operations on campaigns
CREATE POLICY "Admin full access on campaigns" ON public.campaigns
    FOR ALL
    USING (auth.role() = 'authenticated')
    WITH CHECK (auth.role() = 'authenticated');

-- Public can insert analytics events (impressions, clicks, etc.)
CREATE POLICY "Public can insert analytics" ON public.campaign_analytics
    FOR INSERT
    WITH CHECK (true);

-- Admin can read analytics
CREATE POLICY "Admin can read analytics" ON public.campaign_analytics
    FOR SELECT
    USING (auth.role() = 'authenticated');

-- Seed Default 4 Campaigns
INSERT INTO public.campaigns (title, slug, campaign_type, headline, description, cta_text, cta_link, target_page, delay_seconds, is_active, discount_percent)
VALUES
    ('Free Digital Growth Consultation', 'free-consultation', 'consultation', 'Claim Your Free 45-Min Growth Consultation', 'Speak directly with our strategy experts to evaluate your digital marketing roadmap and unlock new opportunities.', 'BOOK FREE CONSULTATION', '/contact/?campaign=free-consultation', '/', 10, true, 0),
    ('Free Website & SEO Audit', 'free-seo-audit', 'audit', 'Get a Free Basic Website & SEO Review', 'Discover immediate optimization opportunities for your website to improve search visibility and user conversion.', 'GET MY FREE AUDIT', '/contact/?campaign=free-seo-audit', '/services/', 15, true, 0),
    ('10% Off Selected Marketing Services', 'ten-percent-off', 'discount', 'Unlock 10% Off Selected Marketing Services', 'Exclusive offer for first-time paying clients on Social Media, SEO, Web Development, and Content Strategy.', 'UNLOCK MY 10% OFFER', '/packages/?campaign=ten-percent-off', '/packages/', 12, true, 10),
    ('Startup Launch Package', 'startup-package', 'startup', 'Accelerate Your Brand with Our Startup Launch Package', 'Comprehensive digital setup, branding, and growth marketing tailored specifically for newly established businesses.', 'EXPLORE STARTUP PACKAGE', '/contact/?campaign=startup-package', '/industries/', 15, true, 0)
ON CONFLICT (slug) DO NOTHING;
