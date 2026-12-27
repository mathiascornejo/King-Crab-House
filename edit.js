// The /edit page (owner only): past orders, dated inventory changes, and a log that can be edited.
// It is index.html with EDIT on. This file loads before the page's main script and only defines things; the main
// script calls setupEdit() first and uses the rest where a shared screen behaves differently. On the normal site
// nothing here runs, and `when` and `billEdit` stay null.
const EDIT_TABS = ['#order', '#inventory', '#log'];
let when = null;     // the date and time bar
let billEdit = null; // the bill open for editing: { id, prices, back, guests, seniors, payments, total, stash }

function setupEdit() {
  document.body.classList.add('edit-mode');
  document.title += ' · Edit';
  document.querySelector('.title-row h1').insertAdjacentHTML('beforeend', ` <span class="demo-tag${DEMO ? '' : ' real'}">${DEMO ? 'Editing test data' : 'Editing real records'}</span>`);
  document.querySelector('.title-row .meta').insertAdjacentHTML('afterbegin', `<a class="signout" href="${location.pathname}${DEMO ? '?test' : ''}">Back to the site</a>`);
  document.querySelector('.segmented').insertAdjacentHTML('beforeend', '<a href="#log"><svg class="ic" aria-hidden="true"><use href="#i-history"/></svg>Log</a>');
  const main = document.querySelector('main');
  main.insertAdjacentHTML('afterbegin', '<div id="when-bar" role="group" aria-label="Date and time for these records"></div>');
  document.getElementById('order').insertAdjacentHTML('afterbegin', '<div id="bill-edit" hidden></div>');
  main.insertAdjacentHTML('beforeend', `<section id="log" hidden>
    <div class="report-head"><span role="group" aria-label="Sort by" class="log-sort">
      <button type="button" class="chip" data-by="date" aria-pressed="true">By date</button><button type="button" class="chip" data-by="item" aria-pressed="false">By category/item</button></span>
      <span class="log-pick"><label for="log-month" style="font-weight:600">Pick a month</label><input class="field" id="log-month" type="month"></span></div>
    <div id="log-list"></div></section>`);
  document.getElementById('purchase-form').querySelector('.list').insertAdjacentHTML('beforeend', '<li class="when-row"><span>Date and time</span><div id="purchase-when"></div></li>');
  for (const b of document.getElementById('pay-form').querySelectorAll('.sheet-head [type="submit"]')) b.textContent = 'Save';
  document.body.insertAdjacentHTML('beforeend', `
    <dialog class="sheet" id="month-dlg" aria-labelledby="month-title">
      <div class="sheet-head"><button type="button" class="cancel">Cancel</button><h3 id="month-title" aria-live="polite"></h3>
        <span class="month-nav"><button type="button" data-step="-1" aria-label="Previous month">‹</button><button type="button" data-step="1" aria-label="Next month">›</button></span></div>
      <div class="sheet-body"><div class="month-quick"><button type="button" class="chip" data-ago="0">Today</button><button type="button" class="chip" data-ago="1">Yesterday</button></div>
        <div class="month-grid" id="month-grid"></div></div>
    </dialog>
    <dialog class="sheet" id="change-dlg" aria-labelledby="change-title">
      <form id="change-form" novalidate>
        <div class="sheet-head"><button type="button" class="cancel">Cancel</button><h3 id="change-title"></h3><button type="submit">Save</button></div>
        <div class="sheet-body"><ul class="list">
          <li id="change-qty-row"><label for="change-qty">Amount</label><span class="editor"><input id="change-qty" name="qty" type="number" min="0" step="any" inputmode="decimal"><span class="unit" id="change-unit"></span></span></li>
          <li id="change-cost-row"><label for="change-cost">Average price</label><span class="editor"><span class="peso">₱</span><input id="change-cost" name="cost" type="number" min="0" step="any" inputmode="decimal"><span class="unit" id="change-per"></span></span></li>
          <li class="when-row"><span>Date and time</span><div id="change-when"></div></li></ul>
          <button type="button" class="link-btn danger" id="change-delete">Delete this record</button></div>
      </form>
    </dialog>`);
  setupMonth();
  when = whenPicker(document.getElementById('when-bar'));
  setupLog();
}

