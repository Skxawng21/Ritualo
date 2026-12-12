<template>
    <div class="slider">
        <div class="slider-text">
            <p class="mono slider-company-name">STONE LAB / МЕМОРИАЛЬНЫЕ ИЗДЕЛИЯ</p>
            <h1 class="slider-title">Памятники из искусственного камня</h1>
            <p class="slider-description">Надгробные плиты, мемориальные таблички и мавзолеи. Выберите модель, размер и расцветку.</p>
            <button class="slider-button">Смотреть каталог →</button>
        </div>
        <div class="slider-img">
            <img src="../../public/Крупный план искусственного камня.png">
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
                <img src="/«Монолит».png" alt="монолит">
            </div>
            <div class="product-info">
                <div class="product-name">
                    <span class="name">Могила «Монолит»</span>
                    <sapn class="price">6 490 ₽</sapn>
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
                <img src="/«Монолит».png" alt="монолит">
            </div>
            <div class="product-info">
                <div class="product-name">
                    <span class="name">Могила «Монолит»</span>
                    <sapn class="price">6 490 ₽</sapn>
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
                <img src="/«Монолит».png" alt="монолит">
            </div>
            <div class="product-info">
                <div class="product-name">
                    <span class="name">Могила «Монолит»</span>
                    <sapn class="price">6 490 ₽</sapn>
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
                <img src="/«Монолит».png" alt="монолит">
            </div>
            <div class="product-info">
                <div class="product-name">
                    <span class="name">Могила «Монолит»</span>
                    <sapn class="price">6 490 ₽</sapn>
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
                <img src="/«Монолит».png" alt="монолит">
            </div>
            <div class="product-info">
                <div class="product-name">
                    <span class="name">Могила «Монолит»</span>
                    <sapn class="price">6 490 ₽</sapn>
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
                <img src="/«Монолит».png" alt="монолит">
            </div>
            <div class="product-info">
                <div class="product-name">
                    <span class="name">Могила «Монолит»</span>
                    <sapn class="price">6 490 ₽</sapn>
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
}
.slider-text{
    width: 45%;
    padding: 40px;
    display: flex;
    flex-direction: column;
    gap: 30px;
}
.slider-img{
    width: 55%;
}
.slider-img img{
    width: 100%;
    height: 100%;
}
.slider-company-name{
    color: var(--bg);
}
.slider-title{
    font-weight: bold;
    font-size: 75px;
    line-height: 70px;
    margin: 0px;
}
.slider-description{
    font-weight: 500;
    font-size: 24px;
    color: var(--g);
    line-height: 35px;
}
.slider-button{
    width: 230px;
    height: 60px;
    border-radius: 0px;
    border: none;
    font-weight: 600px;
    font-size: 18px;
    background: var(--bg);
    color: var(--b);
    transition: .3s;
}
.slider-button :hover{
    background: #aa896c;
}
.beige{
    color: var(--bg);
}
.category{
    display: flex;
    justify-content: space-between;
    margin-top: 20px;
}
.section-class{
    font-size: 70px;
    font-weight: bold;
}

</style>