<template>
    <div class="crumbs">
        <RouterLink to="/" class="crumb-link">← Каталог</RouterLink>
        <div class="crumb-sep">/</div>
        <div class="crumb-now">Личный кабинет</div>
    </div>

    <section class="account">
        <div class="account-head">
            <div class="eyebrow">STONE LAB / АККАУНТ</div>
            <div class="account-title">Личный кабинет</div>
            <div class="account-lead">Данные аккаунта и история ваших заказов.</div>
        </div>

        <div class="account-layout">
            <div class="profile">
                <div class="eyebrow">ПРОФИЛЬ</div>
                <div class="profile-name">Алексей Смирнов</div>
                <div class="rule"></div>

                <div class="profile-list">
                    <div class="profile-item">
                        <div class="profile-label">Электронная почта</div>
                        <a href="mailto:alex@example.ru" class="profile-value">alex@example.ru</a>
                    </div>
                    <div class="profile-item">
                        <div class="profile-label">Телефон</div>
                        <a href="tel:+79000000000" class="profile-value">+7 (900) 000-00-00</a>
                    </div>
                </div>

                <div class="profile-note">Демонстрационный аккаунт</div>
            </div>

            <section class="orders">
                <div class="orders-head">
                    <div class="orders-title">История заказов</div>
                    <div class="eyebrow">3 ПРИМЕРА ЗАКАЗОВ</div>
                </div>

                <div class="orders-table">
                    <div class="orders-row orders-row-head">
                        <div>ЗАКАЗ</div>
                        <div>СОСТАВ</div>
                        <div>ДАТА</div>
                        <div>СТАТУС</div>
                        <div class="right">СУММА</div>
                    </div>

                    <div class="orders-row">
                        <div class="order-number" data-label="Заказ">№ SL-1048</div>
                        <div class="order-product" data-label="Товар">
                            <div class="order-product-name">Могила «Монолит»</div>
                            <div class="order-product-details">Чёрный · 1000 × 500 × 80 мм</div>
                        </div>
                        <div class="order-date" data-label="Дата">12.02.2026</div>
                        <div class="order-status-cell" data-label="Статус">
                            <div class="status status-progress">В работе</div>
                        </div>
                        <div class="order-total" data-label="Итого">6 490 ₽</div>
                    </div>
                    <div class="orders-row">
                        <div class="order-number" data-label="Заказ">№ SL-1048</div>
                        <div class="order-product" data-label="Товар">
                            <div class="order-product-name">Могила «Монолит»</div>
                            <div class="order-product-details">Чёрный · 1000 × 500 × 80 мм</div>
                        </div>
                        <div class="order-date" data-label="Дата">12.02.2026</div>
                        <div class="order-status-cell" data-label="Статус">
                            <div class="status status-progress">В работе</div>
                        </div>
                        <div class="order-total" data-label="Итого">6 490 ₽</div>
                    </div>
                    <div class="orders-row">
                        <div class="order-number" data-label="Заказ">№ SL-1048</div>
                        <div class="order-product" data-label="Товар">
                            <div class="order-product-name">Могила «Монолит»</div>
                            <div class="order-product-details">Чёрный · 1000 × 500 × 80 мм</div>
                        </div>
                        <div class="order-date" data-label="Дата">12.02.2026</div>
                        <div class="order-status-cell" data-label="Статус">
                            <div class="status status-progress">В работе</div>
                        </div>
                        <div class="order-total" data-label="Итого">6 490 ₽</div>
                    </div>

                    <div class="orders-row">
                        <div class="order-number" data-label="Заказ">№ SL-1036</div>
                        <div class="order-product" data-label="Товар">
                            <div class="order-product-name">Мемориальная табличка «Пласт»</div>
                            <div class="order-product-details">Графит · 600 × 400 × 40 мм</div>
                        </div>
                        <div class="order-date" data-label="Дата">28.01.2026</div>
                        <div class="order-status-cell" data-label="Статус">
                            <div class="status status-delivered">Доставлен</div>
                        </div>
                        <div class="order-total" data-label="Итого">3 690 ₽</div>
                    </div>

                    <div class="orders-row">
                        <div class="order-number" data-label="Заказ">№ SL-1021</div>
                        <div class="order-product" data-label="Товар">
                            <div class="order-product-name">Мавзолей «Контур»</div>
                            <div class="order-product-details">Песочный · 1200 × 600 × 100 мм</div>
                        </div>
                        <div class="order-date" data-label="Дата">05.01.2026</div>
                        <div class="order-status-cell" data-label="Статус">
                            <div class="status status-delivered">Доставлен</div>
                        </div>
                        <div class="order-total" data-label="Итого">5 490 ₽</div>
                    </div>
                </div>
            </section>
        </div>
    </section>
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
.crumb-link { font-family: "Montserrat", sans-serif; font-weight: 500; color: #cba686; text-decoration: none; }
.crumb-sep { font-family: "IBM Plex Mono", monospace; color: #aaa49b; }
.crumb-now { font-family: "Montserrat", sans-serif; font-weight: 500; color: #aaa49b; }
.account { padding-top: 0; }
.account-head {
    display: flex;
    flex-direction: column;
    gap: 14px;
    padding-bottom: 14px;
    border-bottom: 1px solid #292826;
}
.eyebrow {
    color: #cba686;
    font-family: "IBM Plex Mono", monospace;
    font-size: 11px;
    font-weight: 400;
    line-height: 16px;
    letter-spacing: 1px;
}
.account-title {
    font-family: "Montserrat", sans-serif;
    font-weight: 700;
    font-size: clamp(34px, 6vw, 52px);
    line-height: 1.17;
    letter-spacing: -1.5px;
    color: #f6f2eb;
}
.account-lead {
    color: #aaa49b;
    font-family: "Montserrat", sans-serif;
    font-weight: 500;
    font-size: 15px;
    line-height: 22px;
}
.account-layout {
    display: grid;
    grid-template-columns: minmax(0, 320px) minmax(0, 1fr);
    gap: 32px;
    padding-top: 34px;
    align-items: start;
}
.profile {
    min-width: 0;
    display: flex;
    flex-direction: column;
    align-items: flex-start;
    gap: 17px;
    border: 1px solid #292826;
    background: #191816;
    padding: 24px;
}
.profile-name {
    font-family: "Montserrat", sans-serif;
    font-weight: 600;
    font-size: 23px;
    line-height: 29px;
    letter-spacing: -0.5px;
    color: #f6f2eb;
}
.rule { width: 100%; height: 1px; background: #292826; }
.profile-list { display: flex; width: 100%; flex-direction: column; gap: 17px; }
.profile-item { display: flex; flex-direction: column; gap: 4px; min-width: 0; }
.profile-label { color: #aaa49b; font-family: "Montserrat", sans-serif; font-size: 12px; line-height: 16px; }
.profile-value {
    font-family: "Montserrat", sans-serif;
    font-weight: 500;
    font-size: 14px;
    line-height: 20px;
    color: #f6f2eb;
    text-decoration: none;
    word-break: break-word;
}
.profile-value:hover { color: #cba686; }
.profile-note { color: #aaa49b; font-family: "Montserrat", sans-serif; font-size: 11px; line-height: 16px; }

.orders { min-width: 0; margin-bottom: 40px; }
.orders-head {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    padding-bottom: 16px;
    flex-wrap: wrap;
}
.orders-title {
    font-family: "Montserrat", sans-serif;
    font-weight: 600;
    font-size: clamp(22px, 4vw, 27px);
    line-height: 1.25;
    letter-spacing: -0.7px;
    color: #f6f2eb;
}
.orders-table { width: 100%; }
.orders-row {
    display: grid;
    min-height: 72px;
    grid-template-columns: 120px minmax(180px, 1.4fr) 120px 120px 100px;
    align-items: center;
    gap: 12px;
    padding: 12px 14px;
    border-bottom: 1px solid #292826;
}
.orders-row-head {
    min-height: 44px;
    border-bottom: 0;
    background: #191816;
    color: #aaa49b;
    font-family: "IBM Plex Mono", monospace;
    font-size: 11px;
    line-height: 16px;
    letter-spacing: 1px;
}
.orders-row-head .right { text-align: right; }
.order-number { color: #cba686; font-family: "IBM Plex Mono", monospace; font-size: 13px; line-height: 19px; }
.order-product { display: flex; min-width: 0; flex-direction: column; gap: 4px; }
.order-product-name { font-family: "Montserrat", sans-serif; font-weight: 600; font-size: 14px; line-height: 20px; color: #f6f2eb; }
.order-product-details { color: #aaa49b; font-family: "Montserrat", sans-serif; font-size: 12px; line-height: 17px; }
.order-date { color: #aaa49b; font-family: "Montserrat", sans-serif; font-weight: 500; font-size: 13px; line-height: 18px; }
.status {
    display: inline-block;
    border: 1px solid #36332f;
    padding: 5px 9px;
    font-family: "Montserrat", sans-serif;
    font-weight: 600;
    font-size: 11px;
    line-height: 16px;
    white-space: nowrap;
}
.status-progress { color: #cba686; }
.status-delivered { color: #b4c6af; }
.order-total {
    font-family: "Montserrat", sans-serif;
    font-weight: 600;
    font-size: 14px;
    line-height: 20px;
    color: #f6f2eb;
    text-align: right;
    white-space: nowrap;
}

@media (max-width: 980px) {
    .account-layout { grid-template-columns: 1fr; gap: 24px; }
}
@media (max-width: 760px) {
    .orders-row.orders-row-head { display: none !important; }
    .orders-table { display: grid; gap: 14px; }
    .orders-row {
        display: block;
        padding: 16px;
        border: 1px solid #292826;
        background: #191816;
        min-height: 0;
    }
    .orders-row > div {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        gap: 16px;
        padding: 10px 0;
        border-bottom: 1px solid #2a2927;
        min-width: 0;
    }
    .orders-row > div:last-child { border-bottom: none; padding-bottom: 0; }
    .orders-row > div:first-child { padding-top: 0; }
    .orders-row > div::before {
        content: attr(data-label);
        color: #8f8a83;
        font-family: "IBM Plex Mono", monospace;
        font-size: 10px;
        line-height: 16px;
        letter-spacing: 0.6px;
        text-transform: uppercase;
        flex: 0 0 72px;
        padding-top: 2px;
    }
    .order-number { font-size: 14px; }
    .order-product {
        flex-direction: column;
        align-items: flex-start;
        gap: 6px;
    }
    .order-product::before { padding-top: 0; }
    .order-product-name,
    .order-product-details { width: 100%; }
    .order-date { font-size: 13px; color: #d2cdc6; }
    .order-status-cell { align-items: center; }
    .order-total {
        text-align: left;
        font-size: 16px;
        color: #f6f2eb;
        justify-content: space-between;
    }
}
@media (max-width: 600px) {
    .profile { padding: 20px; }
}
@media (max-width: 420px) {
    .orders-row { padding: 14px; }
    .orders-row > div { gap: 10px; }
    .orders-row > div::before { flex-basis: 64px; font-size: 9px; }
}
</style>