// --- date and time ---
const manilaToday = () => whenParts(Date.now()).day;
const whenText = at => new Date(at).toLocaleString('en-US', { timeZone: 'Asia/Manila', weekday: 'short', month: 'short', day: 'numeric', year: 'numeric', hour: 'numeric', minute: '2-digit' });
const dayText = day => new Date(`${day}T00:00Z`).toLocaleDateString('en-US', { timeZone: 'UTC', weekday: 'short', month: 'short', day: 'numeric', year: 'numeric' });

// A date button, four boxes for the time and an AM/PM switch, drawn into el.
function whenPicker(el) {
  let day = null, pm = null;
  const label = ['Hour, first digit', 'Hour, second digit', 'Minutes, first digit', 'Minutes, second digit'];
  const box = i => `<input class="when-digit" type="text" inputmode="numeric" autocomplete="off" aria-label="${label[i]}" placeholder="0">`;
  el.classList.add('when');
  el.innerHTML = `<button type="button" class="when-date" aria-haspopup="dialog"><svg class="ic" aria-hidden="true"><use href="#i-calendar"/></svg><span></span></button>
    <span class="when-time" role="group" aria-label="Time">${box(0)}${box(1)}<b aria-hidden="true">:</b>${box(2)}${box(3)}
      <span class="when-half" role="group" aria-label="AM or PM"><button type="button" class="chip" data-pm="">AM</button><button type="button" class="chip" data-pm="1">PM</button></span></span>
    <p class="when-note loss" role="status"></p>`;
  const boxes = [...el.querySelectorAll('.when-digit')], halves = [...el.querySelectorAll('[data-pm]')], dateBtn = el.querySelector('.when-date');
  const digits = () => boxes.map(b => b.value).join('');
  const value = () => { const at = logTime(day, digits(), pm); return at && new Date(at) <= new Date() ? at : null; };
  const problem = () => value() ? '' : !day ? 'Pick the date first' : digits().length < 4 ? 'Type the time first' : pm === null ? 'Pick AM or PM first'
    : logTime(day, digits(), pm) ? "That time hasn't happened yet" : 'Hours go from 01 to 12, minutes from 00 to 59';
  function draw() {
    dateBtn.querySelector('span').textContent = day ? dayText(day) : 'Pick a date';
    for (const h of halves) h.setAttribute('aria-pressed', pm !== null && pm === !!h.dataset.pm);
    el.querySelector('.when-note').textContent = day && digits().length === 4 && pm !== null ? problem() : '';
  }
  // types digits from box i on; a first digit no hour or minute starts with gets its 0 (7 → 07)
  function type(i, text) {
    for (const d of text.replace(/\D/g, '')) {
      if (i > 3) break;
      if ((i === 0 && d > 1) || (i === 2 && d > 5)) boxes[i++].value = '0';
      boxes[i++].value = d;
    }
    draw();
    (boxes[i] || (pm === null ? halves[0] : boxes[3])).focus();
  }
  boxes.forEach((b, i) => {
    b.addEventListener('focus', () => b.select());
    b.addEventListener('input', () => { const t = b.value; b.value = ''; t ? type(i, t.length === 2 ? t[1] : t) : draw(); }); // 2: typed beside a digit instead of over it
    b.addEventListener('paste', e => { e.preventDefault(); type(i, e.clipboardData.getData('text')); });
    b.addEventListener('keydown', e => {
      if (e.key === 'Backspace' && !b.value && i) { e.preventDefault(); boxes[i - 1].value = ''; boxes[i - 1].focus(); draw(); }
      if (e.key === 'ArrowLeft' && i) { e.preventDefault(); boxes[i - 1].focus(); }
      if (e.key === 'ArrowRight' && i < 3) { e.preventDefault(); boxes[i + 1].focus(); }
    });
  });
  for (const h of halves) h.addEventListener('click', () => { pm = !!h.dataset.pm; draw(); });
  dateBtn.addEventListener('click', () => openMonth(day, d => { day = d; draw(); if (digits().length < 4) boxes[digits().length].focus(); }));
  draw();
  return {
    value, problem,
    set(at) { ({ day, pm } = whenParts(at)); whenParts(at).digits.split('').forEach((d, i) => { boxes[i].value = d; }); draw(); },
    clearTime() { for (const b of boxes) b.value = ''; draw(); },
    focus() { (!day ? dateBtn : digits().length < 4 ? boxes[digits().length] : pm === null ? halves[0] : boxes[0]).focus(); },
    state: () => ({ day, digits: digits(), pm }),
    restore(s) { ({ day, pm } = s); boxes.forEach((b, i) => { b.value = s.digits[i] || ''; }); draw(); },
  };
}
// true once a picker holds a usable time; otherwise says what's missing and goes there
function whenReady(picker = when) {
  if (picker.value()) return true;
  showToast(picker.problem(), true);
  if (picker === when) document.getElementById('when-bar').scrollIntoView({ block: 'center' });
  picker.focus();
  return false;
}

