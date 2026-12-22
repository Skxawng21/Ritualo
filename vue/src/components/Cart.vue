<template>
    <div class="crumbs">
        <RouterLink to="/" class="crumb-link">←&nbsp; Каталог</RouterLink>
        <div class="crumb-sep">/</div>
        <div class="crumb-now">Корзина</div>
    </div>

    <div class="cart-head">
        <div class="cart-title">Корзина</div>
        <RouterLink to="/" class="back-link">← Продолжить покупки</RouterLink>
    </div>

    <div class="checkout">
        <section class="left-col">
            <div class="items-block">
                <div class="items-head">
                    <div class="items-title">Товары в заказе</div>
                    <div class="items-count">3 ПОЗИЦИИ</div>
                </div>
                <div class="cart-labels">
                    <div>ТОВАР</div>
                    <div>КОЛИЧЕСТВО</div>
                    <div class="right">СУММА</div>
                </div>

                <div class="cart-row">
                    <div class="product">
                        <div class="product-photo">
                            <img :src="base + 'monolit.png'" alt="Монолит" class="photo" />
                        </div>
                        <div class="product-info">
                            <div class="product-name">Могила «Монолит»</div>
                            <div class="product-price">6 490 ₽ / шт.</div>
                            <div class="color-line">
                                <div class="color-label">Цвет</div>
                                <div class="color-list">
                                    <div class="swatch">
                                        <div class="color" style="background: #292725;"></div>
                                    </div>
                                    <div class="swatch">
                                        <div class="color" style="background: #565351;"></div>
                                    </div>
                                    <div class="swatch">
                                        <div class="color" style="background: #CBA686;"></div>
                                    </div>
                                    <div class="swatch">
                                        <div class="color" style="background: #EFE9DF;"></div>
                                    </div>
                                </div>
                                <div class="color-name">Чёрный</div>
                            </div>
                        </div>
                    </div>
                    <div class="qty">
                        <button class="qty-btn">−</button>
                        <button class="qty-num">1</button>
                        <button class="qty-btn">+</button>
                    </div>
                    <div class="row-total">
                        <div class="row-sum">6 490 ₽</div>
                        <div class="row-remove">Удалить</div>
                    </div>
                </div>

                <div class="cart-row">
                    <div class="product">
                        <div class="product-photo">
                            <img :src="base + 'monolit.png'" alt="Пласт" class="photo" />
                        </div>
                        <div class="product-info">
                            <div class="product-name">Мемориальная табличка «Пласт»</div>
                            <div class="product-price">3 690 ₽ / шт.</div>
                            <div class="color-line">
                                <div class="color-label">Цвет</div>
                                <div class="color-list">
                                    <div class="swatch">
                                        <div class="color" style="background: #292725;"></div>
                                    </div>
                                    <div class="swatch">
                                        <div class="color" style="background: #565351;"></div>
                                    </div>
                                    <div class="swatch">
                                        <div class="color" style="background: #CBA686;"></div>
                                    </div>
                                    <div class="swatch">
                                        <div class="color" style="background: #EFE9DF;"></div>
                                    </div>
                                </div>
                                <div class="color-name">Графит</div>
                            </div>
                        </div>
                    </div>
                    <div class="qty">
                        <button class="qty-btn">−</button>
                        <button class="qty-num">1</button>
                        <button class="qty-btn">+</button>
                    </div>
                    <div class="row-total">
                        <div class="row-sum">3 690 ₽</div>
                        <div class="row-remove">Удалить</div>
                    </div>
                </div>

                <div class="cart-row">
                    <div class="product">
                        <div class="product-photo">
                            <img :src="base + 'monolit.png'" alt="Контур" class="photo" />
                        </div>
                        <div class="product-info">
                            <div class="product-name">Мавзолей «Контур»</div>
                            <div class="product-price">5 490 ₽ / шт.</div>
                            <div class="color-line">
                                <div class="color-label">Цвет</div>
                                <div class="color-list">
                                    <div class="swatch">
                                        <div class="color" style="background: #292725;"></div>
                                    </div>
                                    <div class="swatch">
                                        <div class="color" style="background: #565351;"></div>
                                    </div>
                                    <div class="swatch">
                                        <div class="color" style="background: #CBA686;"></div>
                                    </div>
                                    <div class="swatch">
                                        <div class="color" style="background: #EFE9DF;"></div>
                                    </div>
                                </div>
                                <div class="color-name">Песочный</div>
                            </div>
                        </div>
                    </div>
                    <div class="qty">
                        <button class="qty-btn">−</button>
                        <button class="qty-num">1</button>
                        <button class="qty-btn">+</button>
                    </div>
                    <div class="row-total">
                        <div class="row-sum">5 490 ₽</div>
                        <div class="row-remove">Удалить</div>
                    </div>
                </div>

                <div class="items-note">На фото — образцы моделей. Выбранный оттенок указан рядом с товаром.</div>
            </div>

            <section class="delivery-block">
                <div class="delivery-head">
                    <div class="delivery-title">Доставка и контакты</div>
                    <div class="delivery-note">* Обязательные поля</div>
                </div>
                <div class="delivery-fields">
                    <div class="field">
                        <div class="field-label">Имя и фамилия *</div>
                        <input class="order-input" placeholder="Имя и фамилия получателя">
                    </div>
                    <div class="field">
                        <div class="field-label">Телефон *</div>
                        <input class="order-input" placeholder="+7 (___) ___-__-__">
                    </div>
                    <div class="field">
                        <div class="field-label">Электронная почта</div>
                        <input class="order-input" placeholder="name@example.ru">
                    </div>
                    <div class="field">
                        <div class="field-label">Город или населённый пункт *</div>
                        <input class="order-input" placeholder="Введите название">
                    </div>
                    <div class="field">
                        <div class="field-label">Улица, дом *</div>
                        <input class="order-input" placeholder="Название улицы и номер дома">
                    </div>
                    <div class="field">
                        <div class="field-label">Почтовый индекс</div>
                        <input class="order-input" placeholder="Введите индекс">
                    </div>
                    <div class="field field-wide">
                        <div class="field-label">Комментарий к заказу</div>
                        <textarea class="order-input order-textarea"
                            placeholder="Квартира, подъезд, ориентир или пожелания к доставке"></textarea>
                    </div>
                </div>
            </section>
        </section>

        <section class="right-col">
            <div class="summary-head">
                <div class="summary-title">Ваш заказ</div>
            </div>
            <div class="summary-list">
                <div class="summary-line">
                    <div class="summary-label">Товары (3)</div>
                    <div class="summary-value">15 670 ₽</div>
                </div>
                <div class="summary-line">
                    <div class="summary-label">Доставка</div>
                    <div class="summary-value">Не рассчитана</div>
                </div>
                <div class="summary-line summary-total">
                    <div class="summary-total-label">Итого без доставки</div>
                    <div class="summary-total-sum">15 670 ₽</div>
                </div>
            </div>

            <div class="pay-block">
                <div class="pay-title">Способ оплаты</div>
                <div class="pay-list">
                    <div class="pay-option">
                        <input type="radio" class="pay-mark">
                        <div>Картой онлайн</div>
                    </div>
                    <div class="pay-option">
                        <input type="radio" class="pay-mark">
                        <div>При получении</div>
                    </div>
                </div>
            </div>

            <button class="checkout-btn">
                <div class="checkout-text">Оформить заказ</div>
                <div class="checkout-arrow">→</div>
            </button>
        </section>
    </div>
