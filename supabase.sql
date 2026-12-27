-- King Crab House stock dashboard. Paste into Supabase → SQL Editor → Run.
-- Spoon measures are stored in tbsp (1 tbsp = 3 tsp); weights in grams; crab/egg in pieces.

create table if not exists ingredients (
  id    text primary key,
  name  text not null,
  unit  text not null,
  stock numeric not null default 0 check (stock >= 0)
);

create table if not exists recipes (
  id       text primary key,
  name     text not null,
  category text not null default 'platters' check (category in ('crab', 'platters', 'drinks'))
);

create table if not exists recipe_ingredients (
  recipe_id     text references recipes(id) on delete cascade,
  ingredient_id text references ingredients(id),
  qty           numeric not null check (qty > 0),
  primary key (recipe_id, ingredient_id)
);

alter table ingredients enable row level security;
alter table recipes enable row level security;
alter table recipe_ingredients enable row level security;

-- starting stock is a placeholder; edit it on the Inventory tab
insert into ingredients (id, name, unit, stock) values
  ('crab',           'Crab',                 'pcs', 40),
  ('egg',            'Egg',                  'pcs', 60),
  ('ginger',         'Luya (ginger)',        'g', 2000),
  ('garlic',         'Garlic',               'g', 2000),
  ('onion_leeks',    'Onion leeks',          'g', 1500),
  ('onion_native',   'Onion native',         'g', 1500),
  ('hebi',           'Hebi (dried shrimp)',  'g', 500),
  ('chorizo',        'Chorizo',              'g', 500),
  ('cornstarch',     'Cornstarch',           'g', 5000),
  ('canton',         'Canton noodles',       'g', 6000),
  ('pechay',         'Baguio pechay',        'g', 2000),
  ('carrot',         'Carrot',               'g', 2000),
  ('pork',           'Pork',                 'g', 3000),
  ('shrimp',         'Shrimp',               'g', 3000),
  ('chicken_legs',   'Chicken legs',         'g', 10000),
  ('oyster_sauce',   'Oyster sauce',         'tbsp', 100),
  ('sugar',          'Sugar',                'tbsp', 200),
  ('chicken_powder', 'Chicken powder',       'tbsp', 100),
  ('sesame_oil',     'Sesame oil',           'tbsp', 60),
  ('soy_sauce',      'Light soy sauce',      'tbsp', 100),
  ('vetsin',         'Vetsin (MSG)',         'tbsp', 50),
  ('salt',           'Salt',                 'tbsp', 100),
  ('coke',           'Coke',                 'pcs', 48),
  ('coke_zero',      'Coke Zero',            'pcs', 48),
  ('sprite',         'Sprite',               'pcs', 48),
  ('royal',          'Royal',                'pcs', 48)
on conflict (id) do nothing;

insert into recipes (id, name, category) values
  ('crab_rice',          'Crab Rice',            'crab'),
  ('crab_sotanghon',     'Crab Sotanghon',       'crab'),
  ('crab_ginger_onion',  'Crab Ginger Onion',    'crab'),
  ('crispy_salted_crab', 'Crispy Salted Crab',   'crab'),
  ('shrimp_pork_canton', 'Shrimp & Pork Canton', 'platters'),
  ('szechuan_chicken',   'Szechuan Chicken',     'platters'),
  ('coke',               'Coke',                 'drinks'),
  ('coke_zero',          'Coke Zero',            'drinks'),
  ('sprite',             'Sprite',               'drinks'),
  ('royal',              'Royal',                'drinks')
on conflict (id) do nothing;

-- tsp amounts are written as x/3.0 to convert to tbsp
insert into recipe_ingredients (recipe_id, ingredient_id, qty) values
  ('crab_rice', 'crab', 2), ('crab_rice', 'ginger', 5), ('crab_rice', 'onion_leeks', 4),
  ('crab_rice', 'hebi', 4), ('crab_rice', 'garlic', 5), ('crab_rice', 'chorizo', 5),
  ('crab_rice', 'oyster_sauce', 2.5), ('crab_rice', 'sugar', 1.5), ('crab_rice', 'chicken_powder', 1),
  ('crab_rice', 'sesame_oil', 0.5), ('crab_rice', 'soy_sauce', 0.5), ('crab_rice', 'vetsin', 0.25),

  ('crab_sotanghon', 'crab', 2), ('crab_sotanghon', 'ginger', 50), ('crab_sotanghon', 'garlic', 50),
  ('crab_sotanghon', 'onion_leeks', 60), ('crab_sotanghon', 'onion_native', 40),
  ('crab_sotanghon', 'oyster_sauce', 2.5), ('crab_sotanghon', 'sugar', 1.5), ('crab_sotanghon', 'chicken_powder', 2),
  ('crab_sotanghon', 'sesame_oil', 0.5), ('crab_sotanghon', 'soy_sauce', 1.5),

  -- recipe line "Sugar chicken powder 1 1/2tbsp" read as 1 1/2 tbsp of each
  ('crab_ginger_onion', 'crab', 2), ('crab_ginger_onion', 'ginger', 40), ('crab_ginger_onion', 'garlic', 40),
  ('crab_ginger_onion', 'onion_native', 30), ('crab_ginger_onion', 'oyster_sauce', 2),
  ('crab_ginger_onion', 'sugar', 1.5), ('crab_ginger_onion', 'chicken_powder', 1.5), ('crab_ginger_onion', 'sesame_oil', 1),

  ('crispy_salted_crab', 'crab', 2), ('crispy_salted_crab', 'egg', 2), ('crispy_salted_crab', 'cornstarch', 100),
  ('crispy_salted_crab', 'vetsin', 0.25/3.0), ('crispy_salted_crab', 'salt', 0.5/3.0), ('crispy_salted_crab', 'sugar', 0.5/3.0),

  ('shrimp_pork_canton', 'canton', 300), ('shrimp_pork_canton', 'pechay', 50), ('shrimp_pork_canton', 'carrot', 40),
  ('shrimp_pork_canton', 'pork', 50), ('shrimp_pork_canton', 'shrimp', 50),
  ('shrimp_pork_canton', 'vetsin', 0.5/3.0), ('shrimp_pork_canton', 'chicken_powder', 1/3.0),
  ('shrimp_pork_canton', 'sugar', 0.5/3.0), ('shrimp_pork_canton', 'sesame_oil', 0.25/3.0),
  ('shrimp_pork_canton', 'soy_sauce', 1.5/3.0),

  ('szechuan_chicken', 'chicken_legs', 500), ('szechuan_chicken', 'egg', 1),
  ('szechuan_chicken', 'vetsin', 0.25/3.0), ('szechuan_chicken', 'sugar', 0.25/3.0),
  ('szechuan_chicken', 'chicken_powder', 0.5/3.0), ('szechuan_chicken', 'cornstarch', 70),
  ('szechuan_chicken', 'sesame_oil', 0.25/3.0),

  -- each drink is one bottle/can from stock
  ('coke', 'coke', 1), ('coke_zero', 'coke_zero', 1), ('sprite', 'sprite', 1), ('royal', 'royal', 1)
on conflict do nothing;

create or replace function app_role() returns text language sql stable as $$
  select coalesce(auth.jwt() -> 'app_metadata' ->> 'role', '')
$$;

-- Order history. Written only by place_order(), readable by the page.
create table if not exists orders (
  id         bigint generated always as identity primary key,
  table_no   int not null check (table_no between 1 and 8),
  created_at timestamptz not null default now()
);
create table if not exists order_items (
  order_id  bigint references orders(id) on delete cascade,
  recipe_id text references recipes(id),
  qty       int not null check (qty > 0),
  primary key (order_id, recipe_id)
);
alter table orders enable row level security;
alter table order_items enable row level security;

-- Finish Order: records the order and deducts every ingredient in one transaction.
-- items = [{"recipe_id": "crab_rice", "qty": 2}, ...]. If any ingredient would go below 0,
-- the stock >= 0 check fails and nothing is saved or deducted.
-- security definer so the page can't insert orders directly without deducting stock.
drop function if exists place_order(jsonb);
drop function if exists place_order(text, jsonb);
create or replace function place_order(table_no int, items jsonb) returns bigint
language plpgsql security definer set search_path = public as $$
declare new_id bigint;
begin
  if app_role() not in ('owner', 'staff') then
    raise exception 'Not signed in';
  end if;
  if table_no is null or table_no not between 1 and 8 then
    raise exception 'Pick a table';
  end if;
  if jsonb_typeof(items) <> 'array' or jsonb_array_length(items) = 0 then
    raise exception 'Order is empty';
  end if;
  if exists (select 1 from jsonb_array_elements(items) x
             where (x->>'qty') !~ '^[0-9]{1,4}$' or (x->>'qty')::int < 1
                or not exists (select 1 from recipes r where r.id = x->>'recipe_id')) then
    raise exception 'Invalid order item';
  end if;
  insert into orders (table_no) values (place_order.table_no) returning id into new_id;
  insert into order_items (order_id, recipe_id, qty)
    select new_id, x->>'recipe_id', sum((x->>'qty')::int) from jsonb_array_elements(items) x group by 2;
  update ingredients i set stock = i.stock - need.amt
  from (select ri.ingredient_id, sum(ri.qty * (x->>'qty')::int) amt
        from jsonb_array_elements(items) x
        join recipe_ingredients ri on ri.recipe_id = x->>'recipe_id'
        group by ri.ingredient_id) need
  where i.id = need.ingredient_id;
  return new_id;
exception when check_violation then
  raise exception 'Not enough stock for this order';
end $$;


-- ===== Access: sign-in required. Role comes from the user's app_metadata ("owner" or "staff"),
-- which only the Supabase dashboard/SQL can set, so a user can't promote themselves.
-- Signed-in users without a role get nothing.

revoke all on ingredients, recipes, recipe_ingredients, orders, order_items from anon;
revoke update, insert, delete on ingredients, recipes, recipe_ingredients, orders, order_items from authenticated;

-- staff and owner: read the menu and stock (staff need it to see what can still be ordered)
create policy "staff read ingredients" on ingredients for select to authenticated using (app_role() in ('owner', 'staff'));
create policy "staff read recipes" on recipes for select to authenticated using (app_role() in ('owner', 'staff'));
create policy "staff read recipe lines" on recipe_ingredients for select to authenticated using (app_role() in ('owner', 'staff'));
-- staff can only place orders (place_order below); owner only: history, stock counts, menu
create policy "owner read orders" on orders for select to authenticated using (app_role() = 'owner');
create policy "owner read order items" on order_items for select to authenticated using (app_role() = 'owner');
grant update (stock) on ingredients to authenticated;
create policy "owner update stock" on ingredients for update to authenticated
  using (app_role() = 'owner') with check (app_role() = 'owner');

-- owner only: Portions tab (menu items, recipe lines) and adding ingredients
grant insert (id, name, category) on recipes to authenticated;
create policy "owner add menu item" on recipes for insert to authenticated
  with check (app_role() = 'owner' and length(trim(name)) between 1 and 80);
grant insert (id, name, unit, stock) on ingredients to authenticated;
create policy "owner add ingredient" on ingredients for insert to authenticated
  with check (app_role() = 'owner' and length(trim(name)) between 1 and 80 and unit in ('pcs', 'g', 'tbsp'));