let monthShown = '', monthPicked = null, monthDone = null;
function openMonth(day, done) {
  monthPicked = day; monthDone = done;
  drawMonth((day || manilaToday()).slice(0, 7));
  const dlg = document.getElementById('month-dlg');
  dlg.showModal();
  (dlg.querySelector('[aria-pressed="true"]') || dlg.querySelector('[aria-current]')).focus();
}
function drawMonth(month) {
  monthShown = month;
  const today = manilaToday(), name = d => new Date(`${d}T00:00Z`).toLocaleDateString('en-US', { timeZone: 'UTC', weekday: 'long', month: 'long', day: 'numeric' });
  document.getElementById('month-title').textContent = new Date(`${month}-01T00:00Z`).toLocaleDateString('en-US', { timeZone: 'UTC', month: 'long', year: 'numeric' });
  document.querySelector('#month-dlg [data-step="1"]').disabled = month >= today.slice(0, 7);
  document.getElementById('month-grid').innerHTML = ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'].map(d => `<span aria-hidden="true">${d}</span>`).join('')
    + monthGrid(month).map(d => d ? `<button type="button" data-day="${d}" aria-label="${name(d)}" aria-pressed="${d === monthPicked}"${d === today ? ' aria-current="date"' : ''}${d > today ? ' disabled' : ''}>${Number(d.slice(8))}</button>` : '<span></span>').join('');
}
function setupMonth() {
  const dlg = document.getElementById('month-dlg'), pick = d => { dlg.close(); monthDone(d); };
  dlg.addEventListener('click', e => {
    const b = e.target.closest('button');
    if (e.target === dlg || b?.matches('.cancel')) return dlg.close();
    if (b?.dataset.step) drawMonth(addMonths(monthShown, Number(b.dataset.step)));
    if (b?.dataset.ago) pick(addDays(manilaToday(), -b.dataset.ago));
    if (b?.dataset.day) pick(b.dataset.day);
  });
  dlg.addEventListener('keydown', e => {
    const from = e.target.dataset.day, n = { ArrowLeft: -1, ArrowRight: 1, ArrowUp: -7, ArrowDown: 7 }[e.key];
    const month = { PageUp: -1, PageDown: 1 }[e.key];
    if (!from || !(n || month)) return;
    e.preventDefault();
    let to = n ? addDays(from, n) : `${addMonths(from.slice(0, 7), month)}-01`;
    if (to > manilaToday()) to = manilaToday();
    if (to.slice(0, 7) !== monthShown) drawMonth(to.slice(0, 7));
    dlg.querySelector(`[data-day="${to}"]`).focus();
  });
}

