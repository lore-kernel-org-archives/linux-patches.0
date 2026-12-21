Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874614;
	b=TbizcmkbxU22nvcpzb7OlFSDUn+HWjZC2vJm4mmDP/VkwMeIOEpApWVUu8pq1tBD4EMW
	 MH9BD8exDrNWFL7RLR6rjhSBD3rPv0Eb/+VEsWhTh5wQlxBwUZXYl/kJ8c6vQ1Kvntvpc
	 oIKzT3PH5WoggnTzZPFdyf46eZoDtW7sJS9+EnOHDpbtOt61pJfYOhBKxx2rwNIb86AWS
	 Rk+hZ2MGSZi6xsKYa3dIEKCLJL88Uv9IBaB6favZVsATZWmLqeAMWvHE6aJXuLfcMa4f/
	 i8XQg2+tY4ahZqpkxfnP6qqDqW9oH6xnpv6JsMvsSCaoUFn2DDvY5RFV+FRLjSgQKHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=/YbSkUecPKl+d61mYtzatsoOFn7+2M7svbIyq4tsUHk=;
	b=zw7t60FHbuX/uwvcTMN1ygS2b5MUwIJohWX6KNUup8BRD+XZU/491/iSt5/zNqZc9Put
	 QyzSp6MdYOxbF7xExuJpn8C8LlBf6Z74wrfhTmbAULR381ov9Dmf61UU1br8wFzvVGsX8
	 DjnBdWF//tE8+hZKwmcA2Xg3L7W49cAczQd3TRWMf5wQ02eB1Q0ZA0tvaUkkHPM3gIxnb
	 Nhs6U/usnRAWY+a9GOGnZRSejRuhb1/6c3ntJtym4JRkLSmJR+uf56bzATBtBKqz/1Rls
	 e/9FAEBkriJmAf9rqQHYtpIXkacsJfVPBKfosLXUHKcOhabUQ2njC3X+PA8/N3wVAJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlZZdk2n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3C06132168;
	Mon, 21 Dec 2026 17:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlZZdk2n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E4EE1F00AC4;
	Mon, 21 Dec 2026 17:36:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874614;
	bh=/YbSkUecPKl+d61mYtzatsoOFn7+2M7svbIyq4tsUHk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XlZZdk2nx5U2K7dmqN4Zl3vdkFv5f1ymIe+gltxP63upJh2kHSfk6n3htkU5C7zOt
	 Ng7JH8MyHgFBpgQ/kO50bQK09z8ZLztK/1TooAzpDVmfROVAC21jYpvBF1TWcK6+QP
	 WWdzusWdAzXeSMlv1tOh3C7Be8kxPmRxEC6LIWKGsdGvpf2CWr1Sb8wLrbGw85M2ij
	 oKAdw3FpHoeSrVlAf4THDbR91VSWL4pWqN3Iulop9Rqe5B9TUF+Of0I3gaxH8VHkau
	 M7IJFarhQ8ldT9PBl5LhVQ1eDanOn8Gf/1tpcHoWJ3uoZsdbuMmFOglhi2x/ELZ3oG
	 YPXCUxZWS3oQA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zhang Heng <zhangheng@kylinos.cn>,
	jmoises <moises_gc97@hotmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] ALSA: hda/realtek: Add quirk for HP Pavilion 15-cw1xxx
Date: Mon, 21 Dec 2026 12:01:20 -0500
Message-ID: <20261221171316.1184659-765-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Zhang Heng <zhangheng@kylinos.cn>

[ Upstream commit 26868f2e598b01d728473f1dbf4695627b8d02f5 ]

HP Pavilion 15-cw1034la (ALC295, SSID 103c:8615) has silent internal
speakers with the generic fixup.  Add ALC295_FIXUP_HP_CW1XXX to set
COEF 0x0d=0xa023 and chain to ALC295_FIXUP_HP_X360.

