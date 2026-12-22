<template>
    <div class="slider">
        <div class="slider-text">
            <p class="mono slider-company-name">STONE LAB / МЕМОРИАЛЬНЫЕ ИЗДЕЛИЯ</p>
            <h1 class="slider-title">Памятники из искусственного камня</h1>
            <p class="slider-description">Надгробные плиты, мемориальные таблички и мавзолеи. Выберите модель, размер и расцветку.</p>
            <button class="slider-button">Смотреть каталог →</button>
        </div>
        <div class="slider-img">
            <img :src="base + 'slider-hero.png'" alt="Stone Lab">
        </div>
    </div>
    <div class="category">
        <p class="mono">01 / ФАКТУРА ИСКУССТВЕННОГО КАМНЯ</p>
        <p class="mono beige">STONE LAB</p>
    </div>
    <h1 class="section-class">Каталог</h1>
    <div class="section-catalog">

        <RouterLink to="/product" tag="div" class="product-card">
            <div class="product-img">
                <img :src="base + 'monolit.png'" alt="«Монолит»">
            </div>
            <div class="product-info">
                <div class="product-name">
                    <span class="name">Могила «Монолит»</span>
                    <span class="price">6 490 ₽</span>
                </div>
                <p class="description">Массивный каменный монолит над захоронением</p>
                <div style="display: flex; gap: 5px;">
                    <div class="round round1"></div>
                    <div class="round round2"></div>
                    <div class="round round3"></div>
                    <div class="round round4"></div>
                </div>
            </div>
        </RouterLink>
        <RouterLink to="/castom" tag="div" class="product-card">
            <div class="product-img">
                <img :src="base + 'monolit.png'" alt="«Монолит»">
            </div>
            <div class="product-info">
                <div class="product-name">
                    <span class="name">Могила «Монолит»</span>
                    <span class="price">6 490 ₽</span>
                </div>
                <p class="description">Массивный каменный монолит над захоронением</p>
                <div style="display: flex; gap: 5px;">
                    <div class="round round1"></div>
                    <div class="round round2"></div>
                    <div class="round round3"></div>
                    <div class="round round4"></div>
                </div>
            </div>
        </RouterLink>
        <RouterLink to="/product" tag="div" class="product-card">
            <div class="product-img">
                <img :src="base + 'monolit.png'" alt="«Монолит»">
            </div>
            <div class="product-info">
                <div class="product-name">
                    <span class="name">Могила «Монолит»</span>
                    <span class="price">6 490 ₽</span>
                </div>
                <p class="description">Массивный каменный монолит над захоронением</p>
                <div style="display: flex; gap: 5px;">
                    <div class="round round1"></div>
                    <div class="round round2"></div>
                    <div class="round round3"></div>
                    <div class="round round4"></div>
                </div>
            </div>
        </RouterLink>
        <RouterLink to="/product" tag="div" class="product-card">
            <div class="product-img">
                <img :src="base + 'monolit.png'" alt="«Монолит»">
            </div>
            <div class="product-info">
                <div class="product-name">
                    <span class="name">Могила «Монолит»</span>
                    <span class="price">6 490 ₽</span>
                </div>
                <p class="description">Массивный каменный монолит над захоронением</p>
                <div style="display: flex; gap: 5px;">
                    <div class="round round1"></div>
                    <div class="round round2"></div>
                    <div class="round round3"></div>
                    <div class="round round4"></div>
                </div>
            </div>
        </RouterLink>
        <RouterLink to="/product" tag="div" class="product-card">
            <div class="product-img">
                <img :src="base + 'monolit.png'" alt="«Монолит»">
            </div>
            <div class="product-info">
                <div class="product-name">
                    <span class="name">Могила «Монолит»</span>
                    <span class="price">6 490 ₽</span>
                </div>
                <p class="description">Массивный каменный монолит над захоронением</p>
                <div style="display: flex; gap: 5px;">
                    <div class="round round1"></div>
                    <div class="round round2"></div>
                    <div class="round round3"></div>
                    <div class="round round4"></div>
                </div>
            </div>
        </RouterLink>
        <RouterLink to="/product" tag="div" class="product-card">
            <div class="product-img">
                <img :src="base + 'monolit.png'" alt="«Монолит»">
            </div>
            <div class="product-info">
                <div class="product-name">
                    <span class="name">Могила «Монолит»</span>
                    <span class="price">6 490 ₽</span>
                </div>
                <p class="description">Массивный каменный монолит над захоронением</p>
                <div style="display: flex; gap: 5px;">
                    <div class="round round1"></div>
                    <div class="round round2"></div>
                    <div class="round round3"></div>
                    <div class="round round4"></div>
                </div>
            </div>
        </RouterLink>
    </div>
</template>
<style scoped>
.slider{
    width: 100%;
    background: #191816;
    display: flex;
    align-items: stretch;
}
.slider-text{
    width: 45%;
    padding: 40px;
    display: flex;
    flex-direction: column;
    gap: 24px;
    min-width: 0;
}
.slider-img{
    width: 55%;
    min-width: 0;
}
.slider-img img{
    width: 100%;
    height: 100%;
    object-fit: cover;
    display: block;
}
.slider-company-name{
    color: var(--bg);
    font-size: 13px;
    letter-spacing: 0.5px;
}
.slider-title{
    font-weight: 700;
    font-size: clamp(32px, 5vw, 75px);
    line-height: 1.05;
    margin: 0px;
    color: #F6F2EB;
}
.slider-description{
    font-weight: 500;
    font-size: 20px;
    color: var(--g);
    line-height: 1.6;
    margin: 0;
}
.slider-button{
    width: fit-content;
    max-width: 100%;
    min-height: 56px;
    padding: 14px 24px;
    border-radius: 0px;
    border: none;
    font-weight: 600;
    font-size: 16px;
    background: var(--bg);
    color: var(--b);
    transition: .3s;
    cursor: pointer;
    font-family: "Montserrat", sans-serif;
}
.slider-button:hover{
    background: #aa896c;
}
.beige{
    color: var(--bg);
}
.category{
    display: flex;
    justify-content: space-between;
    gap: 16px;
    margin-top: 24px;
    flex-wrap: wrap;
}
.section-class{
    font-size: clamp(36px, 6vw, 70px);
    font-weight: 700;
    color: #F6F2EB;
    margin: 10px 0 24px;
    line-height: 1.1;
}

@media (max-width: 1100px) {
    .slider-text { padding: 28px; width: 50%; }
    .slider-img { width: 50%; }
    .slider-description { font-size: 17px; }
}
@media (max-width: 800px) {
    .slider { flex-direction: column; }
    .slider-text, .slider-img { width: 100%; }
    .slider-img { height: 320px; }
    .slider-text { padding: 24px; gap: 18px; }
    .slider-button { width: 100%; }
}
@media (max-width: 480px) {
    .slider-text { padding: 20px; }
    .slider-img { height: 240px; }
    .slider-description { font-size: 15px; line-height: 1.6; }
    .category { flex-direction: column; align-items: flex-start; }
}
</style>
<script setup>
const base = import.meta.env.BASE_URL
</script>
