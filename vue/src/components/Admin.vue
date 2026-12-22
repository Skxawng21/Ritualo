<script setup>
const base = import.meta.env.BASE_URL
</script>

<template>
    <div class="crumbs">
        <RouterLink to="/" class="crumb-link">← Каталог</RouterLink>
        <div class="crumb-sep">/</div>
        <div class="crumb-now">Панель администратора</div>
    </div>

    <div class="admin-header">
        <div class="admin-head">
            <div class="admin-title">Управление товарами</div>
            <div class="add-btn">Добавить товар ↓</div>
        </div>
        <div class="admin-note">Добавляйте новые позиции и обновляйте карточки в каталоге Stone Lab.</div>
    </div>


    <div class="workspace">
        <section class="sidebar">
            <div class="side-head">
                <div class="side-title">Товары каталога</div>
                <div class="side-count">3 ПОЗИЦИИ</div>
            </div>

            <input type="search" class="side-search" placeholder="Найти по названию" aria-label="Найти по названию" />

            <div class="product-list">
                <div class="product selected">
                    <div class="thumb monolith" :style="{ backgroundImage: `url(${base}monolit.png)` }"></div>
                    <div class="product-meta">
                        <div class="product-name">Могила «Монолит»</div>
                        <div class="product-price">6 490 ₽</div>
                    </div>
                    <div class="status">Выбран</div>
                </div>
                <div class="product">
                    <div class="thumb plate" :style="{ backgroundImage: `url(${base}monolit.png)` }"></div>
                    <div class="product-meta">
                        <div class="product-name">Мемориальная табличка «Пласт»</div>
                        <div class="product-price">3 690 ₽</div>
                    </div>
                    <div class="status">Править</div>
                </div>
                <div class="product">
                    <div class="thumb contour" :style="{ backgroundImage: `url(${base}monolit.png)` }"></div>
                    <div class="product-meta">
                        <div class="product-name">Мавзолей «Контур»</div>
                        <div class="product-price">5 490 ₽</div>
                    </div>
                    <div class="status">Править</div>
                </div>
            </div>
        </section>

        <form class="panel">
            <div class="panel-head">
                <div class="panel-title">Редактирование товара</div>
                <div class="panel-count">МОДЕЛЬ 01</div>
            </div>

            <div class="form-grid">
                <div class="fields">
                    <label class="field">
                        <div class="field-label">Название товара *</div>
                        <input name="title" class="field-input" value="Могила «Монолит»" />
                    </label>

                    <div class="row">
                        <label class="field">
                            <div class="field-label">Категория *</div>
                            <input name="category" class="field-input" value="Надгробия" required />
                        </label>
                        <label class="field">
                            <div class="field-label">Цена, ₽ *</div>
                            <input name="price" class="field-input" inputmode="numeric" value="6 490" required />
                        </label>
                    </div>

                    <label class="field">
                        <div class="field-label">Описание</div>
                        <textarea name="description"
                            class="field-input field-textarea">Массивный каменный монолит над захоронением</textarea>
                    </label>

                    <div class="field">
                        <div class="field-label">Доступные цвета</div>
                        <div class="colors">
                            <label class="chip" style="--swatch:#171717">
                                <input type="checkbox" name="colors" value="black" class="visually-hidden" checked />
                                <i class="dot"></i>Чёрный
                            </label>
                            <label class="chip" style="--swatch:#595959">
                                <input type="checkbox" name="colors" value="graphite" class="visually-hidden" checked />
                                <i class="dot"></i>Графит
                            </label>
                            <label class="chip" style="--swatch:#c29a75">
                                <input type="checkbox" name="colors" value="sand" class="visually-hidden" checked />
                                <i class="dot"></i>Песочный
                            </label>
                            <label class="chip" style="--swatch:#e6ddcb">
                                <input type="checkbox" name="colors" value="milk" class="visually-hidden" checked />
                                <i class="dot"></i>Молочный
                            </label>
                        </div>
                    </div>
                </div>

                <div class="photo-col">
                    <div class="photo-title">Фото товара</div>
                    <div class="preview monolith"></div>
                    <label class="replace-btn">
                        Заменить фото ↑
                        <input type="file" name="photo" accept="image/jpeg,image/png" class="visually-hidden" />
                    </label>
                </div>
            </div>

            <div class="actions">
                <button type="button" class="act-btn">Удалить</button>
                <button type="reset" class="act-btn">Отменить</button>
                <button type="button" class="act-btn primary">Сохранить изменения →</button>
            </div>
        </form>
    </div>

    <section class="new-block">
        <div class="new-title">Новый товар</div>
        <div class="new-note">Заполните карточку и добавьте фотографию перед публикацией.</div>

        <form class="panel">
            <div class="form-grid">
                <div class="fields">
                    <div class="row row-three">
                        <label class="field">
                            <div class="field-label">Название товара *</div>
                            <input name="title" class="field-input" placeholder="Введите название" required />
                        </label>
                        <label class="field">
                            <div class="field-label">Категория *</div>
                            <input name="category" class="field-input" placeholder="Выберите категорию"
                                list="categories" required />
                            <datalist id="categories">
                                <option value="Надгробия"></option>
                                <option value="Мемориальные таблички"></option>
                                <option value="Мавзолеи"></option>
                            </datalist>
                        </label>
                        <label class="field">
                            <div class="field-label">Цена, ₽ *</div>
                            <input name="price" type="number" min="0" class="field-input" placeholder="Укажите цену"
                                required />
                        </label>
                    </div>

                    <label class="field">
                        <div class="field-label">Описание</div>
                        <textarea name="description" class="field-input field-textarea"
                            placeholder="Опишите материал и особенности модели"></textarea>
                    </label>

                    <div class="field">
                        <div class="field-label">Доступные цвета</div>
                        <div class="colors">
                            <label class="chip" style="--swatch:#171717">
                                <input type="checkbox" name="colors" value="black" class="visually-hidden" />
                                <i class="dot"></i>Чёрный
                            </label>
                            <label class="chip" style="--swatch:#595959">
                                <input type="checkbox" name="colors" value="graphite" class="visually-hidden" />
                                <i class="dot"></i>Графит
                            </label>
                            <label class="chip" style="--swatch:#c29a75">
                                <input type="checkbox" name="colors" value="sand" class="visually-hidden" />
                                <i class="dot"></i>Песочный
                            </label>
                            <label class="chip" style="--swatch:#e6ddcb">
                                <input type="checkbox" name="colors" value="milk" class="visually-hidden" />
                                <i class="dot"></i>Молочный
                            </label>
                        </div>
                    </div>
                </div>

                <div class="photo-col">
                    <div class="photo-title">Фото товара</div>
                    <label class="upload">
                        <div class="upload-icon">↑</div>
                        <div>Выбрать фото</div>
                        <div class="upload-note">JPG или PNG</div>
                        <input type="file" name="photo" accept="image/jpeg,image/png" class="visually-hidden" />
                    </label>
                </div>
            </div>

            <div class="actions">
                <div class="note">* Обязательные поля</div>
                <button type="button" class="act-btn">Сохранить черновик</button>
                <button type="button" class="act-btn primary">Опубликовать товар →</button>
            </div>
        </form>
    </section>
