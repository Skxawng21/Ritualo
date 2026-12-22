<template>
  <header class="site-header">
    <div class="logo-block">
      <div class="logo">
        <img :src="base + 'logo.svg'" alt="Logo">
      </div>
      <div class="logo-text">
        <p class="logo-name">Stone Lab</p>
        <p class="logo-description mono">каменная / мастерская</p>
      </div>
    </div>
    <button class="menu-toggle" @click="menuOpen = !menuOpen" :aria-expanded="menuOpen ? 'true' : 'false'" aria-label="Меню">
      <span></span><span></span><span></span>
    </button>
    <nav class="main-nav" :class="{ open: menuOpen }" @click="menuOpen = false">
      <RouterLink to="/">Каталог</RouterLink>
      <RouterLink to="/cart">Корзина</RouterLink>
      <RouterLink to="/admin">Админ</RouterLink>
      <RouterLink to="/account">Аккаунт</RouterLink>
      <RouterLink to="/login">Вход</RouterLink>
    </nav>
  </header>
  <main>
    <RouterView />
  </main>
  <footer class="site-footer">
    <div class="footer-text">
      <p class="logo-name">STONE LAB</p>
      <p class="logo-description mono">каменная / мастерская</p>
    </div>
    <div>
      <p class="mono footer-txt">© STONE LAB / 2026</p>
    </div>
  </footer>
</template>

<script setup>
import { ref } from 'vue'
const menuOpen = ref(false)
const base = import.meta.env.BASE_URL
</script>

<style scoped>
.site-header {
  position: relative;
  gap: 16px;
  align-items: center;
  flex-wrap: wrap;
}
.logo-block {
  width: auto;
  min-width: 0;
}
.main-nav {
  display: flex;
  align-items: center;
  gap: 20px;
  flex-wrap: wrap;
  margin-left: auto;
}
.main-nav a {
  font-family: "Montserrat", sans-serif;
  font-size: 14px;
  font-weight: 500;
  color: #A9A49C;
  white-space: nowrap;
  transition: color .2s;
}
.main-nav a:hover,
.main-nav a.router-link-active {
  color: #CBA686;
}
.menu-toggle {
  display: none;
  margin-left: auto;
  width: 44px;
  height: 44px;
  padding: 10px;
  border: 1px solid #36332f;
  background: transparent;
  cursor: pointer;
  flex-direction: column;
  justify-content: center;
  gap: 5px;
}
.menu-toggle span {
  display: block;
  height: 2px;
  background: #F6F2EB;
  border-radius: 1px;
}
.site-footer {
  gap: 16px;
  flex-wrap: wrap;
}

@media (max-width: 900px) {
  .site-header {
    position: relative;
  }
  .menu-toggle {
    display: inline-flex;
  }
  .main-nav {
    display: none;
    position: absolute;
    top: calc(100% + 1px);
    left: 0;
    right: 0;
    width: auto;
    flex-direction: column;
    align-items: stretch;
    gap: 0;
    margin-left: 0;
    padding: 8px 0;
    background: #050505;
    border-bottom: 1px solid #292826;
    box-shadow: 0 14px 30px rgba(0, 0, 0, 0.45);
    z-index: 100;
    order: initial;
  }
  .main-nav.open {
    display: flex;
  }
  .main-nav a {
    display: block;
    width: 100%;
    padding: 13px 2px;
    font-size: 15px;
    border-bottom: 1px solid #1f1e1c;
  }
  .main-nav a:last-child {
    border-bottom: none;
  }
}
@media (max-width: 600px) {
  .site-header {
    padding: 14px 0;
  }
  .logo { width: 48px; height: 56px; }
  .logo-block { height: auto; align-items: center; }
  .logo-name { font-size: 18px; }
  .site-header .logo-description { display: none; }
  .site-footer {
    flex-direction: column;
    align-items: flex-start;
  }
}
</style>