grant insert, delete on recipe_ingredients to authenticated;
grant update (qty) on recipe_ingredients to authenticated;
create policy "owner add recipe line" on recipe_ingredients for insert to authenticated with check (app_role() = 'owner');
create policy "owner edit recipe line" on recipe_ingredients for update to authenticated
  using (app_role() = 'owner') with check (app_role() = 'owner');
create policy "owner remove recipe line" on recipe_ingredients for delete to authenticated using (app_role() = 'owner');

revoke execute on function place_order(int, jsonb) from public, anon;
grant execute on function place_order(int, jsonb) to authenticated;

-- ===== Prices, costs and billing
-- recipes.price: menu price in pesos. ingredients.cost: pesos per unit (per g, pc or tbsp).
-- order_items.price: menu price at the time of ordering, so later price changes don't alter old bills.
-- orders.paid_at: null while the table's bill is open.
alter table recipes add column if not exists price numeric not null default 0 check (price >= 0);
alter table ingredients add column if not exists cost numeric not null default 0 check (cost >= 0);
alter table orders add column if not exists paid_at timestamptz;
alter table order_items add column if not exists price numeric;

-- placeholder prices; edit them on the Portions and Inventory tabs
update recipes r set price = v.p from (values
  ('crab_rice', 650), ('crab_sotanghon', 850), ('crab_ginger_onion', 1100), ('crispy_salted_crab', 1100),
  ('shrimp_pork_canton', 380), ('szechuan_chicken', 420), ('coke', 60), ('coke_zero', 60), ('sprite', 60), ('royal', 60)
) v(id, p) where r.id = v.id and r.price = 0;
update ingredients i set cost = v.c from (values
  ('crab', 250), ('egg', 9), ('ginger', 0.20), ('garlic', 0.18), ('onion_leeks', 0.15), ('onion_native', 0.25),
  ('hebi', 0.90), ('chorizo', 0.50), ('cornstarch', 0.08), ('canton', 0.15), ('pechay', 0.12), ('carrot', 0.10),
  ('pork', 0.34), ('shrimp', 0.55), ('chicken_legs', 0.22), ('oyster_sauce', 3), ('sugar', 1), ('chicken_powder', 4),
  ('sesame_oil', 8), ('soy_sauce', 1.5), ('vetsin', 2), ('salt', 0.5), ('coke', 25), ('coke_zero', 25), ('sprite', 25), ('royal', 25)
) v(id, c) where i.id = v.id and i.cost = 0;

-- place_order now also records each item's current menu price
create or replace function place_order(table_no int, items jsonb) returns bigint
language plpgsql security definer set search_path = public as $$
declare new_id bigint;
begin
  if app_role() not in ('owner', 'staff') then
    raise exception 'Not signed in';
  end if;
  if table_no is null or table_no not between 1 and 8 then
    raise exception 'Pick a table';
  end if;
  if jsonb_typeof(items) <> 'array' or jsonb_array_length(items) = 0 then
    raise exception 'Order is empty';
  end if;
  if exists (select 1 from jsonb_array_elements(items) x
             where (x->>'qty') !~ '^[0-9]{1,4}$' or (x->>'qty')::int < 1
                or not exists (select 1 from recipes r where r.id = x->>'recipe_id')) then
    raise exception 'Invalid order item';
  end if;
  insert into orders (table_no) values (place_order.table_no) returning id into new_id;
  insert into order_items (order_id, recipe_id, qty, price)
    select new_id, x->>'recipe_id', sum((x->>'qty')::int), max(r.price)
    from jsonb_array_elements(items) x join recipes r on r.id = x->>'recipe_id' group by 2;
  update ingredients i set stock = i.stock - need.amt
  from (select ri.ingredient_id, sum(ri.qty * (x->>'qty')::int) amt
        from jsonb_array_elements(items) x
        join recipe_ingredients ri on ri.recipe_id = x->>'recipe_id'
        group by ri.ingredient_id) need
  where i.id = need.ingredient_id;
  return new_id;
exception when check_violation then
  raise exception 'Not enough stock for this order';
end $$;

-- Billing: owner marks a table's open bill as paid; returns how many orders were closed.
create or replace function close_table(table_no int) returns int
language plpgsql security definer set search_path = public as $$
declare n int;
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can close bills';
  end if;
  update orders o set paid_at = now() where o.table_no = close_table.table_no and o.paid_at is null;
  get diagnostics n = row_count;
  return n;
end $$;
revoke execute on function close_table(int) from public, anon;
grant execute on function close_table(int) to authenticated;

-- owner edits menu prices (Portions) and ingredient costs (Inventory)
grant update (price) on recipes to authenticated;
create policy "owner edit menu price" on recipes for update to authenticated
  using (app_role() = 'owner') with check (app_role() = 'owner');
grant update (cost) on ingredients to authenticated;

-- ===== Daily profit: cost of one portion at the time of ordering, so later cost changes don't rewrite past profit
alter table order_items add column if not exists unit_cost numeric;

-- place_order also records each item's current menu price and ingredient cost per portion
create or replace function place_order(table_no int, items jsonb) returns bigint
language plpgsql security definer set search_path = public as $$
declare new_id bigint;
begin
  if app_role() not in ('owner', 'staff') then
    raise exception 'Not signed in';
  end if;
  if table_no is null or table_no not between 1 and 8 then
    raise exception 'Pick a table';
  end if;
  if jsonb_typeof(items) <> 'array' or jsonb_array_length(items) = 0 then
    raise exception 'Order is empty';
  end if;
  if exists (select 1 from jsonb_array_elements(items) x
             where (x->>'qty') !~ '^[0-9]{1,4}$' or (x->>'qty')::int < 1
                or not exists (select 1 from recipes r where r.id = x->>'recipe_id')) then
    raise exception 'Invalid order item';
  end if;
  insert into orders (table_no) values (place_order.table_no) returning id into new_id;
  insert into order_items (order_id, recipe_id, qty, price, unit_cost)
    select new_id, r.id, sum((x->>'qty')::int), r.price,
           (select coalesce(sum(ri.qty * i.cost), 0) from recipe_ingredients ri join ingredients i on i.id = ri.ingredient_id where ri.recipe_id = r.id)
    from jsonb_array_elements(items) x join recipes r on r.id = x->>'recipe_id' group by r.id, r.price;
  update ingredients i set stock = i.stock - need.amt
  from (select ri.ingredient_id, sum(ri.qty * (x->>'qty')::int) amt
        from jsonb_array_elements(items) x
        join recipe_ingredients ri on ri.recipe_id = x->>'recipe_id'
        group by ri.ingredient_id) need
  where i.id = need.ingredient_id;
  return new_id;
exception when check_violation then
  raise exception 'Not enough stock for this order';
end $$;

-- ===== Costs live in owner-only tables; staff can see open bills and close them
create table if not exists ingredient_costs (
  ingredient_id text primary key references ingredients(id) on delete cascade,
  cost numeric not null default 0 check (cost >= 0)  -- pesos per g / pc / tbsp
);
create table if not exists order_item_costs (
  order_id  bigint references orders(id) on delete cascade,
  recipe_id text,
  unit_cost numeric not null,                         -- ingredient cost of one portion when ordered
  primary key (order_id, recipe_id)
);
insert into ingredient_costs (ingredient_id, cost) select id, cost from ingredients on conflict do nothing;
insert into order_item_costs (order_id, recipe_id, unit_cost)
  select order_id, recipe_id, unit_cost from order_items where unit_cost is not null on conflict do nothing;
alter table ingredients drop column if exists cost;
alter table order_items drop column if exists unit_cost;

alter table ingredient_costs enable row level security;
alter table order_item_costs enable row level security;
revoke all on ingredient_costs, order_item_costs from anon, authenticated;
grant select, insert, update on ingredient_costs to authenticated;
grant select on order_item_costs to authenticated;
create policy "owner read costs" on ingredient_costs for select to authenticated using (app_role() = 'owner');
create policy "owner add cost" on ingredient_costs for insert to authenticated with check (app_role() = 'owner');
create policy "owner edit cost" on ingredient_costs for update to authenticated using (app_role() = 'owner') with check (app_role() = 'owner');
create policy "owner read order costs" on order_item_costs for select to authenticated using (app_role() = 'owner');

-- staff see open (unpaid) orders for Billing; the owner sees all of them
drop policy if exists "owner read orders" on orders;
drop policy if exists "owner read order items" on order_items;
create policy "read orders" on orders for select to authenticated
  using (app_role() = 'owner' or (app_role() = 'staff' and paid_at is null));
create policy "read order items" on order_items for select to authenticated
  using (app_role() = 'owner' or (app_role() = 'staff' and exists (select 1 from orders o where o.id = order_id and o.paid_at is null)));

create or replace function place_order(table_no int, items jsonb) returns bigint
language plpgsql security definer set search_path = public as $$
declare new_id bigint;
begin
  if app_role() not in ('owner', 'staff') then
    raise exception 'Not signed in';
  end if;
  if table_no is null or table_no not between 1 and 8 then
    raise exception 'Pick a table';
  end if;
  if jsonb_typeof(items) <> 'array' or jsonb_array_length(items) = 0 then
    raise exception 'Order is empty';
  end if;
  if exists (select 1 from jsonb_array_elements(items) x
             where (x->>'qty') !~ '^[0-9]{1,4}$' or (x->>'qty')::int < 1
                or not exists (select 1 from recipes r where r.id = x->>'recipe_id')) then
    raise exception 'Invalid order item';
  end if;
  insert into orders (table_no) values (place_order.table_no) returning id into new_id;
  insert into order_items (order_id, recipe_id, qty, price)
    select new_id, r.id, sum((x->>'qty')::int), r.price
    from jsonb_array_elements(items) x join recipes r on r.id = x->>'recipe_id' group by r.id, r.price;
  insert into order_item_costs (order_id, recipe_id, unit_cost)
    select new_id, oi.recipe_id,
           (select coalesce(sum(ri.qty * c.cost), 0) from recipe_ingredients ri
            left join ingredient_costs c on c.ingredient_id = ri.ingredient_id where ri.recipe_id = oi.recipe_id)
    from order_items oi where oi.order_id = new_id;
  update ingredients i set stock = i.stock - need.amt
  from (select ri.ingredient_id, sum(ri.qty * (x->>'qty')::int) amt
        from jsonb_array_elements(items) x
        join recipe_ingredients ri on ri.recipe_id = x->>'recipe_id'
        group by ri.ingredient_id) need
  where i.id = need.ingredient_id;
  return new_id;
exception when check_violation then
  raise exception 'Not enough stock for this order';
end $$;

-- staff take payments too
create or replace function close_table(table_no int) returns int
language plpgsql security definer set search_path = public as $$
declare n int;
begin
  if app_role() not in ('owner', 'staff') then
    raise exception 'Not signed in';
  end if;
  update orders o set paid_at = now() where o.table_no = close_table.table_no and o.paid_at is null;
  get diagnostics n = row_count;
  return n;
end $$;

-- ===== Stock is added one purchase at a time; cost = average price paid across purchases
create table if not exists purchases (
  id            bigint generated always as identity primary key,
  ingredient_id text not null references ingredients(id) on delete cascade,
  qty           numeric not null check (qty > 0),           -- in the ingredient's unit (g / pcs / tbsp)
  total_cost    numeric not null check (total_cost >= 0),   -- pesos paid for that amount
  created_at    timestamptz not null default now(),
  created_by    uuid default auth.uid()
);
alter table purchases enable row level security;
revoke all on purchases from anon, authenticated;
grant select on purchases to authenticated;
create policy "owner read purchases" on purchases for select to authenticated using (app_role() = 'owner');

