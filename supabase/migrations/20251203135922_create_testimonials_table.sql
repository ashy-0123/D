/*
  # Create Testimonials Table

  1. New Tables
    - `testimonials`
      - `id` (uuid, primary key)
      - `customer_name` (text) - Name of the customer
      - `customer_role` (text) - Role/designation (e.g., "Food Enthusiast", "IIT Gandhinagar Student")
      - `testimonial_text` (text) - The actual testimonial content
      - `rating` (integer) - Rating out of 5
      - `image_url` (text, optional) - Customer profile image URL
      - `display_order` (integer) - Order in which to display testimonials
      - `is_active` (boolean) - Whether testimonial should be shown
      - `created_at` (timestamptz) - Creation timestamp

  2. Security
    - Enable RLS on `testimonials` table
    - Add policy for public read access (testimonials are public)
*/

CREATE TABLE IF NOT EXISTS testimonials (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  customer_name text NOT NULL,
  customer_role text DEFAULT '',
  testimonial_text text NOT NULL,
  rating integer DEFAULT 5 CHECK (rating >= 1 AND rating <= 5),
  image_url text DEFAULT '',
  display_order integer DEFAULT 0,
  is_active boolean DEFAULT true,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE testimonials ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can view active testimonials"
  ON testimonials
  FOR SELECT
  TO public
  USING (is_active = true);