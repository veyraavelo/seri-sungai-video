# Episode Templates

Use these templates to write a 30 second episode script before generation. Every template has a count lock: state the exact counts in every clip prompt and keep them identical from basket to serving. Prefer one main ingredient; two-dish episodes are harder to keep consistent.

Episodes are generated as 3 clips of about 10 seconds: clip 1 hook and clean, clip 2 season and start cooking, clip 3 finish and serve. Generate clip 1 first, QA it frame by frame, and get the user's style approval before continuing. See the style guide for hand rules and the master prompts.

## Blank episode script

```text
Title:
Dish:
Count lock (exact counts, held in every shot):
Audio: new sound design matching each scene, do not copy reference audio, no music, no narration, no dialogue
Clip 1 beats (hook, gather, clean):
Clip 2 beats (season, start cooking):
Clip 3 beats (finish cooking, fresh finish, final serving shot):
Hand choreography per shot:
Keyframe anchors needed:
Cover text:
Caption:
Hashtags:
Pinned comment:
Shorts title:
QA risks:
```

## Grilled fish with bumbu kuning (approved example)

Count lock: exactly 1 fish, 1 lime. Bumbu kuning: 1 turmeric root, 2 garlic cloves, 1 shallot, 5 red chilies, salt.

- Clip 1: one silver fish leaps into a woven bamboo basket held from below by both orange-sleeved hands, basket set on a mossy rock, fish rinsed in the river (one hand supports from below, the other pours water), clean fish placed on a wooden board, hands resting beside the board. Hold the final frame.
- Clip 2: bumbu kuning ingredients in a wooden mortar, ground into yellow paste, rubbed over the one fish, fish placed on a wire grill over charcoal embers. End as the skin starts turning golden.
- Clip 3: fish grills golden brown and glossy, flipped once with wooden tongs, served on banana leaf on a bamboo mat, one halved lime squeezed over it, final serving shot held with the river behind.

Ready-to-use prompts for this episode are at the end of this file.

## Shrimp and mushroom egg (reference episode)

Count lock example: exactly 4 shrimp skewers and 1 mushroom egg pan. Two dishes, so check counts in every QA frame.

- Hook with a woven basket lifting from the river while shrimp splash in clear water.
- Rinse and devein the shrimp, grind garlic with black pepper, coat the shrimp, thread them on skewers.
- Grill the shrimp until the color changes from blue grey to bright orange, then squeeze lime over them.
- Pick oyster mushrooms, tear them, slice spring onion, saute the mushrooms in an iron pan, pour beaten egg over them.
- Close with the mushroom egg pan and shrimp skewers side by side on a mossy rock.

## Corn and vegetable skewers

Count lock example: exactly 2 corn cobs and 2 vegetable skewers.

- Hook with bright corn and colorful vegetables lifted in a woven basket beside the river, palms supporting the basket from below.
- Husk and rinse the corn, wash mushrooms, peppers, and small eggplants in a wooden bowl.
- Grind garlic, mix with melted butter and salt, brush over the corn and vegetables.
- Thread mushrooms, peppers, and eggplants into colorful skewers.
- Grill the corn and skewers over embers until the corn turns golden with caramel marks and the vegetables soften with gloss.
- Finish with chopped herbs and lime, close on the corn and skewers side by side on a bamboo mat.

## Forest mushroom soup

Count lock example: exactly 1 wooden bowl of soup served.

- Hook with oyster mushrooms gathered from a mossy log into a woven basket.
- Tear the mushrooms, pick fern leaves or spring onion, slice the greens on a wooden board.
- Grind garlic and shallot, warm the paste briefly, pour clear water into an iron pot over embers.
- Add mushrooms and let the soup simmer gently with steam.
- Finish with spring onion and serve the soup in a wooden bowl beside the river.

## Cassava and honey bananas

Count lock example: exactly 2 cassava roots and 2 bananas in every shot. A previous version failed because the count changed between scenes (one peeled, two rinsed, three on the grill, two served); never repeat that.

- Hook with exactly 2 cassava and 2 bananas in a woven basket at the river edge, palms supporting the basket from below.
- Peel and rinse both cassava; peeling must not split or duplicate either root.
- Grill the cassava over embers until the skin cracks and the flesh steams; grill both bananas until the skins brown and the fruit softens.
- Drizzle forest honey from a wooden spoon and add a light sprinkle of grated coconut.
- Close with the 2 cassava and 2 bananas side by side on a bamboo mat.

## Posting package checklist

- Cover image at 1080 by 1920 with short cover text outside the video.
- Three caption options when the user wants choices, or one final caption when speed matters.
- Hashtags that match the dish, the river setting, animation, ASMR, slow living, and Indonesian food when relevant.
- One pinned comment that asks a simple either/or question or invites the next episode choice.
- One Shorts title that names the dish and the river setting.
- Label `@moveveyraa` applied as a post-render overlay on the final video, with an unlabeled master kept.
- Download link delivered with the video, expiry stated in the user's timezone.

