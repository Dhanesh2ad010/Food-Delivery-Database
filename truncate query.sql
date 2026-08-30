--=====================================================
-- Clear all FoodDelivery tables (SQL Server)
-- TRUNCATE isn't usable here: SQL Server blocks TRUNCATE
-- on any table referenced by a FOREIGN KEY constraint,
-- regardless of order or whether the referencing table
-- is empty. DELETE respects row-level FK checks instead,
-- so it works as long as children are cleared before parents.
--=====================================================

-- Leaf tables first (nothing else references these)
DELETE FROM fd_reviews;
DELETE FROM fd_order_items;

-- Then tables that were referenced by the leaves above
DELETE FROM fd_orders;
DELETE FROM fd_menu_items;
DELETE FROM fd_customer_addresses;

-- Root tables last
DELETE FROM fd_restaurants;
DELETE FROM fd_customers;