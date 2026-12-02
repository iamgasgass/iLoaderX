// siboot X's look for the in-app tiles: a white glyph on a garnet pattern
// over near-black, as siboot X (iamgasgass/sibootX) draws its tools. Its
// tiles are SideInstaller's original art with blue turned garnet
// (tools/icon/siboot-art/, cut by build_assets.py); the tiles SideInstaller
// never drew (My apps, custom IPA) are drawn here in the same manner.

import { TOOLS, TOOL_DEFS } from "./tools.mjs";

const BG = "#18050B";
const INK = "#8F0A35";
const MID = "#40061A";

const svg = (body, defs = "") =>
  `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024" width="1024" height="1024"><defs>${TOOL_DEFS}${defs}</defs>${body}</svg>`;

const PATTERNS = {
  // A grid of small tiles, every other one lit.
  MyAppsLogo: () => {
    let out = "";
    for (let y = 0; y < 8; y++) for (let x = 0; x < 8; x++) {
      const fill = (x + y) % 2 ? INK : MID;
      out += `<rect x="${x * 128 + 14}" y="${y * 128 + 14}" width="100" height="100" rx="22" fill="${fill}"/>`;
    }
    return out;
  },
  // Dashed diagonals.
  CustomIPALogo: () => {
    let out = "";
    for (let k = -1024; k < 2048; k += 112)
      out += `<path d="M${k},-20 L${k + 1064},1044" stroke="${INK}" stroke-width="34" stroke-dasharray="90 60" stroke-linecap="round"/>`;
    return out;
  },
};

export const SIBOOT_DRAWN = Object.keys(PATTERNS);

export function sibootTile(name) {
  return svg(`<rect width="1024" height="1024" fill="${BG}"/>${PATTERNS[name]()}${TOOLS[name]("#FFFFFF")}`);
}
