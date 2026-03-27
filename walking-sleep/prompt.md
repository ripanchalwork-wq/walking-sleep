# Walking Sleep - Asset Generation Master Plan

> **This document maps every asset the game needs. Assets marked HAVE are already created. Assets marked GENERATE need to be produced using Nano Banana (images) or Veo 3.1 (video).**

---

## ART STYLE RULES (MUST FOLLOW FOR EVERY PROMPT)

The game has TWO established art styles. Every new asset MUST match one of them:

### Style A — Characters & Pets (Chibi Hand-Painted Pixel)
- Chibi proportions (big head, small body)
- Dark, warm, earthy color palette (browns, golds, muted tones)
- Black background for spritesheets
- Hand-painted with visible brushstroke texture
- Ground shadow circle under characters
- NPCs wear casual modern clothes (jackets, jeans, sandals)
- Pets are cute pixel art with orange/warm tones

### Style B — Backgrounds & Environments (Painted Pixel)
- Rich detailed pixel art with painted quality
- Warm golden daylight / deep dark indigo for night
- Tudor-style village cottages with thatched roofs
- Cobblestone paths, lush green grass, wildflowers
- Barrel & crate props, market stalls

### Style C — UI Elements (Dark Fantasy Pixel)
- Dark background, golden/copper text
- Pixel art style meter bars with circular icon emblems
- Shield-shaped badges for difficulty
- Painted realistic style for item icons on dark backgrounds