// the chosen time goes along with the requests that file an inventory record (log_time() in the database reads it)
function logHeaders(path) {
  if (!/^rpc\/(add_purchase|edit_inventory|log_dead)$/.test(path)) return {};
  if (!when.value()) throw new Error(when.problem());
  return { 'X-Log-At': when.value() };
}
const post = (fn, body) => api(`rpc/${fn}`, { method: 'POST', body: JSON.stringify(body) });
const logError = (err, fallback) => /Not enough stock/.test(err.message) ? 'Not enough stock for this order. Add the stock in Inventory first.'
  : /less than 0/.test(err.message) ? 'That would leave less than 0 in stock' : /not happened/.test(err.message) ? "That time hasn't happened yet"
  : /add up/.test(err.message) ? 'The bill changed. Check the total and try again.' : /no longer on the menu/.test(err.message) ? 'A dish on this order is no longer on the menu' : fallback;
// deleting takes a second tap
function sure(btn) {
  if (btn.dataset.sure) return true;
  const text = btn.textContent;
  btn.dataset.sure = '1'; btn.textContent = "Tap again to delete. This can't be undone.";
  setTimeout(() => { delete btn.dataset.sure; btn.textContent = text; }, 4000);
  return false;
}

// --- past orders ---
const ORDER_PARTS = () => ({ cart, notes, weights, pieces, totals });
const emptyOrder = () => { for (const o of Object.values(ORDER_PARTS())) for (const k in o) delete o[k]; };
// from the read-back to the usual bill screen; nothing is saved until the bill is
function payPast(items) {
  const lines = data.recipes.filter(r => cart[r.id]).flatMap(r => {
    const line = { recipe_id: r.id, name: r.name, drink: r.category === 'drinks' };
    return usesCrab(r.id) ? crabRows(r.id).map(c => ({ ...line, qty: 1, price: Number(c.total), pieces: Number(c.pieces) })) : [{ ...line, qty: cart[r.id], price: lineTotal(r) / cart[r.id] }];
  });
  openPay(table, { table_no: table, lines, total: lines.reduce((s, l) => s + l.qty * l.price, 0), past: { items, at: when.value() } });
  if (billEdit) fillPayment();
}
function fillPayment() {
  const { guests, seniors, payments, total } = billEdit;
  payForm.guests.value = guests;
  if (guests > 7) document.getElementById('pay-guests-more').value = guests;
  if (seniors) { setSeniors(true); payForm.seniors.value = seniors; }
  if (payments.length > 1) {
    document.getElementById('split-open').hidden = true; document.getElementById('split-row').hidden = false;
    payForm.split.value = payments.length;
  }
  updatePay(true);
  const same = Math.abs(total - payTotals.total) < 0.01; // a new total is split again; how each part was paid stays
  document.querySelectorAll('#pay-parts .part').forEach((li, k) => {
    const p = payments[k]; if (!p) return;
    li.querySelector(`[data-method="${p.method}"]`).click();
    if (same) { li.querySelector('[name="amount"]').value = Number(p.amount).toFixed(2); li.querySelector('[name="received"]').value = p.method === 'cash' ? Number(p.received).toFixed(2) : ''; }
  });
  updatePayParts();
}
const savePast = (bill, guests, seniors, payments) => post('log_save_bill',
  { at: bill.past.at, table_no: bill.table_no, items: bill.past.items, guests, seniors, payments, ...(billEdit && { bill_id: billEdit.id }) });
