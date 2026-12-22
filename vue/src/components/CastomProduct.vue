<script setup>
const base = import.meta.env.BASE_URL
</script>

<template>
    <div class="crumbs">
        <RouterLink to="/" class="crumb-link">← Каталог</RouterLink>
        <div class="crumb-sep">/</div>
        <div class="crumb-now">Могила «Монолит»</div>
    </div>

    <div class="product-page">
        <section class="product-visual">
            <div class="view-switcher">
                <button type="button" class="view-btn active">2D</button>
                <button type="button" class="view-btn">3D</button>
            </div>
            <div class="stone-photo">
                <img  :src="base + 'monolit.png'"  alt="Образец чёрного камня для могилы «Монолит»" class="photo" />
            </div>
            <div class="photo-caption">
                <div>МОГИЛА «МОНОЛИТ»</div>
                <div class="photo-caption-side">ОБРАЗЕЦ / ЧЁРНЫЙ КАМЕНЬ</div>
            </div>

            <div class="selection">
                <div class="eyebrow">ВЫБРАННЫЕ ПАРАМЕТРЫ</div>
                <div class="summary-grid">
                    <div class="summary-item">
                        <div class="summary-label">Комплектация</div>
                        <div class="summary-value">Стандарт</div>
                    </div>
                    <div class="summary-item">
                        <div class="summary-label">Габариты</div>
                        <div class="summary-value">1000 × 500 × 80 мм</div>
                    </div>
                    <div class="summary-item">
                        <div class="summary-label">Фото</div>
                        <div class="summary-value">Средняя</div>
                    </div>
                    <div class="summary-item">
                        <div class="summary-label">Цвет</div>
                        <div class="summary-value">Чёрный</div>
                    </div>
                </div>
            </div>
        </section>

        <section class="configurator">
            <div class="config-label">Конфигурация могилы</div>
            <div class="rule"></div>

            <div class="color-section">
                <div class="selected-color">
                    <div class="selected-color-label">Цвет:</div>
                    <div class="selected-color-value">Чёрный</div>
                </div>
                <div class="color-options">
                    <div class="color-option">
                        <div class="color" style="background: #292725;"></div>
                    </div>
                    <div class="color-option">
                        <div class="color" style="background: #565351;"></div>
                    </div>
                    <div class="color-option">
                        <div class="color" style="background: #CBA686;"></div>
                    </div>
                    <div class="color-option">
                        <div class="color" style="background: #EFE9DF;"></div>
                    </div>
                </div>
            </div>

            <section class="form-section">
                <div class="section-title">
                    <div class="section-number">01</div>
                    <div>Данные для оформления</div>
                </div>

                <div class="form-row">
                    <label class="field field-wide">
                        <div class="field-label">ФИО</div>
                        <input type="text" class="field-input" placeholder="Фамилия Имя Отчество" />
                    </label>
                    <label class="field date-field">
                        <div class="field-label">Дата</div>
                        <input type="text" inputmode="numeric" class="field-input" placeholder="ДД.ММ.ГГГГ" />
                    </label>
                </div>

                <label class="field">
                    <div class="field-label">Фотография</div>
                    <div class="upload">
                        <div class="upload-arrow">↑</div>
                        <div class="upload-copy">
                            <div class="upload-strong">Выбрать фото</div>
                            <div class="upload-small">JPG или PNG</div>
                        </div>
                        <input type="file" accept=".jpg,.jpeg,.png,image/jpeg,image/png" class="file-input" />
                    </div>
                </label>

                <div class="field">
                    <div class="field-label">Размер фотографии</div>
                    <div class="option-grid photo-options">
                        <div class="choice">
                            <div class="choice-strong">Средняя</div>
                            <div class="choice-side">Включено</div>
                        </div>
                        <div class="choice">
                            <div class="choice-strong">Большая</div>
                            <div class="choice-side">+900 ₽</div>
                        </div>
                    </div>
                </div>
            </section>

            <section class="configuration-section">
                <div class="rule"></div>
                <div class="section-title">
                    <div class="section-number">02</div>
                    <div>Конфигурация могилы</div>
                </div>
                <div class="option-grid configuration-options">
                    <div class="choice config-choice selected">
                        <div class="choice-top">
                            <div class="choice-strong">Стандарт</div>
                            <div class="choice-price">6 490 ₽</div>
                        </div>
                        <div class="choice-small">1000 × 500 × 80 мм</div>
                    </div>
                    <div class="choice config-choice">
                        <div class="choice-top">
                            <div class="choice-strong">Компакт</div>
                            <div class="choice-price">5 690 ₽</div>
                        </div>
                        <div class="choice-small">800 × 400 × 50 мм</div>
                    </div>
                    <div class="choice config-choice">
                        <div class="choice-top">
                            <div class="choice-strong">Максимум</div>
                            <div class="choice-price">8 990 ₽</div>
                        </div>
                        <div class="choice-small">1200 × 600 × 100 мм</div>
                    </div>
                    <div class="choice config-choice">
                        <div class="choice-top">
                            <div class="choice-strong">Премиум</div>
                            <div class="choice-price">18 990 ₽</div>
                        </div>
                        <div class="choice-small">1200 × 600 × 100 мм</div>
                    </div>
                </div>
            </section>

            <div class="rule"></div>

            <section class="checkout">
                <div class="checkout-row">
                    <div class="qty">
                        <div class="qty-label">Количество</div>
                        <div class="qty-controls">
                            <button type="button" class="qty-btn" aria-label="Уменьшить количество">−</button>
                            <output class="qty-num">1</output>
                            <button type="button" class="qty-btn" aria-label="Увеличить количество">+</button>
                        </div>
                    </div>
                    <div class="total">
                        <div class="total-label">Итоговая цена</div>
                        <div class="total-sum">6 490 ₽</div>
                    </div>
                </div>
                <button class="add-to-cart">
                    <div class="add-text">Добавить в корзину</div>
                    <div class="add-arrow">→</div>
                </button>
            </section>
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
.crumb-link { font-family: "Montserrat", sans-serif; font-weight: 500; color: #cba686; text-decoration: none; }
.crumb-sep { font-family: "IBM Plex Mono", monospace; color: #aaa49b; }
.crumb-now { font-family: "Montserrat", sans-serif; font-weight: 500; color: #aaa49b; }

.product-page {
  display: grid;
  align-items: start;
  gap: 48px;
  grid-template-columns: minmax(0, 1.1fr) minmax(0, 0.9fr);
}
.product-visual, .configurator { min-width: 0; }
.view-switcher {
  display: flex;
  gap: 8px;
  margin-bottom: 12px;
}
.view-btn {
  min-width: 76px;
  min-height: 38px;
  padding: 8px 14px;
  border: 1px solid #413c36;
  background: #191816;
  color: #f6f2eb;
  font-family: "Montserrat", sans-serif;
  font-weight: 600;
  font-size: 13px;
  line-height: 18px;
  cursor: pointer;
  transition: border-color .2s, background-color .2s, color .2s;
}
.view-btn:hover { border-color: #cba686; }
.view-btn.active {
  background: #cba686;
  border-color: #cba686;
  color: #151210;
}

.stone-photo { aspect-ratio: 712 / 620; overflow: hidden; background: #6f665c; }
.photo { width: 100%; height: 100%; object-fit: cover; display: block; }
.photo-caption {
  min-height: 48px;
  padding: 10px 15px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 16px;
  background: #191816;
  color: #cba686;
  font-family: "IBM Plex Mono", monospace;
  font-size: 14px;
  line-height: 1.4;
  letter-spacing: 1px;
  flex-wrap: wrap;
}
.photo-caption-side { color: #aaa49b; font-size: 11px; letter-spacing: 0.55px; text-align: right; }

.selection { margin-top: 21px; padding: 18px 20px; background: #191816; }
.eyebrow, .config-label {
  margin: 0 0 16px;
  color: #cba686;
  font-family: "IBM Plex Mono", monospace;
  font-size: 13px;
  line-height: 15px;
  letter-spacing: 0.9px;
}
.summary-grid { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 18px; }
.summary-item { display: flex; flex-direction: column; gap: 6px; min-width: 0; }
.summary-label { color: #aaa49b; font-family: "Montserrat", sans-serif; font-size: 11px; line-height: 15px; }
.summary-value { color: #f6f2eb; font-family: "Montserrat", sans-serif; font-weight: 600; font-size: 13px; line-height: 17px; word-break: break-word; }

.configurator { display: flex; flex-direction: column; gap: 16px; }
.config-label { margin: 0; letter-spacing: 1.3px; }
.rule { width: 100%; height: 1px; background: #36332f; }
.color-section { display: flex; flex-direction: column; align-items: flex-start; gap: 9px; }
.selected-color { display: flex; align-items: baseline; gap: 5px; font-family: "Montserrat", sans-serif; font-size: 14px; line-height: 19px; color: #f6f2eb; flex-wrap: wrap; }
.selected-color-label { font-weight: 600; }
.selected-color-value { color: #cba686; }
.color-options { display: flex; gap: 9px; flex-wrap: wrap; }
.color-option {
  position: relative; width: 46px; height: 44px; display: flex; align-items: center; justify-content: center;
  background: #191816; border: 1px solid #36332f; cursor: pointer;
}
.color-option:hover{ border-color: #cba686; box-shadow: inset 0 0 0 1px #cba686; }
.color { width: 26px; height: 26px; border-radius: 50%; }

.form-section, .configuration-section { display: flex; flex-direction: column; gap: 13px; }
.configuration-section { gap: 10px; }
.section-title { display: flex; align-items: center; gap: 10px; color: #f6f2eb; font-family: "Montserrat", sans-serif; font-weight: 600; font-size: 18px; line-height: 24px; }
.section-number { color: #cba686; font-family: "IBM Plex Mono", monospace; font-weight: 400; font-size: 11px; line-height: 16px; letter-spacing: 1px; }
.form-row { display: flex; gap: 12px; }
.field { min-width: 0; display: flex; flex-direction: column; gap: 6px; }
.field-wide { flex: 1; }
.date-field { width: 180px; flex: none; }
.field-label { color: #f6f2eb; font-family: "Montserrat", sans-serif; font-weight: 600; font-size: 12px; line-height: 16px; }
.field-input {
  width: 100%; min-height: 41px; padding: 10px 12px; border: 1px solid #413c36; border-radius: 0; background: #191816;
  color: #f6f2eb; font-family: "Montserrat", sans-serif; font-size: 13px; line-height: 18px; outline: none;
}
.field-input::placeholder { color: #aaa49b; opacity: 1; }
.field-input:focus { border-color: #cba686; }
.upload {
  position: relative; width: 100%; min-height: 57px; padding: 10px 13px; display: flex; align-items: center; gap: 10px;
  overflow: hidden; border: 1px dashed #413c36; background: #191816; color: #f6f2eb; cursor: pointer;
}
.upload:hover { border-color: #cba686; }
.upload-arrow { color: #cba686; font-family: "Montserrat", sans-serif; font-weight: 600; font-size: 20px; line-height: 24px; flex-shrink: 0; }
.upload-copy { min-width: 0; display: flex; flex-direction: column; gap: 2px; }
.upload-strong { overflow: hidden; font-family: "Montserrat", sans-serif; font-weight: 600; font-size: 13px; line-height: 17px; text-overflow: ellipsis; white-space: nowrap; }
.upload-small { color: #aaa49b; font-family: "Montserrat", sans-serif; font-size: 10px; line-height: 13px; }
.file-input { display: none; }
.option-grid { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 12px; }
.choice {
  position: relative; min-width: 0; min-height: 42px; padding: 10px 12px; display: flex; align-items: center; justify-content: space-between;
  gap: 10px; border: 1px solid #413c36; background: #191816; color: #f6f2eb; cursor: pointer;
}
.choice:hover { border-color: #cba686; box-shadow: inset 0 0 0 1px #cba686; }
.choice-strong { font-family: "Montserrat", sans-serif; font-weight: 600; font-size: 13px; line-height: 18px; }
.choice-side { color: #cba686; font-family: "Montserrat", sans-serif; font-size: 11px; line-height: 16px; white-space: nowrap; }
.choice.selected .choice-side { color: #aaa49b; }
.configuration-options { row-gap: 12px; }
.config-choice { min-height: 65px; padding: 10px 12px; flex-direction: column; align-items: stretch; justify-content: center; gap: 5px; }
.choice-top { width: 100%; display: flex; align-items: center; justify-content: space-between; gap: 10px; }
.choice-price { color: #cba686; font-family: "Montserrat", sans-serif; font-weight: 600; font-size: 12px; line-height: 16px; white-space: nowrap; }
.choice-small { color: #aaa49b; font-family: "Montserrat", sans-serif; font-size: 11px; line-height: 15px; }

.checkout { display: flex; flex-direction: column; gap: 10px; }
.checkout-row { display: flex; align-items: flex-end; justify-content: space-between; gap: 16px; flex-wrap: wrap; }
.qty { display: flex; flex-direction: column; gap: 7px; }
.qty-label { font-family: "Montserrat", sans-serif; font-weight: 500; font-size: 12px; line-height: 16px; color: #aaa49b; }
.qty-controls { display: flex; border: 1px solid #36332f; background: #191816; width: fit-content; }
.qty-btn {
  display: flex; height: 39px; width: 43px; align-items: center; justify-content: center; background: transparent; border: none;
  font-family: "Montserrat", sans-serif; font-weight: 500; font-size: 20px; line-height: 24px; color: #f6f2eb; transition: background-color 150ms ease; cursor: pointer;
}
.qty-btn:hover { background: #292826; }
.qty-num { display: flex; height: 39px; width: 43px; align-items: center; justify-content: center; font-family: "Montserrat", sans-serif; font-weight: 600; font-size: 15px; line-height: 20px; color: #f6f2eb; }
.total { display: flex; flex-direction: column; align-items: flex-end; gap: 3px; margin-left: auto; }
.total-label { color: #aaa49b; font-family: "Montserrat", sans-serif; font-size: 12px; line-height: 16px; }
.total-sum { color: #f6f2eb; font-family: "Montserrat", sans-serif; font-weight: 600; font-size: clamp(24px, 4vw, 30px); line-height: 1.2; letter-spacing: -0.5px; }
.add-to-cart {
  width: 100%; min-height: 52px; padding: 14px 15px; display: flex; align-items: center; justify-content: space-between; gap: 12px;
  background: #cba686; color: #151210; cursor: pointer; border: none;
}
.add-to-cart:hover { background: #dfbd9e; }
.add-text { font-family: "Montserrat", sans-serif; font-weight: 700; font-size: 15px; line-height: 20px; text-align: left; }
.add-arrow { font-family: "Montserrat", sans-serif; font-weight: 700; font-size: 20px; line-height: 25px; flex-shrink: 0; }

@media (max-width: 1100px) {
  .product-page { grid-template-columns: 1fr; gap: 28px; }
}
@media (max-width: 700px) {
  .summary-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); }
  .form-row { flex-direction: column; }
  .date-field { width: 100%; }
  .option-grid { grid-template-columns: 1fr; }
  .total { align-items: flex-start; margin-left: 0; }
}
@media (max-width: 420px) {
  .summary-grid { grid-template-columns: 1fr; }
  .selection { padding: 16px; }
}
</style>