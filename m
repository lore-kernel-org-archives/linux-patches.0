Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874056;
	b=TzjP/XRYMVVLAmeCCw3Kkmrwz7WYFRvghwz87hJZK0wLApjikKl3yoL2KroXcYMRP+oc
	 Jd1dOHN+AfxDLlNDqEyLQC+M2SIJII3d2c/c0apJnMITHaZ0biE+pupuL0soQcgUgteNd
	 KmlXNZLkGN/OoPPYufXjp7SYfV48UIRlTfBA50g0xEKBp48dbmWxOGWThoXmPGyyNSWkD
	 zgFLWRUUxlt7KzREiAUcPkGo2fz3OgGniqhrQBUj8dx6WPHWFEYR95WPKG4C9Tcb3h15O
	 ObYV50F8KHCtp0r6WfFfBm170o+aSYjkvmfoaZbRgJkAB/uE42J+4rLv7l7+jmHrcZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874056;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=y8t3ot6mXdsD3/koyxLOose9FaN4l37QaLKjVBAY8tE=;
	b=L247kcSJbHkGdgn/2VLcnRmBKa/SBdUMXi4J9GNkOOYYEm1CJ3uZpZuLKZ5UX7U2kzAi
	 8EHvVkFdwQGkorsnmXNc6w4UqKfc56cwd1QbMuNjSzNco/G0GdQEgngoG+9qCGDWAu7/X
	 co8jSZkgoh8qUtqt3cndveEkxuLq+K+ioap4Ya6Z8jrCkGk7wcQvCYH6ZF3odLktcaWRc
	 QbM0Kyn1f6mBSlTxxVsfQwKzPfu8efuoVcMf//J8oVRhuVNKDAAWVealhWlBV82Mv0pN6
	 ntMeS5HAg2LIGB0/9T5fz2J8aCFmHF3xKhWeLdY4dsOk2Vn0XL99INrse8xACoUZ/fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjHXkhnv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6517B606C88E;
	Mon, 21 Dec 2026 17:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjHXkhnv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DFD61F000D9;
	Mon, 21 Dec 2026 17:27:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874056;
	bh=y8t3ot6mXdsD3/koyxLOose9FaN4l37QaLKjVBAY8tE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gjHXkhnvCtYfmtouwcJoSyKeWVDXepNwccbECecGoRc1Rnw8RISfF9GL8ZO/gUvhj
	 wsOS3UyRPSx8BS2WAckjKZqYb6aZ4UNAgQnAQDw/YquOIIHIqMgC8+tbvKkGjcc/Ug
	 ibCWNoE6R2A/2w+z9htVocwa/jmrFugfC0MgGjX+hkXfnHkuYd5qjHKTRCVRb3n6ze
	 ze3JFqDZ0qkaDhcxIPpaVtiTaoysMevwU/zcbwxDW453AZ/os/mpuRUjtHhUDsQm6I
	 cUlfwWOhnCgaSLjjUBplkCI6Z1BiJMtCCOQPo1Z69Jf6FBs8YjC538a7lA6XFN7mgM
	 AQDfffpkeTqlA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Steven 'Steve' Kendall <skend@chromium.org>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/cs8409: Fix for Dell Cirrus audio jack detect
Date: Mon, 21 Dec 2026 11:56:10 -0500
Message-ID: <20261221171316.1184659-455-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Steven 'Steve' Kendall <skend@chromium.org>

[ Upstream commit f21d232b2ba3997c1fd33cbe37ff47f72d2a9f2a ]

On some models like the Dell Inspiron 15 3520, jack
detection does not work. This patch switches to
delayed work to fix jack plug on Chrome OS for this model.

Assisted-by: LLM
Signed-off-by: Steven 'Steve' Kendall <skend@chromium.org>
Link: https://patch.msgid.link/20261007-fix-headphone-plug-cirrus-dell-v5-1-c28146b18d5c@chromium.org
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Tree is v7.3.6, and the upstream commit (f21d232b2ba39) applies to it
cleanly. I'd backport it, but it's a borderline call.

