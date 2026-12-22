# Seri Sungai Style Guide

Use this reference to keep every episode in the same riverside world, with clean hands and locked ingredient counts.

## Core look

- Flat, simple 2D cel-shaded anime exactly like the reference video: clean thin outlines, flat color areas, minimal detail. Not lush detailed illustration, not painterly, not semi-realistic.
- Vertical 9:16 composition for Reels, TikTok, and Shorts, 720x1280.
- Crystal clear teal river over smooth mossy stones, simple green forest background.
- Soft natural daylight, warm food colors, thin steam, wet gloss, visible charcoal embers.
- Only two hands and forearms with plain orange sleeves. No face, no body, no dialogue.
- Traditional tools only: woven bamboo basket, wooden bowl, wooden mortar, wooden board, bamboo mat, banana leaf, simple wire grill, iron pan, wooden tongs and spoon.

## Mood and camera

- Calm, cozy, wholesome, slow living, visual ASMR, appetizing.
- Close-up and medium close-up shots on hands, ingredients, fire, and serving details.
- Gentle or nearly static camera, direct cuts between process steps.
- One small action per beat, completed before the next cut.
- Visual peak is the cooking change: shrimp turning orange, fish turning golden, corn caramelizing, egg setting around mushrooms.

## Count lock

- Decide exact ingredient counts before generating and state them in every prompt, for example: exactly 1 fish and 1 lime; bumbu kuning = 1 turmeric, 2 garlic, 1 shallot, 5 red chilies, salt.
- The same count holds in every shot from basket to serving. Nothing appears, disappears, merges, splits, or duplicates between beats or clips.
- Prefer one main ingredient per episode; extra dishes and ingredients multiply continuity errors.
- Count the main ingredients in QA frames for every beat and regenerate any clip where the count is wrong.

## Hand rules

- Exactly two hands: left hand entering from the bottom-left corner, right hand from the bottom-right corner, forearms angled naturally. Never both hands from the same side, never hands dropping in from the top edge.
- Both wrists covered by plain orange sleeves, clearly visible in every shot. No bare forearm without a sleeve, no sleeve cropped to a sliver.
- Basket or bowl: palms support from below, fingers gently curled under the base, thumbs on the outer rim. Never pinch the rim from above, never cover the opening.
- Rinsing: one hand supports the ingredient from below, the other gently pours or strokes water over it. Relaxed grip, no squeezing.
- Board or mat: place the food, then rest both hands lightly beside it on the left and right, fingers relaxed, not pressing flat on the surface.
- Five fingers per hand, correct left/right thumbs, no morphing, no merging with objects, no floating hands.

## Reusable story pattern

1. Gather the ingredient from the river, forest, or garden.
2. Clean or prepare the ingredient beside the river.
3. Season with a simple mortar paste, salt, herbs, butter, or a fresh squeeze.
4. Cook over open charcoal or in an iron pan on embers.
5. Add the fresh finish: lime, chopped herbs, spring onion, honey, or grated coconut.
6. Serve on a bamboo mat or mossy rock with the river flowing behind the dish, held for a few seconds.

Episodes are built as 3 clips of about 10 seconds. Generate clip 1 first and get the user's style approval before continuing. Use the previous clip's final frame as the continuity anchor for the next clip.

## Master style block

Include this in every image and video prompt, adapted to the dish:

```text
Flat, simple 2D cel-shaded anime, clean thin outlines, flat color areas, minimal detail, close-up shots, clear teal river over smooth mossy stones, simple green forest background, soft daylight, traditional woven bamboo basket, wooden board, wooden mortar, charcoal grill over glowing embers, calm cozy ASMR slow-living mood. Only two hands and forearms visible, both wrists covered by plain orange sleeves clearly visible in every shot, left hand entering from the bottom-left corner, right hand entering from the bottom-right corner, natural relaxed hand positions, five fingers on each hand. No face, no body, no text, no logo, no watermark, no modern objects, no plastic.
```

## Master keyframe prompt

```text
Vertical 9:16 keyframe still, flat simple 2D cel-shaded anime matching the reference style, clean thin outlines, flat colors, minimal detail. [Describe the single shot and the exact ingredient counts.] Hand positions must look completely natural: left hand from the bottom-left corner, right hand from the bottom-right corner, both plain orange sleeves clearly visible, [describe exactly what each hand does, for example: both palms supporting the woven bamboo basket from below, fingers curled under the base, thumbs on the outer rim]. Only hands and forearms, no face, no text, no watermark, no modern objects.
```

Create and approve keyframe stills for the key shots before generating video. An anchor with wrong hands locks the same error into the video.

## Master video clip prompt

