// Copyright (C) 2026 DarkT contributors
// SPDX-License-Identifier: GPL-3.0-only

function isPaletteName(name) {
  return Object.prototype.hasOwnProperty.call(DARKT_THEME.palettes, name);
}

async function applyPalette(name) {
  if (!isPaletteName(name)) {
    throw new Error("Unknown DarkT palette.");
  }

  const palette = DARKT_THEME.palettes[name];
  const colors = Object.assign({}, DARKT_THEME.colors, {
    tab_background_text: palette.muted,
    tab_text: palette.bright,
    toolbar_text: palette.text,
    toolbar_field_text: palette.text,
    toolbar_field_text_focus: palette.bright,
    toolbar_field_highlight_text: palette.bright,
    icons: palette.icon,
    popup_text: palette.text,
    popup_highlight_text: palette.bright,
    ntp_text: palette.text,
    sidebar_text: palette.text,
    sidebar_highlight_text: palette.bright
  });

  await browser.theme.update({
    colors: colors,
    properties: DARKT_THEME.properties
  });
}

async function restorePalette() {
  const saved = await browser.storage.local.get("palette");
  const name = isPaletteName(saved.palette)
    ? saved.palette
    : DARKT_THEME.defaultPalette;

  if (saved.palette !== name) {
    await browser.storage.local.set({ palette: name });
  }

  await applyPalette(name);
}

async function saveAndApplyPalette(name) {
  if (!isPaletteName(name)) {
    throw new Error("Unknown DarkT palette.");
  }

  const previous = await browser.storage.local.get("palette");
  await browser.storage.local.set({ palette: name });
  try {
    await applyPalette(name);
  } catch (error) {
    if (isPaletteName(previous.palette)) {
      await browser.storage.local.set({ palette: previous.palette });
    } else {
      await browser.storage.local.remove("palette");
    }
    throw error;
  }
}

browser.runtime.onInstalled.addListener(function () {
  restorePalette().catch(function (error) {
    console.error("DarkT could not restore the theme.", error);
  });
});

browser.runtime.onStartup.addListener(function () {
  restorePalette().catch(function (error) {
    console.error("DarkT could not restore the theme.", error);
  });
});

browser.runtime.onMessage.addListener(function (message) {
  if (!message || message.type !== "set-palette") {
    return undefined;
  }

  return saveAndApplyPalette(message.palette).then(
    function () {
      return { ok: true };
    },
    function (error) {
      console.error("DarkT could not change the text color.", error);
      return { ok: false, error: error.message };
    }
  );
});
