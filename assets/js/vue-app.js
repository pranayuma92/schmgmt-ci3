const { createApp } = window.Vue;
const { loadModule } = window['vue3-sfc-loader'];
const options = {
  moduleCache: {
    vue: Vue,
  },
  getFile(url) {
    return fetch(url).then((resp) =>
      resp.ok ? resp.text() : Promise.reject(resp)
    );
  },
  addStyle(styleStr) {
    const style = document.createElement('style');
    style.textContent = styleStr;
    const ref = document.head.getElementsByTagName('style')[0] || null;
    document.head.insertBefore(style, ref);
  },
  log(type, ...args) {
    console.log(type, ...args);
  },
};

/** Global Variables */
const baseUrl = document.querySelector('meta[name="base_url"]').content;
const searchParams = new URLSearchParams(window.location.search);

axios.defaults.baseURL = baseUrl;
axios.defaults.headers.common['X-Requested-With'] = 'XMLHttpRequest';

const setMenuActive = (menu) => {
  const menuActive = document.getElementById(menu);
  menuActive.classList.add('active');
};

const formValidator = {
  validateEmail(value) {
    const pattern = /\S+@\S+\.\S+/;
    if (!pattern.test(value)) { return 'Please input valid email.';}
    return true;
  },
  isRequired(value) {
    if (!value) { return 'This field is required.';}
    return true;
  },
  isNumeric(value) {
    const pattern = /^\d+$/;
    if (!pattern.test(value)) { return 'Please input number only.';}
    return true;
  },
  isPhone(value) {
    const pattern = /^[0-9]{11,13}$/;
    if (!pattern.test(value)) { return 'Please input valid phone number. Min 11, max 13.';}
    return true;
  }
};

const greeting = () => {
  const myDate = new Date();
  const hrs = myDate.getHours();

  let greet;

  if (hrs < 12)
    greet = 'Selamat Pagi';
  else if (hrs >= 12 && hrs <= 14)
    greet = 'Selamat Siang';
  else if (hrs >= 15 && hrs <= 18)
    greet = 'Selamat Sore';
  else if (hrs >= 19 && hrs <= 24)
    greet = 'Selamat Malam';

  return greet;
};

const initials = (name) =>
  name.match(/(\b\S)?/g).join("").match(/(^\S|\S$)?/g).join("").toUpperCase();

const randomColor = Math.floor(Math.random()*16777215).toString(16);

const loadComponent = (component) => {
  const element = Array.isArray(component) ? component?.join('/') : component;
  return window.Vue.defineAsyncComponent(() =>
    loadModule(`${baseUrl}assets/templates/${element}.vue`, options)
  );
};

const asyncFetch = async(args) => {
  try {
    const res = await axios[args?.method]?.(
      args?.url, 
      args?.data, 
      args?.options
    );
    args?.onSuccess?.(res);
  } catch (error) {
    args?.onError?.(error);
  }
};