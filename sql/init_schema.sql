-- 1. Bảng danh mục sản phẩm
CREATE TABLE IF NOT EXISTS categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(100) UNIQUE NOT NULL
);

-- 2. Bảng sản phẩm
CREATE TABLE IF NOT EXISTS products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id) ON DELETE CASCADE,
    name VARCHAR(200) NOT NULL,
    slug VARCHAR(150) UNIQUE NOT NULL,
    brand VARCHAR(100),
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

-- 3. Bảng biến thể sản phẩm (size/giá/số lượng)
CREATE TABLE IF NOT EXISTS product_variants (
    variant_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id) ON DELETE CASCADE,
    sku VARCHAR(50),
    size VARCHAR(50),
    price NUMERIC(12,2),
    stock INT DEFAULT 0,
    weight_gram INT DEFAULT 0
);

-- 4. Bảng hình ảnh sản phẩm
CREATE TABLE IF NOT EXISTS product_images (
    image_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id) ON DELETE CASCADE,
    url TEXT NOT NULL,
    alt TEXT,
    sort_order INT DEFAULT 0
);