---

# Prompt Ikan Sungai Bakar Bumbu Kuning Pedas

Episode vertikal 9:16, 720x1280, total sekitar 30 detik = 3 klip x 10 detik.
Kunci jumlah: tepat 1 ekor ikan, 1 jeruk nipis. Bumbu kuning: 1 kunyit, 2 bawang putih, 1 bawang merah, 5 cabai merah, garam.

## Blok gaya (dipakai di semua prompt)

```text
Flat, simple 2D cel-shaded anime, clean thin outlines, flat color areas, minimal detail, close-up shots, clear teal river over smooth mossy stones, simple green forest background, soft daylight, traditional woven bamboo basket, wooden board, wooden mortar, charcoal grill over glowing embers, calm cozy ASMR slow-living mood. Only two hands and forearms visible, both wrists covered by plain orange sleeves clearly visible in every shot, left hand entering from the bottom-left corner, right hand entering from the bottom-right corner, natural relaxed hand positions, five fingers on each hand. No face, no body, no text, no logo, no watermark, no modern objects, no plastic.
```

Negative prompt:

```text
photorealistic, 3D render, CGI, detailed painterly illustration, semi-realistic, dark, horror, messy, blurry, deformed hands, extra fingers, missing fingers, hands from the same side, hands dropping from the top edge, bare forearms without sleeves, cropped sleeves, face, body, legs, text, watermark, logo, city, modern kitchen, plastic, neon colors, fast motion, shaky camera, extra fish, duplicate ingredients, music, soundtrack, narration, dialogue, copied reference audio
```

## Prompt foto anchor (buat dan setujui dulu sebelum video)

### Anchor 1 - Hook keranjang

```text
Vertical 9:16 keyframe still, flat simple 2D cel-shaded anime matching the reference style. Clear teal river over smooth mossy stones, simple green background. Exactly ONE silver river fish leaping out of the water with a small splash, about to land in a woven bamboo basket held over the river. Hand positions must look completely natural: left hand from the bottom-left corner, right hand from the bottom-right corner, both wrists covered by plain orange sleeves clearly visible, both palms supporting the basket from BELOW, fingers gently curled under its base, thumbs resting on the outer rim. Hands do not pinch the rim from above and do not cover the basket opening. Only hands and forearms, no face, no other ingredients, no text, no watermark.
```

### Anchor 2 - Membilas ikan

```text
Vertical 9:16 keyframe still, flat simple 2D cel-shaded anime matching the reference style. Close-up in clear teal river water over mossy stones. Exactly ONE silver fish being rinsed: the left hand supports the fish from below in the water, the right hand gently pours water over the fish. Left hand from the bottom-left, right hand from the bottom-right, both plain orange sleeves clearly visible, relaxed natural grip, five fingers each. Only hands and forearms, no face, no other ingredients, no text, no watermark.
```

### Anchor 3 - Ikan bersih di talenan

```text
Vertical 9:16 keyframe still, flat simple 2D cel-shaded anime matching the reference style. Exactly ONE clean silver fish lying on a wooden board on a mossy rock beside the clear teal river. Both hands rest lightly on the rock on the left and right sides of the board, fingers relaxed, not pressing on the board, both plain orange sleeves clearly visible. Only hands and forearms, no face, no other ingredients, no text, no watermark.
```

### Anchor 4 - Bahan bumbu kuning

```text
Vertical 9:16 keyframe still, flat simple 2D cel-shaded anime matching the reference style. A wooden mortar on a mossy rock beside the clear teal river containing exactly: 1 turmeric root, 2 garlic cloves, 1 shallot, 5 red chilies, and a pinch of salt. One orange-sleeved hand holds the mortar steady from the left, the other orange-sleeved hand holds a wooden pestle above the ingredients from the right. Both sleeves clearly visible, natural hand positions. Only hands and forearms, no face, no text, no watermark.
```

### Anchor 5 - Panggangan

```text
Vertical 9:16 keyframe still, flat simple 2D cel-shaded anime matching the reference style. Exactly ONE whole fish coated in yellow turmeric paste grilling on a simple wire grill over glowing orange charcoal embers between mossy stones, thin steam rising, clear teal river behind. Orange-sleeved hands holding wooden tongs from the right side, left orange-sleeved hand resting near the grill, both sleeves clearly visible, natural positions. Only hands and forearms, no face, no text, no watermark.
```

### Anchor 6 - Penyajian akhir

```text
Vertical 9:16 keyframe still, flat simple 2D cel-shaded anime matching the reference style. Exactly ONE golden-brown grilled fish with glossy skin and thin steam, served on a banana leaf on a woven bamboo mat on a mossy rock, exactly ONE halved lime beside it, clear teal river flowing behind. Both orange-sleeved hands resting lightly on the left and right sides of the mat, fingers relaxed, both sleeves clearly visible. Only hands and forearms, no face, no text, no watermark.
```