-- placeholder costs stay marked as estimates until the first real purchase
alter table ingredient_costs add column if not exists estimated boolean not null default true;

-- cost and stock now change only through add_purchase
drop policy if exists "owner add cost" on ingredient_costs;
drop policy if exists "owner edit cost" on ingredient_costs;
revoke insert, update on ingredient_costs from authenticated;
revoke update (stock) on ingredients from authenticated;
drop policy if exists "owner update stock" on ingredients;

create or replace function add_purchase(ingredient_id text, qty numeric, total_cost numeric) returns jsonb
language plpgsql security definer set search_path = public as $$
declare new_stock numeric; avg_cost numeric;
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can add stock';
  end if;
  if qty is null or qty <= 0 or total_cost is null or total_cost < 0 then
    raise exception 'Amount must be above 0 and cost 0 or more';
  end if;
  insert into purchases (ingredient_id, qty, total_cost) values (add_purchase.ingredient_id, qty, total_cost);
  update ingredients i set stock = i.stock + qty where i.id = add_purchase.ingredient_id returning i.stock into new_stock;
  if new_stock is null then
    raise exception 'Unknown ingredient';
  end if;
  select sum(p.total_cost) / sum(p.qty) into avg_cost from purchases p where p.ingredient_id = add_purchase.ingredient_id;
  insert into ingredient_costs (ingredient_id, cost, estimated) values (add_purchase.ingredient_id, avg_cost, false)
    on conflict on constraint ingredient_costs_pkey do update set cost = excluded.cost, estimated = false;
  return jsonb_build_object('stock', new_stock, 'cost', avg_cost);
end $$;
revoke execute on function add_purchase(text, numeric, numeric) from public, anon;
grant execute on function add_purchase(text, numeric, numeric) to authenticated;

-- ===== Stock corrections (waste, spoilage, miscount). Logged; average price paid is not affected.
create table if not exists stock_adjustments (
  id            bigint generated always as identity primary key,
  ingredient_id text not null references ingredients(id) on delete cascade,
  change        numeric not null,                 -- new count minus old count (negative = removed)
  new_stock     numeric not null check (new_stock >= 0),
  reason        text not null check (reason in ('waste', 'miscount', 'other')),
  created_at    timestamptz not null default now(),
  created_by    uuid default auth.uid()
);
alter table stock_adjustments enable row level security;
revoke all on stock_adjustments from anon, authenticated;
grant select on stock_adjustments to authenticated;
create policy "owner read adjustments" on stock_adjustments for select to authenticated using (app_role() = 'owner');

create or replace function adjust_stock(ingredient_id text, new_stock numeric, reason text) returns jsonb
language plpgsql security definer set search_path = public as $$
declare old_stock numeric;
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can correct stock';
  end if;
  if new_stock is null or new_stock < 0 then
    raise exception 'Count must be 0 or more';
  end if;
  if reason is null or reason not in ('waste', 'miscount', 'other') then
    raise exception 'Pick a reason';
  end if;
  select i.stock into old_stock from ingredients i where i.id = adjust_stock.ingredient_id for update;
  if old_stock is null then
    raise exception 'Unknown ingredient';
  end if;
  insert into stock_adjustments (ingredient_id, change, new_stock, reason)
    values (adjust_stock.ingredient_id, adjust_stock.new_stock - old_stock, adjust_stock.new_stock, adjust_stock.reason);
  update ingredients i set stock = adjust_stock.new_stock where i.id = adjust_stock.ingredient_id;
  return jsonb_build_object('stock', new_stock, 'change', new_stock - old_stock);
end $$;
revoke execute on function adjust_stock(text, numeric, text) from public, anon;
grant execute on function adjust_stock(text, numeric, text) to authenticated;

-- ===== Liquids and powders measured in mL instead of tbsp/tsp (1 tbsp = 15 mL, 1 tsp = 5 mL)
update recipe_ingredients ri set qty = round(ri.qty * 15, 4)
  from ingredients i where i.id = ri.ingredient_id and i.unit = 'tbsp';
update ingredient_costs c set cost = c.cost / 15
  from ingredients i where i.id = c.ingredient_id and i.unit = 'tbsp';
update purchases p set qty = p.qty * 15
  from ingredients i where i.id = p.ingredient_id and i.unit = 'tbsp';
update stock_adjustments a set change = a.change * 15, new_stock = a.new_stock * 15
  from ingredients i where i.id = a.ingredient_id and i.unit = 'tbsp';
update ingredients set stock = round(stock * 15, 4), unit = 'mL' where unit = 'tbsp';
drop policy if exists "owner add ingredient" on ingredients;
create policy "owner add ingredient" on ingredients for insert to authenticated
  with check (app_role() = 'owner' and length(trim(name)) between 1 and 80 and unit in ('pcs', 'g', 'mL'));

-- ===== Owner edits count and average price directly (pencil button); no reason needed.
-- Every edit is logged in stock_adjustments with old/new count and price.
alter table stock_adjustments alter column reason drop not null;
alter table stock_adjustments drop constraint if exists stock_adjustments_reason_check;
alter table stock_adjustments add column if not exists old_cost numeric;
alter table stock_adjustments add column if not exists new_cost numeric;
drop function if exists adjust_stock(text, numeric, text);

create or replace function edit_inventory(ingredient_id text, new_stock numeric, new_cost numeric) returns jsonb
language plpgsql security definer set search_path = public as $$
declare old_stock numeric; old_cost numeric;
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can edit inventory';
  end if;
  if new_stock is null or new_stock < 0 or new_cost is null or new_cost < 0 then
    raise exception 'Count and price must be 0 or more';
  end if;
  select i.stock into old_stock from ingredients i where i.id = edit_inventory.ingredient_id for update;
  if old_stock is null then
    raise exception 'Unknown ingredient';
  end if;
  select c.cost into old_cost from ingredient_costs c where c.ingredient_id = edit_inventory.ingredient_id;
  insert into stock_adjustments (ingredient_id, change, new_stock, old_cost, new_cost)
    values (edit_inventory.ingredient_id, edit_inventory.new_stock - old_stock, edit_inventory.new_stock, old_cost, edit_inventory.new_cost);
  update ingredients i set stock = edit_inventory.new_stock where i.id = edit_inventory.ingredient_id;
  insert into ingredient_costs (ingredient_id, cost, estimated) values (edit_inventory.ingredient_id, edit_inventory.new_cost, false)
    on conflict on constraint ingredient_costs_pkey do update set cost = excluded.cost, estimated = false;
  return jsonb_build_object('stock', new_stock, 'cost', new_cost);
end $$;
revoke execute on function edit_inventory(text, numeric, numeric) from public, anon;
grant execute on function edit_inventory(text, numeric, numeric) to authenticated;

-- Running (weighted) average: a purchase blends with what's on hand at the current average price,
-- so a price set by hand carries forward instead of being recalculated from all past purchases.
create or replace function add_purchase(ingredient_id text, qty numeric, total_cost numeric) returns jsonb
language plpgsql security definer set search_path = public as $$
declare old_stock numeric; old_cost numeric; avg_cost numeric;
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can add stock';
  end if;
  if qty is null or qty <= 0 or total_cost is null or total_cost < 0 then
    raise exception 'Amount must be above 0 and cost 0 or more';
  end if;
  select i.stock into old_stock from ingredients i where i.id = add_purchase.ingredient_id for update;
  if old_stock is null then
    raise exception 'Unknown ingredient';
  end if;
  select coalesce(c.cost, 0) into old_cost from ingredient_costs c where c.ingredient_id = add_purchase.ingredient_id;
  avg_cost := (greatest(old_stock, 0) * coalesce(old_cost, 0) + total_cost) / (greatest(old_stock, 0) + qty);
  insert into purchases (ingredient_id, qty, total_cost) values (add_purchase.ingredient_id, qty, total_cost);
  update ingredients i set stock = i.stock + qty where i.id = add_purchase.ingredient_id;
  insert into ingredient_costs (ingredient_id, cost, estimated) values (add_purchase.ingredient_id, avg_cost, false)
    on conflict on constraint ingredient_costs_pkey do update set cost = excluded.cost, estimated = false;
  return jsonb_build_object('stock', old_stock + qty, 'cost', avg_cost);
end $$;

-- ===== v2: bills & payments (method, change, Senior/PWD, service charge, split), order notes,
-- per-kg (market price) items, voids, low-stock levels, daily closing
alter table recipes add column if not exists pricing text not null default 'fixed' check (pricing in ('fixed', 'per_kg'));
grant update (pricing) on recipes to authenticated;  -- covered by the "owner edit menu price" policy
alter table order_items add column if not exists note text check (length(note) <= 120);
-- crab dishes (recipes that use the ingredient 'crab'): crabs used by the whole line, typed in on the order.
-- Empty on other dishes and on older orders, which used the recipe's amount.
alter table order_items add column if not exists pieces int check (pieces >= 0);
-- each crab dish on an order is its own line, with its own pieces and price; other dishes stay on line 1
alter table order_items add column if not exists line int not null default 1;
alter table order_items drop constraint if exists order_items_pkey, add primary key (order_id, recipe_id, line);
alter table order_item_costs add column if not exists line int not null default 1;
alter table order_item_costs drop constraint if exists order_item_costs_pkey, add primary key (order_id, recipe_id, line);
-- how much of an ingredient an order line used
create or replace function amount_used(ingredient_id text, per_dish numeric, qty int, pieces int) returns numeric language sql immutable as $$
  select case when ingredient_id = 'crab' and pieces is not null then pieces else per_dish * qty end
$$;
alter table ingredients add column if not exists min_stock numeric not null default 0 check (min_stock >= 0);

create table if not exists bills (
  id             bigint generated always as identity primary key,
  table_no       int not null,
  guests         int not null check (guests >= 1),
  seniors        int not null default 0 check (seniors >= 0),
  gross          numeric not null,              -- menu prices
  vat_removed    numeric not null default 0,    -- VAT exemption on Senior/PWD items; 0 since the restaurant is VAT-exempt
  discount       numeric not null default 0,    -- 20% Senior/PWD discount
  service_charge numeric not null default 0,
  total          numeric not null,
  closed_at      timestamptz not null default now(),
  created_by     uuid default auth.uid(),
  check (seniors <= guests)
);
create table if not exists payments (
  id         bigint generated always as identity primary key,
  bill_id    bigint not null references bills(id) on delete cascade,
  method     text not null check (method in ('cash', 'gcash', 'card')),
  amount     numeric not null check (amount >= 0),
  received   numeric not null,
  change     numeric not null default 0,
  created_at timestamptz not null default now()
);
alter table orders add column if not exists bill_id bigint references bills(id);
create table if not exists voids (
  id         bigint generated always as identity primary key,
  table_no   int not null,
  recipe_id  text not null,
  qty        int not null,
  price      numeric,
  created_at timestamptz not null default now(),
  created_by uuid default auth.uid()
);
create table if not exists day_closings (
  id            bigint generated always as identity primary key,
  day           date not null unique,
  expected_cash numeric not null,
  counted_cash  numeric not null,
  difference    numeric not null,
  summary       jsonb not null,
  created_at    timestamptz not null default now(),
  created_by    uuid default auth.uid()
);
alter table bills enable row level security;
alter table payments enable row level security;
alter table voids enable row level security;
alter table day_closings enable row level security;
revoke all on bills, payments, voids, day_closings from anon, authenticated;
grant select on bills, payments, voids, day_closings to authenticated;
create policy "owner read bills" on bills for select to authenticated using (app_role() = 'owner');
create policy "owner read payments" on payments for select to authenticated using (app_role() = 'owner');
create policy "owner read voids" on voids for select to authenticated using (app_role() = 'owner');
create policy "owner read closings" on day_closings for select to authenticated using (app_role() = 'owner');

