/*
 BRIGHT STARS SCHOOL - Supabase connection
 Uses the project's public publishable key. This key is intended for browser use;
 database access must still be protected by correct Row Level Security policies.
*/
const SUPABASE_URL = "https://hqfgrtvedizwpxzhcfje.supabase.co";
const SUPABASE_PUBLISHABLE_KEY = "sb_publishable_YXmpQRh_-IWpZOQGSJTk_Q_xaUM4utp";

if (!window.supabase) {
  alert("Supabase JavaScript library did not load. Check your internet connection.");
  throw new Error("Supabase library unavailable");
}

const sb = window.supabase.createClient(
  SUPABASE_URL,
  SUPABASE_PUBLISHABLE_KEY,
  { auth: { autoRefreshToken: true, persistSession: true, detectSessionInUrl: true } }
);
