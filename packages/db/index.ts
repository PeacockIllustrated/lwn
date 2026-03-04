import { createClient as supabaseCreateClient } from "@supabase/supabase-js";
import type { Database } from "./types";

export type { Database } from "./types";

/**
 * Create a typed Supabase client for browser use (anon key).
 * Server-side code should use createServiceClient() instead.
 */
export function createClient() {
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const anonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;

  if (!url || !anonKey) {
    throw new Error(
      "Missing NEXT_PUBLIC_SUPABASE_URL or NEXT_PUBLIC_SUPABASE_ANON_KEY"
    );
  }

  return supabaseCreateClient<Database>(url, anonKey);
}

/**
 * Create a typed Supabase client with the service role key.
 * SERVER SIDE ONLY — never import this in client components.
 */
export function createServiceClient() {
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const serviceKey = process.env.SUPABASE_SERVICE_ROLE_KEY;

  if (!url || !serviceKey) {
    throw new Error(
      "Missing NEXT_PUBLIC_SUPABASE_URL or SUPABASE_SERVICE_ROLE_KEY"
    );
  }

  return supabaseCreateClient<Database>(url, serviceKey);
}