-- place_order: optional note per item; per-kg items need the weight and are priced by it;
-- crab dishes need the crab pieces and the total price of the line, which replace the recipe's crabs and the menu price
create or replace function place_order(table_no int, items jsonb) returns bigint
language plpgsql security definer set search_path = public as $$
declare new_id bigint;
begin
  if app_role() not in ('owner', 'staff') then
    raise exception 'Not signed in';
  end if;
  if table_no is null or table_no not between 1 and 8 then
    raise exception 'Pick a table';
  end if;
  if jsonb_typeof(items) <> 'array' or jsonb_array_length(items) = 0 then
    raise exception 'Order is empty';
  end if;
  if exists (select 1 from jsonb_array_elements(items) x
             where (x->>'qty') !~ '^[0-9]{1,4}$' or (x->>'qty')::int < 1
                or coalesce(x->>'weight', '') !~ '^([0-9]{1,3}(\.[0-9]{1,3})?)?$'
                or coalesce(x->>'pieces', '') !~ '^[0-9]{0,3}$'
                or coalesce(x->>'total', '') !~ '^([0-9]{1,6}(\.[0-9]{1,2})?)?$'
                or not exists (select 1 from recipes r where r.id = x->>'recipe_id')) then
    raise exception 'Invalid order item';
  end if;
  if exists (select 1 from jsonb_array_elements(items) x join recipe_ingredients ri on ri.recipe_id = x->>'recipe_id' and ri.ingredient_id = 'crab'
             where coalesce(nullif(x->>'pieces', '')::int, 0) <= 0 or coalesce(nullif(x->>'total', '')::numeric, 0) <= 0) then
    raise exception 'Enter the crab pieces and total price for crab dishes';
  end if;
  if exists (select 1 from jsonb_array_elements(items) x join recipes r on r.id = x->>'recipe_id'
             where r.pricing = 'per_kg' and coalesce(nullif(x->>'weight', '')::numeric, 0) <= 0
               and not exists (select 1 from recipe_ingredients ri where ri.recipe_id = r.id and ri.ingredient_id = 'crab')) then
    raise exception 'Enter the weight for market-price items';
  end if;
  insert into orders (table_no) values (place_order.table_no) returning id into new_id;
  insert into order_items (order_id, recipe_id, line, qty, price, pieces, note)
    select new_id, r.id, case when c.recipe_id is not null then e.n else 1 end, sum((x->>'qty')::int),
           case when c.recipe_id is not null then sum(nullif(x->>'total', '')::numeric) / sum((x->>'qty')::int)
                when r.pricing = 'per_kg' then r.price * sum(nullif(x->>'weight', '')::numeric) / sum((x->>'qty')::int) else r.price end,
           case when c.recipe_id is not null then sum(nullif(x->>'pieces', '')::int) end,
           left(string_agg(nullif(trim(x->>'note'), ''), '; '), 120)
    from jsonb_array_elements(items) with ordinality e(x, n) join recipes r on r.id = x->>'recipe_id'
    left join recipe_ingredients c on c.recipe_id = r.id and c.ingredient_id = 'crab'
    group by r.id, r.price, r.pricing, c.recipe_id, case when c.recipe_id is not null then e.n else 1 end;
  insert into order_item_costs (order_id, recipe_id, line, unit_cost)
    select new_id, oi.recipe_id, oi.line,
           (select coalesce(sum(amount_used(ri.ingredient_id, ri.qty, oi.qty, oi.pieces) * c.cost), 0) / oi.qty from recipe_ingredients ri
            left join ingredient_costs c on c.ingredient_id = ri.ingredient_id where ri.recipe_id = oi.recipe_id)
    from order_items oi where oi.order_id = new_id;
  update ingredients i set stock = i.stock - need.amt
  from (select ri.ingredient_id, sum(amount_used(ri.ingredient_id, ri.qty, oi.qty, oi.pieces)) amt
        from order_items oi join recipe_ingredients ri on ri.recipe_id = oi.recipe_id
        where oi.order_id = new_id group by ri.ingredient_id) need
  where i.id = need.ingredient_id;
  return new_id;
exception when check_violation then
  raise exception 'Not enough stock for this order';
end $$;

-- close_table: works out the bill (same formula as billTotals in calc.js) and records the payments.
-- Senior/PWD: each one gets one dish and one drink, priciest first (seniorItems in calc.js), 20% off.
-- The restaurant is VAT-exempt, so there is no VAT to take off (vat_removed stays 0).
drop function if exists close_table(int);
create or replace function close_table(table_no int, guests int, seniors int, service_rate numeric, payments jsonb) returns jsonb
language plpgsql security definer set search_path = public as $$
declare g numeric; ex numeric; disc numeric; svc numeric; tot numeric; paid numeric; bid bigint;
begin
  if app_role() not in ('owner', 'staff') then
    raise exception 'Not signed in';
  end if;
  if guests is null or guests < 1 or guests > 50 or seniors is null or seniors < 0 or seniors > guests then
    raise exception 'Check the number of guests and Senior/PWD';
  end if;
  if service_rate is null or service_rate < 0 or service_rate > 0.2 then
    raise exception 'Invalid service charge';
  end if;
  select sum(oi.qty * oi.price) into g from orders o join order_items oi on oi.order_id = o.id
    where o.table_no = close_table.table_no and o.paid_at is null;
  if g is null then
    raise exception 'No open bill for this table';
  end if;
  -- every unit on the bill, ranked by price within dishes and within drinks; the top `seniors` of each are discounted
  select coalesce(sum(u.price), 0) into ex from (
    select oi.price, row_number() over (partition by r.category = 'drinks' order by oi.price desc nulls last) n
    from orders o join order_items oi on oi.order_id = o.id join recipes r on r.id = oi.recipe_id
      cross join generate_series(1, oi.qty)
    where o.table_no = close_table.table_no and o.paid_at is null) u
  where u.n <= close_table.seniors;
  disc  := round(ex * 0.20, 2);
  svc   := round((g - disc) * service_rate, 2);
  tot   := round(g - disc + svc, 2);
  if jsonb_typeof(payments) <> 'array' or jsonb_array_length(payments) not between 1 and 20 then
    raise exception 'Add at least one payment';
  end if;
  if exists (select 1 from jsonb_array_elements(payments) p
             where coalesce(p->>'method', '') not in ('cash', 'gcash', 'card')
                or coalesce(p->>'amount', '') !~ '^[0-9]+(\.[0-9]{1,2})?$'
                or (p->>'method' = 'cash' and coalesce(p->>'received', '') !~ '^[0-9]+(\.[0-9]{1,2})?$')) then
    raise exception 'Invalid payment';
  end if;
  if exists (select 1 from jsonb_array_elements(payments) p
             where p->>'method' = 'cash' and (p->>'received')::numeric < (p->>'amount')::numeric) then
    raise exception 'Cash received is less than the amount';
  end if;
  select sum((p->>'amount')::numeric) into paid from jsonb_array_elements(payments) p;
  if abs(paid - tot) > 0.05 then
    raise exception 'Payments add up to % but the bill is %', paid, tot;
  end if;
  insert into bills (table_no, guests, seniors, gross, discount, service_charge, total)
    values (close_table.table_no, guests, seniors, g, disc, svc, tot) returning id into bid;
  insert into payments (bill_id, method, amount, received, change)
    select bid, p->>'method', (p->>'amount')::numeric,
           case when p->>'method' = 'cash' then (p->>'received')::numeric else (p->>'amount')::numeric end,
           case when p->>'method' = 'cash' then (p->>'received')::numeric - (p->>'amount')::numeric else 0 end
    from jsonb_array_elements(payments) p;
  update orders o set paid_at = now(), bill_id = bid where o.table_no = close_table.table_no and o.paid_at is null;
  return jsonb_build_object('bill_id', bid, 'gross', g, 'discount', disc, 'service_charge', svc, 'total', tot);
end $$;
revoke execute on function close_table(int, int, int, numeric, jsonb) from public, anon;
grant execute on function close_table(int, int, int, numeric, jsonb) to authenticated;

-- void_item: take items off a table's open bill (newest first) and put their ingredients back in stock.
-- price picks the bill line, since the same crab dish can be on the bill at different prices.
drop function if exists void_item(int, text, int);
drop function if exists void_item(int, text, int, text);
create or replace function void_item(table_no int, recipe_id text, qty int, reason text default null, price numeric default null) returns int
language plpgsql security definer set search_path = public as $$
declare left_to_void int := qty; take int; crabs int; r record;
begin
  if app_role() not in ('owner', 'staff') then
    raise exception 'Not signed in';
  end if;
  if qty is null or qty < 1 then
    raise exception 'Nothing to void';
  end if;
  if reason not in ('Wrong dish', 'Changed mind', 'Kitchen mistake') then
    raise exception 'Pick a reason';
  end if;
  -- half a centavo either way: a total split over several dishes has endless decimals
  for r in select oi.order_id, oi.line, oi.qty, oi.price, oi.pieces from orders o join order_items oi on oi.order_id = o.id
           where o.table_no = void_item.table_no and o.paid_at is null and oi.recipe_id = void_item.recipe_id
             and (void_item.price is null or oi.price is null or abs(oi.price - void_item.price) < 0.005)
           order by o.created_at desc, oi.line desc loop
    exit when left_to_void = 0;
    take := least(left_to_void, r.qty);
    -- shortcut: voiding part of a line gives back its even share of the crabs, rounded; ask for the count if that's ever off
    crabs := round(r.pieces::numeric * take / r.qty);
    if take = r.qty then
      delete from order_items oi where oi.order_id = r.order_id and oi.recipe_id = void_item.recipe_id and oi.line = r.line;
      delete from order_item_costs c where c.order_id = r.order_id and c.recipe_id = void_item.recipe_id and c.line = r.line;
    else
      update order_items oi set qty = oi.qty - take, pieces = oi.pieces - crabs where oi.order_id = r.order_id and oi.recipe_id = void_item.recipe_id and oi.line = r.line;
    end if;
    update ingredients i set stock = i.stock + amount_used(ri.ingredient_id, ri.qty, take, crabs)
      from recipe_ingredients ri where ri.recipe_id = void_item.recipe_id and i.id = ri.ingredient_id;
    insert into voids (table_no, recipe_id, qty, price, reason) values (void_item.table_no, void_item.recipe_id, take, r.price, void_item.reason);
    left_to_void := left_to_void - take;
  end loop;
  if left_to_void > 0 then
    raise exception 'That many are not on the bill'; -- undoes everything above
  end if;
  delete from orders o where o.table_no = void_item.table_no and o.paid_at is null
    and not exists (select 1 from order_items oi where oi.order_id = o.id);
  return qty;
end $$;
revoke execute on function void_item(int, text, int, text, numeric) from public, anon;
grant execute on function void_item(int, text, int, text, numeric) to authenticated;

