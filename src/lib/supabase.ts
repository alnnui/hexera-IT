// Supabase client removed — project no longer persists to Supabase from frontend.
// Keep type definitions (if needed) but avoid runtime dependency on @supabase/supabase-js.

export const supabase: any = null;

export type Profile = {
  id: string;
  email?: string;
  full_name?: string;
  phone?: string;
  city?: string;
  is_verified?: boolean;
  is_admin?: boolean;
  created_at?: string;
  updated_at?: string;
};

export type VolunteerApplication = {
  id?: string;
  user_id?: string | undefined;
  full_name: string;
  email: string;
  phone: string;
  city: string;
  motivation: string;
  availability: string;
  skills?: string;
  status?: 'pending' | 'approved' | 'rejected';
  created_at?: string;
};

export type PsychologistApplication = {
  id?: string;
  user_id?: string | undefined;
  full_name: string;
  email: string;
  phone: string;
  city: string;
  specialization: string;
  experience_years: number;
  license_number: string;
  about: string;
  status?: 'pending' | 'approved' | 'rejected';
  created_at?: string;
};

export type ChapterApplication = {
  id?: string;
  user_id?: string | undefined;
  full_name: string;
  email: string;
  phone: string;
  city: string;
  institution: string;
  proposal: string;
  team_size?: number;
  status?: 'pending' | 'approved' | 'rejected';
  created_at?: string;
};

export type PartnerInquiry = {
  id?: string;
  user_id?: string | undefined;
  company_name: string;
  contact_name: string;
  email: string;
  phone: string;
  company_type: string;
  message: string;
  status?: 'pending' | 'contacted' | 'completed';
  created_at?: string;
};
