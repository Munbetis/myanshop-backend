-- =========================================
-- SEED DỮ LIỆU MẪU
-- =========================================

-- 1. Danh mục mẫu
INSERT INTO categories (name, slug)
VALUES ('Thức ăn hạt', 'thuc-an-hat')
ON CONFLICT (slug) DO NOTHING;

-- 2. Sản phẩm mẫu
INSERT INTO products (category_id, name, slug, brand, description, is_active)
SELECT c.category_id,
       'Royal Canin Hairball Care',
       'royal-canin-hairball',
       'Royal Canin',
       'Thức ăn khô giúp hỗ trợ tiêu hóa và giảm búi lông cho mèo trưởng thành sống trong nhà.',
       TRUE
FROM categories c
WHERE c.slug = 'thuc-an-hat'
ON CONFLICT (slug) DO NOTHING;

-- 3. Biến thể (size, giá)
INSERT INTO product_variants (product_id, sku, size, price, stock, weight_gram)
SELECT p.product_id, 'RC-HB-400G', '400g', 149000, 20, 400
FROM products p WHERE p.slug = 'royal-canin-hairball'
UNION ALL
SELECT p.product_id, 'RC-HB-2KG', '2kg', 629000, 10, 2000
FROM products p WHERE p.slug = 'royal-canin-hairball';

-- 4. Ảnh sản phẩm
INSERT INTO product_images (product_id, url, alt, sort_order)
SELECT p.product_id, 'https://example.com/royal-hairball-1.jpg', 'Royal Canin Hairball 400g', 0
FROM products p WHERE p.slug = 'royal-canin-hairball'
UNION ALL
SELECT p.product_id, 'https://example.com/royal-hairball-2.jpg', 'Royal Canin Hairball 2kg', 1
FROM products p WHERE p.slug = 'royal-canin-hairball';
