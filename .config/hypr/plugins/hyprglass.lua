if hl.plugin.hyprglass then
  local hg = hl.plugin.hyprglass
  hg.config({
    enabled        = true,
    default_theme  = "dark",
    default_preset = "glass",
    layers         = { enabled = true }
  })

  hg.layer("debug-panel", { exclude = true })
  hg.layer("selection", { exclude = true })
  hg.layer("helios:keybinds", { mask_mode = "region", mask_threshold = 0.33 })
  hg.layer("helios:launcher", { mask_mode = "region", mask_threshold = 0.33 })
  hg.layer("helios:bar", { mask_mode = "region", mask_threshold = 0.33 })
  hg.layer("helios:settings", { mask_mode = "region", mask_threshold = 0.33 })
  hg.layer("helios:osd", { mask_mode = "region", mask_threshold = 0.33 })

  -- Rune Shell
  hg.layer("rune-bar", { mask_mode = "alpha", mask_threshold = 0.3 })
  hg.layer("rune-panel", { mask_mode = "alpha", mask_threshold = 0.3 })
  hg.layer("rune-settings", { mask_mode = "alpha", mask_threshold = 0.3 })
  hg.layer("rune-notifications", { mask_mode = "alpha", mask_threshold = 0.3 })
  hg.layer("rune-osd", { mask_mode = "alpha", mask_threshold = 0.3 })

  hg.preset("clear", {
    glass_opacity = 0.8,
    blur_strength = 1.5,
    dark = { brightness = 0.7 },
    light = { brightness = 1.2 },
  })

  hg.preset("glass", {
    blur_strength = 2.0,
    blur_iterations = 3,
    chromatic_aberration = 0.8,
    fresnel_strength = 0.8,
    edge_thickness = 0.08,
    lens_distortion = 0.8,
    brightness = 1.0,
    contrast = 1.7,
    saturation = 1,
    vibrancy = 0.8,
    vibrancy_darkness = 1,
    adaptive_boost = 0.5,
    tint_color = 0x00000031
  })

  hg.preset("apple", {
    blur_strength = 2.2,
    blur_iterations = 3,
    refraction_strength = 0.55,
    chromatic_aberration = 0.3,
    fresnel_strength = 0.5,
    specular_strength = 0.75,
    edge_thickness = 0.05,
    lens_distortion = 0.3,
    dark = { brightness = 0.82, contrast = 0.90, saturation = 0.80, vibrancy = 0.15, adaptive_dim = 0.4 },
    light = { brightness = 1.12, contrast = 0.92, saturation = 0.85, vibrancy = 0.12, adaptive_boost = 0.4 },
  })
end