</template>

<script setup>
const base = import.meta.env.BASE_URL
</script>

<style scoped>
a{ text-decoration: none; }
.crumbs {
    margin-bottom: 26px;
    display: flex;
    align-items: center;
    gap: 10px;
    font-size: 15px;
    line-height: 18px;
    flex-wrap: wrap;
}
.crumb-link { font-family: "Montserrat", sans-serif; font-weight: 500; color: #cba686; }
.crumb-sep { font-family: "IBM Plex Mono", monospace; color: #AAA49B; }
.crumb-now { font-family: "Montserrat", sans-serif; font-weight: 500; color: #aaa49b; }

.cart-head {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    border-bottom: 1px solid #292826;
    padding-bottom: 17px;
    margin-bottom: 34px;
}
.cart-title {
    font-family: "Montserrat", sans-serif;
    font-weight: 700;
    font-size: clamp(34px, 6vw, 56px);
    line-height: 1.1;
    letter-spacing: -2px;
    color: #f6f2eb;
}
.back-link {
    font-family: "Montserrat", sans-serif;
    font-weight: 600;
    font-size: 14px;
    line-height: 20px;
    color: #cba686;
}

.checkout {
    display: grid;
    grid-template-columns: minmax(0, 1.7fr) minmax(0, 1fr);
    gap: 32px;
    align-items: start;
}
.left-col { display: flex; flex-direction: column; gap: 38px; min-width: 0; }
.items-head {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    padding-bottom: 18px;
    flex-wrap: wrap;
}
.items-title {
    font-family: "Montserrat", sans-serif;
    font-weight: 600;
    font-size: 25px;
    line-height: 32px;
    letter-spacing: -0.55px;
    color: #f6f2eb;
}
.items-count {
    font-family: "IBM Plex Mono", monospace;
    font-weight: 400;
    font-size: 13px;
    line-height: 16px;
    letter-spacing: 1.05px;
    color: #cba686;
}
.cart-labels {
    display: grid;
    grid-template-columns: minmax(0, 1fr) 112px 104px;
    gap: 20px;
    align-items: center;
    min-height: 37px;
    border-bottom: 1px solid #292826;
    font-family: "IBM Plex Mono", monospace;
    font-weight: 400;
    font-size: 11px;
    line-height: 16px;
    letter-spacing: 1.05px;
    color: #aaa49b;
}
.right { text-align: right; }

.cart-row {
    display: grid;
    grid-template-columns: minmax(0, 1fr) 112px 104px;
    gap: 20px;
    align-items: center;
    border-bottom: 1px solid #292826;
    padding: 16px 0;
}
.product {
    display: flex;
    align-items: center;
    gap: 16px;
    min-width: 0;
}
.product-photo {
    width: 104px;
    height: 102px;
    flex: none;
    object-fit: cover;
    background: #151412;
}
.photo { width: 100%; height: 100%; object-fit: cover; display: block; }
.product-info { display: flex; flex-direction: column; gap: 4px; min-width: 0; }
.product-name {
    font-family: "Montserrat", sans-serif;
    font-weight: 600;
    font-size: 18px;
    line-height: 1.3;
    letter-spacing: -0.27px;
    color: #f6f2eb;
}
.product-price {
    font-family: "Montserrat", sans-serif;
    font-weight: 500;
    font-size: 12px;
    line-height: 17px;
    color: #aaa49b;
}
.color-line {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 4px 8px;
    padding-top: 3px;
    font-family: "Montserrat", sans-serif;
    font-weight: 500;
    font-size: 12px;
    line-height: 18px;
}
.color-label { color: #aaa49b; }
.color-list { display: flex; gap: 4px; flex-wrap: wrap; }
.swatch {
    width: 28px;
    height: 28px;
    display: grid;
    place-items: center;
    border: 1px solid #36332f;
    background: #191816;
}
.color { width: 18px; height: 18px; border-radius: 100%; }
.color-name { color: #f6f2eb; }

.qty {
    display: flex;
    height: 38px;
    width: 112px;
    align-items: center;
    justify-content: space-between;
    border: 1px solid #36332f;
    background: #151412;
}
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
.qty-btn:hover{ background: rgb(71, 70, 70); }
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
    background: none;
    border: none;
    color: #f6f2eb;
}
.row-total { display: flex; flex-direction: column; align-items: flex-end; gap: 5px; text-align: right; }
.row-sum {
    font-family: "Montserrat", sans-serif;
    font-weight: 600;
    font-size: 18px;
    line-height: 24px;
    color: #f6f2eb;
    white-space: nowrap;
}
.row-remove {
    font-family: "Montserrat", sans-serif;
    font-weight: 500;
    font-size: 12px;
    line-height: 17px;
    color: #aaa49b;
}
.items-note {
    padding-top: 13px;
    font-family: "Montserrat", sans-serif;
    font-weight: 400;
    font-size: 12px;
    line-height: 18px;
    color: #aaa49b;
}

.delivery-head {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: space-between;
    gap: 4px 12px;
    border-bottom: 1px solid #292826;
    padding-bottom: 20px;
}
.delivery-title {
    font-family: "Montserrat", sans-serif;
    font-weight: 600;
    font-size: clamp(22px, 3vw, 28px);
    line-height: 1.3;
    letter-spacing: -0.7px;
    color: #f6f2eb;
}
.delivery-note {
    font-family: "Montserrat", sans-serif;
    font-weight: 400;
    font-size: 12px;
    line-height: 18px;
    color: #aaa49b;
}
.delivery-fields {
    width: 100%;
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 20px 24px;
    margin-top: 20px;
}
.field { width: 100%; display: flex; flex-direction: column; gap: 7px; min-width: 0; }
.field-wide { grid-column: 1 / -1; }
.field-label {
    font-family: "Montserrat", sans-serif;
    font-weight: 500;
    font-size: 13px;
    line-height: 18px;
    color: #f6f2eb;
}
.order-input {
    width: 100%;
    min-height: 46px;
    display: block;
    border: 1px solid #36332f;
    background: #151412;
    font-family: "Montserrat", sans-serif;
    font-weight: 400;
    font-size: 13px;
    line-height: 18px;
    color: #f6f2eb;
    padding: 10px 12px;
    outline: none;
}
.order-input::placeholder { color: #aaa49b; }
.order-input:focus { border-color: #cba686; }
.order-textarea { min-height: 90px; resize: vertical; }

.right-col {
    display: flex;
    flex-direction: column;
    gap: 23px;
    border: 1px solid #292826;
    background: #191816;
    padding: 26px;
    min-width: 0;
}
.summary-title {
    font-family: "Montserrat", sans-serif;
    font-weight: 600;
    font-size: 26px;
    line-height: 33px;
    letter-spacing: -0.6px;
    color: #f6f2eb;
}
.summary-list { display: flex; flex-direction: column; gap: 15px; }
.summary-line { display: flex; align-items: center; justify-content: space-between; gap: 12px; }
.summary-label { font-family: "Montserrat", sans-serif; font-weight: 400; font-size: 13px; line-height: 18px; color: #aaa49b; }
.summary-value { font-family: "Montserrat", sans-serif; font-weight: 500; font-size: 14px; line-height: 20px; color: #f6f2eb; text-align: right; }
.summary-total { border-top: 1px solid #36332f; padding-top: 15px; }
.summary-total-label { font-family: "Montserrat", sans-serif; font-weight: 600; font-size: 14px; line-height: 20px; color: #f6f2eb; }
.summary-total-sum {
    font-family: "Montserrat", sans-serif;
    font-weight: 600;
    font-size: 27px;
    line-height: 34px;
    letter-spacing: -0.6px;
    color: #f6f2eb;
    white-space: nowrap;
}
.pay-block { display: flex; flex-direction: column; gap: 9px; }
.pay-title { font-family: "Montserrat", sans-serif; font-weight: 600; font-size: 15px; line-height: 21px; color: #f6f2eb; }
.pay-list { display: grid; gap: 9px; }
.pay-option {
    display: flex;
    align-items: center;
    gap: 11px;
    min-height: 45px;
    padding: 10px 12px;
    border: 1px solid #36332f;
    background: #151412;
    font-family: "Montserrat", sans-serif;
    font-weight: 500;
    font-size: 13px;
    line-height: 19px;
    color: #f6f2eb;
}
.pay-mark { width: 17px; height: 17px; flex: none; border-radius: 50%; border: 1px solid #aaa49b; accent-color: #cba686; }
.checkout-btn {
    display: flex;
    min-height: 54px;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    background: #cba686;
    padding: 14px 17px;
    color: #111110;
    border: none;
    cursor: pointer;
    width: 100%;
}
.checkout-text { font-family: "Montserrat", sans-serif; font-weight: 600; font-size: 16px; line-height: 22px; }
.checkout-arrow { font-family: "IBM Plex Mono", monospace; font-weight: 400; font-size: 19px; line-height: 23px; }

@media (max-width: 1100px) {
    .checkout { grid-template-columns: 1fr; }
}
@media (max-width: 800px) {
    .cart-labels { display: none; }
    .cart-row {
        grid-template-columns: 1fr;
        gap: 14px;
        align-items: start;
    }
    .row-total { align-items: flex-start; text-align: left; }
    .delivery-fields { grid-template-columns: 1fr; }
    .field-wide { grid-column: auto; }
}
@media (max-width: 520px) {
    .product { align-items: flex-start; }
    .product-photo { width: 88px; height: 88px; }
    .product-name { font-size: 16px; }
    .right-col { padding: 20px; }
    .summary-total-sum { font-size: 24px; }
}
</style>