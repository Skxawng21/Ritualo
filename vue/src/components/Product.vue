<script setup>
const base = import.meta.env.BASE_URL
</script>

<template>
    <div class="crumbs">
        <RouterLink to="/" class="crumb-link">←&nbsp; Каталог</RouterLink>
        <span class="crumb-sep">/</span>
        <span class="crumb-now">Могила «Монолит»</span>
    </div>

    <div class="product-page">
        <div class="product-visual">
            <div class="product-photo">
                <img  :src="base + 'monolit.png'"  alt="Каменная плита «Монолит» в чёрном цвете"
                    class="photo" />
            </div>
            <div class="photo-caption mono">МОГИЛА «МОНОЛИТ»</div>
        </div>

        <section class="product-right">
            <div class="product-head">
                <p class="product-type mono">Могила «Монолит» &nbsp;/&nbsp; УНИСЕКС</p>
                <h1 class="product-heading">Моглика красивая</h1>
                <p class="price-big">6 490 ₽</p>
                <p class="short-desc">Плотный камень с чётким контуром и очень красивый</p>
            </div>

            <p class="long-desc">
                Все ваши друзья будут в зависти какой вы себе поставили камень
                <br class="line-break" />
                поделись с друзьями и умирайте вместе
            </p>

            <div class="line"></div>

            <div class="option-block">
                <div class="option-title">
                    Цвет: <span class="option-picked">Чёрный</span>
                </div>
                <div class="color-list">
                    <div class="button-color">
                        <div class="color" style="background: #292725;"></div>
                    </div>
                    <div class="button-color">
                        <div class="color" style="background: #565351;"></div>
                    </div>
                    <div class="button-color">
                        <div class="color" style="background: #CBA686;"></div>
                    </div>
                    <div class="button-color">
                        <div class="color" style="background: #EFE9DF;"></div>
                    </div>
                </div>
            </div>

            <div class="option-block size-block">
                <div class="option-title">
                    Размер: <span class="option-picked">1000 × 500 × 80 мм</span>
                </div>
                <div class="size-list">
                    <button type="button" class="size-btn">800 × 400 × 50 мм</button>
                    <button type="button" class="size-btn">1000 × 500 × 80 мм</button>
                    <button type="button" class="size-btn">1200 × 600 × 100 мм</button>
                </div>
                <label class="own-size">
                    <span class="own-size-text">Свой размер</span>
                    <input type="text" inputmode="numeric" placeholder="Например, 48" class="own-size-input" />
                </label>
            </div>

            <div class="line"></div>

            <div class="cart">
                <div class="cart-top">
                    <div class="qty">
                        <span class="qty-label">Количество</span>
                        <div class="qty-controls">
                            <button type="button" class="qty-btn" aria-label="Уменьшить количество">−</button>
                            <output class="qty-num">1</output>
                            <button type="button" class="qty-btn" aria-label="Увеличить количество">+</button>
                        </div>
                    </div>
                    <div class="total">
                        <span class="total-label">Итого</span>
                        <span class="total-sum">6 490 <span class="total-rub">₽</span></span>
                    </div>
                </div>
                <button id="cart" type="button" class="cart-btn">
                    <span class="cart-btn-text">Добавить в корзину</span>
                    <span class="cart-btn-arrow">→</span>
                </button>
            </div>
        </section>
    </div>
</template>
<style scoped>
.crumbs {
  margin-bottom: 26px;
  display: flex;
  align-items: center;
  gap: 10px;
  font-size: 15px;
  line-height: 18px;
  flex-wrap: wrap;
}

.crumb-link {
  font-family: "Montserrat", sans-serif;
  font-weight: 500;
  color: #cba686;
  text-decoration: none;
  transition: color 160ms ease;
}

.crumb-link:hover {
  color: #f6f2eb;
}

.crumb-sep {
  font-family: "IBM Plex Mono", monospace;
  color: #AAA49B;
}

.crumb-now {
  font-family: "Montserrat", sans-serif;
  font-weight: 500;
  color: #aaa49b;
}

.product-page {
  display: grid;
  align-items: start;
  gap: 48px;
  grid-template-columns: minmax(0, 1.1fr) minmax(0, 0.9fr);
}

.product-visual {
  width: 100%;
  max-width: 100%;
  margin: 0;
  min-width: 0;
}

.product-photo {
  aspect-ratio: 712 / 620;
  width: 100%;
  overflow: hidden;
  background: #6f665c;
}

.photo {
  height: 100%;
  width: 100%;
  object-fit: cover;
  display: block;
}

.photo-caption {
  display: flex;
  min-height: 48px;
  align-items: center;
  background: #191816;
  padding: 10px 15px;
  font-family: "IBM Plex Mono", monospace;
  font-weight: 400;
  font-size: 14px;
  line-height: 1.4;
  letter-spacing: 1px;
  color: #cba686;
}

.product-right {
  display: flex;
  min-width: 0;
  flex-direction: column;
  gap: 15px;
}

.product-head {
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  gap: 8px;
}

.product-type {
  margin: 0;
  font-family: "IBM Plex Mono", monospace;
  font-weight: 400;
  font-size: 14px;
  line-height: 1.4;
  letter-spacing: 1.3px;
  color: #cba686;
}

.product-heading {
  margin: 0;
  font-family: "Montserrat", sans-serif;
  font-weight: 700;
  font-size: clamp(30px, 4vw, 42px);
  line-height: 1.15;
  letter-spacing: -1.2px;
  color: #f6f2eb;
}

