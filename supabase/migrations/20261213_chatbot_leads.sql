-- Supabase Migration: Chatbot Leads Table
CREATE TABLE IF NOT EXISTS public.chatbot_leads (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(50) NOT NULL,
    business_name VARCHAR(255),
    website_url VARCHAR(255),
    service_required VARCHAR(100) NOT NULL,
    monthly_budget VARCHAR(100),
    timeline VARCHAR(100),
    message TEXT,
    lead_source VARCHAR(50) DEFAULT 'Chatbot',
    status VARCHAR(50) DEFAULT 'New',
    internal_notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('Asia/Kolkata'::text, now()) NOT NULL
);

ALTER TABLE public.chatbot_leads ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Public can insert chatbot leads" ON public.chatbot_leads
    FOR INSERT
    WITH CHECK (true);

CREATE POLICY "Admin full access on chatbot leads" ON public.chatbot_leads
    FOR ALL
    USING (auth.role() = 'authenticated')
    WITH CHECK (auth.role() = 'authenticated');
