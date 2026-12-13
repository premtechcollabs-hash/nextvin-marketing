-- Supabase Seed Data for Nextvin Marketing Solutions

-- Create profiles table
create table profiles (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete cascade,
  business_name text,
  email text,
  phone text,
  created_at timestamp with time zone default timezone('utc'::text, now()),
  updated_at timestamp with time zone default timezone('utc'::text, now())
);

-- Staff permissions table
create table staff_permissions (
  id uuid primary key default gen_random_uuid(),
  staff_id uuid references auth.users(id) on delete cascade,
  role text not null check (role in ('OWNER', 'STAFF')),
  permissions jsonb not null default '{}'::jsonb,
  created_at timestamp with time zone default timezone('utc'::text, now()),
  updated_at timestamp with time zone default timezone('utc'::text, now())
);

-- Enquiries table
create table enquiries (
  id uuid primary key default gen_random_uuid(),
  business_name text not null,
  email text not null,
  phone text,
  industry text,
  service_type text,
  budget_range text,
  message text not null,
  source_page text,
  status text default 'New' check (status in ('New', 'Contacted', 'Qualified', 'Proposal Sent', 'Converted', 'Not Interested', 'Closed')),
  created_at timestamp with time zone default timezone('utc'::text, now()),
  updated_at timestamp with time zone default timezone('utc'::text, now())
);

-- Enquiry notes table
create table enquiry_notes (
  id uuid primary key default gen_random_uuid(),
  enquiry_id uuid references enquiries(id) on delete cascade,
  staff_id uuid references auth.users(id) on delete cascade,
  note text not null,
  created_at timestamp with time zone default timezone('utc'::text, now()),
  updated_at timestamp with time zone default timezone('utc'::text, now())
);

-- Services table
create table services (
  id uuid primary key default gen_random_uuid(),
  category_id uuid references service_categories(id) on delete cascade,
  name text not null,
  description text,
  display_order integer default 0,
  created_at timestamp with time zone default timezone('utc'::text, now()),
  updated_at timestamp with time zone default timezone('utc'::text, now())
);

-- Service categories table
create table service_categories (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  slug text not null unique,
  description text,
  created_at timestamp with time zone default timezone('utc'::text, now()),
  updated_at timestamp with time zone default timezone('utc'::text, now())
);

-- Packages table
create table packages (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  description text,
  price_range text,
  cta_text text,
  is_active boolean default true,
  created_at timestamp with time zone default timezone('utc'::text, now()),
  updated_at timestamp with time zone default timezone('utc'::text, now())
);

-- Industries table
create table industries (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  slug text not null unique,
  description text,
  created_at timestamp with time zone default timezone('utc'::text, now()),
  updated_at timestamp with time zone default timezone('utc'::text, now())
);

-- Portfolio projects table
create table portfolio_projects (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  industry text,
  category text,
  description text,
  is_conceptual boolean default true,
  created_at timestamp with time zone default timezone('utc'::text, now()),
  updated_at timestamp with time zone default timezone('utc'::text, now())
);

-- Blog posts table
create table blog_posts (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  slug text not null unique,
  category_id uuid references blog_categories(id) on delete cascade,
  featured_image_url text,
  content text not null,
  excerpt text,
  status text default 'draft' check (status in ('draft', 'published', 'archived')),
  author_id uuid references auth.users(id) on delete set null,
  created_at timestamp with time zone default timezone('utc'::text, now()),
  updated_at timestamp with time zone default timezone('utc'::text, now())
);

-- Blog categories table
create table blog_categories (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  slug text not null unique,
  description text,
  created_at timestamp with time zone default timezone('utc'::text, now()),
  updated_at timestamp with time zone default timezone('utc'::text, now())
);

-- Chatbot FAQs table
create table chatbot_faqs (
  id uuid primary key default gen_random_uuid(),
  question text not null,
  answer text not null,
  created_at timestamp with time zone default timezone('utc'::text, now()),
  updated_at timestamp with time zone default timezone('utc'::text, now())
);

-- Chatbot options (quick replies)
create table chatbot_options (
  id uuid primary key default gen_random_uuid(),
  question text not null,
  answer text not null,
  created_at timestamp with time zone default timezone('utc'::text, now()),
  updated_at timestamp with time zone default timezone('utc'::text, now())
);

-- Job openings table
create table job_openings (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  description text,
  employment_type text,
  required_skills text[],
  location text,
  is_active boolean default true,
  created_at timestamp with time zone default timezone('utc'::text, now()),
  updated_at timestamp with time zone default timezone('utc'::text, now())
);

-- Job applications table
create table job_applications (
  id uuid primary key default gen_random_uuid(),
  job_opening_id uuid references job_openings(id) on delete cascade,
  full_name text not null,
  email text not null,
  phone text,
  position text not null,
  experience text,
  location text,
  resume_url text,
  linkedin_url text,
  message text,
  created_at timestamp with time zone default timezone('utc'::text, now()),
  updated_at timestamp with time zone default timezone('utc'::text, now())
);

-- Website settings table
create table website_settings (
  id uuid primary key default gen_random_uuid(),
  key text not null unique,
  value text,
  created_at timestamp with time zone default timezone('utc'::text, now()),
  updated_at timestamp with time zone default timezone('utc'::text, now())
);

-- Activity logs table
create table activity_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete cascade,
  action text not null,
  resource_type text,
  resource_id uuid,
  details jsonb,
  created_at timestamp with time zone default timezone('utc'::text, now())
);

-- Enable Row Level Security (RLS) on all tables
alter table profiles enable row level security;
alter table staff_permissions enable row level security;
alter table enquiries enable row level security;
alter table enquiry_notes enable row level security;
alter table services enable row level security;
alter table service_categories enable row level security;
alter table packages enable row level security;
alter table industries enable row level security;
alter table portfolio_projects enable row level security;
alter table blog_posts enable row level security;
alter table blog_categories enable row level security;
alter table chatbot_faqs enable row level security;
alter table chatbot_options enable row level security;
alter table job_openings enable row level security;
alter table job_applications enable row level security;
alter table website_settings enable row level security;
alter table activity_logs enable row level security;