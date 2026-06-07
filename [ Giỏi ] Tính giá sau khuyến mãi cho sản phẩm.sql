CREATE TABLE products (
    id SERIAL PRIMARY KEY ,
    name VARCHAR(100) ,
    price NUMERIC(10, 2),
    discount_percent INT
);
INSERT INTO products (name, price, discount_percent) VALUES
    ('Áo sơ mi', 300000, 10),
    ('Giày thể thao', 800000, 20),
    ('Laptop Dell', 15000000, 15),
    ('Tai nghe Bluetooth', 500000, 60),
    ('Balo học sinh', 250000, 50);

CREATE OR REPLACE PROCEDURE calculate_discount(p_id INT, OUT p_final_price NUMERIC(10, 2))
LANGUAGE plpgsql
AS $$
    DECLARE
        v_price NUMERIC(10, 2);
        v_discount_percent INT;
BEGIN
        SELECT p.price, p.discount_percent INTO v_price, v_discount_percent
        FROM products p
        WHERE id = p_id;

        IF v_discount_percent > 50 THEN
            v_discount_percent := 50;
        end if;
        p_final_price := v_price - (v_price * v_discount_percent / 100);
        UPDATE products
        SET price = p_final_price
        WHERE id = p_id;
end;
$$;

DO $$
    DECLARE
        v_final_price NUMERIC;
    BEGIN
        CALL calculate_discount(2, v_final_price);
        RAISE NOTICE 'Giá sau khuyến mãi của sản phẩm là: %', v_final_price;
    END;
$$;