## Prompt video per klip

### Klip 1 - Hook dan bersih (10 detik)

```text
Vertical 9:16 video, about 10 seconds, flat simple 2D cel-shaded anime matching the reference video and contact sheet exactly: clean thin outlines, flat color areas, minimal detail, close-up shots, gentle static camera, clean cuts. Clear teal river, smooth mossy stones, simple green background, woven bamboo basket, wooden board.

COUNT LOCK: exactly ONE silver river fish in the entire clip. One fish leaps, one fish in the basket, one fish rinsed, one fish on the board. No second fish, no duplicates, no other ingredients.

HANDS: exactly two hands, left hand entering from the bottom-left corner, right hand from the bottom-right corner, both wrists covered by plain orange sleeves clearly visible in every shot. Natural positions, five fingers each, no morphing.

Beats:
1. Both palms support the woven bamboo basket from below over the river, fingers curled under the base, thumbs on the outer rim, as exactly one silver fish leaps in with a small splash.
2. The two hands lower the basket onto a mossy rock and release it, sliding away left and right.
3. Left hand supports the one fish from below in the clear river water while the right hand gently pours water over it.
4. Both hands place the clean fish on a wooden board on the mossy rock, then rest lightly beside the board on the left and right, fingers relaxed. Hold this final frame briefly.

Audio: new sound design matching each scene: river water flowing, fish splash, gentle rinsing splashes, basket and board sounds, do not copy reference audio, no music, no narration, no dialogue.
```

### Klip 2 - Bumbu kuning dan mulai bakar (10 detik)

```text
Vertical 9:16 video, about 10 seconds, flat simple 2D cel-shaded anime matching the reference exactly, close-up shots, gentle static camera, clean cuts. Continue from the previous clip: exactly ONE clean silver fish on a wooden board on a mossy rock beside the clear teal river.

COUNT LOCK: exactly 1 fish, and the bumbu kuning ingredients are exactly 1 turmeric root, 2 garlic cloves, 1 shallot, 5 red chilies, and salt. Nothing duplicates or disappears.

HANDS: left hand from the bottom-left, right hand from the bottom-right, both plain orange sleeves clearly visible in every shot, natural positions, five fingers each.

Beats:
1. The bumbu kuning ingredients sit in a wooden mortar beside the board: 1 turmeric root, 2 garlic cloves, 1 shallot, 5 red chilies, salt.
2. Left hand holds the mortar steady, right hand grinds the ingredients with a wooden pestle into a smooth yellow paste.
3. Both hands rub the yellow paste evenly over the one fish on the board.
4. The hands place the coated fish onto a simple wire grill over glowing orange charcoal embers. End as the skin just starts turning golden, thin steam rising.

Audio: new sound design matching each scene: river water, mortar grinding, paste rubbing, charcoal crackle, first soft sizzle, do not copy reference audio, no music, no narration, no dialogue.
```

### Klip 3 - Matang dan sajian (10 detik)

```text
Vertical 9:16 video, about 10 seconds, flat simple 2D cel-shaded anime matching the reference exactly, close-up shots, gentle static camera, clean cuts. Continue from the previous clip: exactly ONE fish coated in yellow paste grilling on a wire grill over glowing charcoal embers beside the clear teal river.

COUNT LOCK: exactly 1 fish and exactly 1 lime in the entire clip.

HANDS: left hand from the bottom-left, right hand from the bottom-right, both plain orange sleeves clearly visible in every shot, natural positions, five fingers each.

Beats:
1. The fish grills until the skin turns golden brown and glossy, thin steam rising, embers glowing.
2. Orange-sleeved hands flip the fish once with wooden tongs; the other side is golden and steaming.
3. The grilled fish is placed on a banana leaf on a woven bamboo mat on a mossy rock.
4. One hand squeezes exactly one halved lime over the fish, droplets falling.
5. Final serving shot held to the end: golden grilled fish on banana leaf, lime half beside it, thin steam, teal river flowing behind, both hands resting lightly on the left and right sides of the mat.

Audio: new sound design matching each scene: river water, charcoal crackle, sizzling grill, tongs on the grill, lime squeeze, gentle serving sounds, do not copy reference audio, no music, no narration, no dialogue.
```

## Setelah video jadi

1. QA frame demi frame tiap klip sebelum lanjut: jumlah bahan, posisi tangan, lengan oranye, bentuk alat, gaya flat 2D, tanpa wajah/teks/objek modern. Gagal satu saja, generate ulang klip itu.
2. Rakit 3 klip jadi sekitar 30 detik, cek 720x1280, 24 fps.
3. Pasang label @moveveyraa sebagai overlay setelah render (ukuran sedang, kanan bawah, krem hangat, bayangan lembut), simpan master tanpa label.
4. Tonton dan dengarkan utuh sebelum posting.