function pastSaved() {
  if (billEdit) { endBillEdit(); return go('#log'); }
  emptyOrder(); table = null; drawFloor(); when.clearTime(); // the date stays, ready for the next order
}
// opens a saved bill in the Order tab with everything filled in; the order being typed is set aside until it's done
function startBillEdit(b) {
  const stash = billEdit?.stash || { table, when: when.state(), parts: JSON.parse(JSON.stringify(ORDER_PARTS())) };
  emptyOrder();
  const prices = {}, back = {};
  for (const o of b.orders.sort((x, y) => x.id - y.id)) for (const it of o.order_items.sort((x, y) => x.line - y.line)) {
    const id = it.recipe_id, recipe = data.items.filter(x => x.recipe_id === id);
    prices[id] ??= Number(it.price ?? data.recipes.find(r => r.id === id).price);
    for (const x of recipe) back[x.ingredient_id] = (back[x.ingredient_id] || 0) + (x.ingredient_id === 'crab' && it.pieces !== null ? it.pieces : Number(x.qty) * it.qty);
    if (usesCrab(id)) {
      // a line of several crab dishes opens as one row each; older orders have no count, so they get the recipe's
      const n = it.pieces ?? Math.round(Number(recipe.find(x => x.ingredient_id === 'crab').qty) * it.qty), money = splitEven(it.qty * Number(it.price ?? prices[id]), it.qty);
      for (let k = 0; k < it.qty; k++) { (pieces[id] ||= []).push(String(Math.floor(n / it.qty) + (k < n % it.qty ? 1 : 0))); (totals[id] ||= []).push(money[k].toFixed(2)); }
    }
    cart[id] = (cart[id] || 0) + it.qty;
    if (it.note && !notes[id]?.includes(it.note)) notes[id] = (notes[id] ? `${notes[id]}, ${it.note}` : it.note).slice(0, 120);
  }
  billEdit = { id: b.id, prices, back, guests: b.guests, seniors: b.seniors, payments: b.payments.sort((x, y) => x.id - y.id), total: Number(b.total), stash };
  table = b.table_no; when.set(b.closed_at);
  const el = document.getElementById('bill-edit'), old = Number(b.service_charge) || Number(b.vat_removed);
  el.innerHTML = `<p><strong>Editing bill no. ${b.id}</strong>${old ? '<br>This bill has a service charge or VAT taken off, from the old rules. Saving works it out again without them.' : ''}</p>
    <button type="button" class="btn quiet" id="bill-edit-cancel">Cancel</button><button type="button" class="link-btn danger" id="bill-delete">Delete bill</button>`;
  el.hidden = false;
  go('#order'); drawFloor(); renderOrder(); scrollTo(0, 0);
}
function endBillEdit() {
  const { stash } = billEdit;
  billEdit = null; document.getElementById('bill-edit').hidden = true;
  emptyOrder();
  for (const [k, o] of Object.entries(ORDER_PARTS())) Object.assign(o, stash.parts[k]);
  table = stash.table; when.restore(stash.when);
  drawFloor(); renderOrder();
}

