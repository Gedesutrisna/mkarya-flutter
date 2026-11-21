-- SQL Schema untuk Supabase Database - mKarya Freelancer App

-- 1. Tabel Categories
CREATE TABLE IF NOT EXISTS categories (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

-- 2. Tabel Users
CREATE TABLE IF NOT EXISTS users (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    photo VARCHAR(255),
    role VARCHAR(20) NOT NULL DEFAULT 'client', -- 'client' atau 'freelancer'
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3. Tabel Services (Jasa / Produk Freelancer)
CREATE TABLE IF NOT EXISTS services (
    id BIGSERIAL PRIMARY KEY,
    freelancer_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
    category_id BIGINT REFERENCES categories(id) ON DELETE SET NULL,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(12,2) NOT NULL DEFAULT 0,
    estimated_days INT NOT NULL DEFAULT 1,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 4. Tabel Service Photos (Portofolio Foto Jasa)
CREATE TABLE IF NOT EXISTS service_photos (
    id BIGSERIAL PRIMARY KEY,
    service_id BIGINT REFERENCES services(id) ON DELETE CASCADE,
    photo_url VARCHAR(255) NOT NULL
);

-- 5. Tabel Bookings (Alur Inti Pemesanan)
CREATE TABLE IF NOT EXISTS bookings (
    id BIGSERIAL PRIMARY KEY,
    client_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
    freelancer_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
    service_id BIGINT REFERENCES services(id) ON DELETE CASCADE,
    booking_date TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    notes TEXT,
    status VARCHAR(20) NOT NULL DEFAULT 'pending', -- 'pending', 'diterima', 'ditolak', 'dikerjakan', 'selesai', 'dibatalkan'
    reject_note TEXT,
    total_price DECIMAL(12,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 6. Tabel Payments (Simulasi Fake Payment)
CREATE TABLE IF NOT EXISTS payments (
    id BIGSERIAL PRIMARY KEY,
    booking_id BIGINT REFERENCES bookings(id) ON DELETE CASCADE,
    method VARCHAR(30) NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Lunas',
    paid_at TIMESTAMPTZ DEFAULT NOW()
);

-- 7. Tabel Reviews (Rating & Komentar)
CREATE TABLE IF NOT EXISTS reviews (
    id BIGSERIAL PRIMARY KEY,
    booking_id BIGINT REFERENCES bookings(id) ON DELETE CASCADE,
    rating SMALLINT NOT NULL CHECK (rating >= 1 AND rating <= 5),
    comment TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 8. Tabel Review Photos (Maksimal 3 Foto)
CREATE TABLE IF NOT EXISTS review_photos (
    id BIGSERIAL PRIMARY KEY,
    review_id BIGINT REFERENCES reviews(id) ON DELETE CASCADE,
    photo_url VARCHAR(255) NOT NULL
);

-- Seed Data Awal untuk Kategori
INSERT INTO categories (name) VALUES 
('Design'), 
('Web Dev'), 
('Mobile Dev'), 
('Writing'), 
('Marketing')
ON CONFLICT DO NOTHING;

-- Aktifkan Row Level Security (RLS) dengan kebijakan akses terbuka untuk anon (Publishable Key)
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE services ENABLE ROW LEVEL SECURITY;
ALTER TABLE service_photos ENABLE ROW LEVEL SECURITY;
ALTER TABLE bookings ENABLE ROW LEVEL SECURITY;
ALTER TABLE payments ENABLE ROW LEVEL SECURITY;
ALTER TABLE reviews ENABLE ROW LEVEL SECURITY;
ALTER TABLE review_photos ENABLE ROW LEVEL SECURITY;

-- Kebijakan Policy Baca & Tulis Sederhana
CREATE POLICY "Public Read Categories" ON categories FOR SELECT USING (true);
CREATE POLICY "Public All Users" ON users FOR ALL USING (true);
CREATE POLICY "Public All Services" ON services FOR ALL USING (true);
CREATE POLICY "Public All Service Photos" ON service_photos FOR ALL USING (true);
CREATE POLICY "Public All Bookings" ON bookings FOR ALL USING (true);
CREATE POLICY "Public All Payments" ON payments FOR ALL USING (true);
CREATE POLICY "Public All Reviews" ON reviews FOR ALL USING (true);
CREATE POLICY "Public All Review Photos" ON review_photos FOR ALL USING (true);

