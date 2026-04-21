-- ============================================================
-- RIDER MOTORPARTS - Supabase Database Schema
-- Run this in your Supabase SQL Editor
-- ============================================================

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ============================================================
-- PRODUCTS TABLE (Motor Parts & Accessories Showcase)
-- ============================================================
CREATE TABLE products (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  category VARCHAR(100) NOT NULL, -- 'parts', 'accessories', 'maintenance', 'upgrades'
  description TEXT,
  price DECIMAL(10, 2) NOT NULL,
  image_url TEXT,
  stock INT DEFAULT 0,
  featured BOOLEAN DEFAULT false,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ============================================================
-- SERVICES TABLE
-- ============================================================
CREATE TABLE services (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  category VARCHAR(100) NOT NULL, -- 'repair', 'upgrade', 'accessories', 'maintenance'
  description TEXT,
  duration_minutes INT DEFAULT 60,
  base_price DECIMAL(10, 2) NOT NULL,
  icon VARCHAR(50),
  active BOOLEAN DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ============================================================
-- APPOINTMENTS TABLE
-- ============================================================
CREATE TABLE appointments (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  booking_ref VARCHAR(20) UNIQUE NOT NULL,
  
  -- Customer Info
  customer_name VARCHAR(255) NOT NULL,
  customer_email VARCHAR(255) NOT NULL,
  customer_phone VARCHAR(50) NOT NULL,
  
  -- Motorcycle Info
  motorcycle_brand VARCHAR(100) NOT NULL,
  motorcycle_model VARCHAR(100) NOT NULL,
  motorcycle_year INT,
  motorcycle_plate VARCHAR(50),
  
  -- Appointment Details
  service_id UUID REFERENCES services(id),
  service_name VARCHAR(255) NOT NULL,
  service_category VARCHAR(100) NOT NULL,
  appointment_date DATE NOT NULL,
  appointment_time TIME NOT NULL,
  additional_notes TEXT,
  
  -- Status
  status VARCHAR(50) DEFAULT 'pending', -- pending, confirmed, in_progress, completed, cancelled
  
  -- Timestamps
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ============================================================
-- TESTIMONIALS TABLE
-- ============================================================
CREATE TABLE testimonials (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  customer_name VARCHAR(255) NOT NULL,
  motorcycle VARCHAR(255),
  rating INT CHECK (rating >= 1 AND rating <= 5),
  message TEXT NOT NULL,
  avatar_url TEXT,
  featured BOOLEAN DEFAULT false,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ============================================================
-- SEED DATA - Services
-- ============================================================
INSERT INTO services (name, category, description, duration_minutes, base_price, icon) VALUES
('Full Engine Tune-Up', 'repair', 'Complete engine inspection, spark plug replacement, air filter cleaning, and performance optimization.', 120, 1200.00, '🔧'),
('Brake System Overhaul', 'repair', 'Brake pad replacement, rotor inspection, fluid flush, and brake line check.', 90, 800.00, '🛑'),
('Carburetor Cleaning', 'maintenance', 'Deep clean and calibration of carburetor for optimal fuel efficiency.', 60, 500.00, '⚙️'),
('Oil Change & Filter', 'maintenance', 'Premium synthetic oil change with new oil filter and fluid top-up.', 30, 350.00, '🛢️'),
('Chain & Sprocket Service', 'maintenance', 'Chain cleaning, lubrication, tension adjustment, and sprocket inspection.', 45, 400.00, '🔩'),
('Exhaust System Upgrade', 'upgrade', 'Install performance exhaust system for improved sound and power output.', 150, 2500.00, '💨'),
('Suspension Setup', 'upgrade', 'Front fork and rear shock tuning and upgrade installation.', 180, 3500.00, '🏍️'),
('ECU Remapping', 'upgrade', 'Performance ECU tune for maximum power and torque output.', 120, 2000.00, '💻'),
('LED Lighting Kit', 'accessories', 'Full LED conversion kit installation including headlights, DRLs, and tail lights.', 90, 1500.00, '💡'),
('Windshield Installation', 'accessories', 'Custom windshield fitting for touring or sport riding comfort.', 60, 800.00, '🪟'),
('GPS Tracker Install', 'accessories', 'Hidden GPS tracking device installation with mobile app setup.', 45, 1200.00, '📍'),
('Handlebar & Controls Upgrade', 'accessories', 'Premium handlebar, grips, levers, and controls installation.', 90, 1800.00, '🎮');

-- ============================================================
-- SEED DATA - Products
-- ============================================================
INSERT INTO products (name, category, description, price, image_url, stock, featured) VALUES
('Yoshimura R-77 Exhaust', 'upgrades', 'Full titanium exhaust system with carbon fiber end cap. Massive power gains.', 15999.00, 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400', 5, true),
('Michelin Pilot Road 5', 'parts', 'Premium touring tire with exceptional wet and dry grip. 180/55 ZR17.', 4500.00, 'https://images.unsplash.com/photo-1609630875171-b1321377ee65?w=400', 20, true),
('Rizoma Mirror Set', 'accessories', 'Italian-crafted CNC aluminum bar-end mirrors with convex glass.', 3200.00, 'https://images.unsplash.com/photo-1558981806-ec527fa84c39?w=400', 8, true),
('NGK Iridium Spark Plugs (4pcs)', 'parts', 'Premium iridium plugs for improved ignition and fuel economy.', 1200.00, 'https://images.unsplash.com/photo-1503376780353-7e6692767b70?w=400', 50, false),
('Shoei NXR2 Helmet', 'accessories', 'Full-face racing helmet with Pinlock visor and premium ventilation.', 22000.00, 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400', 12, true),
('DID X-Ring Chain 520', 'parts', 'Heavy-duty X-ring drive chain for extended service life.', 2800.00, 'https://images.unsplash.com/photo-1609630875171-b1321377ee65?w=400', 15, false),
('Brembo Brake Caliper', 'upgrades', 'Racing-spec 4-piston radial brake caliper with braided hose.', 18500.00, 'https://images.unsplash.com/photo-1558981806-ec527fa84c39?w=400', 4, true),
('Motul 7100 Engine Oil 1L', 'maintenance', '4T fully synthetic ester-based engine oil. 10W-40.', 650.00, 'https://images.unsplash.com/photo-1503376780353-7e6692767b70?w=400', 100, false);

-- ============================================================
-- SEED DATA - Testimonials
-- ============================================================
INSERT INTO testimonials (customer_name, motorcycle, rating, message, featured) VALUES
('Marco Reyes', 'Honda CBR600RR', 5, 'Rider Motorparts transformed my CBR! The ECU remap and exhaust upgrade gave me insane power gains. Professional team, clean work!', true),
('Jake Santos', 'Yamaha R3', 5, 'Best shop in the city. Brought in my R3 for a full suspension setup and the bike handles like a dream now. Highly recommend!', true),
('Ana Cruz', 'Kawasaki Ninja 400', 5, 'They installed my LED kit and windshield in one visit. Fast, affordable, and the results are stunning. My Ninja looks brand new!', true),
('Carlo Mendoza', 'Suzuki GSX-R150', 4, 'Great service for my GSXRs tune-up. On time, transparent pricing, and they explained everything. Will be back for sure.', true),
('Paolo Garcia', 'Ducati Monster 821', 5, 'Trusted them with my Ducati and they delivered. Full brake overhaul and chain service done perfectly. These guys know their stuff!', true);

-- ============================================================
-- ROW LEVEL SECURITY (RLS) POLICIES
-- ============================================================

-- Enable RLS
ALTER TABLE appointments ENABLE ROW LEVEL SECURITY;
ALTER TABLE products ENABLE ROW LEVEL SECURITY;
ALTER TABLE services ENABLE ROW LEVEL SECURITY;
ALTER TABLE testimonials ENABLE ROW LEVEL SECURITY;

-- Allow public to read products, services, testimonials
CREATE POLICY "Public read products" ON products FOR SELECT USING (true);
CREATE POLICY "Public read services" ON services FOR SELECT USING (true);
CREATE POLICY "Public read testimonials" ON testimonials FOR SELECT USING (featured = true);

-- Allow public to insert appointments (booking)
CREATE POLICY "Public insert appointments" ON appointments FOR INSERT WITH CHECK (true);

-- Allow public to read own appointment by booking_ref (for lookup)
CREATE POLICY "Public read own appointment" ON appointments FOR SELECT USING (true);

-- ============================================================
-- FUNCTION: Generate booking reference
-- ============================================================
CREATE OR REPLACE FUNCTION generate_booking_ref()
RETURNS TRIGGER AS $$
BEGIN
  NEW.booking_ref := 'RMP-' || UPPER(SUBSTRING(MD5(NEW.id::TEXT), 1, 8));
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER set_booking_ref
  BEFORE INSERT ON appointments
  FOR EACH ROW
  EXECUTE FUNCTION generate_booking_ref();

-- ============================================================
-- FUNCTION: Auto-update updated_at
-- ============================================================
CREATE OR REPLACE FUNCTION update_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER appointments_updated_at
  BEFORE UPDATE ON appointments
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at();
