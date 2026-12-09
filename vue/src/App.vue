<template>
  <header>
    <div class="logo-block">
      <div class="logo">
        <img src="../public/logo.svg" alt="Logo">
      </div>
      <div class="logo-text">
        <p class="logo-name">STONE LAB</p>
        <p class="logo-description mono">НАДГРОБИЯ / ПАМЯТНИКИ</p>
      </div>
    </div>
    <div>
      <RouterLink to="/product">Продукт</RouterLink>
      <RouterLink to="/cart">Корзина</RouterLink>
      <RouterLink to="/admin">Админ</RouterLink>
    </div>
  </header>
  <main>
    <RouterView />
  </main>
  <footer>
    <div class="footer-text">
        <p class="logo-name">STONE LAB</p>
        <p class="logo-description mono">НАДГРОБИЯ / ПАМЯТНИКИ</p>
      </div>
      <div>
        <p class="mono footer-txt">© STONE LAB  /  2026</p>
      </div>
  </footer>
</template>