Reported-by: jmoises <moises_gc97@hotmail.com>
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=221534
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261118015552.201306-3-zhangheng@kylinos.cn
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `26868f2e598b` to the checked-out Linux v7.3.6 tree.** The HP
Pavilion 15-cw1034la has a documented loss of internal speaker output. I
tested the lookup against the compiled driver tables. The stock driver
has no entry for `103c:8615` and matches the generic HP fallback. With
the patch, the same ID matches the new speaker quirk. All three hunks
apply cleanly, and the patched codec object compiles.

The qualification is hardware testing. The reporter restored full-volume
playback with firmware that included the same speaker coefficients
**and** extra writes to pin `0x14`. The author considered those pin
writes unnecessary. I found no playback result for the exact submitted
patch. [Bug report and test
discussion](https://bugzilla.kernel.org/show_bug.cgi?id=221534)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `ALSA: hda/realtek` · **Add** · select a speaker quirk
for the HP Pavilion 15-cw1xxx. |
| 1.2 Tags | `Reported-by: jmoises <moises_gc97@hotmail.com>`. `Signed-
off-by: Zhang Heng <zhangheng@kylinos.cn>` and `Signed-off-by: Takashi
Iwai <tiwai@suse.de>`. One reporter. No `Fixes`, `Tested-by`, `Reviewed-
by`, `Acked-by`, or stable `Cc` trailer. The two URL trailers are
[Closes](https://bugzilla.kernel.org/show_bug.cgi?id=221534) and [Link](
https://patch.msgid.link/20261118015552.201306-3-zhangheng@kylinos.cn).
|
| 1.3 Body | The author identifies silent internal speakers on the
15-cw1034la with an ALC295 and subsystem ID `103c:8615`. The generic
fixup omits the board-specific speaker setup. The message specifies
coefficient `0x0d = 0xa023` and the HP x360 chain. It gives no affected-
version range. |
| 1.4 Hidden fix | The subject says “Add,” but the body describes a
concrete failure of existing hardware. Normal internal-speaker playback
is the functionality being repaired. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/hda/codecs/realtek/alc269.c`, **12
additions, zero deletions**. Three data hunks. No function body changes.
|
| 2.2 Code flow | **Hunk 1** adds an internal fixup ID. **Hunk 2**
defines its action: select coefficient `0x0d` on node `0x20`, write
`0xa023`, and chain to `ALC295_FIXUP_HP_X360`. **Hunk 3** associates PCI
subsystem ID `103c:8615` with that action during normal codec probe. |
| 2.3 Mechanism | A missing board-specific match leaves this laptop on
generic HP handling. The new entry selects the existing x360 speaker
setup and supplies the coefficient write documented in the reporter’s
working firmware. |
| 2.4 Quality | The entry uses the driver’s existing verb-list and
chaining mechanisms, with an exact subsystem-device mask of `0xffff`. It
changes no shared function or userspace API. The material uncertainty is
whether the submitted sequence alone restores full output on the laptop.
|

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Blame traces the surrounding x360 entry to driver split
`aeeb85f26c3b` and the adjacent Pavilion x360 quirk to `02bbbf05d19f`.
The underlying x360 speaker helper originated in `bbf8ff6b1d2a`, first
released in v4.18. That dates the **helper**. A missing SSID entry has
no identifiable introducing line. The earliest failure I verified was
the reporter’s CachyOS 7.0.8 system. |
| 3.2 `Fixes` target | No `Fixes` trailer or bisected regression was
supplied. Bugzilla records the issue as a non-regression. |
| 3.3 File history | Local history includes the Acer Aspire internal-
speaker fix `4d7046b68b9c` and separate HP-specific quirks. In upstream
history, this candidate follows `66ffe55a5d3b`, for a THUNDEROBOT
laptop. That commit supplies no symbol used here. |
| 3.4 Author | Zhang Heng is a recurring Realtek codec contributor. The
local author log includes HP, Acer, and Lenovo fixes. `MAINTAINERS`
lists Jaroslav Kysela and Takashi Iwai for sound. Iwai committed this
patch. |
| 3.5 Prerequisites | The local tree contains the x360 fixup, its
speaker helper, its LED and auto-mute chain, and verb-list support. The
candidate applies and compiles independently of its three series
siblings. |

### Phase 4 — Mailing lists and bug report

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the patch ID to **v2
2/4**, November 18. `b4 dig -a` returned v2. A separate archive search
also found **v1 3/4**, November 11. The v2 cover letter says the
Pavilion quirk was unchanged. Iwai accepted all four v2 patches. I found
no objection to this quirk, later revision, or stable nomination in the
reviewed thread. [First submission](https://lore.kernel.org/linux-
sound/20261111125637.1046581-3-zhangheng@kylinos.cn/) · [Maintainer
reply](https://lore.kernel.org/linux-sound/87tslewb78.wl-tiwai@suse.de/)
|
| 4.2 Recipients | `b4 dig -w` identified Iwai, Kysela, `linux-sound`,
`linux-kernel`, Zhang Heng, and jmoises. Iwai’s reply establishes
maintainer acceptance. The recipient list alone does not establish
testing by the other recipients. |
| 4.3 Bug report | One reporter identified the ALC295 and PCI SSID,
reported silence with the generic fixup, and reported full volume with a
firmware workaround. The attachment contains the x360 speaker
programming, the `0xa023` write, and extra pin `0x14` writes. Zhang Heng
attached the narrower patch and requested a test. The retrieved comments
contain no subsequent result. [Bugzilla
comments](https://bugzilla.kernel.org/rest/bug/221534/comment) ·
[Reporter’s codec dump and
firmware](https://bugzilla.kernel.org/attachment.cgi?id=310141) |
| 4.4 Series | The other v2 patches address THUNDEROBOT resume audio,
Lenovo Yoga bass output, and HP 15-fd1xxx mute LEDs. Each targets
different hardware. The v1 review concern involved a separate Cirrus
amplifier patch that was dropped from v2. [Series
discussion](https://lore.kernel.org/linux-
sound/20261118015552.201306-1-zhangheng@kylinos.cn/) |
| 4.5 Stable discussion | A stable-list archive query for the model
names and bug number returned no results. A control query against the
general archive returned both submissions. I found no stable-specific
technical objection or endorsement. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | No function is added or modified. The relevant
consumers are `alc269_probe()`, the HDA fixup dispatcher, `alc_init()`,
and `alc295_fixup_hp_top_speakers()`. |
| 5.2 Callers | The HDA core calls the registered codec driver’s
`.probe`. The local driver registers ALC295 ID `0x10ec0295` with
`alc269_probe()`. That function checks the model/device table before pin
matching and the vendor fallback. A selected fixup prevents the fallback
from replacing it. |
| 5.3 Callees | At `HDA_FIXUP_ACT_PROBE`, the dispatcher calls
`snd_hda_add_verbs()`. At initialization, `alc_init()` calls
`snd_hda_apply_verbs()` before applying the `INIT` fixup chain. The x360
helper configures pin `0x17` and its DAC choices at pre-probe, then
programs its speaker coefficients at init. |
| 5.4 Reachability | Driver binding → `alc269_probe()` → fixup selection
and registration → codec initialization → verb writes. `alc269_resume()`
also invokes codec initialization. A user encounters the symptom through
ordinary playback. Quirk selection happens during the device lifecycle.
|
| 5.5 Similar patterns | The adjacent `ALC295_FIXUP_HP_PAVILION_X360`
also uses coefficient verbs chained to `ALC295_FIXUP_HP_X360`, but
programs `0x0d` to **`0x3000`**. Mapping this laptop to that adjacent
quirk would write a different value from the reported workaround. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local defect | `git describe HEAD` returned **`v7.3.6`**, commit
`1a0388846138e`. A lookup using the local matcher and compiled stock
tables found no device-specific entry for `103c:8615`; the HP vendor
table returned `103c:0000`. This is the fallback described by the
reporter. |
| 6.2 Backport difficulty | `git apply --check --verbose` accepted all
three hunks with line offsets only. I applied the patch to a temporary
copy of the exact `HEAD` source and compiled `alc269.o` with the local
v7.3.6 build headers. No source adjustment was needed. |
| 6.3 Equivalent fix | Local source and path-limited history searches
found no equivalent entry for this model or SSID. Testing the compiled
patched table returned an exact `103c:8615` match. The checked-out
driver source remained clean. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. It affects board-
specific handling in the ALSA Realtek HDA codec driver. |
| 7.2 Activity | The 20-entry local Realtek history includes recent
speaker, microphone, and LED fixes, with changes through November 23.
The driver already uses this quirk mechanism for comparable hardware
problems. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using the ALC269-family driver and matching
subsystem ID. The verified machine is the HP Pavilion **15-cw1034la**.
The evidence does not establish the configuration of every laptop sold
under the broader 15-cw1xxx name. |
| 8.2 Trigger | Normal codec initialization on the affected hardware,
followed by internal-speaker playback. The reporter needed no race,
unusual workload, or error recovery to observe the failure. |
| 8.3 Severity | **MEDIUM** at system level. On the reported machine the
built-in speakers were silent, a complete loss of that output. Bugzilla
lists the issue as *blocking*. |
| 8.4 Trade-off | **High benefit for the affected user, low regression
exposure.** The compiled lookup confirms that the new entry matches the
reported SSID exactly. The main risk is incomplete recovery on that
hardware, because the successful workaround also wrote pin `0x14` and
executed the coefficient writes in a different order. |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on the user report,
matching codec dump, verified local fallback, correspondence with
working firmware, clean application, successful compile, and exact board
match. The evidence against is the gap between the workaround tested on
hardware and the committed sequence. The first affected release and the
playback result of the exact patch on v7.3.6 remain unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **FAIL** on strict hardware
verification | Lookup and compilation passed. Hardware testing
established the broader workaround. No result confirms playback with the
exact patch alone. |
| Fixes a real user bug | **PASS** | The reporter documented silent
speakers, the codec identity, and successful recovery with the
workaround. |
| Important issue | **PASS** | Complete loss of built-in speaker output
is a material hardware defect covered by the local stable rules. |
| Small and contained | **PASS** | 12 added lines in one driver file,
all in data tables. |
| No new feature or API | **PASS** | Uses existing codec support, verbs,
and fixup chaining. |
| Applies to this tree | **PASS** | All three hunks apply directly and
the patched object builds. |

**9.3 Record:** This qualifies as a **hardware-specific audio quirk**.
The checked-out rules explicitly include hardware quirks among real bugs
suitable for stable. [Local stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:10)

**9.4 Record:** Backport the candidate on technical merit. The exact-
match test establishes that v7.3.6 misses the board, and the hardware
report supports both the selected speaker profile and the new
coefficient. Those facts justify the narrowly scoped change despite the
outstanding playback confirmation.

### Verification

- **Phase 1.** Checked the repository root, `Makefile`, `git describe
  HEAD`, and the local commit object. `git show -s --format=fuller`
  confirmed the subject, explanation, author, committer, and five
  trailers.
- **Phase 2.** Checked `git show --stat --numstat --patch` and `git diff
  --check`. Confirmed one file, three hunks, `+12/−0`, and the exact
  node, register, value, chain, and SSID.
- **Phase 3.** Ran range-limited blame on the local file and candidate
  parent, path-limited file and author logs, a symbol-history search on
  the former driver path, and ancestry checks for the helper and
  adjacent quirk. Checked the sound maintainer entry.
  [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:25610)
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`; read the six-
  message v2 thread and the archived v1 submission. Direct web fetches
  of some lore and Bugzilla pages failed. The saved mbox, archive
  mirror, Bugzilla REST metadata, comments, history, and both
  attachments supplied the records above. Queried the stable archive
  separately.
- **Phase 5.** Semcode was unavailable. Traced binding, lookup
  precedence, chained fixups, initialization, resume, and sibling quirks
  directly in the local code. Compared the attachment against the helper
  programmatically: all **280 coefficient writes** in the helper match
  the corresponding firmware sequence. The attachment additionally
  contains the pin `0x14` writes and the explicit `0x0d = 0xa023` pair.
  [Codec probe](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/alc269.c:9458) · [Fixup
  dispatcher](/home/sasha/linux-cve/sound/hda/common/auto_parser.c:784)
  · [Realtek initialization](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/realtek.c:765) · [x360
  helper](/home/sasha/linux-cve/sound/hda/codecs/helpers/hp_x360.c:6)
- **Phase 6.** Searched `HEAD` and file history for the SSID, model, and
  fixup. Ran the clean-apply check. Compiled stock and patched objects
  in temporary directories with the codec build target enabled; the
  workspace’s saved configuration disables Realtek. Used `objcopy`,
  `nm`, and the local lookup function to test both compiled tables.
  Stock returned no specific match and the HP fallback. Patched returned
  `103c:8615` with mask `ffff`.
- **Phase 7.** Checked the codec Kconfig, Makefile, and 20 most recent
  local Realtek changes to verify the driver boundary and subsystem
  activity. [Codec Kconfig](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/Kconfig:45)
- **Phase 8.** Cross-checked Bugzilla’s severity, reported kernel,
  symptom, and working configuration against the dump and local
  initialization path. No physical playback test was available. The
  effect of omitting the extra pin writes remains **unverified**.
- **Phase 9.** Compared those results with the checked-out stable rules.
  The recommendation credits the verified hardware failure, register
  sequence, match scope, and local applicability. It does not count
  maintainer acceptance or a successful build as an acoustic test.

**YES**

 sound/hda/codecs/realtek/alc269.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index a006c16d6f9de..2c92b235d609a 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -4346,6 +4346,7 @@ enum {
 	ALC298_FIXUP_HUAWEI_MBX_STEREO,
 	ALC295_FIXUP_HP_X360,
 	ALC295_FIXUP_HP_PAVILION_X360,
+	ALC295_FIXUP_HP_CW1XXX,
 	ALC221_FIXUP_HP_HEADSET_MIC,
 	ALC285_FIXUP_LENOVO_HEADPHONE_NOISE,
 	ALC295_FIXUP_HP_AUTO_MUTE,
@@ -5849,6 +5850,16 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC295_FIXUP_HP_X360
 	},
+	[ALC295_FIXUP_HP_CW1XXX] = {
+		.type = HDA_FIXUP_VERBS,
+		.v.verbs = (const struct hda_verb[]) {
+			{ 0x20, AC_VERB_SET_COEF_INDEX, 0x0d },
+			{ 0x20, AC_VERB_SET_PROC_COEF, 0xa023 },
+			{}
+		},
+		.chained = true,
+		.chain_id = ALC295_FIXUP_HP_X360
+	},
 	[ALC221_FIXUP_HP_HEADSET_MIC] = {
 		.type = HDA_FIXUP_PINS,
 		.v.pins = (const struct hda_pintbl[]) {
@@ -7761,6 +7772,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8603, "HP Omen 17-cb0xxx", ALC285_FIXUP_HP_MUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x860c, "HP ZBook 17 G6", ALC285_FIXUP_HP_GPIO_AMP_INIT),
 	SND_PCI_QUIRK(0x103c, 0x860f, "HP ZBook 15 G6", ALC285_FIXUP_HP_GPIO_AMP_INIT),
+	SND_PCI_QUIRK(0x103c, 0x8615, "HP Pavilion 15-cw1xxx", ALC295_FIXUP_HP_CW1XXX),
 	SND_PCI_QUIRK(0x103c, 0x861f, "HP Elite Dragonfly G1", ALC285_FIXUP_HP_GPIO_AMP_INIT),
 	SND_PCI_QUIRK(0x103c, 0x864f, "HP Laptop 15-dy0xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x869d, "HP", ALC236_FIXUP_HP_MUTE_LED),
-- 
2.53.0

