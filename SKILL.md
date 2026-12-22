# Seri Sungai Video

Create consistent vertical riverside cooking animation episodes from a reference style. Quality over speed: the user has rejected messy episodes before, so never deliver a clip with known continuity, hand, sleeve, or style flaws. Generate clip by clip, QA every clip frame by frame, and regenerate flawed takes before continuing.

## Core rules

- One main ingredient per episode whenever possible. More ingredients means more count and continuity errors.
- Lock ingredient counts before generating (for example exactly 1 fish and 1 lime; bumbu kuning = 1 turmeric, 2 garlic, 1 shallot, 5 red chilies, salt) and state the exact counts in every clip prompt. The same count holds in every shot from basket to serving; nothing appears, disappears, merges, splits, or duplicates.
- Vertical 9:16 at 720x1280, about 30 seconds total, built as 3 clips of about 10 seconds. Never assume one generation makes the whole episode.
- Flat, simple 2D cel-shaded anime exactly like the reference: clean thin outlines, flat color areas, minimal detail, close-up shots. Not lush detailed illustration, not semi-realistic.
- Clear teal river, smooth mossy stones, simple green background, soft daylight, traditional wood and bamboo tools, charcoal embers.
- Only two hands and forearms, plain orange sleeves visible in every shot, no face or body.
- No text, logos, watermarks, modern kitchens, plastic tools, or city backgrounds in generated frames. The user's label is added later as a post-render overlay.
- Audio is fixed by default: new sound design matching each scene, no music, no narration, no dialogue, and never copy the reference video audio.

## Hand choreography

Hand position is the most common flaw, so write it explicitly in every prompt:

- Exactly two hands: left hand entering from the bottom-left corner, right hand from the bottom-right corner, forearms angled naturally. Never both hands from the same side, never hands dropping in from the top edge.
- Both wrists covered by plain orange sleeves, clearly visible in every shot. No bare forearm, no sleeve cropped to a sliver.
- Holding a basket or bowl: palms support it from below, fingers gently curled under the base, thumbs on the outer rim. Never pinch the rim from above, never cover the opening.
- Rinsing: one hand supports the ingredient from below, the other gently pours or strokes water over it. Relaxed grip, no squeezing.
- On a board or mat: place the food, then rest both hands lightly beside it on the left and right, fingers relaxed, not pressing flat on the surface.
- Five fingers per hand, correct left/right thumbs, no morphing, no merging with objects, no floating hands.

## Workflow

### 1. Concept first, tell the user before generating

Name the dish, the hook, the locked ingredient counts, and the three clip beats. Wait for the user's approval when they ask to hear the concept first.

Reusable beat order: gather, clean, season, cook over open charcoal, fresh finish, serve by the river. One small action per beat, each step completed before the next cut. The visual peak is the cooking change: color, gloss, steam, sizzle, texture. End on the finished dish on a bamboo mat or mossy rock with the river behind, held for a few seconds.

### 2. Photo anchors before video

Create vertical 720x1280 still keyframes for the key shots (hook, rinse, board, seasoning, grill, serving) using the style guide prompts. Check and approve hand positions and style in the stills first; an anchor with wrong hands locks the same error into the video.

### 3. Prepare references

- `assets/contact-sheet.jpg` for visual style.
- The reference video trimmed below the generator limit: total reference media must stay under 30 seconds, so for continuation clips trim a copy to about 15-20 seconds without audio so it fits alongside the previous clip.
- References are for visual style and motion only, never for audio.

### 4. Generate clip 1 only, then stop

Use `media.generate_video` with a new video project for a new episode and reuse the existing video ID for revisions. Generate only the first clip and show it to the user for style and quality approval before continuing, unless the user has already approved the style for this episode.

Every clip prompt must contain: the flat 2D style lock, the exact ingredient count lock, the hand choreography for each shot, the few simple beats, format, and the explicit audio line adapted to the scenes:

```text
Audio: new sound design matching each scene: river water flowing, fish splash, gentle rinsing splashes, charcoal crackle, sizzling grill, do not copy reference audio, no music, no narration, no dialogue
```

Music is added only when the user explicitly asks for music for that episode, and even then the reference audio is never copied.

### 5. QA every clip frame by frame

Inspect a 1-2 fps contact sheet of each clip before continuing:

- Ingredient count exact in every frame
- Hand positions natural in every shot, especially the first and final shots; left/right hands from opposite sides
- Both orange sleeves visible in every shot
- Basket and tools keep their shape, never morph into other objects
- Flat 2D style consistent with the reference, river stays clear teal
- No face, body, text, watermark, modern objects, extra fingers, or dark body shapes in the background

If anything fails, regenerate that clip. Do not continue to the next clip and do not assemble around a flawed clip. Report remaining small flaws plainly.

### 6. Clips 2 and 3, same discipline

Use the previous clip's final frame as the continuity anchor. Restate the count lock and hand choreography in every prompt; never assume the model remembers them. QA and regenerate per clip as in step 5.

### 7. Assemble and check the final cut

