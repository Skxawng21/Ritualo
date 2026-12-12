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
                        <div class="order-number">№ SL-1048</div>
                        <div class="order-product">
                            <div class="order-product-name">Могила «Монолит»</div>
                            <div class="order-product-details">Чёрный · 1000 × 500 × 80 мм</div>
                        </div>
                        <div class="order-date">12.02.2026</div>
                        <div>
                            <div class="status status-progress">В работе</div>
                        </div>
                        <div class="order-total">6 490 ₽</div>
                    </div>
                    <div class="orders-row">
                        <div class="order-number">№ SL-1048</div>
                        <div class="order-product">
                            <div class="order-product-name">Могила «Монолит»</div>
                            <div class="order-product-details">Чёрный · 1000 × 500 × 80 мм</div>
                        </div>
                        <div class="order-date">12.02.2026</div>
                        <div>
                            <div class="status status-progress">В работе</div>
                        </div>
                        <div class="order-total">6 490 ₽</div>
                    </div>
                    <div class="orders-row">
                        <div class="order-number">№ SL-1048</div>
                        <div class="order-product">
                            <div class="order-product-name">Могила «Монолит»</div>
                            <div class="order-product-details">Чёрный · 1000 × 500 × 80 мм</div>
                        </div>
                        <div class="order-date">12.02.2026</div>
                        <div>
                            <div class="status status-progress">В работе</div>
                        </div>
                        <div class="order-total">6 490 ₽</div>
                    </div>

                    <div class="orders-row">
                        <div class="order-number">№ SL-1036</div>
                        <div class="order-product">
                            <div class="order-product-name">Мемориальная табличка «Пласт»</div>
                            <div class="order-product-details">Графит · 600 × 400 × 40 мм</div>
                        </div>
                        <div class="order-date">28.01.2026</div>
                        <div>
                            <div class="status status-delivered">Доставлен</div>
                        </div>
                        <div class="order-total">3 690 ₽</div>
                    </div>

                    <div class="orders-row">
                        <div class="order-number">№ SL-1021</div>
                        <div class="order-product">
                            <div class="order-product-name">Мавзолей «Контур»</div>
                            <div class="order-product-details">Песочный · 1200 × 600 × 100 мм</div>
                        </div>
                        <div class="order-date">05.01.2026</div>
                        <div>
                            <div class="status status-delivered">Доставлен</div>
                        </div>
                        <div class="order-total">5 490 ₽</div>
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
}

.crumb-link {
    font-family: "Montserrat", sans-serif;
    font-weight: 500;
    color: #cba686;
}

.crumb-sep {
    font-family: "IBM Plex Mono", monospace;
    color: #aaa49b;
}

.crumb-now {
    font-family: "Montserrat", sans-serif;
    font-weight: 500;
    color: #aaa49b;
}

.account {
    padding-top: 0;
}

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
    font-size: 52px;
    line-height: 1.17;
    letter-spacing: -2.3px;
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
    grid-template-columns: 336px minmax(0, 1fr);
    gap: 32px;
    padding-top: 34px;
}

.profile {
    height: 250px;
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

.rule {
    width: 100%;
    height: 1px;
    background: #292826;
}

.profile-list {
    display: flex;
    width: 100%;
    flex-direction: column;
    gap: 17px;
}

.profile-item {
    display: flex;
    flex-direction: column;
    gap: 4px;
}

.profile-label {
    color: #aaa49b;
    font-family: "Montserrat", sans-serif;
    font-size: 12px;
    line-height: 16px;
}

.profile-value {
    font-family: "Montserrat", sans-serif;
    font-weight: 500;
    font-size: 14px;
    line-height: 20px;
    color: #f6f2eb;
    text-decoration: none;
}

.profile-value:hover {
    color: #cba686;
}

.profile-note {
    color: #aaa49b;
    font-family: "Montserrat", sans-serif;
    font-size: 11px;
    line-height: 16px;
}

.orders {
    min-width: 0;
    margin-bottom: 100px;
}

.orders-head {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding-bottom: 16px;
}

.orders-title {
    font-family: "Montserrat", sans-serif;
    font-weight: 600;
    font-size: 27px;
    line-height: 34px;
    letter-spacing: -0.7px;
    color: #f6f2eb;
}

.orders-table {
    width: 100%;
}

.orders-row {
    display: grid;
    min-height: 90px;
    grid-template-columns: 128px minmax(180px, 1fr) 145px 128px 96px;
    align-items: center;
    gap: 12px;
    padding-inline: 14px;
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

.orders-row-head .right {
    text-align: right;
}

.order-number {
    color: #cba686;
    font-family: "IBM Plex Mono", monospace;
    font-size: 13px;
    line-height: 19px;
}

.order-product {
    display: flex;
    min-width: 0;
    flex-direction: column;
    gap: 4px;
}

.order-product-name {
    font-family: "Montserrat", sans-serif;
    font-weight: 600;
    font-size: 14px;
    line-height: 20px;
    color: #f6f2eb;
}

.order-product-details {
    color: #aaa49b;
    font-family: "Montserrat", sans-serif;
    font-size: 12px;
    line-height: 17px;
}

.order-date {
    color: #aaa49b;
    font-family: "Montserrat", sans-serif;
    font-weight: 500;
    font-size: 13px;
    line-height: 18px;
}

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

.status-progress {
    color: #cba686;
}

.status-delivered {
    color: #b4c6af;
}

.order-total {
    font-family: "Montserrat", sans-serif;
    font-weight: 600;
    font-size: 14px;
    line-height: 20px;
    color: #f6f2eb;
    text-align: right;
    white-space: nowrap;
}
</style>