-- edit_inventory now also sets the low-stock level (null = leave it)
drop function if exists edit_inventory(text, numeric, numeric);
create or replace function edit_inventory(ingredient_id text, new_stock numeric, new_cost numeric, new_min numeric default null) returns jsonb
language plpgsql security definer set search_path = public as $$
declare old_stock numeric; old_cost numeric;
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can edit inventory';
  end if;
  if new_stock is null or new_stock < 0 or new_cost is null or new_cost < 0 or new_min < 0 then
    raise exception 'Count, price and low-stock level must be 0 or more';
  end if;
  select i.stock into old_stock from ingredients i where i.id = edit_inventory.ingredient_id for update;
  if old_stock is null then
    raise exception 'Unknown ingredient';
  end if;
  select c.cost into old_cost from ingredient_costs c where c.ingredient_id = edit_inventory.ingredient_id;
  if new_stock <> old_stock or new_cost is distinct from old_cost then
    insert into stock_adjustments (ingredient_id, change, new_stock, old_cost, new_cost)
      values (edit_inventory.ingredient_id, edit_inventory.new_stock - old_stock, edit_inventory.new_stock, old_cost, edit_inventory.new_cost);
  end if;
  update ingredients i set stock = edit_inventory.new_stock, min_stock = coalesce(edit_inventory.new_min, i.min_stock)
    where i.id = edit_inventory.ingredient_id;
  insert into ingredient_costs (ingredient_id, cost, estimated) values (edit_inventory.ingredient_id, edit_inventory.new_cost, false)
    on conflict on constraint ingredient_costs_pkey do update set cost = excluded.cost, estimated = false;
  return jsonb_build_object('stock', new_stock, 'cost', new_cost, 'min_stock', (select min_stock from ingredients where id = edit_inventory.ingredient_id));
end $$;
revoke execute on function edit_inventory(text, numeric, numeric, numeric) from public, anon;
grant execute on function edit_inventory(text, numeric, numeric, numeric) to authenticated;

-- close_day: today's (Manila) takings vs. the cash counted in the drawer. Re-closing a day overwrites it.
create or replace function close_day(counted_cash numeric) returns jsonb
language plpgsql security definer set search_path = public as $$
declare d date := (now() at time zone 'Asia/Manila')::date; s jsonb; expected numeric; row day_closings;
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can close the day';
  end if;
  if counted_cash is null or counted_cash < 0 then
    raise exception 'Enter the cash counted';
  end if;
  select jsonb_build_object(
      'bills', (select count(*) from bills b where (b.closed_at at time zone 'Asia/Manila')::date = d),
      'gross', (select coalesce(sum(b.gross), 0) from bills b where (b.closed_at at time zone 'Asia/Manila')::date = d),
      'discount', (select coalesce(sum(b.discount + b.vat_removed), 0) from bills b where (b.closed_at at time zone 'Asia/Manila')::date = d),
      'service_charge', (select coalesce(sum(b.service_charge), 0) from bills b where (b.closed_at at time zone 'Asia/Manila')::date = d),
      'cash', (select coalesce(sum(p.amount), 0) from payments p where p.method = 'cash' and (p.created_at at time zone 'Asia/Manila')::date = d),
      'gcash', (select coalesce(sum(p.amount), 0) from payments p where p.method = 'gcash' and (p.created_at at time zone 'Asia/Manila')::date = d),
      'card', (select coalesce(sum(p.amount), 0) from payments p where p.method = 'card' and (p.created_at at time zone 'Asia/Manila')::date = d))
    into s;
  expected := (s->>'cash')::numeric;
  insert into day_closings (day, expected_cash, counted_cash, difference, summary)
    values (d, expected, counted_cash, counted_cash - expected, s)
    on conflict (day) do update set expected_cash = excluded.expected_cash, counted_cash = excluded.counted_cash,
      difference = excluded.difference, summary = excluded.summary, created_at = now(), created_by = auth.uid()
    returning * into row;
  return to_jsonb(row);
end $$;
revoke execute on function close_day(numeric) from public, anon;
grant execute on function close_day(numeric) to authenticated;

-- ===== v3: sold-out switch, live crab batches, expenses + monthly report (P&L, waste)
-- Sold out "for today": stores the (Manila) date, so it resets by itself the next day.
alter table recipes add column if not exists sold_out_on date;
create or replace function manila_today() returns date language sql stable as $$ select (now() at time zone 'Asia/Manila')::date $$;
create or replace function set_sold_out(recipe_id text, sold_out boolean) returns boolean
language plpgsql security definer set search_path = public as $$
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can mark items sold out';
  end if;
  update recipes r set sold_out_on = case when sold_out then manila_today() end where r.id = set_sold_out.recipe_id;
  if not found then
    raise exception 'Unknown menu item';
  end if;
  return sold_out;
end $$;
revoke execute on function set_sold_out(text, boolean) from public, anon;
grant execute on function set_sold_out(text, boolean) to authenticated;

-- Batch tracking: each purchase of a tracked ingredient is a batch. What's left of each batch is worked
-- out on the page (oldest used first); dead crabs are logged against their batch.
alter table ingredients add column if not exists batch_tracked boolean not null default false;
update ingredients set batch_tracked = true where id = 'crab';
alter table stock_adjustments add column if not exists purchase_id bigint references purchases(id) on delete set null;

create or replace function log_dead(ingredient_id text, purchase_id bigint, qty numeric) returns jsonb
language plpgsql security definer set search_path = public as $$
declare old_stock numeric; cost numeric;
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can log losses';
  end if;
  if qty is null or qty <= 0 then
    raise exception 'Enter how many';
  end if;
  select i.stock into old_stock from ingredients i where i.id = log_dead.ingredient_id for update;
  if old_stock is null then
    raise exception 'Unknown ingredient';
  end if;
  if qty > old_stock then
    raise exception 'That is more than is in stock';
  end if;
  if purchase_id is not null and not exists (select 1 from purchases p where p.id = log_dead.purchase_id and p.ingredient_id = log_dead.ingredient_id) then
    raise exception 'Unknown batch';
  end if;
  select c.cost into cost from ingredient_costs c where c.ingredient_id = log_dead.ingredient_id;
  insert into stock_adjustments (ingredient_id, change, new_stock, reason, old_cost, new_cost, purchase_id)
    values (log_dead.ingredient_id, -qty, old_stock - qty, 'dead', cost, cost, log_dead.purchase_id);
  update ingredients i set stock = old_stock - qty where i.id = log_dead.ingredient_id;
  return jsonb_build_object('stock', old_stock - qty);
end $$;
revoke execute on function log_dead(text, bigint, numeric) from public, anon;
grant execute on function log_dead(text, bigint, numeric) to authenticated;

-- place_order refuses items marked sold out today, and items deleted from the menu
create or replace function reject_sold_out() returns trigger language plpgsql as $$
begin
  if exists (select 1 from recipes r where r.id = new.recipe_id and r.archived_at is not null) then
    raise exception 'is no longer on the menu: %', new.recipe_id;
  end if;
  if exists (select 1 from recipes r where r.id = new.recipe_id and r.sold_out_on = manila_today()) then
    raise exception 'is sold out today: %', new.recipe_id;
  end if;
  return new;
end $$;
-- Deleting a menu item in Portions hides it rather than removing the row, so past orders keep their dish.
alter table recipes add column if not exists archived_at timestamptz;
grant update (archived_at) on recipes to authenticated;  -- owner only, via the "owner edit menu price" policy
drop trigger if exists order_items_sold_out on order_items;
create trigger order_items_sold_out before insert on order_items for each row execute function reject_sold_out();

-- Expenses (rent, wages, gas…) for the monthly profit & loss. Owner only.
create table if not exists expenses (
  id         bigint generated always as identity primary key,
  spent_on   date not null,
  category   text not null check (category in ('rent', 'wages', 'gas', 'electricity', 'water', 'supplies', 'repairs', 'other')),
  amount     numeric not null check (amount > 0),
  note       text check (length(note) <= 120),
  created_at timestamptz not null default now(),
  created_by uuid default auth.uid()
);
alter table expenses enable row level security;
revoke all on expenses from anon, authenticated;
grant select, insert, delete on expenses to authenticated;
create policy "owner read expenses" on expenses for select to authenticated using (app_role() = 'owner');
create policy "owner add expenses" on expenses for insert to authenticated with check (app_role() = 'owner');
create policy "owner remove expenses" on expenses for delete to authenticated using (app_role() = 'owner');

-- Forecast vs guesswork (capstone KPI): the model's forecast of how much of an ingredient a day will use, and the
-- owner/manager's own estimate, both saved before the day starts so they can be compared with what was actually used.
create table if not exists forecasts (
  day           date not null,
  ingredient_id text not null references ingredients(id) on delete cascade,
  model         numeric check (model >= 0),
  staff         numeric check (staff >= 0),
  updated_at    timestamptz not null default now(),
  primary key (day, ingredient_id)
);
alter table forecasts enable row level security;
revoke all on forecasts from anon, authenticated;
grant select on forecasts to authenticated;
create policy "owner read forecasts" on forecasts for select to authenticated using (app_role() = 'owner');
-- rows: [{ingredient_id, model?, staff?}]; a missing value keeps what was saved. Only future days, so nothing is
-- changed after the actual numbers are known.
create or replace function save_forecasts(day date, rows jsonb) returns void
language plpgsql security definer set search_path = public as $$
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can save forecasts';
  end if;
  if day <= manila_today() then
    raise exception 'Forecasts can only be saved for days that have not started';
  end if;
  insert into forecasts (day, ingredient_id, model, staff)
    select save_forecasts.day, x->>'ingredient_id', (x->>'model')::numeric, (x->>'staff')::numeric from jsonb_array_elements(rows) x
  on conflict on constraint forecasts_pkey do update
    set model = coalesce(excluded.model, forecasts.model), staff = coalesce(excluded.staff, forecasts.staff), updated_at = now();
end $$;
revoke execute on function save_forecasts(date, jsonb) from public, anon;
grant execute on function save_forecasts(date, jsonb) to authenticated;