.price-big {
  margin: 0;
  font-family: "Montserrat", sans-serif;
  font-weight: 500;
  font-size: 23px;
  line-height: 28px;
  letter-spacing: -0.4px;
  color: #F6F2EB;
}

.short-desc,
.long-desc {
  margin: 0;
  font-family: "Montserrat", sans-serif;
  font-weight: 500;
  font-size: 14px;
  line-height: 22px;
  color: #aaa49b;
}

.line-break { display: block; }
.line { height: 1px; width: 100%; background: #36332f; }

.option-block {
  display: flex;
  flex-direction: column;
  gap: 9px;
  margin: 0;
  padding: 0;
  border: none;
}

.option-title {
  margin-bottom: 4px;
  font-family: "Montserrat", sans-serif;
  font-weight: 600;
  font-size: 14px;
  line-height: 19px;
  padding: 0;
  color: #f6f2eb;
}

.option-picked {
  font-family: "Montserrat", sans-serif;
  font-weight: 500;
  color: #cba686;
}

.color-list {
  display: flex;
  align-items: center;
  gap: 9px;
  flex-wrap: wrap;
}

.size-block {
  width: 100%;
  max-width: 100%;
}

.size-list {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 8px;
}

.size-btn {
  position: relative;
  display: flex;
  min-height: 40px;
  align-items: center;
  justify-content: center;
  border: 1px solid #36332f;
  background: #191816;
  padding: 8px 6px;
  font-family: "Montserrat", sans-serif;
  font-weight: 600;
  font-size: 13px;
  line-height: 1.3;
  color: #f6f2eb;
  transition: border-color 160ms ease;
  cursor: pointer;
  text-align: center;
}

.size-btn:hover { border-color: #cba686; }
.size-active { border-color: #cba686; box-shadow: inset 0 0 0 1px #cba686; }

.own-size {
  margin-top: 2px;
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.own-size-text {
  font-family: "Montserrat", sans-serif;
  font-weight: 500;
  font-size: 12px;
  line-height: 16px;
  color: #aaa49b;
}

.own-size-input {
  height: 42px;
  width: min(270px, 100%);
  border: 1px solid #36332f;
  background: #191816;
  padding: 0 13px;
  font-family: "Montserrat", sans-serif;
  font-weight: 400;
  font-size: 13px;
  line-height: 18px;
  color: #f6f2eb;
  outline: none;
}

.own-size-input::placeholder { color: #aaa49b; }
.own-size-input:focus { border-color: #cba686; }

.cart {
  display: flex;
  flex-direction: column;
  gap: 13px;
}

.cart-top {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  gap: 16px;
  flex-wrap: wrap;
}

.qty { display: flex; flex-direction: column; gap: 7px; }
.qty-label {
  font-family: "Montserrat", sans-serif;
  font-weight: 500;
  font-size: 12px;
  line-height: 16px;
  color: #aaa49b;
}

.qty-controls { display: flex; border: 1px solid #36332f; background: #191816; }
.qty-btn {
  display: flex;
  height: 39px;
  width: 43px;
  align-items: center;
  justify-content: center;
  background: transparent;
  border: none;
  font-family: "Montserrat", sans-serif;
  font-weight: 500;
  font-size: 20px;
  line-height: 24px;
  color: #f6f2eb;
  transition: background-color 150ms ease;
  cursor: pointer;
}
.qty-btn:hover { background: #292826; }
.qty-num {
  display: flex;
  height: 39px;
  width: 43px;
  align-items: center;
  justify-content: center;
  font-family: "Montserrat", sans-serif;
  font-weight: 600;
  font-size: 15px;
  line-height: 20px;
  color: #f6f2eb;
}

.total {
  display: flex;
  flex-direction: column;
  align-items: flex-end;
  gap: 4px;
  margin-left: auto;
}
.total-label {
  font-family: "Montserrat", sans-serif;
  font-weight: 500;
  font-size: 12px;
  line-height: 16px;
  color: #aaa49b;
}
.total-sum {
  font-family: "Montserrat", sans-serif;
  font-weight: 500;
  font-size: 25px;
  line-height: 33px;
  letter-spacing: -0.7px;
  color: #f6f2eb;
}
.total-rub { font-size: 26px; letter-spacing: normal; }

.cart-btn {
  display: flex;
  min-height: 54px;
  width: 100%;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  background: #cba686;
  padding: 14px 18px;
  border: none;
  text-align: left;
  color: #151210;
  transition: background-color 160ms ease;
  cursor: pointer;
}
.cart-btn:hover { background: #ddbb9e; }
.cart-btn:active { background: #b99170; }
.cart-btn-text {
  font-family: "Montserrat", sans-serif;
  font-weight: 600;
  font-size: 16px;
  line-height: 20px;
}
.cart-btn-arrow {
  font-family: "Montserrat", sans-serif;
  font-weight: 600;
  font-size: 22px;
  line-height: 26px;
  flex-shrink: 0;
}

.button-color {
  width: 35px;
  height: 35px;
  background: #191816;
  display: flex;
  justify-content: center;
  align-items: center;
  border: 1px solid #36332F;
  cursor: pointer;
  transition: .3s;
}
.button-color:hover { border: 1px solid #CBA686; }
.color {
  width: 25px;
  height: 25px;
  background: var(--bg);
  border-radius: 100%;
}

@media (max-width: 980px) {
  .product-page {
    grid-template-columns: 1fr;
    gap: 28px;
  }
}
@media (max-width: 640px) {
  .size-list { grid-template-columns: 1fr; }
  .own-size-input { width: 100%; }
  .cart-top { align-items: stretch; }
  .total { align-items: flex-start; margin-left: 0; }
}
</style>