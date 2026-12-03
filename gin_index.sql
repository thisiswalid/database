SELECT * FROM products

---Add search_vector Column
ALTER Table products ADD COLUMN search_vector tsvector


--- Vector Data populate

UPDATE products
SET search_vector = to_tsvector(
   'english',
name || '' || description
)

--- Create gin index

CREATE INDEX idx_products_search 
ON products
USING GIN(search_vector)


---Vector Search / Full text Search

SELECT * FROM products WHERE search_vector @@to_tsquery( 'galaxy')