const { withGradleProperties } = require("expo/config-plugins");

/** @type {import("expo/config-plugins").ConfigPlugin} */
const withPdfAndroidPackaging = (config) =>
  withGradleProperties(config, (modConfig) => {
    const key = "android.packagingOptions.pickFirsts";
    const property = modConfig.modResults.find((item) => item.type === "property" && item.key === key);
    const existing = property?.value.split(",").map((value) => value.trim()).filter(Boolean) ?? [];
    // The PDF renderer and React Native can both package these shared libraries.
    const value = [...new Set([...existing, "**/libc++_shared.so", "**/libjsc.so"])].join(",");

    if (property) {
      property.value = value;
    } else {
      modConfig.modResults.push({ type: "property", key, value });
    }

    return modConfig;
  });

module.exports = withPdfAndroidPackaging;
