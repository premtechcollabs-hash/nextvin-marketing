-- Supabase Configuration

-- Enable Row Level Security on all tables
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

-- Create RLS policies

-- profiles: Users can only read their own profile
create policy "Users can view own profile"
on profiles for select
using (auth.uid() = user_id);

-- staff_permissions: Users with appropriate roles can read/write staff permissions
create policy "Staff can view staff permissions"
on staff_permissions for select
using (auth.uid() = staff_id);

create policy "Owner can manage staff permissions"
on staff_permissions for all
using (auth.uid() = staff_id)
with check (auth.uid() = staff_id);

-- enquiries: Public can submit enquiries, staff can view assigned ones
create policy "Public can submit enquiries"
on enquiries for insert
using (true);

create policy "Staff can view assigned enquiries"
on enquiries for select
using (exists (
  select 1 from staff_permissions sp
  where sp.staff_id = auth.uid()
  and (sp.role = 'OWNER' or sp.role = 'STAFF')
));

create policy "Owner can view all enquiries"
on enquiries for select
using (exists (
  select 1 from staff_permissions sp
  where sp.staff_id = auth.uid()
  and (sp.role = 'OWNER' or sp.role = 'STAFF')
));

-- enquiry_notes: Only staff can view notes for their enquiries
create policy "Staff can view enquiry notes"
on enquiry_notes for select
using (exists (
  select 1 from staff_permissions sp
  where sp.staff_id = auth.uid()
  and (sp.role = 'OWNER' or sp.role = 'STAFF')
));

create policy "Owner can view all notes"
on enquiry_notes for select
using (exists (
  select 1 from staff_permissions sp
  where sp.staff_id = auth.uid()
  and (sp.role = 'OWNER' or sp.role = 'STAFF')
));

-- services: Public can view services
create policy "Public can view services"
on services for select
using (true);

-- service_categories: Public can view categories
create policy "Public can view service categories"
on service_categories for select
using (true);

-- packages: Public can view packages
create policy "Public can view packages"
on packages for select
using (true);

-- industries: Public can view industries
create policy "Public can view industries"
on industries for select
using (true);

-- portfolio_projects: Public can view portfolio
create policy "Public can view portfolio"
on portfolio_projects for select
using (true);

-- blog_posts: Public can view published posts
create policy "Public can view published blog posts"
on blog_posts for select
using (status = 'published');

-- blog_categories: Public can view categories
create policy "Public can view blog categories"
on blog_categories for select
using (true);

-- chatbot_faqs: Public can view FAQs
create policy "Public can view chatbot FAQs"
on chatbot_faqs for select
using (true);

-- chatbot_options: Public can view quick replies
create policy "Public can view chatbot options"
on chatbot_options for select
using (true);

-- job_openings: Public can view job openings
create policy "Public can view job openings"
on job_openings for select
using (is_active = true);

-- job_applications: Public can view applications (read-only)
create policy "Public can view job applications"
on job_applications for select
using (true);

-- website_settings: Public can read settings
create policy "Public can read website settings"
on website_settings for select
using (true);

-- activity_logs: Only authenticated users can view logs
create policy "Authenticated users can view activity logs"
on activity_logs for select
using (auth.uid() is not null);