-- Monthly report: sales from paid bills, ingredient cost of what was sold, stock losses (waste and
-- dead crabs; miscounts are left out) valued at the cost at the time, and expenses. Months are Manila calendar months.
create or replace function monthly_report(month date) returns jsonb
language plpgsql security definer set search_path = public as $$
declare m0 date := date_trunc('month', month)::date; m1 date := (date_trunc('month', month) + interval '1 month')::date; r jsonb;
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can see reports';
  end if;
  with b as (select * from bills where (closed_at at time zone 'Asia/Manila')::date >= m0 and (closed_at at time zone 'Asia/Manila')::date < m1),
  sold as (
    select oi.recipe_id, oi.qty, coalesce(c.unit_cost,
             (select coalesce(sum(ri.qty * ic.cost), 0) from recipe_ingredients ri left join ingredient_costs ic on ic.ingredient_id = ri.ingredient_id where ri.recipe_id = oi.recipe_id)) unit_cost
    from orders o join b on b.id = o.bill_id join order_items oi on oi.order_id = o.id
    left join order_item_costs c on c.order_id = oi.order_id and c.recipe_id = oi.recipe_id and c.line = oi.line),
  loss as (
    select a.ingredient_id, i.name, i.unit, a.reason, -a.change qty, -a.change * coalesce(a.old_cost, ic.cost, 0) value
    from stock_adjustments a join ingredients i on i.id = a.ingredient_id left join ingredient_costs ic on ic.ingredient_id = a.ingredient_id
    where a.change < 0 and a.reason in ('waste', 'dead') and (a.created_at at time zone 'Asia/Manila')::date >= m0 and (a.created_at at time zone 'Asia/Manila')::date < m1),
  ex as (select * from expenses where spent_on >= m0 and spent_on < m1)
  select jsonb_build_object(
    'month', m0,
    'bills', (select count(*) from b),
    'gross', (select coalesce(sum(gross), 0) from b),
    'discounts', (select coalesce(sum(vat_removed + discount), 0) from b),
    'service_charge', (select coalesce(sum(service_charge), 0) from b),
    'collected', (select coalesce(sum(total), 0) from b),
    'ingredient_cost', (select coalesce(sum(qty * unit_cost), 0) from sold),
    'losses', (select coalesce(jsonb_agg(jsonb_build_object('ingredient', name, 'unit', unit, 'dead', reason = 'dead', 'qty', q, 'value', v) order by v desc), '[]')
               from (select name, unit, reason = 'dead' as reason_dead, reason, sum(qty) q, sum(value) v from loss group by name, unit, reason) l),
    'loss_value', (select coalesce(sum(value), 0) from loss),
    -- crab KPIs: bought, lost (dead or thrown out, and days held when lost), and used by dishes ordered this month
    'batch', (select coalesce(jsonb_agg(jsonb_build_object('ingredient', i.name, 'unit', i.unit,
        'bought', (select coalesce(sum(p.qty), 0) from purchases p where p.ingredient_id = i.id
                   and (p.created_at at time zone 'Asia/Manila')::date >= m0 and (p.created_at at time zone 'Asia/Manila')::date < m1),
        'dead', (select coalesce(sum(qty), 0) from loss l where l.ingredient_id = i.id),
        'dead_value', (select coalesce(sum(value), 0) from loss l where l.ingredient_id = i.id),
        'dead_by_age', (select coalesce(jsonb_object_agg(age, q), '{}') from (
            select case when p.id is null then 'unknown'  -- least() skips nulls, so test for a missing batch first
                   else least((a.created_at at time zone 'Asia/Manila')::date - (p.created_at at time zone 'Asia/Manila')::date, 4)::text end age, sum(-a.change) q
            from stock_adjustments a left join purchases p on p.id = a.purchase_id
            where a.ingredient_id = i.id and a.reason in ('dead', 'waste') and a.change < 0
              and (a.created_at at time zone 'Asia/Manila')::date >= m0 and (a.created_at at time zone 'Asia/Manila')::date < m1
            group by 1) d),
        'sold', (select coalesce(sum(amount_used(ri.ingredient_id, ri.qty, oi.qty, oi.pieces)), 0) from orders o join order_items oi on oi.order_id = o.id
                 join recipe_ingredients ri on ri.recipe_id = oi.recipe_id and ri.ingredient_id = i.id
                 where (o.created_at at time zone 'Asia/Manila')::date >= m0 and (o.created_at at time zone 'Asia/Manila')::date < m1)
      ) order by i.name), '[]') from ingredients i where i.batch_tracked),
    -- saved forecasts for finished days this month, with what dishes ordered that day actually used
    'forecasts', (select coalesce(jsonb_agg(jsonb_build_object('day', f.day, 'ingredient_id', f.ingredient_id, 'ingredient', i.name, 'unit', i.unit,
        'model', f.model, 'staff', f.staff,
        'actual', (select coalesce(sum(amount_used(ri.ingredient_id, ri.qty, oi.qty, oi.pieces)), 0) from orders o join order_items oi on oi.order_id = o.id
                   join recipe_ingredients ri on ri.recipe_id = oi.recipe_id and ri.ingredient_id = f.ingredient_id
                   where (o.created_at at time zone 'Asia/Manila')::date = f.day)
      ) order by f.day), '[]') from forecasts f join ingredients i on i.id = f.ingredient_id
      where f.day >= m0 and f.day < m1 and f.day < manila_today()),
    'expenses', (select coalesce(jsonb_object_agg(category, total), '{}') from (select category, sum(amount) total from ex group by category) e),
    'expense_total', (select coalesce(sum(amount), 0) from ex))
  into r;
  return r;
end $$;
revoke execute on function monthly_report(date) from public, anon;
grant execute on function monthly_report(date) to authenticated;

-- ===== v4: a lowered count is labelled waste or miscount; only waste (and dead crabs) count as losses.
-- A raised count is always a miscount. Price-only edits have no reason.
drop function if exists edit_inventory(text, numeric, numeric, numeric);
create or replace function edit_inventory(ingredient_id text, new_stock numeric, new_cost numeric, new_min numeric default null, reason text default null) returns jsonb
language plpgsql security definer set search_path = public as $$
declare old_stock numeric; old_cost numeric; why text;
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can edit inventory';
  end if;
  if new_stock is null or new_stock < 0 or new_cost is null or new_cost < 0 or new_min < 0 then
    raise exception 'Count, price and low-stock level must be 0 or more';
  end if;
  select i.stock into old_stock from ingredients i where i.id = edit_inventory.ingredient_id for update;
  if old_stock is null then
    raise exception 'Unknown ingredient';
  end if;
  if new_stock < old_stock and (reason is null or reason not in ('waste', 'miscount')) then
    raise exception 'Say whether the drop is waste or a miscount';
  end if;
  why := case when new_stock < old_stock then reason when new_stock > old_stock then 'miscount' end;
  select c.cost into old_cost from ingredient_costs c where c.ingredient_id = edit_inventory.ingredient_id;
  if new_stock <> old_stock or new_cost is distinct from old_cost then
    insert into stock_adjustments (ingredient_id, change, new_stock, reason, old_cost, new_cost)
      values (edit_inventory.ingredient_id, edit_inventory.new_stock - old_stock, edit_inventory.new_stock, why, old_cost, edit_inventory.new_cost);
  end if;
  update ingredients i set stock = edit_inventory.new_stock, min_stock = coalesce(edit_inventory.new_min, i.min_stock)
    where i.id = edit_inventory.ingredient_id;
  insert into ingredient_costs (ingredient_id, cost, estimated) values (edit_inventory.ingredient_id, edit_inventory.new_cost, false)
    on conflict on constraint ingredient_costs_pkey do update set cost = excluded.cost, estimated = false;
  return jsonb_build_object('stock', new_stock, 'cost', new_cost, 'min_stock', (select min_stock from ingredients where id = edit_inventory.ingredient_id));
end $$;
revoke execute on function edit_inventory(text, numeric, numeric, numeric, text) from public, anon;
grant execute on function edit_inventory(text, numeric, numeric, numeric, text) to authenticated;

-- ===== v5: a lowered count from the pencil is always waste. Miscounts are fixed by editing the purchase
-- in Purchase history, which moves stock by the difference and re-blends the average price.
drop function if exists edit_inventory(text, numeric, numeric, numeric, text);
create or replace function edit_inventory(ingredient_id text, new_stock numeric, new_cost numeric, new_min numeric default null) returns jsonb
language plpgsql security definer set search_path = public as $$
declare old_stock numeric; old_cost numeric;
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can edit inventory';
  end if;
  if new_stock is null or new_stock < 0 or new_cost is null or new_cost < 0 or new_min < 0 then
    raise exception 'Count, price and low-stock level must be 0 or more';
  end if;
  select i.stock into old_stock from ingredients i where i.id = edit_inventory.ingredient_id for update;
  if old_stock is null then
    raise exception 'Unknown ingredient';
  end if;
  select c.cost into old_cost from ingredient_costs c where c.ingredient_id = edit_inventory.ingredient_id;
  if new_stock <> old_stock or new_cost is distinct from old_cost then
    insert into stock_adjustments (ingredient_id, change, new_stock, reason, old_cost, new_cost)
      values (edit_inventory.ingredient_id, edit_inventory.new_stock - old_stock, edit_inventory.new_stock,
              case when new_stock < old_stock then 'waste' when new_stock > old_stock then 'miscount' end, old_cost, edit_inventory.new_cost);
  end if;
  update ingredients i set stock = edit_inventory.new_stock, min_stock = coalesce(edit_inventory.new_min, i.min_stock)
    where i.id = edit_inventory.ingredient_id;
  insert into ingredient_costs (ingredient_id, cost, estimated) values (edit_inventory.ingredient_id, edit_inventory.new_cost, false)
    on conflict on constraint ingredient_costs_pkey do update set cost = excluded.cost, estimated = false;
  return jsonb_build_object('stock', new_stock, 'cost', new_cost, 'min_stock', (select min_stock from ingredients where id = edit_inventory.ingredient_id));
end $$;
revoke execute on function edit_inventory(text, numeric, numeric, numeric) from public, anon;
grant execute on function edit_inventory(text, numeric, numeric, numeric) to authenticated;

-- Fix a purchase's amount or total paid. Stock moves by the amount difference; the average price is
-- re-blended as if the purchase had been entered right (value on hand + paid difference) / new stock.
create or replace function edit_purchase(purchase_id bigint, qty numeric, total_cost numeric) returns jsonb
language plpgsql security definer set search_path = public as $$
declare p purchases; old_stock numeric; old_cost numeric; new_stock numeric; avg_cost numeric;
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can edit purchases';
  end if;
  if qty is null or qty <= 0 or total_cost is null or total_cost < 0 then
    raise exception 'Amount must be above 0 and cost 0 or more';
  end if;
  select * into p from purchases where id = edit_purchase.purchase_id for update;
  if p.id is null then
    raise exception 'Unknown purchase';
  end if;
  select i.stock into old_stock from ingredients i where i.id = p.ingredient_id for update;
  new_stock := old_stock + qty - p.qty;
  if new_stock < 0 then
    raise exception 'That would leave less than 0 in stock';
  end if;
  select coalesce(c.cost, 0) into old_cost from ingredient_costs c where c.ingredient_id = p.ingredient_id;
  avg_cost := case when new_stock > 0
    then greatest(0, (greatest(old_stock, 0) * coalesce(old_cost, 0) + total_cost - p.total_cost) / new_stock)
    else coalesce(old_cost, 0) end;
  update purchases set qty = edit_purchase.qty, total_cost = edit_purchase.total_cost where id = p.id;
  update ingredients i set stock = new_stock where i.id = p.ingredient_id;
  insert into ingredient_costs (ingredient_id, cost, estimated) values (p.ingredient_id, avg_cost, false)
    on conflict on constraint ingredient_costs_pkey do update set cost = excluded.cost, estimated = false;
  insert into stock_adjustments (ingredient_id, change, new_stock, reason, old_cost, new_cost, purchase_id)
    values (p.ingredient_id, qty - p.qty, new_stock, 'miscount', old_cost, avg_cost, p.id);
  return jsonb_build_object('stock', new_stock, 'cost', avg_cost);
end $$;
revoke execute on function edit_purchase(bigint, numeric, numeric) from public, anon;
grant execute on function edit_purchase(bigint, numeric, numeric) to authenticated;