**Phase 1: commit message**
- Record: subsystem `ALSA: hda/cs8409`. The verb is "Fix". The claim is
  that headphone jack detection doesn't work on some Dell machines (the
  Inspiron 15 3520 is named) under ChromeOS.
- Record: tags are `Assisted-by: LLM`, the author's SoB (Steven Kendall,
  chromium.org), a `Link:` to the v5 posting, and Takashi Iwai's SoB as
  maintainer. There is no Reported-by, Tested-by or Reviewed-by.
- Record: the body gives no stack trace. The symptom is that a headphone
  already plugged in at boot or resume isn't detected. The fix moves the
  first jack-detect run to a delayed worker.
- Record: this is a functional bug fix in the form of a per-device
  quirk. It isn't disguised as anything else.

**Phase 2: diff**
- Record: about 60 lines added across `cs8409.c`, `cs8409.h` and
  `cs8409-tables.c`.
- Record: it adds a new fixup id, `CS8409_WARLOCK_MLK_DELAYED_JD`, and
  moves Dell SSID 0x0BB2 to it from `CS8409_WARLOCK_MLK`. That id falls
  through to the same `WARLOCK_MLK` setup and also sets
  `delay_jack_detect`.
- Record: for that id only, the first jack detect after INIT/BUILD runs
  from a delayed worker 100ms later instead of immediately.
- Record: two changes reach every cs8409/cs42l42 machine, and both are
  harmless:
  - `cancel_delayed_work_sync()` on suspend, which does nothing if the
    worker never ran.
  - `disable_delayed_work_sync()` on remove.
- Record: no new user API. The model-name table gains one entry
  ("warlock mlk delayed jd"), which is standard for quirk ids.
- Record: correctness looks fine.
  - Suspend clears `init_done` before cancelling, and the worker re-
    checks `init_done`, `build_ctrl_done` and `hp_jack_in`.
  - Remove disables the work before the i2c clock is torn down.
  - The worker reads plug status and discards the value, using it only
    as an i2c sanity check. That's odd but harmless.

**Phase 3: git history**
- Record: the 0x0BB2 quirk is present at `cs8409-tables.c:597`, and the
  cs42l42 jack-detect code has been in the tree for many releases.
- Record: the only commit between v7.3.6 and f21d232b2ba39 on these
  files is the fix itself, so there are no prerequisites. `kzalloc_obj`
  and `disable_delayed_work_sync` both exist in this tree.
- Record: the author is a ChromeOS contributor, not the subsystem
  maintainer.

**Phase 4: mailing list**
- Record: `b4 dig -a` shows the patch went through v3, v4 and v5
  (2026-09-15 to 2026-10-07). The applied version is v5, the latest.
- Record: Takashi replied "Applied now to for-next branch." That means
  he queued it as next-cycle material, not as an urgent `for-linus` fix.
- Record: nobody asked for stable in the thread and nobody objected.

**Phase 5: reach**
- Record: the new worker only runs on SSID 0x0BB2. The cancel/disable
  calls run on every cs8409 system and are no-ops there.

**Phase 6: this tree**
- Record: the patch applies cleanly (`git apply --check` passed on all
  three files).

**Phase 7: subsystem**
- Record: HDA codec driver, peripheral criticality. Affects Dell laptops
  with the cs8409 codec.

**Phase 8: impact and risk**
- Record: without the fix, a headphone already plugged in at boot or
  resume isn't detected on this laptop. No crash, but audio is wrong for
  real users.
- Record: the behaviour change is limited to one PCI SSID, so the risk
  is low.

**Phase 9: decision**
- For backporting:
  - It works around a real hardware problem on a shipping laptop.
  - Only one device changes behaviour.
  - It applies cleanly and has no dependencies.
  - The maintainer applied it.
- Against:
  - It's around 60 lines and adds a workqueue item rather than a one-
    line quirk.
  - It went to for-next, not as an urgent fix.
  - The failure only affects audio routing.
  - Only one ChromeOS developer reported and tested it.
