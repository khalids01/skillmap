const LIGHT_THEME = "light";
const DARK_THEME = "dark";
const SYSTEM_THEME = "system";

const resolveCurrentTheme = () => {
  return localStorage.getItem("phx:theme") || SYSTEM_THEME;
};

const ThemeSwitchHook = {
  mounted() {
    this.sunIcon = this.el.querySelector("[data-theme-icon=sun]");
    this.moonIcon = this.el.querySelector("[data-theme-icon=moon]");
    this.systemIcon = this.el.querySelector("[data-theme-icon=system]");

    this.handleToggle = this.toggleTheme.bind(this);
    this.handleStorage = (event) => {
      if (event.key === "phx:theme") {
        this.updateState();
      }
    };
    this.handleExternal = (e) => {
      this.updateState();
    };

    this.el.addEventListener("click", this.handleToggle);
    window.addEventListener("storage", this.handleStorage);
    window.addEventListener("phx:set-theme", this.handleExternal);

    this.updateState();
  },

  destroyed() {
    this.el.removeEventListener("click", this.handleToggle);
    window.removeEventListener("storage", this.handleStorage);
    window.removeEventListener("phx:set-theme", this.handleExternal);
  },

  toggleTheme(event) {
    event.preventDefault();
    const themes = [SYSTEM_THEME, LIGHT_THEME, DARK_THEME];
    const currentIndex = themes.indexOf(this.currentTheme);
    const nextTheme = themes[(currentIndex + 1) % themes.length];
    
    this.setThemeState(nextTheme);
  },

  setThemeState(theme) {
    // We set the dataset so the script in root knows what to do
    this.el.dataset.phxTheme = theme;
    this.el.dispatchEvent(new CustomEvent("phx:set-theme", { bubbles: true }));
    this.updateState();
  },

  updateState() {
    this.currentTheme = resolveCurrentTheme();
    
    // Toggle icons visibility
    this.sunIcon?.classList?.toggle("hidden", this.currentTheme !== LIGHT_THEME);
    this.moonIcon?.classList?.toggle("hidden", this.currentTheme !== DARK_THEME);
    this.systemIcon?.classList?.toggle("hidden", this.currentTheme !== SYSTEM_THEME);
    
    // Update button active state/data attributes
    this.el.dataset.themeState = this.currentTheme;
    
    // Set next theme for the singular toggle dispatch if needed
    const themes = [SYSTEM_THEME, LIGHT_THEME, DARK_THEME];
    const currentIndex = themes.indexOf(this.currentTheme);
    this.el.dataset.phxTheme = themes[(currentIndex + 1) % themes.length];
  },
};

export default ThemeSwitchHook;