### Color Palette
- **Day**: Warm gold (#D4A847), sunlit green (#6B9E3A), sky blue (#87CEEB), cream (#FFF8E7)
- **Night**: Deep indigo (#1A0F2E), zombie green (#7A8B2D), blood brown (#8B4513), pale moon (#E8E0D0)
- **UI**: Dark brown/black background, gold text (#D4A847), copper frame (#B87333)
- **Characters**: Earthy warm - yellow jacket (#C49A2B), red hoodie (#A0522D), grey jacket (#707070)

---

## EXISTING ASSETS INVENTORY (HAVE - DO NOT REGENERATE)

### Characters — Spritesheets (Style A)
| Asset | File | Description |
|-------|------|-------------|
| HAVE | `character1/spritesheet.png` | Boy in yellow jacket + backpack, 7 poses (walk cycle + wave), black bg |
| HAVE | `character2/spritesheet.png` | Boy in red hoodie, 7 poses (walk cycle + wave), black bg |
| HAVE | `character3/spritesheet.png` | Boy in grey jacket + backpack, 6 poses (walk cycle + wave), black bg |
| HAVE | `character4/spritesheet.png` | Girl with ponytail in grey blazer + satchel, 6 poses, black bg |
| HAVE | `character1/pixel1.png` | Character1 pixel spritesheet (4 directions) |
| HAVE | `character2/pixel2.png` | Character2 pixel spritesheet |
| HAVE | `character3/pixel3.png` | Character3 pixel spritesheet |
| HAVE | `character4/pixel4.png` | Character4 pixel spritesheet |

### Characters — Portraits
| Asset | File | Description |
|-------|------|-------------|
| HAVE | `p1.png` | Character1 (yellow jacket boy) standing portrait, dark bg |
| HAVE | `p2.png` | Character3 (grey jacket boy) standing portrait, dark bg |
| HAVE | `p3.png` | Character2 (red hoodie boy) standing portrait, dark bg |
| HAVE | `p4.png` | Character4 (ponytail girl) standing portrait, dark bg |

### Pets — Spritesheets
| Asset | File | Description |
|-------|------|-------------|
| HAVE | `animals/dog.png` | Orange/white pixel dog, 8 frames (4 top-down + 4 side walk), grey bg |
| HAVE | `animals/cat.png` | Orange tabby pixel cat, 8 frames (4 sitting + 4 walking), white bg |

### Zombie Transformation Sequences
| Asset | File | Description |
|-------|------|-------------|
| HAVE | `zombie transform c1/walking sleep sprite.png` | Character1 → zombie, 10 stages (human to full zombie) |
| HAVE | Concept images | Character2 (red hoodie) zombie 5-stage transformation |
| HAVE | Concept images | Character3 (grey jacket) zombie 5-stage transformation |
| HAVE | Concept images | Character4 (girl) zombie 6-stage transformation |

### Backgrounds
| Asset | File | Description |
|-------|------|-------------|
| HAVE | `Day scene.png` | Painted village day scene (main menu bg) — tudor cottages, cobblestone, flowers |
| HAVE | Concept images | Pixel art village day scene (2 versions) |

### UI — Meters
| Asset | File | Description |
|-------|------|-------------|
| HAVE | `health_meter.png` | Health bar — red heart emblem + green bar (small, dark bg) |
| HAVE | `hunger_meter.png` | Hunger bar — gold paw emblem + blue bar (small, dark bg) |
| HAVE | `fear_meter.png` | Fear bar — purple swirl emblem + blue bar (small, dark bg) |
| HAVE | Pixel versions | Health (heart + green bar), Hunger (paw + blue bar), Fear (swirl + blue bar) — large pixel art |

### UI — Difficulty Badges
| Asset | File | Description |
|-------|------|-------------|
| HAVE | `easy_level.png` | Bronze shield with paw + "EASY" |
| HAVE | `normal_level.png` | Bronze shield with paw + "NORMAL" |
| HAVE | `hard_level.png` | Bronze shield with paw + "HARD" |

### Items
| Asset | File | Description |
|-------|------|-------------|
| HAVE | `pet_food.png` | Paper bag + blue bowl of kibble, dark bg |
| HAVE | `medical_kit.png` | Brown leather first-aid case with white cross, dark bg |
| HAVE | `pet_toy.png` | Yellow tennis ball + bone, dark bg |
| HAVE | `safety_alarm.png` | Wooden whistle, dark bg |
| HAVE | `zombie_repel.png` | Blue potion bottle with paw emblem, dark bg |

### Reference
| Asset | File | Description |
|-------|------|-------------|
| HAVE | Concept sheet | Full game visual reference — characters, pets, items, town, UI layout |

---

## ASSETS TO GENERATE

> **Only two pets in the game: Dog and Cat. No other animals.**
> **Only 4 NPCs: Character1 (Alice), Character2 (Bob), Character3 (Carol), Character4 (additional NPC).**

---

### PHASE 1: MISSING METERS & STAT BARS (Nano Banana)

We have Health, Hunger, and Fear meters. We still need **Stamina**, **Loyalty**, **Panic**, and **Humanity**.

#### 1.1 Stamina Meter
**File**: `assets/sprites/ui/stamina_meter.png`
**Tool**: Nano Banana
**Prompt**:
```
A pixel art game stat meter bar for "STAMINA". On the left, a circular bronze-framed emblem containing a yellow lightning bolt icon. Extending to the right, a rounded horizontal bar filled with bright golden-yellow energy. The word "STAMINA" in golden pixel font above the bar. Dark black background. Style matching: retro pixel art with hand-painted quality, warm earthy bronze frame, same visual style as a health meter with red heart and green bar. Small size UI element. No other objects.
```

#### 1.2 Loyalty Meter
**File**: `assets/sprites/ui/loyalty_meter.png`
**Tool**: Nano Banana
**Prompt**:
```
A pixel art game stat meter bar for "LOYALTY". On the left, a circular bronze-framed emblem containing a green glowing heart with a small paw print inside it. Extending to the right, a rounded horizontal bar filled with warm emerald green. The word "LOYALTY" in golden pixel font above the bar. Dark black background. Style matching: retro pixel art with hand-painted quality, warm earthy bronze frame, same visual style as a health meter with red heart and green bar. Small size UI element. No other objects.
```

#### 1.3 Panic Meter
**File**: `assets/sprites/ui/panic_meter.png`
**Tool**: Nano Banana
**Prompt**:
```
A pixel art game stat meter bar for "PANIC". On the left, a circular dark iron-framed emblem containing a red exclamation mark or alarm icon with jagged edges. Extending to the right, a rounded horizontal bar filled with aggressive red-orange with darker streaks. The word "PANIC" in red pixel font above the bar. Dark black background. Style matching: retro pixel art with hand-painted quality, dark iron frame instead of bronze to look more ominous, same bar shape as a health meter. Small size UI element. No other objects.
```

#### 1.4 Humanity Meter
**File**: `assets/sprites/ui/humanity_meter.png`
**Tool**: Nano Banana
**Prompt**:
```
A pixel art game stat meter bar for "HUMANITY". On the left, a circular bronze-framed emblem containing a small golden house/village icon representing the town. Extending to the right, a rounded horizontal bar filled with warm hopeful green-gold gradient. The word "HUMANITY" in golden pixel font above the bar. Dark black background. Style matching: retro pixel art with hand-painted quality, warm earthy bronze frame, same visual style as a health meter with red heart and green bar. Small size UI element. No other objects.
```

---

### PHASE 2: MISSING ITEM ICONS (Nano Banana)

We have pet_food, medical_kit, pet_toy, safety_alarm, zombie_repel. We need the remaining craftable items.

#### 2.1 Tracking Collar
**File**: `assets/sprites/items/tracking_collar.png`
**Tool**: Nano Banana
**Prompt**:
```
A game item icon of a leather pet collar with a small glowing blue compass charm attached. Brown leather strap with a copper buckle and a tiny magical blue gemstone tracker. Painted realistic style on a dark black-brown background. Warm earthy tones with blue magical accent. Same art style as a painted brown medical kit with white cross on dark background. No text. Square format.
```

#### 2.2 Glow Lantern
**File**: `assets/sprites/items/glow_lantern.png`
**Tool**: Nano Banana
**Prompt**:
```
A game item icon of a small ornate brass lantern glowing with warm golden-orange light. Glass panels, brass frame, a magical warm flame inside. Soft light radiating outward. Painted realistic style on a dark black-brown background. Warm golden and brass tones. Same art style as a painted brown medical kit on dark background. No text. Square format.
```

#### 2.3 Shield Collar
**File**: `assets/sprites/items/shield_collar.png`
**Tool**: Nano Banana
**Prompt**:
```
A game item icon of a reinforced metal pet collar with small overlapping dark iron plates. A faint blue protective shimmer around it. Heavy-duty armor collar for a pet. Painted realistic style on a dark black-brown background. Dark iron and steel tones with subtle blue magic glow. Same art style as a painted brown medical kit on dark background. No text. Square format.
```

#### 2.4 Speed Treat
**File**: `assets/sprites/items/speed_treat.png`
**Tool**: Nano Banana
**Prompt**:
```
A game item icon of a magical golden-brown pet treat cookie shaped like a small lightning bolt. Faint cyan speed energy wisps around it. Looks delicious and enchanted. Painted realistic style on a dark black-brown background. Golden-brown with cyan energy streaks. Same art style as a painted pet food bag and bowl on dark background. No text. Square format.
```

#### 2.5 Mega Meal
**File**: `assets/sprites/items/mega_meal.png`
**Tool**: Nano Banana
**Prompt**:
```
A game item icon of a large golden bowl overflowing with hearty pet food, glowing meat, enchanted vegetables, and a bone. Warm golden energy steam rising. Bountiful feast. Painted realistic style on a dark black-brown background. Rich golden and warm brown tones. Same art style as a painted pet food bag and bowl on dark background. No text. Square format.
```

#### 2.6 Repellent Incense
**File**: `assets/sprites/items/repellent_incense.png`
**Tool**: Nano Banana
**Prompt**:
```
A game item icon of a bundle of dried herbs and incense sticks tied with twine, emitting swirling purple-green smoke. The smoke forms a faint ward pattern. Natural earthy colors with mystical purple smoke. Painted realistic style on a dark black-brown background. Same art style as a painted zombie repel blue potion bottle on dark background. No text. Square format.
```

---

### PHASE 3: RESOURCE ICONS (Nano Banana)

Currently resources are colored squares in-game. We need proper icons.

#### 3.1 Wood Resource
**File**: `assets/sprites/items/resource_wood.png`
**Tool**: Nano Banana
**Prompt**:
```
A game item icon of a small bundle of 3 wooden logs tied with rough twine. Freshly cut warm brown wood with visible grain. Simple, clean, recognizable. Painted realistic style on dark black-brown background. Warm brown tones. Same art style as a painted pet food bag on dark background. No text. Square format, small icon size.
```

#### 3.2 Cloth Resource
**File**: `assets/sprites/items/resource_cloth.png`
**Tool**: Nano Banana
**Prompt**:
```
A game item icon of folded pieces of cream and light purple fabric cloth stacked neatly. Visible soft textile weave texture. Simple, clean. Painted realistic style on dark black-brown background. Cream and muted purple tones. Same art style as a painted medical kit on dark background. No text. Square format, small icon size.
```

#### 3.3 Herbs Resource
**File**: `assets/sprites/items/resource_herbs.png`
**Tool**: Nano Banana
**Prompt**:
```
A game item icon of a small bundle of fresh green herbs and medicinal plants tied together with twine. Various leaf shapes, vibrant green with tiny white flowers. Painted realistic style on dark black-brown background. Natural green tones. Same art style as a painted pet food bag on dark background. No text. Square format, small icon size.
```

#### 3.4 Metal Resource
**File**: `assets/sprites/items/resource_metal.png`
**Tool**: Nano Banana
**Prompt**:
```
A game item icon of 2-3 small dark iron ingots or raw ore chunks stacked. Shiny metallic grey surface with subtle reflections. Heavy and industrial. Painted realistic style on dark black-brown background. Dark grey iron tones. Same art style as a painted safety alarm whistle on dark background. No text. Square format, small icon size.
```

---

### PHASE 4: ABILITY ICONS (Nano Banana)

#### 4.1 Bark Stun Ability Icon
**File**: `assets/sprites/ui/ability_bark_stun.png`
**Tool**: Nano Banana
**Prompt**:
```
A circular game ability icon. Golden-orange sonic shockwave rings emanating outward from a small open dog mouth silhouette in the center. Powerful sound blast effect. Dark background behind the circular icon. Pixel art style with hand-painted quality, warm golden-orange tones. Matches the warm earthy game UI aesthetic with bronze-gold colors. No text. Square format, 96x96.
```

#### 4.2 Shield Zone Ability Icon
**File**: `assets/sprites/ui/ability_shield_zone.png`
**Tool**: Nano Banana
**Prompt**:
```
A circular game ability icon. A glowing blue semi-transparent protective dome/bubble with hexagonal energy pattern on its surface. Small sparkles at the rim. Magical protective barrier. Dark background behind the circular icon. Pixel art style with hand-painted quality, blue magical tones with bronze rim. Matches the warm earthy game UI aesthetic. No text. Square format, 96x96.
```

#### 4.3 Rooftop Path Ability Icon (Cat)
**File**: `assets/sprites/ui/ability_rooftop_path.png`
**Tool**: Nano Banana
**Prompt**:
```
A circular game ability icon. A small orange cat silhouette leaping/dashing with purple speed trails behind it. Moon visible in background. Swift and stealthy movement. Dark background behind the circular icon. Pixel art style with hand-painted quality, purple and orange tones with bronze rim. Matches the warm earthy game UI aesthetic. No text. Square format, 96x96.
```

---

### PHASE 5: BACKGROUNDS (Nano Banana)

#### 5.1 Night Town Background
**File**: `assets/sprites/backgrounds/town_night.png`
**Tool**: Nano Banana
**Prompt**:
```
The same cozy pixel art village scene as the day version but now at night. Tudor-style cottages with thatched roofs under a deep dark indigo sky with a pale glowing moon. Cobblestone paths covered in creeping green mist at ground level. Most windows are dark, a few with faint flickering candlelight. Eerie moonlit shadows from buildings. Dead flowers, sense of dread. Pixel art style with hand-painted quality, same composition as the day scene but dark indigo and moonlit silver tones. Wide 16:9 format. No characters.
```

#### 5.2 Blood Moon Event Overlay
**File**: `assets/sprites/backgrounds/blood_moon_overlay.png`
**Tool**: Nano Banana
**Prompt**:
```
A dramatic blood-red full moon in a dark crimson sky with wispy dark clouds. Pixel art style with hand-painted quality. The moon has a pulsing red-orange glow. Ominous and foreboding. Dark background suitable for use as a semi-transparent overlay on top of the night scene. Warm earthy dark tones with deep red. Square format. No characters, no text.
```

#### 5.3 Storm Event Overlay
**File**: `assets/sprites/backgrounds/storm_overlay.png`
**Tool**: Nano Banana
**Prompt**:
```
Heavy diagonal rain streaks and a dramatic lightning bolt against a dark grey-purple stormy sky. Wind-blown leaves and debris. Pixel art style with hand-painted quality. Moody and atmospheric. Dark background suitable for use as a semi-transparent overlay. Grey-purple and white lightning tones. Square format. No characters, no text.
```

#### 5.4 Eclipse Event Overlay
**File**: `assets/sprites/backgrounds/eclipse_overlay.png`
**Tool**: Nano Banana
**Prompt**:
```
A total solar eclipse in a pitch-black sky, brilliant white corona ring around a perfectly dark circle. Faint purple aurora wisps at the edges. Pixel art style with hand-painted quality. Extremely dark and atmospheric. Suitable for semi-transparent overlay. Square format. No characters, no text.
```

---

### PHASE 6: ENDING SCREENS (Nano Banana)

#### 6.1 Golden Dawn Ending — "Town Saved"
**File**: `assets/sprites/endings/golden_dawn.png`
**Tool**: Nano Banana
**Prompt**:
```
A triumphant scene of a small pixel art Tudor village bathed in brilliant golden sunrise light. Cottages with warm glowing windows, flowers blooming, chibi villagers (kids in jackets, matching the game's character style) celebrating in the town square. A small orange pixel dog sits proudly in the center. Corruption is gone, replaced by warm light and hope. Pixel art with hand-painted quality, warm golden tones matching the day scene style. Wide 16:9 format. Text space at bottom.
```

#### 6.2 Town Lost Ending — "You Lost"
**File**: `assets/sprites/endings/town_lost.png`
**Tool**: Nano Banana
**Prompt**:
```
A somber scene of the village completely consumed by dark green corruption mist and twisted growths. Broken cottages, cracked paths, no human life. A single small orange pixel dog sits alone on a hill overlooking the lost town, head bowed in sorrow. Pixel art with hand-painted quality, dark green-brown-grey tones. Devastating and melancholic atmosphere, faint moonlight. Wide 16:9 format. Text space at bottom.
```

#### 6.3 Wild Pact Ending
**File**: `assets/sprites/endings/wild_pact.png`
**Tool**: Nano Banana
**Prompt**:
```
A chibi boy in a yellow jacket walking away from a dark corrupted village into a welcoming wild forest with his small orange pixel dog at his side. Fireflies in the forest, dark village behind them. New world ahead. Bittersweet but free atmosphere. Pixel art with hand-painted quality, the forest in warm greens and golds, the village in dark browns. Same character art style as the game sprites. Wide 16:9 format. Text space at bottom.
```

#### 6.4 Pet Ascension Ending
**File**: `assets/sprites/endings/pet_ascension.png`
**Tool**: Nano Banana
**Prompt**:
```
A magical scene: a small orange pixel dog and an orange pixel cat ascending together in a spiral of golden magical energy, transforming into celestial glowing spirit forms. Below them, chibi villager kids watch in awe from the village square. Stars and constellations forming animal shapes in the indigo sky. Pixel art with hand-painted quality, magical golden and indigo tones. Same character art style as the game sprites. Wide 16:9 format. Text space at bottom.
```

---

### PHASE 7: PET PORTRAITS FOR HUD (Nano Banana)

We have human portraits (p1-p4) but need pet portraits for the HUD.

#### 7.1 Dog Portrait
**File**: `assets/sprites/ui/pet_portrait_dog.png`
**Tool**: Nano Banana
**Prompt**:
```
A close-up portrait of a cute orange and white pixel art dog (same design as a chibi corgi-like dog with orange fur, white face stripe, and a red collar). Friendly, loyal expression with big dark eyes. Inside a circular dark bronze ornate frame. Dark black background outside the frame. Pixel art with hand-painted quality, warm orange and brown tones. Same art style as the chibi character portraits on dark background. Square format, 128x128.
```

#### 7.2 Cat Portrait
**File**: `assets/sprites/ui/pet_portrait_cat.png`
**Tool**: Nano Banana
**Prompt**:
```
A close-up portrait of a cute orange tabby pixel art cat (same design as a chibi orange striped cat with white chest). Curious, alert expression with big dark eyes and perked ears. Inside a circular dark bronze ornate frame. Dark black background outside the frame. Pixel art with hand-painted quality, warm orange tones with tabby stripes. Same art style as the chibi character portraits on dark background. Square format, 128x128.
```

---

### PHASE 8: ENVIRONMENT TILES (Nano Banana)

The town currently uses colored rectangles. We need proper tiles.

#### 8.1 Cottage Building (Top-Down)
**File**: `assets/sprites/environment/cottage.png`
**Tool**: Nano Banana
**Prompt**:
```
Top-down view of a small cozy Tudor-style cottage for a 2D game. Thatched brown roof, timber-frame walls, small chimney. Matches the Tudor cottages from the day scene background. Pixel art with hand-painted quality, warm brown and cream tones. Transparent or dark background. 128x128. No characters.
```

#### 8.2 Cottage Building — Night/Corrupted
**File**: `assets/sprites/environment/cottage_night.png`
**Tool**: Nano Banana
**Prompt**:
```
Top-down view of the same Tudor cottage but corrupted at night. Darker roof, cracked walls, broken windows with faint eerie green glow inside. Dark vines creeping up walls. Pixel art with hand-painted quality, dark grey-green-brown tones. Transparent or dark background. 128x128. No characters.
```

#### 8.3 Cobblestone Path Tile
**File**: `assets/sprites/environment/path_tile.png`
**Tool**: Nano Banana
**Prompt**:
```
Seamless tileable cobblestone path texture for a 2D top-down game. Irregular warm grey-brown stones with moss between some cracks. Matches the cobblestone paths from the village day scene. Pixel art with hand-painted quality. 128x128 seamless tile. No characters.
```

#### 8.4 Grass Tile
**File**: `assets/sprites/environment/grass_tile.png`
**Tool**: Nano Banana
**Prompt**:
```
Seamless tileable grass texture for a 2D top-down game. Lush green grass with small scattered wildflowers (yellow, white) matching the flowers from the village day scene. Pixel art with hand-painted quality. 128x128 seamless tile. No characters.
```

#### 8.5 Tree (Day)
**File**: `assets/sprites/environment/tree_day.png`
**Tool**: Nano Banana
**Prompt**:
```
Top-down view of a lush green village tree for a 2D game. Round leafy canopy, warm sunlight highlights, shadow below. Matches the trees from the village day scene background. Pixel art with hand-painted quality. Transparent background. 64x96.
```

#### 8.6 Tree (Night/Dead)
**File**: `assets/sprites/environment/tree_night.png`
**Tool**: Nano Banana
**Prompt**:
```
Top-down view of a twisted bare tree with gnarled dark branches for a 2D game. No leaves, dead bark, moonlight on branches. Eerie and creepy. Pixel art with hand-painted quality, dark grey-brown tones. Transparent background. 64x96.
```

#### 8.7 Street Lamp
**File**: `assets/sprites/environment/street_lamp.png`
**Tool**: Nano Banana
**Prompt**:
```
Top-down/slight-isometric view of an old iron street lamp with a warm glowing flame inside glass. Cast iron pole, vintage village design. Warm light circle. Pixel art with hand-painted quality. Transparent background. 32x64.
```

#### 8.8 Wooden Fence
**File**: `assets/sprites/environment/fence.png`
**Tool**: Nano Banana
**Prompt**:
```
Top-down view of a rustic wooden picket fence section for a 2D village game. Weathered brown wood, simple construction. Matches the village aesthetic. Pixel art with hand-painted quality. Transparent background. 128x32.
```

#### 8.9 Market Stall
**File**: `assets/sprites/environment/market_stall.png`
**Tool**: Nano Banana
**Prompt**:
```
Top-down/slight-isometric view of a village market stall with a red and cream striped fabric awning over a wooden counter with small goods displayed. Matches the barrels and crates from the village day scene. Pixel art with hand-painted quality. Transparent background. 96x96.
```

#### 8.10 Town Fountain
**File**: `assets/sprites/environment/fountain.png`
**Tool**: Nano Banana
**Prompt**:
```
Top-down view of a circular stone village fountain with a central pillar and glistening water. Moss at the base. Peaceful centerpiece. Pixel art with hand-painted quality. Transparent background. 96x96.
```

---

### PHASE 9: UI FRAMES & PANELS (Nano Banana)

#### 9.1 HUD Panel Frame (Stats Panel)
**File**: `assets/sprites/ui/frames/hud_panel.png`
**Tool**: Nano Banana
**Prompt**:
```
A dark wooden UI panel frame for a game HUD. Rectangular with ornate carved edges and copper-bronze corner rivets. Semi-transparent dark interior. Warm dark walnut wood with bronze metal accents. Pixel art with hand-painted quality matching the meter bar frames (bronze circles). Clean edges suitable for 9-slice scaling. Dark background. 512x256.
```

#### 9.2 Pause Menu Panel
**File**: `assets/sprites/ui/frames/pause_panel.png`
**Tool**: Nano Banana
**Prompt**:
```
A large ornate wooden panel for a game pause menu. Dark walnut wood with carved border featuring intertwined vines and small paw prints. Bronze corner ornaments. Semi-transparent dark center. Pixel art with hand-painted quality matching the game's warm earthy bronze UI style. Dark background. 400x500.
```

#### 9.3 Menu Button (Normal)
**File**: `assets/sprites/ui/frames/menu_button.png`
**Tool**: Nano Banana
**Prompt**:
```
An elongated horizontal game menu button. Dark polished wood with golden-bronze border and subtle inner warm glow. Bronze end-caps on left and right. Pixel art with hand-painted quality, warm earthy tones matching the game's bronze UI. Transparent background. 300x64.
```

#### 9.4 Menu Button (Hover)
**File**: `assets/sprites/ui/frames/menu_button_hover.png`
**Tool**: Nano Banana
**Prompt**:
```
Same elongated game menu button but highlighted: brighter golden glow from within, shinier bronze end-caps, warm light emanating. Looks active and ready to click. Pixel art with hand-painted quality. Transparent background. 300x64.
```

#### 9.5 Dialogue Box
**File**: `assets/sprites/ui/frames/dialogue_box.png`
**Tool**: Nano Banana
**Prompt**:
```
A wide horizontal game dialogue box. Aged dark parchment background with wooden frame border and bronze corner decorations. Small triangular speech pointer at top-left. Pixel art with hand-painted quality matching the game's warm earthy UI. Transparent outer background. 600x150.
```

#### 9.6 Notification Toast
**File**: `assets/sprites/ui/frames/notification_toast.png`
**Tool**: Nano Banana
**Prompt**:
```
A small parchment scroll-like notification panel for a game. Slightly curled edges, aged parchment texture, dark ink border. For displaying short messages. Pixel art with hand-painted quality. Transparent background. 400x80.
```

---

### PHASE 10: VFX TEXTURES (Nano Banana)

#### 10.1 Corruption Particle
**File**: `assets/sprites/vfx/corruption_particle.png`
**Tool**: Nano Banana
**Prompt**:
```
A small wispy dark green-black corruption smoke particle for a 2D game VFX. Faint green glow at center, soft ghostly edges. Pixel art style. Transparent background. 32x32.
```

#### 10.2 Healing Sparkle
**File**: `assets/sprites/vfx/healing_sparkle.png`
**Tool**: Nano Banana
**Prompt**:
```
A small warm golden-green healing sparkle particle for a 2D game VFX. Soft cross/plus shape, gentle restorative glow. Pixel art style. Transparent background. 32x32.
```

#### 10.3 Shield Dome Effect
**File**: `assets/sprites/vfx/shield_dome.png`
**Tool**: Nano Banana
**Prompt**:
```
A circular blue protective shield dome seen from top-down for a 2D game. Semi-transparent blue energy with hexagonal pattern, glowing rim fading to transparent center. Pixel art style. Transparent background. 256x256.
```

#### 10.4 Bark Stun Shockwave
**File**: `assets/sprites/vfx/bark_shockwave.png`
**Tool**: Nano Banana
**Prompt**:
```
Concentric golden-orange sonic shockwave rings expanding outward from center, seen top-down for a 2D game. Energy dissipating outward. Pixel art style. Transparent background. 256x256.
```

#### 10.5 Speed Trail
**File**: `assets/sprites/vfx/speed_trail.png`
**Tool**: Nano Banana
**Prompt**:
```
A horizontal cyan-white speed motion blur trail for a 2D game. Solid at left fading to transparent at right. Dynamic fast look. Pixel art style. Transparent background. 128x32.
```

---

### PHASE 11: GAME LOGO & ICON (Nano Banana)

#### 11.1 Game Logo
**File**: `assets/sprites/ui/logo/walking_sleep_logo.png`
**Tool**: Nano Banana
**Prompt**:
```
A game title logo for "Walking Sleep". The word "WALKING" in warm golden serif pixel font above "SLEEP" in ethereal ghostly blue-white pixel font. Between the words, a silhouette of a small orange pixel dog walking on a path that transitions from sunlit cobblestones (left) to moonlit misty road (right). Subtle paw prints trailing behind. Dark transparent background. Pixel art with hand-painted quality. Warm earthy gold and cool blue tones. Wide format 800x300.
```

#### 11.2 Game App Icon
**File**: `assets/sprites/ui/logo/game_icon.png`
**Tool**: Nano Banana
**Prompt**:
```
A square game icon for "Walking Sleep". A cute orange pixel dog face (matching the game's dog sprite style) half in warm golden daylight (left half) and half in eerie moonlit indigo (right half). One normal eye, one faintly glowing eye. Clean, recognizable at small sizes. Pixel art with hand-painted quality. Square 512x512.
```

---

### PHASE 12: CURSOR & INTERACTION (Nano Banana)

#### 12.1 Interact Prompt [E]
**File**: `assets/sprites/ui/interact_prompt.png`
**Tool**: Nano Banana
**Prompt**:
```
A small floating game interaction prompt. The letter "E" inside a glowing golden-bronze circle. Warm pulsing light suggesting "press to interact". Pixel art style matching the game's warm bronze UI. Transparent background. 48x48.
```

#### 12.2 Speech Bubble
**File**: `assets/sprites/ui/speech_bubble.png`
**Tool**: Nano Banana
**Prompt**:
```
A small speech bubble with "..." three dots inside. Aged parchment-colored bubble with dark pixel border. For floating above NPCs. Pixel art style. Transparent background. 48x32.
```

---

### PHASE 13: ZOMBIE SPRITESHEETS FOR GAMEPLAY (Nano Banana)

We have zombie transformation concept art but need actual in-game spritesheets.

#### 13.1 Zombie Spritesheet — From Character1 (Yellow Jacket)
**File**: `assets/sprites/enemies/zombie_c1_spritesheet.png`
**Tool**: Nano Banana
**Prompt**:
```
A spritesheet of a chibi zombie boy (transformed from a boy in a torn yellow jacket). 4 frames showing shambling walk cycle facing different directions: front, left side, right side, back. Hunched posture, arms slightly forward, glowing greenish-yellow eyes, grey-green decayed skin, torn clothes. Chibi proportions (big head, small body). Ground shadow circle under each frame. Black background. Hand-painted style matching the existing character spritesheets. Same size and layout as a 4-frame character pixel spritesheet.
```

#### 13.2 Zombie Spritesheet — From Character2 (Red Hoodie)
**File**: `assets/sprites/enemies/zombie_c2_spritesheet.png`
**Tool**: Nano Banana
**Prompt**:
```
A spritesheet of a chibi zombie boy (transformed from a boy in a torn red hoodie). 4 frames showing shambling walk cycle facing different directions: front, left side, right side, back. Hunched posture, glowing greenish eyes, grey-green skin, torn red hoodie. Chibi proportions. Ground shadow circle. Black background. Hand-painted style matching existing character spritesheets.
```

#### 13.3 Zombie Spritesheet — From Character3 (Grey Jacket)
**File**: `assets/sprites/enemies/zombie_c3_spritesheet.png`
**Tool**: Nano Banana
**Prompt**:
```
A spritesheet of a chibi zombie boy (transformed from a boy in a torn grey jacket with backpack). 4 frames showing shambling walk cycle: front, left, right, back. Hunched, glowing green eyes, grey-green skin, torn grey jacket. Chibi proportions. Ground shadow. Black background. Hand-painted style matching existing spritesheets.
```

#### 13.4 Zombie Spritesheet — From Character4 (Girl)
**File**: `assets/sprites/enemies/zombie_c4_spritesheet.png`
**Tool**: Nano Banana
**Prompt**:
```
A spritesheet of a chibi zombie girl (transformed from a girl with ponytail in torn grey blazer). 4 frames showing shambling walk cycle: front, left, right, back. Hunched, glowing green eyes, grey-green skin, torn blazer, messy ponytail. Chibi proportions. Ground shadow. Black background. Hand-painted style matching existing character spritesheets.
```

---

### PHASE 14: ANIMATED SEQUENCES (Veo 3.1 - Video)

#### 14.1 Title Screen Ambient Loop
**File**: `assets/video/title_ambient.mp4`
**Tool**: Veo 3.1
**Prompt**:
```
A seamless looping animation of a small pixel art Tudor village at twilight. The scene slowly transitions between warm golden daylight and deep dark indigo night. Fireflies appear and fade. Window lights flicker. A gentle breeze moves tree branches. A small orange pixel dog walks slowly along a cobblestone path through the village. Chibi hand-painted pixel art game animation style with warm earthy tones. Atmospheric and peaceful yet subtly eerie. 8 seconds seamless loop, 16:9, 1080p.
```

#### 14.2 Day-to-Night Transition
**File**: `assets/video/day_night_transition.mp4`
**Tool**: Veo 3.1
**Prompt**:
```
A smooth cinematic transition from warm golden daylight to deep indigo night over a pixel art Tudor village scene. Sky shifts golden to orange to purple to deep blue. Shadows lengthen, window lights appear then go dark. Green mist slowly creeps in from edges. Moon and stars appear. Pixel art with hand-painted quality animation. 5 seconds, 16:9, 1080p.
```

#### 14.3 Zombie Transformation Sequence
**File**: `assets/video/zombie_transform.mp4`
**Tool**: Veo 3.1
**Prompt**:
```
A chibi character (boy in yellow jacket, matching the game's art style) standing normally. He coughs, then dark green corruption veins slowly spread across his body. Eyes glow green. Posture hunches and twists. Skin turns grey-green. Clothes tear. He becomes a shambling chibi zombie. 5 stages of transformation. Stylized dark but not gory. Hand-painted chibi game art animation on dark background. 4 seconds, square format, 1080p.
```

#### 14.4 Golden Dawn Ending Cinematic
**File**: `assets/video/ending_golden_dawn.mp4`
**Tool**: Veo 3.1
**Prompt**:
```
A dark corrupted pixel art Tudor village. Golden light cracks through the darkness from the horizon. Corruption dissolves into golden particles. Buildings heal and brighten. Flowers bloom. Chibi villager kids emerge from homes stretching in warm sunlight. A small orange pixel dog barks joyfully and runs through the square. Everything bathed in golden light. Triumphant and emotional. Pixel art hand-painted game cinematic. 8 seconds, 16:9, 1080p.
```

#### 14.5 Town Lost Ending Cinematic
**File**: `assets/video/ending_town_lost.mp4`
**Tool**: Veo 3.1
**Prompt**:
```
A pixel art Tudor village slowly consumed by dark green corruption mist. Buildings crumble one by one. Last street lamp flickers and dies. A small orange pixel dog walks slowly to the edge of town, sits alone on a hill, looks back at the lost village. Darkness fully envelops the town. Only the dog's silhouette against faint moonlight remains. Somber and devastating. Pixel art hand-painted game cinematic. 8 seconds, 16:9, 1080p.
```

#### 14.6 Bark Stun Ability VFX
**File**: `assets/video/vfx_bark_stun.mp4`
**Tool**: Veo 3.1
**Prompt**:
```
A small orange pixel dog opens its mouth and a powerful golden sonic bark shockwave erupts in concentric rings expanding outward. Air distortion visible. Quick and punchy. Pixel art 2D game VFX style. 2 seconds, square format, 1080p, dark background.
```

#### 14.7 Shield Zone Ability VFX
**File**: `assets/video/vfx_shield_zone.mp4`
**Tool**: Veo 3.1
**Prompt**:
```
A blue translucent dome of energy materializes around a central point. Hexagonal shield patterns shimmer on its surface. Energy lines flow along the dome. Gently pulsing active shield. Pixel art 2D game VFX style. 3 seconds seamless loop, square format, 1080p, dark background.
```

#### 14.8 Blood Moon Event
**File**: `assets/video/event_blood_moon.mp4`
**Tool**: Veo 3.1
**Prompt**:
```
A pale pixel art moon in a dark sky slowly turns blood-red. Red light washes over a village landscape below. Dark clouds swirl around the moon. Crimson ominous glow intensifies. Everything takes on a dangerous red tint. Pixel art hand-painted animation. 4 seconds, 16:9, 1080p.
```

---

## COMPLETE GENERATION CHECKLIST

### PHASE 1: Meters (4 images) — Nano Banana
- [ ] Stamina meter
- [ ] Loyalty meter
- [ ] Panic meter
- [ ] Humanity meter

### PHASE 2: Missing Item Icons (6 images) — Nano Banana
- [ ] Tracking Collar
- [ ] Glow Lantern
- [ ] Shield Collar
- [ ] Speed Treat
- [ ] Mega Meal
- [ ] Repellent Incense

### PHASE 3: Resource Icons (4 images) — Nano Banana
- [ ] Wood
- [ ] Cloth
- [ ] Herbs
- [ ] Metal

### PHASE 4: Ability Icons (3 images) — Nano Banana
- [ ] Bark Stun
- [ ] Shield Zone
- [ ] Rooftop Path

### PHASE 5: Backgrounds (4 images) — Nano Banana
- [ ] Night town
- [ ] Blood moon overlay
- [ ] Storm overlay
- [ ] Eclipse overlay

### PHASE 6: Ending Screens (4 images) — Nano Banana
- [ ] Golden Dawn
- [ ] Town Lost
- [ ] Wild Pact
- [ ] Pet Ascension

### PHASE 7: Pet Portraits (2 images) — Nano Banana
- [ ] Dog portrait
- [ ] Cat portrait

### PHASE 8: Environment Tiles (10 images) — Nano Banana
- [ ] Cottage (day)
- [ ] Cottage (night)
- [ ] Path tile
- [ ] Grass tile
- [ ] Tree (day)
- [ ] Tree (night)
- [ ] Street lamp
- [ ] Fence
- [ ] Market stall
- [ ] Fountain

### PHASE 9: UI Frames (6 images) — Nano Banana
- [ ] HUD panel
- [ ] Pause panel
- [ ] Menu button (normal)
- [ ] Menu button (hover)
- [ ] Dialogue box
- [ ] Notification toast

### PHASE 10: VFX Textures (5 images) — Nano Banana
- [ ] Corruption particle
- [ ] Healing sparkle
- [ ] Shield dome
- [ ] Bark shockwave
- [ ] Speed trail

### PHASE 11: Logo & Icon (2 images) — Nano Banana
- [ ] Game logo
- [ ] App icon

### PHASE 12: Cursor & Interaction (2 images) — Nano Banana
- [ ] Interact prompt [E]
- [ ] Speech bubble

### PHASE 13: Zombie Spritesheets (4 images) — Nano Banana
- [ ] Zombie from Character1
- [ ] Zombie from Character2
- [ ] Zombie from Character3
- [ ] Zombie from Character4

### PHASE 14: Animated Sequences (8 videos) — Veo 3.1
- [ ] Title screen ambient loop
- [ ] Day-to-night transition
- [ ] Zombie transformation
- [ ] Golden Dawn ending cinematic
- [ ] Town Lost ending cinematic
- [ ] Bark Stun VFX
- [ ] Shield Zone VFX
- [ ] Blood Moon event

---

## SUMMARY

| Category | HAVE (existing) | GENERATE | Tool |
|----------|----------------|----------|------|
| Character Spritesheets | 4 (full sets) | 0 | — |
| Character Portraits | 4 | 0 | — |
| Pet Sprites (Dog + Cat ONLY) | 2 | 0 | — |
| Pet Portraits | 0 | **2** | Nano Banana |
| Zombie Transforms (concept) | 4 | 0 | — |
| Zombie Spritesheets (gameplay) | 0 | **4** | Nano Banana |
| Day Background | 1 (+ 2 pixel variants) | 0 | — |
| Night Background | 0 | **1** | Nano Banana |
| Event Overlays | 0 | **3** | Nano Banana |
| Meters (Health, Hunger, Fear) | 3 | 0 | — |
| Meters (Stamina, Loyalty, Panic, Humanity) | 0 | **4** | Nano Banana |
| Difficulty Badges | 3 | 0 | — |
| Item Icons (food, medkit, toy, alarm, repel) | 5 | 0 | — |
| Item Icons (collar, lantern, shield, treat, meal, incense) | 0 | **6** | Nano Banana |
| Resource Icons | 0 | **4** | Nano Banana |
| Ability Icons | 0 | **3** | Nano Banana |
| Ending Screens | 0 | **4** | Nano Banana |
| Environment Tiles | 0 | **10** | Nano Banana |
| UI Frames & Panels | 0 | **6** | Nano Banana |
| VFX Textures | 0 | **5** | Nano Banana |
| Logo & Icon | 0 | **2** | Nano Banana |
| Cursor & Interaction | 0 | **2** | Nano Banana |
| Animated Videos | 0 | **8** | Veo 3.1 |
| **TOTALS** | **26 assets** | **64 images + 8 videos** | |

---

## PRODUCTION ORDER (Recommended)

1. **Logo & Icon** (2) — Establish brand identity
2. **Missing Meters** (4) — Complete the HUD immediately
3. **Missing Item Icons + Resources** (10) — Populate gameplay UI
4. **Ability Icons** (3) — Complete combat UI
5. **Pet Portraits** (2) — Dog + Cat for HUD
6. **Zombie Spritesheets** (4) — Enable night gameplay visuals
7. **Night Background + Event Overlays** (4) — Complete day/night visual cycle
8. **Environment Tiles** (10) — Replace colored rectangles with real art
9. **UI Frames & Panels** (6) — Polish all menus and HUD
10. **Ending Screens** (4) — Story payoff art
11. **VFX Textures** (5) — Visual polish layer
12. **Cursor & Interaction** (2) — Final interaction polish
13. **Animated Videos** (8) — Cinematic polish (Veo 3.1, last)
