/**
 * Database type definitions for the Links with Nature Supabase schema.
 * Regenerate from live DB with: npx supabase gen types typescript --project-id <id>
 */

export interface Database {
  public: {
    Tables: {
      parks: {
        Row: {
          id: string;
          display_name: string;
          centroid: unknown | null;
          boundary: unknown | null;
          heritage_note: string | null;
          created_at: string;
        };
        Insert: {
          id: string;
          display_name: string;
          centroid?: unknown | null;
          boundary?: unknown | null;
          heritage_note?: string | null;
          created_at?: string;
        };
        Update: {
          id?: string;
          display_name?: string;
          centroid?: unknown | null;
          boundary?: unknown | null;
          heritage_note?: string | null;
          created_at?: string;
        };
      };
      species: {
        Row: {
          id: string;
          common_name: string;
          scientific_name: string;
          habitat_type: string[];
          rarity: number;
          description: string | null;
          fun_fact: string | null;
          parks: string[];
        };
        Insert: {
          id: string;
          common_name: string;
          scientific_name: string;
          habitat_type?: string[];
          rarity: number;
          description?: string | null;
          fun_fact?: string | null;
          parks?: string[];
        };
        Update: {
          id?: string;
          common_name?: string;
          scientific_name?: string;
          habitat_type?: string[];
          rarity?: number;
          description?: string | null;
          fun_fact?: string | null;
          parks?: string[];
        };
      };
      sightings: {
        Row: {
          id: string;
          park_id: string;
          species_id: string;
          session_id: string | null;
          photo_url: string | null;
          notes: string | null;
          lat: number | null;
          lng: number | null;
          created_at: string;
        };
        Insert: {
          id?: string;
          park_id: string;
          species_id: string;
          session_id?: string | null;
          photo_url?: string | null;
          notes?: string | null;
          lat?: number | null;
          lng?: number | null;
          created_at?: string;
        };
        Update: {
          id?: string;
          park_id?: string;
          species_id?: string;
          session_id?: string | null;
          photo_url?: string | null;
          notes?: string | null;
          lat?: number | null;
          lng?: number | null;
          created_at?: string;
        };
      };
      user_profiles: {
        Row: {
          id: string;
          username: string | null;
          total_points: number;
          parks_visited: string[];
        };
        Insert: {
          id: string;
          username?: string | null;
          total_points?: number;
          parks_visited?: string[];
        };
        Update: {
          id?: string;
          username?: string | null;
          total_points?: number;
          parks_visited?: string[];
        };
      };
      badges: {
        Row: {
          id: string;
          name: string;
          description: string | null;
          criteria: Record<string, unknown>;
          icon: string | null;
        };
        Insert: {
          id: string;
          name: string;
          description?: string | null;
          criteria?: Record<string, unknown>;
          icon?: string | null;
        };
        Update: {
          id?: string;
          name?: string;
          description?: string | null;
          criteria?: Record<string, unknown>;
          icon?: string | null;
        };
      };
      user_badges: {
        Row: {
          user_id: string;
          badge_id: string;
          earned_at: string;
        };
        Insert: {
          user_id: string;
          badge_id: string;
          earned_at?: string;
        };
        Update: {
          user_id?: string;
          badge_id?: string;
          earned_at?: string;
        };
      };
    };
    Views: Record<string, never>;
    Functions: Record<string, never>;
    Enums: Record<string, never>;
  };
}