- Stable rules checklist:
  1. Correct and tested: PASS (by the author; no Tested-by tag).
  2. Real bug: PASS.
  3. Important: weak PASS (functional, not a crash).
  4. Small and contained: PASS (confined to one device).
  5. No new features or APIs: PASS (quirk id only).
  6. Applies to this tree: PASS.
- Exception category: hardware quirk or workaround.

**Verification**
- [Phase 3] `git describe HEAD` gives v7.3.6. The 0x0BB2 quirk line is
  present, and the file history shows no missing prerequisites.
- [Phase 4] `b4 dig -a` showed v3 to v5, with v5 applied. The thread
  mbox showed Iwai's "Applied now to for-next branch." and no stable
  discussion.
- [Phase 6] `git apply --check` on f21d232b2ba39 succeeded for all three
  files.
- UNVERIFIED: whether the same failure happens on non-ChromeOS
  distributions.

**YES**

 sound/hda/codecs/cirrus/cs8409-tables.c |  9 ++++-
 sound/hda/codecs/cirrus/cs8409.c        | 52 +++++++++++++++++++++++--
 sound/hda/codecs/cirrus/cs8409.h        |  4 ++
 3 files changed, 60 insertions(+), 5 deletions(-)

diff --git a/sound/hda/codecs/cirrus/cs8409-tables.c b/sound/hda/codecs/cirrus/cs8409-tables.c
index b9ec8fb8eab7c..d0cef8492c994 100644
--- a/sound/hda/codecs/cirrus/cs8409-tables.c
+++ b/sound/hda/codecs/cirrus/cs8409-tables.c
@@ -594,7 +594,7 @@ const struct hda_quirk cs8409_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1028, 0x0BA8, "Odin", CS8409_ODIN),
 	SND_PCI_QUIRK(0x1028, 0x0BAA, "Odin", CS8409_ODIN),
 	SND_PCI_QUIRK(0x1028, 0x0BAE, "Odin", CS8409_ODIN),
-	SND_PCI_QUIRK(0x1028, 0x0BB2, "Warlock MLK", CS8409_WARLOCK_MLK),
+	SND_PCI_QUIRK(0x1028, 0x0BB2, "Warlock MLK", CS8409_WARLOCK_MLK_DELAYED_JD),
 	SND_PCI_QUIRK(0x1028, 0x0BB3, "Warlock MLK", CS8409_WARLOCK_MLK),
 	SND_PCI_QUIRK(0x1028, 0x0BB4, "Warlock MLK", CS8409_WARLOCK_MLK),
 	SND_PCI_QUIRK(0x1028, 0x0BB5, "Warlock N3 15 TGL-U Nuvoton EC", CS8409_WARLOCK),
