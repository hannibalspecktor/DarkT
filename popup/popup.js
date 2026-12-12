// Copyright (C) 2026 DarkT contributors
// SPDX-License-Identifier: GPL-3.0-only

const options = Array.from(document.querySelectorAll("[data-palette]"));
const status = document.getElementById("status");
const version = document.getElementById("version");

async function localizePopup() {
  const locale = browser.i18n.getUILanguage().toLowerCase().startsWith("de") ? "de" : "en";
  const response = await fetch(browser.runtime.getURL("_locales/" + locale + "/messages.json"));
  if (!response.ok) {
    throw new Error("Could not load DarkT's " + locale + " translations.");
  }
  const messages = await response.json();

  function getMessage(key) {
    const entry = messages[key];
    if (!entry || typeof entry.message !== "string") {
      throw new Error("Missing DarkT translation: " + key);
    }
    return entry.message;
  }

  document.documentElement.lang = locale;
  document.title = getMessage("extensionName");
  version.textContent = getMessage("versionLabel") + " " + browser.runtime.getManifest().version;

  document.querySelectorAll("[data-i18n]").forEach(function (element) {
    element.textContent = getMessage(element.dataset.i18n);
  });
  document.querySelectorAll("[data-i18n-aria]").forEach(function (element) {
    element.setAttribute("aria-label", getMessage(element.dataset.i18nAria));
  });
}

options.forEach(function (option) {
  option.disabled = true;
});

function setSelected(name) {
  options.forEach(function (option) {
    const selected = option.dataset.palette === name;
    option.setAttribute("aria-pressed", selected ? "true" : "false");
  });
}

async function initialize() {
  try {
    await localizePopup();
    const saved = await browser.storage.local.get("palette");
    setSelected(
      Object.prototype.hasOwnProperty.call(DARKT_THEME.palettes, saved.palette)
        ? saved.palette
        : DARKT_THEME.defaultPalette
    );
  } catch (error) {
    status.textContent = browser.i18n.getMessage("loadError");
    console.error("DarkT could not load the saved selection.", error);
  } finally {
    options.forEach(function (option) {
      option.disabled = false;
    });
  }
}

options.forEach(function (option) {
  option.addEventListener("click", async function () {
    status.textContent = "";
    try {
      const response = await browser.runtime.sendMessage({
        type: "set-palette",
        palette: option.dataset.palette
      });

      if (!response || !response.ok) {
        status.textContent = browser.i18n.getMessage("applyError");
        return;
      }

      setSelected(option.dataset.palette);
    } catch (error) {
      status.textContent = browser.i18n.getMessage("applyError");
      console.error("DarkT could not change the text color.", error);
    }
  });
});

initialize();