</template>

<style scoped>
a { text-decoration: none; }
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
.admin-header{ border-bottom: 1px solid #292826; margin-bottom: 30px; }
.admin-head {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
}
.admin-title {
    font-family: "Montserrat", sans-serif;
    font-weight: 700;
    font-size: clamp(32px, 5vw, 52px);
    line-height: 1.1;
    letter-spacing: -1.5px;
    color: #f6f2eb;
}
.add-btn {
    display: inline-flex;
    align-items: center;
    gap: 12px;
    min-height: 44px;
    padding: 10px 20px;
    background: #cba686;
    border: 1px solid #cba686;
    color: #17110c;
    font-family: "Montserrat", sans-serif;
    font-weight: 600;
    font-size: 13px;
    cursor: pointer;
}
.admin-note {
    color: #aaa49b;
    font-family: "Montserrat", sans-serif;
    font-size: 14px;
    line-height: 20px;
    margin: 14px 0 20px;
}

.workspace {
    display: grid;
    grid-template-columns: minmax(0, 1fr) minmax(0, 1.8fr);
    gap: 32px;
    align-items: start;
}
.sidebar { min-width: 0; }
.side-head {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    margin-bottom: 12px;
    flex-wrap: wrap;
}
.side-title {
    font-family: "Montserrat", sans-serif;
    font-weight: 600;
    font-size: 24px;
    line-height: 1.2;
    color: #f6f2eb;
}
.side-count {
    color: #cba686;
    font-family: "IBM Plex Mono", monospace;
    font-size: 11px;
    letter-spacing: 0.12em;
}
.side-search {
    width: 100%;
    min-height: 42px;
    padding: 10px 12px;
    background: #131210;
    border: 1px solid #35302a;
    color: #f6f2eb;
    font-family: "Montserrat", sans-serif;
    font-size: 13px;
    outline: none;
}
.side-search::placeholder { color: #afa59b; }
.side-search:focus { border-color: #cba686; }
.product-list { display: grid; gap: 10px; margin-top: 12px; }
.product {
    display: flex;
    align-items: center;
    gap: 12px;
    min-height: 84px;
    padding: 12px;
    background: #1b1917;
    border: 1px solid transparent;
    min-width: 0;
}
.product.selected { border-color: #806751; }
.thumb {
    flex: 0 0 58px;
    height: 58px;
    background-color: #3a3836;
    background-position: center;
    background-size: cover;
    border: 5px solid #aaa4a8;
}
.monolith {}
.plate { background-color: #60645c; }
.contour { background-color: #704542; }
.product-meta { min-width: 0; flex: 1; }
.product-name {
    font-family: "Montserrat", sans-serif;
    font-weight: 600;
    font-size: 14px;
    color: #f6f2eb;
    line-height: 1.35;
}
.product-price { color: #aaa49b; font-family: "Montserrat", sans-serif; font-size: 12px; margin-top: 4px; }
.status { margin-left: auto; color: #cba686; font-family: "Montserrat", sans-serif; font-size: 12px; white-space: nowrap; flex-shrink: 0; }

.panel { min-width: 0; padding: 24px; background: #1b1917; }
.panel-head {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    padding-bottom: 16px;
    margin-bottom: 16px;
    border-bottom: 1px solid #35302a;
    flex-wrap: wrap;
}
.panel-title {
    font-family: "Montserrat", sans-serif;
    font-weight: 600;
    font-size: 24px;
    line-height: 1.2;
    color: #f6f2eb;
}
.panel-count { color: #cba686; font-family: "IBM Plex Mono", monospace; font-size: 11px; letter-spacing: 0.12em; }

.form-grid { display: grid; grid-template-columns: minmax(0, 1fr) minmax(160px, 220px); gap: 24px; }
.fields { display: grid; gap: 12px; min-width: 0; }
.row { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 12px; }
.row-three { grid-template-columns: repeat(3, minmax(0, 1fr)); }
.field { display: grid; gap: 6px; min-width: 0; font-family: "Montserrat", sans-serif; font-size: 12px; color: #f6f2eb; }
.field-label { font-family: "Montserrat", sans-serif; font-size: 12px; color: #f6f2eb; padding: 0; margin: 0; }
.field-input {
    width: 100%;
    min-width: 0;
    min-height: 42px;
    padding: 10px 12px;
    background: #131210;
    border: 1px solid #35302a;
    border-radius: 0;
    color: #f6f2eb;
    font-family: "Montserrat", sans-serif;
    font-size: 13px;
    outline: none;
}
.field-input::placeholder { color: #afa59b; }
.field-input:focus { border-color: #cba686; }
.field-textarea { min-height: 90px; resize: vertical; }

.colors { display: flex; flex-wrap: wrap; gap: 6px; }
.chip {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    min-height: 30px;
    padding: 4px 8px;
    border: 1px solid #35302a;
    background: #131210;
    font-family: "Montserrat", sans-serif;
    font-size: 11px;
    color: #f6f2eb;
    cursor: pointer;
}
.chip:has(input:checked) { border-color: #cba686; }
.dot { width: 10px; height: 10px; border-radius: 50%; background: var(--swatch); border: 1px solid #ffffff38; display: inline-block; flex-shrink: 0; }
.visually-hidden {
    position: absolute; width: 1px; height: 1px; padding: 0; overflow: hidden;
    clip-path: inset(50%); white-space: nowrap; border: 0;
}

.photo-col { min-width: 0; }
.photo-title { display: block; font-family: "Montserrat", sans-serif; font-size: 12px; color: #f6f2eb; margin-bottom: 8px; }
.preview {
    aspect-ratio: 1 / 1;
    background-color: #3a3836;
    background-position: center;
    background-size: cover;
    border: 10px solid #3a3836;
}
.replace-btn {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 10px;
    width: 100%;
    min-height: 44px;
    margin-top: 8px;
    padding: 10px 12px;
    background: #131210;
    border: 1px solid #35302a;
    color: #f6f2eb;
    font-family: "Montserrat", sans-serif;
    font-size: 13px;
    cursor: pointer;
    position: relative;
}
.upload {
    position: relative;
    display: grid;
    place-content: center;
    justify-items: center;
    gap: 6px;
    min-height: 160px;
    padding: 16px;
    background: #131210;
    border: 1px dashed #806751;
    color: #cba686;
    font-family: "Montserrat", sans-serif;
    font-size: 13px;
    cursor: pointer;
    text-align: center;
}
.upload-icon { font-size: 22px; }
.upload-note { color: #afa59b; font-size: 12px; }

.actions {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: flex-end;
    gap: 12px;
    padding-top: 16px;
    margin-top: 16px;
    border-top: 1px solid #35302a;
}
.act-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 12px;
    min-height: 44px;
    padding: 10px 14px;
    border: 1px solid #35302a;
    background: #131210;
    color: #f6f2eb;
    font-family: "Montserrat", sans-serif;
    font-size: 13px;
    cursor: pointer;
}
.act-btn:hover { border-color: #cba686; }
.act-btn.primary { background: #cba686; border-color: #cba686; color: #17110c; }
.note { margin-right: auto; color: #aaa49b; font-family: "Montserrat", sans-serif; font-size: 12px; }
.new-block { margin-top: 48px; }
.new-title {
    font-family: "Montserrat", sans-serif;
    font-weight: 700;
    font-size: clamp(24px, 4vw, 31px);
    line-height: 1.2;
    color: #f6f2eb;
    margin-bottom: 5px;
}
.new-note { color: #aaa49b; font-family: "Montserrat", sans-serif; font-size: 14px; margin-bottom: 16px; line-height: 1.5; }

@media (max-width: 1100px) {
    .workspace { grid-template-columns: 1fr; }
}
@media (max-width: 900px) {
    .form-grid { grid-template-columns: 1fr; }
    .photo-col { max-width: 320px; }
}
@media (max-width: 700px) {
    .row, .row-three { grid-template-columns: 1fr; }
    .actions { justify-content: stretch; }
    .act-btn { width: 100%; }
    .note { width: 100%; margin-right: 0; }
}
@media (max-width: 520px) {
    .panel { padding: 16px; }
    .product { flex-wrap: wrap; }
    .status { margin-left: 0; width: 100%; padding-left: 70px; }
}
</style>