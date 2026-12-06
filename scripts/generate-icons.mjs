// Membuat semua ikon PWA dari assets/icon.svg.
// Pemakaian: npm run icons
import { mkdir, readFile } from "node:fs/promises";
import sharp from "sharp";

const BRAND = "#0f766e"; // samakan dengan theme_color di app/manifest.ts
const OUT = "public/icons";

const glyph = await readFile("assets/icon.svg");
await mkdir(OUT, { recursive: true });

// rounded: true = sudut membulat (ikon "any"), false = latar penuh (maskable / Apple)
async function render(file, size, rounded) {
  const radius = rounded ? Math.round(size * 0.22) : 0;
  const background = Buffer.from(
    `<svg xmlns="http://www.w3.org/2000/svg" width="${size}" height="${size}">
       <rect width="${size}" height="${size}" rx="${radius}" fill="${BRAND}"/>
     </svg>`,
  );
  const icon = await sharp(glyph, { density: 300 }).resize(size, size).png().toBuffer();
  await sharp(background)
    .composite([{ input: icon }])
    .png()
    .toFile(`${OUT}/${file}`);
  console.log(`✓ ${OUT}/${file}`);
}

await render("icon-192.png", 192, true);
await render("icon-512.png", 512, true);
await render("maskable-512.png", 512, false);
await render("apple-touch-icon.png", 180, false);