@@ -625,6 +625,7 @@ const struct hda_model_fixup cs8409_models[] = {
 	{ .id = CS8409_BULLSEYE, .name = "bullseye" },
 	{ .id = CS8409_WARLOCK, .name = "warlock" },
 	{ .id = CS8409_WARLOCK_MLK, .name = "warlock mlk" },
+	{ .id = CS8409_WARLOCK_MLK_DELAYED_JD, .name = "warlock mlk delayed jd" },
 	{ .id = CS8409_WARLOCK_MLK_DUAL_MIC, .name = "warlock mlk dual mic" },
 	{ .id = CS8409_CYBORG, .name = "cyborg" },
 	{ .id = CS8409_DOLPHIN, .name = "dolphin" },
@@ -652,6 +653,12 @@ const struct hda_fixup cs8409_fixups[] = {
 		.chained = true,
 		.chain_id = CS8409_FIXUPS,
 	},
+	[CS8409_WARLOCK_MLK_DELAYED_JD] = {
+		.type = HDA_FIXUP_PINS,
+		.v.pins = cs8409_cs42l42_pincfgs,
+		.chained = true,
+		.chain_id = CS8409_FIXUPS,
+	},
 	[CS8409_WARLOCK_MLK_DUAL_MIC] = {
 		.type = HDA_FIXUP_PINS,
 		.v.pins = cs8409_cs42l42_pincfgs,
diff --git a/sound/hda/codecs/cirrus/cs8409.c b/sound/hda/codecs/cirrus/cs8409.c
index c43ff3ef75b6e..12ee71d7a35c0 100644
--- a/sound/hda/codecs/cirrus/cs8409.c
+++ b/sound/hda/codecs/cirrus/cs8409.c
@@ -56,6 +56,9 @@ static int cs8409_parse_auto_config(struct hda_codec *codec)
 }
 
 static void cs8409_disable_i2c_clock_worker(struct work_struct *work);
+static void cs8409_jack_detect_worker(struct work_struct *work);
+static void cs42l42_run_jack_detect(struct sub_codec *cs42l42);
+static int cs8409_i2c_read(struct sub_codec *scodec, unsigned int addr);
 
 static struct cs8409_spec *cs8409_alloc_spec(struct hda_codec *codec)
 {
@@ -69,6 +72,7 @@ static struct cs8409_spec *cs8409_alloc_spec(struct hda_codec *codec)
 	codec->power_save_node = 1;
 	mutex_init(&spec->i2c_mux);
 	INIT_DELAYED_WORK(&spec->i2c_clk_work, cs8409_disable_i2c_clock_worker);
+	INIT_DELAYED_WORK(&spec->jack_detect_work, cs8409_jack_detect_worker);
 	snd_hda_gen_spec_init(&spec->gen);
 
 	return spec;
@@ -115,6 +119,28 @@ static void cs8409_disable_i2c_clock_worker(struct work_struct *work)
 	cs8409_disable_i2c_clock(spec->codec);
 }
 
+/*
+ * cs8409_jack_detect_worker - Perform initial jack detection once hardware is settled
+ *
+ * Defer initial jack detection. On ChromeOS and possibly other platforms this
+ * delay is required for jack detection to work as expected.
+ */
+static void cs8409_jack_detect_worker(struct work_struct *work)
+{
+	struct cs8409_spec *spec = container_of(work, struct cs8409_spec, jack_detect_work.work);
+	struct sub_codec *cs42l42 = spec->scodecs[CS8409_CODEC0];
+
+	if (spec->init_done && spec->build_ctrl_done && !cs42l42->hp_jack_in) {
+		int reg_ts_status = cs8409_i2c_read(cs42l42, CS42L42_TSRS_PLUG_STATUS);
+
+		/* error case */
+		if (reg_ts_status < 0)
+			return;
+
+		cs42l42_run_jack_detect(cs42l42);
+	}
+}
+
 /*
  * cs8409_enable_i2c_clock - Enable I2C clocks
  * @codec: the codec instance
@@ -951,6 +977,8 @@ static void cs8409_remove(struct hda_codec *codec)
 {
 	struct cs8409_spec *spec = codec->spec;
 
+	/* Disable jack detect work */
+	disable_delayed_work_sync(&spec->jack_detect_work);
 	/* Cancel i2c clock disable timer, and disable clock if left enabled */
 	cancel_delayed_work_sync(&spec->i2c_clk_work);
 	cs8409_disable_i2c_clock(codec);
@@ -1020,6 +1048,9 @@ static int cs8409_cs42l42_suspend(struct hda_codec *codec)
 
 	cs8409_enable_ur(codec, 0);
 
+	/* Cancel jack detect work first as it accesses CS42L42 over I2C */
+	cancel_delayed_work_sync(&spec->jack_detect_work);
+
 	for (i = 0; i < spec->num_scodecs; i++)
 		cs42l42_suspend(spec->scodecs[i]);
 
@@ -1153,6 +1184,9 @@ void cs8409_cs42l42_fixups(struct hda_codec *codec, const struct hda_fixup *fix,
 			spec->scodecs[CS8409_CODEC0]->full_scale_vol = CS42L42_FULL_SCALE_VOL_0DB;
 			spec->speaker_pdn_gpio = CS8409_CYBORG_SPEAKER_PDN;
 			break;
+		case CS8409_WARLOCK_MLK_DELAYED_JD:
+			spec->delay_jack_detect = 1;
+			fallthrough;
 		case CS8409_WARLOCK_MLK:
 		case CS8409_WARLOCK_MLK_DUAL_MIC:
 			spec->scodecs[CS8409_CODEC0]->full_scale_vol = CS42L42_FULL_SCALE_VOL_0DB;
@@ -1197,8 +1231,13 @@ void cs8409_cs42l42_fixups(struct hda_codec *codec, const struct hda_fixup *fix,
 		cs8409_cs42l42_hw_init(codec);
 		spec->init_done = 1;
 		if (spec->init_done && spec->build_ctrl_done
-			&& !spec->scodecs[CS8409_CODEC0]->hp_jack_in)
-			cs42l42_run_jack_detect(spec->scodecs[CS8409_CODEC0]);
+			&& !spec->scodecs[CS8409_CODEC0]->hp_jack_in) {
+			if (spec->delay_jack_detect)
+				schedule_delayed_work(&spec->jack_detect_work,
+						msecs_to_jiffies(CS8409_JACK_DETECT_DELAY_MS));
+			else
+				cs42l42_run_jack_detect(spec->scodecs[CS8409_CODEC0]);
+		}
 		break;
 	case HDA_FIXUP_ACT_BUILD:
 		spec->build_ctrl_done = 1;
@@ -1208,8 +1247,13 @@ void cs8409_cs42l42_fixups(struct hda_codec *codec, const struct hda_fixup *fix,
 		 * Run immediately after init.
 		 */
 		if (spec->init_done && spec->build_ctrl_done
-			&& !spec->scodecs[CS8409_CODEC0]->hp_jack_in)
-			cs42l42_run_jack_detect(spec->scodecs[CS8409_CODEC0]);
+			&& !spec->scodecs[CS8409_CODEC0]->hp_jack_in) {
+			if (spec->delay_jack_detect)
+				schedule_delayed_work(&spec->jack_detect_work,
+						msecs_to_jiffies(CS8409_JACK_DETECT_DELAY_MS));
+			else
+				cs42l42_run_jack_detect(spec->scodecs[CS8409_CODEC0]);
+		}
 		break;
 	default:
 		break;
diff --git a/sound/hda/codecs/cirrus/cs8409.h b/sound/hda/codecs/cirrus/cs8409.h
index be1714a84fff4..dacc1083b9d46 100644
--- a/sound/hda/codecs/cirrus/cs8409.h
+++ b/sound/hda/codecs/cirrus/cs8409.h
@@ -247,6 +247,7 @@ enum cs8409_coefficient_index_registers {
 #define CS8409_CS42L42_AMIC_PIN_NID		CS8409_PIN_ASP1_RECEIVER_A
 #define CS8409_CS42L42_DMIC_PIN_NID		CS8409_PIN_DMIC1_IN
 #define CS8409_CS42L42_DMIC_ADC_PIN_NID		CS8409_PIN_DMIC1
+#define CS8409_JACK_DETECT_DELAY_MS		100
 
 /* Dolphin */
 
@@ -266,6 +267,7 @@ enum {
 	CS8409_BULLSEYE,
 	CS8409_WARLOCK,
 	CS8409_WARLOCK_MLK,
+	CS8409_WARLOCK_MLK_DELAYED_JD,
 	CS8409_WARLOCK_MLK_DUAL_MIC,
 	CS8409_CYBORG,
 	CS8409_FIXUPS,
@@ -339,12 +341,14 @@ struct cs8409_spec {
 	unsigned int i2c_clck_enabled;
 	unsigned int dev_addr;
 	struct delayed_work i2c_clk_work;
+	struct delayed_work jack_detect_work;
 
 	unsigned int playback_started:1;
 	unsigned int capture_started:1;
 	unsigned int init_done:1;
 	unsigned int build_ctrl_done:1;
 	unsigned int speaker_muted:1;
+	unsigned int delay_jack_detect:1;
 
 	/* verb exec op override */
 	int (*exec_verb)(struct hdac_device *dev, unsigned int cmd, unsigned int flags,
-- 
2.53.0