```text
Vertical 9:16 video, about 10 seconds, flat simple 2D cel-shaded anime matching the reference video and contact sheet exactly: clean thin outlines, flat color areas, minimal detail, close-up shots, gentle static camera, clean cuts. Clear teal river, smooth mossy stones, simple green background, [tools for this clip].

COUNT LOCK: exactly [counts] in the entire clip. Nothing duplicates, disappears, merges, or splits.

HANDS: exactly two hands, left hand entering from the bottom-left corner, right hand from the bottom-right corner, both wrists covered by plain orange sleeves clearly visible in every shot. Natural positions, five fingers each, no morphing.

Beats:
1. [First simple action, including what each hand does.]
2. [Second simple action.]
3. [Third simple action.]
4. [Final action; hold the final frame briefly as the continuity frame for the next clip.]

Audio: new sound design matching each scene: [scene sounds], do not copy reference audio, no music, no narration, no dialogue.
```

## Negative prompt

```text
photorealistic, 3D render, CGI, detailed painterly illustration, semi-realistic, dark, horror, messy, blurry, deformed hands, extra fingers, missing fingers, hands from the same side, hands dropping from the top edge, bare forearms without sleeves, cropped sleeves, face, body, legs, text, watermark, logo, city, modern kitchen, plastic, neon colors, fast motion, shaky camera, extra ingredients, duplicate ingredients, music, soundtrack, narration, dialogue, copied reference audio
```

## Audio rules

- Every episode is no music and no narration by default. Music is added only when the user explicitly asks for music for that episode.
- Always write the audio instruction explicitly in the generation prompt so the model creates a new sound design matching each scene instead of copying the reference video audio, which otherwise stays out of sync with the new episode. Include this line in every video prompt, adjusting the listed sounds to the actual scenes: "new sound design matching each scene: river water, charcoal crackle, sizzling grill, do not copy reference audio, no music, no narration, no dialogue".
- Sound design uses river water, splashes, mortar grinding, knife on wood, charcoal sizzle, pan sizzle, and gentle serving sounds, timed to the action on screen.
- Verify the final audio by listening. If that is not possible, report it as unverified instead of claiming it passed.

## Reference handling

- Use `assets/contact-sheet.jpg` as the visual style reference.
- Total reference media must stay under the generator's 30 second limit. The bundled reference video is 31 seconds, so trim a copy before use; for continuation clips trim to about 15-20 seconds without audio so it fits alongside the previous clip.
- The reference video is for visual style and motion only, never for its audio.
- Keep the reference world stable even when the dish changes. Change the ingredient, hook, color peak, and fresh finish first.

## QA checklist per clip

Inspect a 1-2 fps contact sheet before continuing:

- Ingredient count exact in every frame
- Hand positions natural in every shot, especially the first and final shots
- Left/right hands from opposite sides, both orange sleeves visible
- Basket and tools keep their shape
- Flat 2D style consistent, river stays clear teal
- No face, body, text, watermark, modern objects, extra fingers, dark body shapes

Any failure means regenerate that clip. Never assemble around a flawed clip.

## Label

Add the user's label `@moveveyraa` as a post-render overlay with `scripts/add_label.sh`, never generated in-model: medium size, bottom-right, warm cream, soft shadow, blended without covering food or hands. Keep an unlabeled master.

## Revisi gaya raisaa (21 Des 2026)

- Tangan tepat dua total di setiap frame, kecil dan berproporsi normal, lengan oranye tidak membesar memenuhi layar, jari rapat rileks. Dilarang pasangan tangan beristirahat di bawah plus tangan bekerja dari atas (empat tangan).
- Ikan matang kaku dan diam total selama sajian: pipi, insang, mulut, mata, sirip, ekor, badan tidak bergerak/bernapas/berkedut/berubah bentuk. Kepala/pipi/insang cokelat keemasan matang merata seperti badan, tanpa bagian pucat/mentah.
- Pindah dari panggangan ke daun pisang harus terlihat penuh: diangkat dengan sodet kayu + penjepit kayu, dibawa melayang, diturunkan pelan. Dilarang cut teleport.
- Membalik ikan sangat pelan lalu didiamkan sebentar di panggangan; gerakan membalik yang aneh/memuntir harus dibuang.
- Jeroan dikeluarkan tersamar tanpa darah/gore/detail organ; belah perut di belakang sirip dada ke arah ekor sebelum anus; tepat 3 irisan miring ±45° dengan pisau sedang bergagang kayu; ikan tetap utuh.
- Negative prompt tambahan: `four hands, three hands, extra hands, second pair of hands, giant hands, huge forearms, oversized orange sleeves, stiff splayed fingers, moving fish, wiggling fish, twitching fish, breathing fish, moving cheek, moving gills, moving mouth, bending fish, morphing fish, live fish, fish teleporting, cut from grill to leaf without transfer, pale raw fish head, undercooked fish, fast flip, blood, gore`