// --- the log ---
let logRows = [], logBy = 'date', logAsk = 0, purchaseWhen = null, changeWhen = null, changing = null;
const ingOf = id => data.ingredients.find(i => i.id === id);
const LOG_SECTIONS = ['Crab', 'Platters', 'Drinks', 'Ingredients'];
async function loadLog() {
  const el = document.getElementById('log-list'), month = document.getElementById('log-month').value, ask = ++logAsk;
  if (!data || !month) return;
  if (!logRows.length) el.innerHTML = '<p class="log-empty">Loading…</p>';
  const from = encodeURIComponent(`${month}-01T00:00:00+08:00`), to = encodeURIComponent(`${addMonths(month, 1)}-01T00:00:00+08:00`);
  const inMonth = col => `${col}=gte.${from}&${col}=lt.${to}&order=${col}.desc,id.desc`;
  try {
    // shortcut: the database sends at most 1,000 of each kind; load by half-month if a month ever gets that busy
    const [bills, buys, changes] = await Promise.all([
      api(`bills?select=*,payments(id,method,amount,received),orders(id,order_items(recipe_id,line,qty,price,pieces,note))&${inMonth('closed_at')}`),
      api(`purchases?select=id,ingredient_id,qty,total_cost,created_at&${inMonth('created_at')}`),
      // a purchase's own corrections are left out: the purchase already shows the right amount
      api(`stock_adjustments?select=*&or=(purchase_id.is.null,reason.is.null,reason.neq.miscount)&${inMonth('created_at')}`),
    ]);
    if (ask !== logAsk) return; // another month was picked meanwhile
    const recipe = Object.fromEntries(data.recipes.map(r => [r.id, r])), section = Object.fromEntries(MENU_SECTIONS);
    logRows = [
      ...bills.map(b => { const items = b.orders.flatMap(o => o.order_items); return { kind: 'bill', at: b.closed_at, rec: b, tags: items.map(i => [section[recipe[i.recipe_id]?.category] || 'Platters', recipe[i.recipe_id]?.name || i.recipe_id]) }; }),
      ...buys.map(p => ({ kind: 'purchase', at: p.created_at, rec: p, tags: [['Ingredients', ingOf(p.ingredient_id)?.name || p.ingredient_id]] })),
      ...changes.map(a => ({ kind: 'change', at: a.created_at, rec: a, tags: [['Ingredients', ingOf(a.ingredient_id)?.name || a.ingredient_id]] })),
    ];
    renderLog();
  } catch (e) { console.error(e); if (ask === logAsk) el.innerHTML = '<p class="log-empty loss">Could not load the log. Check the connection and open this tab again.</p>'; }
}
// what a stock change is called, and its size
function changeText(a) {
  const ing = ingOf(a.ingredient_id), [label, f] = per(ing?.unit), change = Number(a.change), priced = Number(a.old_cost) !== Number(a.new_cost) && a.new_cost !== null;
  const name = a.reason === 'dead' ? 'Dead crab' : a.reason === 'waste' ? 'Waste' : change > 0 ? 'Count went up' : change < 0 ? 'Correction' : 'Price change';
  return { name, size: [change ? `${change > 0 ? '+' : '−'}${amt(Math.abs(change), ing?.unit || '')}` : '', priced ? `${pricePeso((a.old_cost || 0) * f)} → ${pricePeso(a.new_cost * f)}/${label}` : ''].filter(Boolean).join(' · ') };
}
function logRow(e, byItem) {
  const r = e.rec, time = new Date(e.at).toLocaleString('en-US', { timeZone: 'Asia/Manila', ...(byItem && { month: 'short', day: 'numeric' }), hour: 'numeric', minute: '2-digit' });
  const [title, detail, size] = e.kind === 'bill'
    ? [`Table ${r.table_no} · bill no. ${r.id}`, r.orders.flatMap(o => o.order_items).map(i => `${i.qty}× ${esc(data.recipes.find(x => x.id === i.recipe_id)?.name || i.recipe_id)}${crabs(i.pieces)}`).join(', '), peso(r.total)]
    : e.kind === 'purchase' ? [`Bought ${esc(e.tags[0][1])}`, amt(r.qty, ingOf(r.ingredient_id)?.unit || ''), peso(r.total_cost)]
    : [`${changeText(r).name} · ${esc(e.tags[0][1])}`, '', changeText(r).size];
  return `<li><span class="log-time">${time}</span><span class="log-what"><strong>${title}</strong>${detail ? `<small>${detail}</small>` : ''}</span><span class="log-size">${size}</span>
    <button type="button" class="inv-btn edit" data-n="${logRows.indexOf(e)}" aria-label="Edit ${title}, ${time}">${PENCIL}</button></li>`;
}
function renderLog() {
  const byItem = logBy === 'item', groups = logGroups(logRows, byItem, LOG_SECTIONS);
  let section = '';
  document.getElementById('log-list').innerHTML = groups.map(g => {
    const head = g.section !== section ? `<h2 data-nofold>${icon({ Crab: 'crab', Platters: 'platters', Drinks: 'drinks' }[g.section] || 'inventory')}${g.section}</h2>` : '';
    section = g.section;
    return `${head}<h3 class="log-head"><span>${byItem ? esc(g.name) : dayText(g.name)}</span><span>${g.entries.length} ${g.entries.length === 1 ? 'record' : 'records'}</span></h3><ul class="log-rows">${g.entries.map(e => logRow(e, byItem)).join('')}</ul>`;
  }).join('') || emptyHtml('Nothing logged this month', 'Pick another month, or add a past order in Order.');
}
// the normal purchase pop-up, with the purchase's own date and time added
const savePurchase = (p, qty, total_cost) => post('log_edit_purchase', { purchase_id: p.id, qty, total_cost, at: purchaseWhen.value() });
async function deletePurchase(btn, p) {
  if (!sure(btn)) return;
  btn.disabled = true;
  try { await post('log_delete_purchase', { purchase_id: p.id }); purchaseDlg.close(); showToast('Purchase deleted'); await logChanged(); }
  catch (err) { showToast(logError(err, 'Could not delete that purchase'), true); }
  finally { btn.disabled = false; }
}
const logChanged = async () => { await load(); await loadLog(); };
function openChange(a) {
  changing = a;
  const ing = ingOf(a.ingredient_id), [label, f] = per(ing?.unit), form = document.getElementById('change-form'), priced = a.new_cost !== null && Number(a.old_cost) !== Number(a.new_cost);
  document.getElementById('change-title').textContent = `${changeText(a).name} · ${ing?.name || a.ingredient_id}`;
  document.getElementById('change-qty-row').hidden = !Number(a.change); document.getElementById('change-cost-row').hidden = !priced;
  form.qty.value = fmt(Math.abs(a.change)); form.cost.value = priced ? fmt(a.new_cost * f) : '';
  document.getElementById('change-unit').textContent = ing?.unit || ''; document.getElementById('change-per').textContent = `/${label}`;
  changeWhen.set(a.created_at);
  document.getElementById('change-dlg').showModal();
}
function setupLog() {
  purchaseWhen = whenPicker(document.getElementById('purchase-when')); changeWhen = whenPicker(document.getElementById('change-when'));
  const month = document.getElementById('log-month'), dlg = document.getElementById('change-dlg'), form = document.getElementById('change-form');
  month.value = month.max = manilaToday().slice(0, 7);
  month.addEventListener('change', () => { logRows = []; loadLog(); });
  document.getElementById('log').addEventListener('click', e => {
    const by = e.target.closest('[data-by]');
    if (by) {
      logBy = by.dataset.by;
      for (const b of document.querySelectorAll('[data-by]')) b.setAttribute('aria-pressed', b === by);
      return renderLog();
    }
    const row = logRows[e.target.closest('[data-n]')?.dataset.n];
    if (row) ({ bill: startBillEdit, purchase: openPurchase, change: openChange })[row.kind](row.rec);
  });
  document.getElementById('bill-edit').addEventListener('click', async e => {
    if (e.target.id === 'bill-edit-cancel') { endBillEdit(); return go('#log'); }
    if (e.target.id !== 'bill-delete' || !sure(e.target)) return;
    const { id } = billEdit;
    e.target.disabled = true;
    try { await post('log_delete_bill', { bill_id: id }); endBillEdit(); showToast(`Bill no. ${id} deleted`); go('#log'); await logChanged(); }
    catch { e.target.disabled = false; showToast('Could not delete that bill', true); }
  });
  dlg.addEventListener('click', e => { if (e.target === dlg || e.target.closest('.cancel')) dlg.close(); });
  form.addEventListener('submit', async e => {
    e.preventDefault();
    const a = changing, f = per(ingOf(a.ingredient_id)?.unit)[1], was = Math.abs(a.change), qty = Number(form.qty.value), cost = Number(form.cost.value);
    if (Number(a.change) && !(qty > 0)) return showToast('Enter an amount above 0', true);
    if (form.cost.value !== '' && !(cost >= 0)) return showToast('Enter a price of 0 or more', true);
    if (!whenReady(changeWhen)) return;
    const btn = submitButtons(form); btn.disabled = true;
    try {
      // untouched boxes send the exact stored value, so display rounding isn't saved as a change
      await post('log_edit_change', { change_id: a.id, change: Math.sign(a.change) * (qty === fmt(was) ? was : qty),
        new_cost: form.cost.value === '' || cost === fmt(a.new_cost * f) ? a.new_cost : cost / f, at: changeWhen.value() });
      dlg.close(); showToast('Record updated'); await logChanged();
    } catch (err) { showToast(logError(err, 'Could not save that change'), true); }
    finally { btn.disabled = false; }
  });
  document.getElementById('change-delete').addEventListener('click', async e => {
    const btn = e.currentTarget;
    if (!sure(btn)) return;
    btn.disabled = true;
    try { await post('log_delete_change', { change_id: changing.id }); dlg.close(); showToast('Record deleted'); await logChanged(); }
    catch (err) { showToast(logError(err, 'Could not delete that record'), true); }
    finally { btn.disabled = false; }
  });
}
