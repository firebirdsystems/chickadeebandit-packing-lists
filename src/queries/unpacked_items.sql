-- AI read export: items not yet packed on active lists, grouped by list.
SELECT
  id,
  list_id,
  name,
  category,
  qty,
  assigned_member_id
FROM app_packing_lists__items
WHERE packed = 0
  AND list_id IN (SELECT id FROM app_packing_lists__lists WHERE archived = 0)
ORDER BY list_id, category, sort_order
LIMIT 500