-- ===== v6: delete a purchase entered by mistake. Stock drops by its amount and the average price is
-- re-blended without it, the same way edit_purchase does. Logged as a miscount (not waste).
create or replace function delete_purchase(purchase_id bigint) returns jsonb
language plpgsql security definer set search_path = public as $$
declare p purchases; old_stock numeric; old_cost numeric; new_stock numeric; avg_cost numeric;
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can delete purchases';
  end if;
  select * into p from purchases where id = delete_purchase.purchase_id for update;
  if p.id is null then
    raise exception 'Unknown purchase';
  end if;
  select i.stock into old_stock from ingredients i where i.id = p.ingredient_id for update;
  new_stock := old_stock - p.qty;
  if new_stock < 0 then
    raise exception 'That would leave less than 0 in stock';
  end if;
  select coalesce(c.cost, 0) into old_cost from ingredient_costs c where c.ingredient_id = p.ingredient_id;
  avg_cost := case when new_stock > 0
    then greatest(0, (greatest(old_stock, 0) * coalesce(old_cost, 0) - p.total_cost) / new_stock)
    else coalesce(old_cost, 0) end;
  insert into stock_adjustments (ingredient_id, change, new_stock, reason, old_cost, new_cost)
    values (p.ingredient_id, -p.qty, new_stock, 'miscount', old_cost, avg_cost);
  delete from purchases where id = p.id;
  update ingredients i set stock = new_stock where i.id = p.ingredient_id;
  insert into ingredient_costs (ingredient_id, cost, estimated) values (p.ingredient_id, avg_cost, false)
    on conflict on constraint ingredient_costs_pkey do update set cost = excluded.cost, estimated = false;
  return jsonb_build_object('stock', new_stock, 'cost', avg_cost);
end $$;
revoke execute on function delete_purchase(bigint) from public, anon;
grant execute on function delete_purchase(bigint) to authenticated;

-- ===== v5 (add-only): move a table, void reasons, drawer payouts, delivery time per ingredient, who placed an order

-- F8: move a table's open orders to another table; moving onto a busy table merges the two bills
create or replace function move_table(from_no int, to_no int) returns int
language plpgsql security definer set search_path = public as $$
declare n int;
begin
  if app_role() not in ('owner', 'staff') then
    raise exception 'Not signed in';
  end if;
  if from_no is null or to_no is null or from_no not between 1 and 8 or to_no not between 1 and 8 or from_no = to_no then
    raise exception 'Pick another table';
  end if;
  update orders o set table_no = to_no where o.table_no = from_no and o.paid_at is null;
  get diagnostics n = row_count;
  if n = 0 then
    raise exception 'Table % has no open bill', from_no;
  end if;
  return n;
end $$;
revoke execute on function move_table(int, int) from public, anon;
grant execute on function move_table(int, int) to authenticated;

-- F13: why an item was voided (void_item writes it)
alter table voids add column if not exists reason text check (length(reason) <= 40);

-- F47: an expense paid from the cash drawer comes off the cash expected when the day is closed.
-- New 2-argument close_day; the 1-argument one stays as it was.
alter table expenses add column if not exists from_drawer boolean not null default false;
create or replace function close_day(counted_cash numeric, less_payouts boolean) returns jsonb
language plpgsql security definer set search_path = public as $$
declare d date := (now() at time zone 'Asia/Manila')::date; s jsonb; expected numeric; row day_closings;
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can close the day';
  end if;
  if counted_cash is null or counted_cash < 0 then
    raise exception 'Enter the cash counted';
  end if;
  select jsonb_build_object(
      'bills', (select count(*) from bills b where (b.closed_at at time zone 'Asia/Manila')::date = d),
      'gross', (select coalesce(sum(b.gross), 0) from bills b where (b.closed_at at time zone 'Asia/Manila')::date = d),
      'discount', (select coalesce(sum(b.discount + b.vat_removed), 0) from bills b where (b.closed_at at time zone 'Asia/Manila')::date = d),
      'service_charge', (select coalesce(sum(b.service_charge), 0) from bills b where (b.closed_at at time zone 'Asia/Manila')::date = d),
      'cash', (select coalesce(sum(p.amount), 0) from payments p where p.method = 'cash' and (p.created_at at time zone 'Asia/Manila')::date = d),
      'gcash', (select coalesce(sum(p.amount), 0) from payments p where p.method = 'gcash' and (p.created_at at time zone 'Asia/Manila')::date = d),
      'card', (select coalesce(sum(p.amount), 0) from payments p where p.method = 'card' and (p.created_at at time zone 'Asia/Manila')::date = d),
      'payouts', (select coalesce(sum(e.amount), 0) from expenses e where e.from_drawer and e.spent_on = d))
    into s;
  expected := (s->>'cash')::numeric - case when less_payouts then (s->>'payouts')::numeric else 0 end;
  insert into day_closings (day, expected_cash, counted_cash, difference, summary)
    values (d, expected, counted_cash, counted_cash - expected, s)
    on conflict (day) do update set expected_cash = excluded.expected_cash, counted_cash = excluded.counted_cash,
      difference = excluded.difference, summary = excluded.summary, created_at = now(), created_by = auth.uid()
    returning * into row;
  return to_jsonb(row);
end $$;
revoke execute on function close_day(numeric, boolean) from public, anon;
grant execute on function close_day(numeric, boolean) to authenticated;

-- F63: each ingredient's own delivery time in days; empty means the page's default (2 days)
alter table ingredients add column if not exists lead_days int check (lead_days between 0 and 30);
create or replace function set_lead_days(ingredient_id text, days int) returns int
language plpgsql security definer set search_path = public as $$
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can edit inventory';
  end if;
  if days is not null and days not between 0 and 30 then
    raise exception 'Delivery time must be 0 to 30 days';
  end if;
  update ingredients i set lead_days = days where i.id = set_lead_days.ingredient_id;
  if not found then
    raise exception 'Unknown ingredient';
  end if;
  return days;
end $$;
revoke execute on function set_lead_days(text, int) from public, anon;
grant execute on function set_lead_days(text, int) to authenticated;

-- F74: who placed each order. place_order adds orders for the signed-in person, so the default records them;
-- orders from before this change stay blank.
alter table orders add column if not exists created_by uuid;
alter table orders alter column created_by set default auth.uid();

-- Owner renames an ingredient or changes its unit (the numbers stay as they are), or deletes it in Inventory.
-- Deleting hides it rather than removing the row, so past purchases, losses and reports keep it.
alter table ingredients add column if not exists archived_at timestamptz;
grant update (name, unit, archived_at) on ingredients to authenticated;
drop policy if exists "owner edit ingredient" on ingredients;
create policy "owner edit ingredient" on ingredients for update to authenticated
  using (app_role() = 'owner')
  with check (app_role() = 'owner' and length(trim(name)) between 1 and 80 and unit in ('pcs', 'g', 'mL'));
create or replace function check_ingredient() returns trigger language plpgsql set search_path = public as $$
declare dishes text;
begin
  if new.id = 'crab' and new.unit <> 'pcs' then  -- orders take crab off stock by the piece
    raise exception 'Crab is counted in pieces';
  end if;
  select string_agg(r.name, ', ' order by r.name) into dishes from recipe_ingredients ri join recipes r on r.id = ri.recipe_id
    where ri.ingredient_id = new.id and r.archived_at is null;
  if new.archived_at is not null and dishes is not null then
    raise exception 'is still used in: %', dishes;
  end if;
  return new;
end $$;
drop trigger if exists ingredients_check on ingredients;
create trigger ingredients_check before update of unit, archived_at on ingredients for each row execute function check_ingredient();

-- ===== v7: the /edit page (owner only): past orders, dated inventory changes, and a log that can be edited.
create or replace function past_time(at timestamptz) returns timestamptz language plpgsql stable as $$
begin
  if at is null then
    raise exception 'Pick the date and time';
  end if;
  if at > now() then
    raise exception 'That time has not happened yet';
  end if;
  return at;
end $$;
-- When a record happened: now, or the time /edit sends with the request (X-Log-At). The date columns below use it,
-- so add_purchase, edit_inventory and log_dead work for past days as they are.
create or replace function log_time() returns timestamptz language plpgsql stable set search_path = public as $$
declare t text := nullif(current_setting('request.headers', true), '')::json ->> 'x-log-at';
begin
  if t is null then
    return now();
  end if;
  if app_role() <> 'owner' then
    raise exception 'Only the owner can log past records';
  end if;
  return past_time(t::timestamptz);
end $$;
alter table orders alter column created_at set default log_time();
alter table purchases alter column created_at set default log_time();
alter table stock_adjustments alter column created_at set default log_time();

-- /edit checks the menu itself (log_save_bill): "sold out today" says nothing about a past day, and a bill being
-- edited may hold a dish that has since left the menu.
create or replace function reject_sold_out() returns trigger language plpgsql as $$
begin
  if current_setting('app.past_order', true) = 'on' then
    return new;
  end if;
  if exists (select 1 from recipes r where r.id = new.recipe_id and r.archived_at is not null) then
    raise exception 'is no longer on the menu: %', new.recipe_id;
  end if;
  if exists (select 1 from recipes r where r.id = new.recipe_id and r.sold_out_on = manila_today()) then
    raise exception 'is sold out today: %', new.recipe_id;
  end if;
  return new;
end $$;

-- close_table's work, for a given set of orders: works out the bill and records the payments.
-- old_bill: rewrite that bill instead of adding one. Not callable from the page.
create or replace function close_orders(order_ids bigint[], table_no int, guests int, seniors int, service_rate numeric, payments jsonb, at timestamptz, old_bill bigint default null) returns jsonb
language plpgsql security definer set search_path = public as $$
declare g numeric; ex numeric; disc numeric; svc numeric; tot numeric; paid numeric; bid bigint := old_bill;
begin
  if guests is null or guests < 1 or guests > 50 or seniors is null or seniors < 0 or seniors > guests then
    raise exception 'Check the number of guests and Senior/PWD';
  end if;
  if service_rate is null or service_rate < 0 or service_rate > 0.2 then
    raise exception 'Invalid service charge';
  end if;
  select sum(oi.qty * oi.price) into g from order_items oi where oi.order_id = any(order_ids);
  if g is null then
    raise exception 'No open bill for this table';
  end if;
  -- every unit on the bill, ranked by price within dishes and within drinks; the top `seniors` of each are discounted
  select coalesce(sum(u.price), 0) into ex from (
    select oi.price, row_number() over (partition by r.category = 'drinks' order by oi.price desc nulls last) n
    from order_items oi join recipes r on r.id = oi.recipe_id cross join generate_series(1, oi.qty)
    where oi.order_id = any(order_ids)) u
  where u.n <= close_orders.seniors;
  disc  := round(ex * 0.20, 2);
  svc   := round((g - disc) * service_rate, 2);
  tot   := round(g - disc + svc, 2);
  if jsonb_typeof(payments) <> 'array' or jsonb_array_length(payments) not between 1 and 20 then
    raise exception 'Add at least one payment';
  end if;
  if exists (select 1 from jsonb_array_elements(payments) p
             where coalesce(p->>'method', '') not in ('cash', 'gcash', 'card')
                or coalesce(p->>'amount', '') !~ '^[0-9]+(\.[0-9]{1,2})?$'
                or (p->>'method' = 'cash' and coalesce(p->>'received', '') !~ '^[0-9]+(\.[0-9]{1,2})?$')) then
    raise exception 'Invalid payment';
  end if;
  if exists (select 1 from jsonb_array_elements(payments) p
             where p->>'method' = 'cash' and (p->>'received')::numeric < (p->>'amount')::numeric) then
    raise exception 'Cash received is less than the amount';
  end if;
  select sum((p->>'amount')::numeric) into paid from jsonb_array_elements(payments) p;
  if abs(paid - tot) > 0.05 then
    raise exception 'Payments add up to % but the bill is %', paid, tot;
  end if;
  if old_bill is null then
    insert into bills (table_no, guests, seniors, gross, discount, service_charge, total, closed_at)
      values (close_orders.table_no, guests, seniors, g, disc, svc, tot, at) returning id into bid;
  else
    update bills b set table_no = close_orders.table_no, guests = close_orders.guests, seniors = close_orders.seniors,
      gross = g, vat_removed = 0, discount = disc, service_charge = svc, total = tot, closed_at = at where b.id = old_bill;
    delete from payments p where p.bill_id = old_bill;
  end if;
  insert into payments (bill_id, method, amount, received, change, created_at)
    select bid, p->>'method', (p->>'amount')::numeric,
           case when p->>'method' = 'cash' then (p->>'received')::numeric else (p->>'amount')::numeric end,
           case when p->>'method' = 'cash' then (p->>'received')::numeric - (p->>'amount')::numeric else 0 end, at
    from jsonb_array_elements(close_orders.payments) p;
  update orders o set paid_at = at, bill_id = bid where o.id = any(order_ids);
  return jsonb_build_object('bill_id', bid, 'gross', g, 'discount', disc, 'service_charge', svc, 'total', tot);