- Assemble the three clips into about 30 seconds.
- Run `~/workspace/custom-skills/seri_sungai_video/scripts/check_video.sh` on the finished video: 720x1280, 24 fps, duration, codec.
- Watch the whole episode: hook, gather, clean, season, cooking color change, fresh finish, final serving shot.
- Listen to the audio: scene-matched river and cooking sounds, no music, no narration. If audio cannot be verified by listening, say so plainly instead of claiming it passed.

### 8. Label and delivery

- Add the user's label `@moveveyraa` as a post-render overlay, never generated in-model, so the spelling stays exact: medium size, bottom-right, warm cream, soft shadow, blended into the frame without covering food or hands. Use `scripts/add_label.sh`. Keep an unlabeled master.
- Deliver the finished video in chat with a Muse storage download link (the user's saved preference), write the full download address, and state the expiry in the user's timezone.
- Save the episode script, keyframes, final file path, video ID, audio check, and QA notes in the project notes before closing the task.
- Offer the next episode choices after delivery when the user is building a series.

### 9. Posting package

Cover text, caption options, hashtags, a pinned comment, and a Shorts title live outside the video frames. Cover image at 1080x1920.

## References

- Read [the style guide](references/style-guide.md) before writing prompts: core look, hand rules, master prompts, negative prompt, audio rules, reference handling.
- Read [the episode templates](references/episode-templates.md) for count-locked episode patterns, including the approved ikan bakar bumbu kuning example with ready-to-use prompts.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.
- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Revisi gaya raisaa (21 Des 2026, dari Episode 2 lele jumbo)

Aturan ini lahir dari kegagalan nyata klip 2 dan 4 Episode 2 dan wajib dipatuhi di semua episode berikutnya. Bila bertentangan dengan bagian di atas, bagian ini yang menang.

### Tangan: tepat dua, kecil, wajar
- Tepat DUA tangan total di seluruh klip, di setiap frame. Tidak boleh ada pasangan tangan yang beristirahat di bawah alas sementara tangan lain bekerja dari atas — itu menghasilkan empat tangan.
- Tangan yang menyendok sambal dan memeras jeruk adalah tangan kanan yang sama dari kanan bawah; tangan kiri beristirahat kecil di kiri bawah.
- Tangan kecil di frame dan berproporsi normal; lengan oranye lebar normal, tidak membesar memenuhi layar; jari rapat dan rileks, tidak menyebar kaku; tidak ada tangan melayang tanpa lengan.

### Ikan matang: kaku dan diam total
- Ikan yang sudah matang adalah benda mati yang kaku: pipi, insang, mulut, mata, sirip, ekor, dan badan tidak bergerak, tidak bernapas, tidak berkedut, tidak bergoyang, tidak berubah bentuk selama sajian.
- Satu-satunya perubahan posisi adalah saat dipindahkan sebagai satu benda kaku utuh; bentuk dan pose persis sama sebelum, selama, dan sesudah dipindah.
- Kepala, pipi, dan insang harus cokelat keemasan matang merata sama seperti badan; tidak ada bagian pucat, abu-abu, atau terlihat mentah.

### Pindah ke daun pisang harus terlihat penuh
- Adegan memindahkan ikan dari panggangan ke daun pisang wajib terlihat: diangkat pelan (sodet kayu di bawah badan + penjepit kayu di dekat ekor), dibawa melayang sebentar, lalu diturunkan pelan ke daun pisang.
- Dilarang cut hilang-muncul/teleport dari panggangan langsung ke daun pisang.
- Membalik ikan tidak boleh cepat; bila ada adegan membalik, sangat pelan lalu didiamkan sebentar di panggangan sebelum diangkat. Bila gerakan membalik terlihat aneh/memuntir, buang adegan membaliknya.

### Persiapan ikan tanpa gore
- Belah perut di perut bawah tepat di belakang sirip dada, lurus ke arah ekor sampai sebelum anus.
- Jeroan harus terlihat dikeluarkan, tetapi tersamar: satu gumpalan gelap kecil tak berdetail, sebagian tertutup jari, tanpa darah, tanpa gore, tanpa bentuk/detail organ — aman untuk Facebook/Instagram.
- Iris daging tepat 3 garis miring ±45° di sisi badan paling tebal, dari belakang sirip dada sampai sebelum ekor, tidak memutus tulang, dengan pisau dapur tradisional ukuran sedang bergagang kayu. Ikan tetap utuh.

### QA tambahan wajib
- Hitung tangan di contact sheet 2 fps; satu frame saja bertangan lebih dari dua = klip gagal, generate ulang.
- Periksa crop kepala ikan matang di beberapa frame: pipi/insang/mulut harus diam total dan matang merata.
- Periksa adegan pindah frame demi frame: angkat, melayang, turun harus terlihat; cut teleport = gagal.
- Laporkan cacat kecil apa adanya, termasuk audio yang belum bisa diverifikasi dengan mendengarkan. Jangan kirim klip sebelum lolos cek sendiri; pengguna tidak boleh jadi penemu cacat.
