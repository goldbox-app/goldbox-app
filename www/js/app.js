// Стартовый скрипт. Пока всё хранится локально в localStorage.
// Когда впишешь firebase-config.js — подключим Firestore, и баланс
// будет живой, как на сайте.

const BALANCE_KEY = 'goldbox_balance';

function getBalance() {
  const raw = localStorage.getItem(BALANCE_KEY);
  return raw === null ? 0 : Number(raw);
}

function render() {
  document.getElementById('balance').textContent = getBalance().toLocaleString('ru-RU');
}

function addCoins() {
  // Временная кнопка для проверки, что приложение живое.
  localStorage.setItem(BALANCE_KEY, getBalance() + 100);
  render();
}

document.getElementById('add-coins').addEventListener('click', addCoins);

render();