end $$;
revoke execute on function close_orders(bigint[], int, int, int, numeric, jsonb, timestamptz, bigint) from public, anon, authenticated;
create or replace function close_table(table_no int, guests int, seniors int, service_rate numeric, payments jsonb) returns jsonb
language plpgsql security definer set search_path = public as $$
begin
  if app_role() not in ('owner', 'staff') then
    raise exception 'Not signed in';
  end if;
  return close_orders(array(select o.id from orders o where o.table_no = close_table.table_no and o.paid_at is null),
                      table_no, guests, seniors, service_rate, payments, now());
end $$;

-- puts everything a bill used back in stock. Not callable from the page.
create or replace function restock_bill(bill_id bigint) returns void
language sql security definer set search_path = public as $$
  update ingredients i set stock = i.stock + used.amt
  from (select ri.ingredient_id, sum(amount_used(ri.ingredient_id, ri.qty, oi.qty, oi.pieces)) amt
        from orders o join order_items oi on oi.order_id = o.id join recipe_ingredients ri on ri.recipe_id = oi.recipe_id
        where o.bill_id = restock_bill.bill_id group by ri.ingredient_id) used
  where i.id = used.ingredient_id
$$;
revoke execute on function restock_bill(bigint) from public, anon, authenticated;

-- A past order and its payment in one go. With bill_id it replaces that bill: the old ingredients go back first, the
-- bill keeps its number, and dishes that were already on it keep the price and cost they were sold at.
create or replace function log_save_bill(at timestamptz, table_no int, items jsonb, guests int, seniors int, payments jsonb, bill_id bigint default null) returns jsonb
language plpgsql security definer set search_path = public as $$
declare b bills; oid bigint; paid timestamptz := past_time(at); ordered timestamptz := at; who uuid := auth.uid(); old jsonb := '[]';
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can log past orders';
  end if;
  if bill_id is not null then
    select * into b from bills where id = log_save_bill.bill_id for update;
    if b.id is null then
      raise exception 'Unknown bill';
    end if;
    select jsonb_agg(jsonb_build_object('recipe_id', oi.recipe_id, 'price', oi.price, 'cost', c.unit_cost,
        'each', coalesce(oi.pieces::numeric / oi.qty, (select ri.qty from recipe_ingredients ri where ri.recipe_id = oi.recipe_id and ri.ingredient_id = 'crab'))) -- crabs per dish
        order by oi.order_id, oi.line)
      into old from orders o join order_items oi on oi.order_id = o.id
      left join order_item_costs c on c.order_id = oi.order_id and c.recipe_id = oi.recipe_id and c.line = oi.line
      where o.bill_id = b.id;
    old := coalesce(old, '[]');
    select coalesce(min(o.created_at), at), (array_agg(o.created_by order by o.id))[1] into ordered, who from orders o where o.bill_id = b.id;
    -- the page only knows the minute: if that wasn't changed, keep the exact order and payment times
    if date_trunc('minute', at) = date_trunc('minute', b.closed_at) then
      paid := b.closed_at;
    else
      ordered := at;
    end if;
    perform restock_bill(b.id);
    delete from orders o where o.bill_id = b.id;
  end if;
  if exists (select 1 from jsonb_array_elements(items) x join recipes r on r.id = x->>'recipe_id' where r.archived_at is not null
             and not exists (select 1 from jsonb_array_elements(old) k where k->>'recipe_id' = r.id)) then
    raise exception 'A dish is no longer on the menu';
  end if;
  perform set_config('app.past_order', 'on', true);
  oid := place_order(table_no, items);
  perform set_config('app.past_order', '', true);
  update orders o set created_at = ordered, created_by = who where o.id = oid;
  update order_items oi set price = (select (x->>'price')::numeric from jsonb_array_elements(old) with ordinality e(x, n)
                                     where x->>'recipe_id' = oi.recipe_id and x->>'price' is not null order by n limit 1)
    where oi.order_id = oid and oi.pieces is null  -- crab dishes have their price typed in
      and exists (select 1 from recipes r where r.id = oi.recipe_id and r.pricing = 'fixed')
      and exists (select 1 from jsonb_array_elements(old) k where k->>'recipe_id' = oi.recipe_id and k->>'price' is not null);
  update order_item_costs c set unit_cost = coalesce((select (x->>'cost')::numeric from jsonb_array_elements(old) with ordinality e(x, n)
      where x->>'recipe_id' = c.recipe_id and (x->>'each')::numeric is not distinct from oi.pieces::numeric / oi.qty and x->>'cost' is not null order by n limit 1), c.unit_cost)
    from order_items oi where c.order_id = oid and oi.order_id = oid and oi.recipe_id = c.recipe_id and oi.line = c.line;
  return close_orders(array[oid], table_no, guests, seniors, 0, payments, paid, b.id);
end $$;
revoke execute on function log_save_bill(timestamptz, int, jsonb, int, int, jsonb, bigint) from public, anon;
grant execute on function log_save_bill(timestamptz, int, jsonb, int, int, jsonb, bigint) to authenticated;

create or replace function log_delete_bill(bill_id bigint) returns void
language plpgsql security definer set search_path = public as $$
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can delete bills';
  end if;
  perform 1 from bills b where b.id = log_delete_bill.bill_id for update;
  if not found then
    raise exception 'Unknown bill';
  end if;
  perform restock_bill(log_delete_bill.bill_id);
  delete from orders o where o.bill_id = log_delete_bill.bill_id;
  delete from bills b where b.id = log_delete_bill.bill_id; -- its payments go with it
end $$;
revoke execute on function log_delete_bill(bigint) from public, anon;
grant execute on function log_delete_bill(bigint) to authenticated;

-- Purchases: edit_purchase and delete_purchase do the stock and price work; the correction row they add is taken out
-- again, since in the log the record itself changes.
create or replace function log_edit_purchase(purchase_id bigint, qty numeric, total_cost numeric, at timestamptz) returns void
language plpgsql security definer set search_path = public as $$
declare p purchases;
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can edit purchases';
  end if;
  perform past_time(at);
  select * into p from purchases where id = log_edit_purchase.purchase_id for update;
  if p.id is null then
    raise exception 'Unknown purchase';
  end if;
  if qty is distinct from p.qty or total_cost is distinct from p.total_cost then
    perform edit_purchase(p.id, qty, total_cost);
    delete from stock_adjustments a where a.id = (select max(m.id) from stock_adjustments m where m.purchase_id = p.id and m.reason = 'miscount');
  end if;
  update purchases set created_at = at where id = p.id;
end $$;
revoke execute on function log_edit_purchase(bigint, numeric, numeric, timestamptz) from public, anon;
grant execute on function log_edit_purchase(bigint, numeric, numeric, timestamptz) to authenticated;

create or replace function log_delete_purchase(purchase_id bigint) returns void
language plpgsql security definer set search_path = public as $$
declare p purchases;
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can delete purchases';
  end if;
  select * into p from purchases where id = log_delete_purchase.purchase_id for update;
  if p.id is null then
    raise exception 'Unknown purchase';
  end if;
  delete from stock_adjustments a where a.purchase_id = p.id and a.reason = 'miscount'; -- earlier corrections of this purchase
  perform delete_purchase(p.id);
  delete from stock_adjustments a where a.id = (select max(m.id) from stock_adjustments m where m.ingredient_id = p.ingredient_id);
end $$;
revoke execute on function log_delete_purchase(bigint) from public, anon;
grant execute on function log_delete_purchase(bigint) to authenticated;

-- Stock changes (counts, prices, waste, dead crab). The price in use only follows if this change is the one that set it.
create or replace function log_edit_change(change_id bigint, change numeric, new_cost numeric, at timestamptz) returns void
language plpgsql security definer set search_path = public as $$
declare a stock_adjustments; left_over numeric;
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can edit the log';
  end if;
  perform past_time(at);
  select * into a from stock_adjustments where id = log_edit_change.change_id for update;
  if a.id is null then
    raise exception 'Unknown stock change';
  end if;
  if a.purchase_id is not null and a.reason = 'miscount' then
    raise exception 'Edit the purchase instead';
  end if;
  if change is null or sign(change) <> sign(a.change) or new_cost < 0 then
    raise exception 'Enter an amount above 0';
  end if;
  select i.stock + log_edit_change.change - a.change into left_over from ingredients i where i.id = a.ingredient_id for update;
  if left_over < 0 then
    raise exception 'That would leave less than 0 in stock';
  end if;
  update ingredients i set stock = left_over where i.id = a.ingredient_id;
  update ingredient_costs c set cost = log_edit_change.new_cost
    where c.ingredient_id = a.ingredient_id and c.cost = a.new_cost and a.new_cost is distinct from a.old_cost and log_edit_change.new_cost is not null;
  update stock_adjustments s set change = log_edit_change.change, new_stock = greatest(0, a.new_stock + log_edit_change.change - a.change),
    new_cost = coalesce(log_edit_change.new_cost, a.new_cost), created_at = at where s.id = a.id;
end $$;
revoke execute on function log_edit_change(bigint, numeric, numeric, timestamptz) from public, anon;
grant execute on function log_edit_change(bigint, numeric, numeric, timestamptz) to authenticated;

create or replace function log_delete_change(change_id bigint) returns void
language plpgsql security definer set search_path = public as $$
declare a stock_adjustments; left_over numeric;
begin
  if app_role() <> 'owner' then
    raise exception 'Only the owner can edit the log';
  end if;
  select * into a from stock_adjustments where id = log_delete_change.change_id for update;
  if a.id is null then
    raise exception 'Unknown stock change';
  end if;
  if a.purchase_id is not null and a.reason = 'miscount' then
    raise exception 'Edit the purchase instead';
  end if;
  select i.stock - a.change into left_over from ingredients i where i.id = a.ingredient_id for update;
  if left_over < 0 then
    raise exception 'That would leave less than 0 in stock';
  end if;
  update ingredients i set stock = left_over where i.id = a.ingredient_id;
  update ingredient_costs c set cost = a.old_cost
    where c.ingredient_id = a.ingredient_id and c.cost = a.new_cost and a.old_cost is not null and a.new_cost is distinct from a.old_cost;
  delete from stock_adjustments s where s.id = a.id;
end $$;
revoke execute on function log_delete_change(bigint) from public, anon;
grant execute on function log_delete_change(bigint) to authenticated;
