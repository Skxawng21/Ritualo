<template>
    <div class="crumbs">
        <RouterLink to="/" class="crumb-link">← Каталог</RouterLink>
        <div class="crumb-sep">/</div>
        <div class="crumb-now">Вход в аккаунт</div>
    </div>

    <section class="login">
        <div class="eyebrow">STONE LAB / АККАУНТ</div>
        <div class="login-title">Регистрация</div>
        <div class="intro">Создайте аккаунт, чтобы отслеживать свои заказы.</div>

        <form class="form" action="/login" method="post">
            <div class="fields">
                <label class="field">
                    <div class="field-label">Имя и фамилия</div>
                    <input
                        name="name"
                        type="text"
                        autocomplete="username"
                        placeholder="Введите имя и фамилию"
                        class="field-input"
                        required
                    />
                </label>
                <label class="field">
                    <div class="field-label">Электронная почта</div>
                    <input
                        name="email"
                        type="email"
                        autocomplete="username"
                        placeholder="name@example.ru"
                        class="field-input"
                        required
                    />
                </label>
                <label class="field">
                    <div class="field-label">Пароль</div>
                    <input
                        name="password"
                        type="password"
                        autocomplete="current-password"
                        placeholder="Введите пароль"
                        class="field-input"
                        required
                    />
                </label>
                <label class="field">
                    <div class="field-label">Повторите пароль</div>
                    <input
                        name="password"
                        type="password"
                        autocomplete="current-password"
                        placeholder="Введите пароль ещё раз"
                        class="field-input"
                        required
                    />
                </label>
            </div>

            <button class="submit" type="submit">
                Создать аккаунт
                <span class="arrow" aria-hidden="true">→</span>
            </button>

            <div class="signup">
                <div class="signup-text">Нет аккаунта?</div>
                <RouterLink to="/login" class="signup-link">Войти</RouterLink>
            </div>
        </form>
    </section>
</template>

<style scoped>
a{
    text-decoration: none;
}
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
  color: #AAA49B;
}

.crumb-now {
  font-family: "Montserrat", sans-serif;
  font-weight: 500;
  color: #aaa49b;
}

.login {
  max-width: 512px;
  margin-inline: auto;
}

.eyebrow {
  margin-bottom: 10px;
  color: #cba686;
  font-family: "IBM Plex Mono", monospace;
  font-size: 11px;
  line-height: 16px;
  letter-spacing: 1px;
}

.login-title {
  margin-bottom: 10px;
  font-family: "Montserrat", sans-serif;
  font-weight: 700;
  font-size: 52px;
  line-height: 1.173;
  letter-spacing: -0.044em;
  color: #f6f2eb;
}

.intro {
  color: #aaa49b;
  font-family: "Montserrat", sans-serif;
  font-weight: 500;
  font-size: 15px;
  line-height: 22px;
}

.form {
  margin-top: 28px;
  padding: 28px 32px 26px;
  background: #191816;
}

.fields {
  display: grid;
  gap: 16px;
}

.field {
  display: grid;
  gap: 7px;
}

.field-label {
  font-family: "Montserrat", sans-serif;
  font-weight: 500;
  font-size: 13px;
  line-height: 18px;
  color: #f6f2eb;
}

.field-input {
  width: 100%;
  height: 46px;
  border: 1px solid #36332f;
  border-radius: 0;
  background: #151412;
  color: #f6f2eb;
  font-family: "Montserrat", sans-serif;
  font-weight: 500;
  font-size: 13px;
  outline: none;
}

.field-input::placeholder {
  color: #aaa49b;
  opacity: 1;
}

.field-input:focus {
  border-color: #cba686;
}

.submit {
  width: 100%;
  min-height: 54px;
  margin-top: 24px;
  padding: 0 17px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  border: 0;
  border-radius: 0;
  background: #cba686;
  color: #111110;
  font-family: "Montserrat", sans-serif;
  font-weight: 600;
  font-size: 16px;
  line-height: 22px;
  cursor: pointer;
}

.submit:hover {
  background: #d9b79a;
}

.arrow {
  font-family: "IBM Plex Mono", monospace;
  font-size: 19px;
  line-height: 23px;
}

.signup {
  margin-top: 24px;
  padding-top: 18px;
  border-top: 1px solid #292826;
  display: flex;
  align-items: baseline;
  flex-wrap: wrap;
  gap: 4px 8px;
  color: #aaa49b;
  font-family: "Montserrat", sans-serif;
  font-weight: 500;
  font-size: 13px;
  line-height: 18px;
}

.signup-text {
  color: #aaa49b;
}

.signup-link {
  color: #cba686;
  font-size: 14px;
  font-weight: 600;
  line-height: 20px;
  text-decoration: none;
}

.signup-link:hover {
  text-decoration: underline;
  text-underline-offset: 3px;
}
</style>