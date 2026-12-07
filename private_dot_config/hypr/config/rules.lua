-- Noctalia native animations
hl.layer_rule({
	name = "noctalia-no-anim",
	match = { namespace = "^noctalia-.*$" },
	no_anim = true,
})

-- -- Noctalia settings window
-- hl.window_rule({
--     match = { class = "dev.noctalia.Noctalia" },
--     float = true,
--     size = "monitor_w*0.5625 monitor_h*0.85",
-- })
--
-- -- Disable compositor animations for other Noctalia surfaces
-- hl.layer_rule({
-- 	name = "noctalia-no-anim",
-- 	match = { namespace = "^noctalia-(bar-.+|dock|osd|window-switcher)$" },
-- 	no_anim = true,
-- })
--
-- -- Screenshot overlay
-- hl.layer_rule({
-- 	name = "noctalia-screenshot",
-- 	match = { namespace = "^noctalia-.*screenshot.*$" },
-- 	animation = "fade",
-- })
--
-- -- Notification animations
-- hl.layer_rule({
-- 	name = "noctalia-notification-animation",
-- 	match = { namespace = "^noctalia-notification$" },
-- 	no_anim = false,
-- 	animation = "fade",
-- })
