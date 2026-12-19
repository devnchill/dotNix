import json
import re
import unittest
from pathlib import Path


config = Path(__file__).resolve().parents[1] / "config/waybar/config.jsonc"
# Allow trailing commas in the Waybar configuration.
bar = json.loads(re.sub(r",(\s*[}\]])", r"\1", config.read_text(encoding="utf-8")))


class WaybarTest(unittest.TestCase):
    def test_power_controls_beside_tray(self):
        actions = ["poweroff", "hibernate", "reboot"]
        modules = [f"custom/{action}" for action in actions]
        right = bar["modules-right"]
        start = right.index("tray") + 1
        self.assertEqual(right[start:start + 3], modules)
        icons = set()
        for name, action in zip(modules, actions):
            button = bar[name]
            self.assertNotIn("exec", button)
            self.assertEqual(button["on-click"], f"systemctl {action}")
            self.assertEqual(button["tooltip-format"].lower().replace(" ", ""), action)
            self.assertTrue(button["format"].strip())
            icons.add(button["format"])
        self.assertEqual(len(icons), 3)

    def test_network_clicks(self):
        network = bar["network"]
        self.assertNotIn("on-click", network)
        self.assertNotIn("format-alt-click", network)
        self.assertIn("{essid}", network["format-wifi"])
        self.assertEqual(network["format-alt"], "{ifname}: {ipaddr}/{cidr}")
        self.assertEqual(
            network["on-click-right"],
            "/run/current-system/sw/bin/kitty -e /run/current-system/sw/bin/nmtui",
        )
