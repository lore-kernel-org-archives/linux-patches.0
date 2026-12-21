Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873483;
	b=AUJOBynqx3jc0dwoC9PoSn9xWMShrQZEz2/xNG1mdoU/fVfhEx+e1NZPqfopCBFa3Ixx
	 bUOY+IHS34GTROxmL+RXd49CXoG2lbvqEGTHDx4L/4Mb1vBZFRYmmXr1MNQkEeRB9OkTC
	 xgVj2Qv7/pnE47hjOy5vMa5FBmWBgQm67hhkChf9fe3oMVCfynvgZ1rdI3dHiJ50o0r8Z
	 eXDXLQwKWZCkSmrL151eKyhxI9b5OuGkhonklMw8w4hEbXCv+HJTHipOdY+ials4IlGso
	 x2vEVt+c2T5/6ZgQ2Qmas88LVTQJHcBKSnKOXw0cDygUjzQjaeldY1Q+IOoFirQ+HEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873483;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=SoXcXfTm7dX6FwQHBe028SLoGjmvVXYoUze8ugYbNHg=;
	b=vX4F3k6qLGZS55jZPTYwlWIqc0I2CXeAtMg3UqriYQFHW0fTV2yD8/Nd/V3OxOCrSqNd
	 Z8nNNnXa7HRUajpS5ipJCc5CxTm/aD9+nQTK3rkzhOCiSubg2TRU7s/zMaV4/iR8ePY/w
	 pDc5O2q0VH1uS3/sJBLnq8MRSmsEXm09TGxs0Siv3MruecWiLBtv7qknpHEdqHLyMdb89
	 K/7AZqr+pjXwr4JKs7oPcFwpEfrTmRVl2xna+GsPJpHuK7/yntD+6eEkRTnggufQEwZzc
	 lirQ8NY4nrvlUNwYo+0EW9fbdE2+6KuL354dRuxb+zZq+0o8N1gu20ZUxUFtITT11yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bIeG/ZsF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FBB6072A3D;
	Mon, 21 Dec 2026 17:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bIeG/ZsF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A3271F000DA;
	Mon, 21 Dec 2026 17:18:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873482;
	bh=SoXcXfTm7dX6FwQHBe028SLoGjmvVXYoUze8ugYbNHg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bIeG/ZsFBj1/GtKFV/kJJGuZ8H0N3Y77BLnGWzJsEe3ufwFO+ZoHURuRU+SIr+pK/
	 9zNHO+krPu/A24Eu9Qi+B9/frcQaKQgCSPulGI1xMsH5CNoMePEZTslRUXP9XW7eJv
	 X5bmrzb0eIIiF1ZaUUt2QcvoYbTY1OCLjX3Kbwo1JTEnO+c75/U4V7z0tYo7IohkEN
	 8wL3fF3qXBvzdwq77eGjRXlyeL3UjttosJ1aiIpg0rqpCyMIEtzBjUMIL8IF3j0w4w
	 C+R7MG1kSnv+Ts0alGEEuxhSzAesRzaphw9nVu5EXkW1ruf3eURQKlgFpVfgx+LlIY
	 dvZcp6jOKUwwQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jack Yu <jack.yu@realtek.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	oder_chiou@realtek.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ASoC: rt1320: make SRAM registers readable to stop being cached
Date: Mon, 21 Dec 2026 11:51:08 -0500
Message-ID: <20261221171316.1184659-153-sashal@kernel.org>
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

From: Jack Yu <jack.yu@realtek.com>

[ Upstream commit eb169cc54b87fc2c633c2343c6060c5955efb69d ]

rt1320_volatile_register() marks the SRAM ranges 0x10000000-0x10008fff
and 0x1000c000-0x1000dfff as volatile, but regmap only honors that flag
for a readable register and these ranges were missing from
 rt1320_readable_register(). They were therefore cached at probe and
replayed over SoundWire on every runtime resume, delaying the
first PCM open after autosuspend by about a second.

Make the ranges readable so the volatile flag takes effect and the SRAM
is no longer cached. Exclude 0x1000d000-0x1000d7ff from both callbacks,
since rt1320_rae_load() deliberately caches that tuning-tool window.

Signed-off-by: Jack Yu <jack.yu@realtek.com>
Link: https://patch.msgid.link/20260924020510.3551163-1-jack.yu@realtek.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `eb169cc54b87` to the checked-out v7.3.6 tree.** Its RT1320
driver caches firmware SRAM writes and can replay them over SoundWire
while an application waits for audio to open. The author reports about
one second of delay on the first PCM open after autosuspend. The patch
applies cleanly, the patched driver object builds, and a local test
confirmed that all 2,048 tuning-tool addresses retain their intended
cache behavior. I verified the cache mechanism locally. The timing comes
from the [original patch report](https://lore.kernel.org/alsa-
devel/20260924020510.3551163-1-jack.yu@realtek.com/).

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `ASoC: rt1320`. The action is “make SRAM registers
readable” so regmap honors their volatile classification. |
| 1.2 Tags | `Signed-off-by: Jack Yu <jack.yu@realtek.com>` · `Link:
https://patch.msgid.link/20260924020510.3551163-1-jack.yu@realtek.com` ·
`Signed-off-by: Mark Brown <broonie@kernel.org>`. These are the complete
trailers. |
| 1.3 Body | The author attributes the PCM-open delay to replay of SRAM
writes cached during hardware initialization. The message identifies
autosuspend as the trigger and the RAE tuning window as an intentional
exception. It gives no affected kernel version or timing trace. |
| 1.4 Hidden fix | The subject describes a register-table change. The
underlying bug is a mismatch between the driver’s declared volatility
and regmap’s effective cache policy, with a reported user-visible delay.
|

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/soc/codecs/rt1320-sdw.c`, with **5
insertions and 3 deletions** across two existing callbacks. |
| 2.2 Hunk behavior | `rt1320_readable_register()` replaces two narrow
entries with `0x10000000–0x10008fff`, `0x1000c000–0x1000cfff`, and
`0x1000d800–0x1000dfff`. All eight previously readable addresses remain
covered. `rt1320_volatile_register()` splits its upper range around the
tuning window at `0x1000d000–0x1000d7ff`. |
| 2.3 Mechanism | On this map, `regmap_volatile()` returns false for an
unreadable register before consulting the driver’s volatile callback.
`regcache_write()` then caches the value. Making firmware SRAM readable
lets its volatile classification take effect. The tuning window remains
cacheable. [Regmap volatility check](/home/sasha/linux-
cve/drivers/base/regmap/regmap.c:147) · [Cache write
path](/home/sasha/linux-cve/drivers/base/regmap/regcache.c:326) |
| 2.4 Quality and risk | The change is confined to address
classification. The local test covered both ends of every range, the
gaps, the old readable entries, and the entire tuning window. One
concrete side effect is that a regmap debugfs dump can issue hardware
reads for newly readable SRAM. I did not test such a dump on hardware.
[Debugfs read path](/home/sasha/linux-cve/drivers/base/regmap/regmap-
debugfs.c:257) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Origin | Blame and the original driver source trace the mismatch
to `bad0a07a7e61`, first released in v6.11. The original lower volatile
range ended at `0x10007fff`. RT1321 support in `7bf9e646af9a` extended
it to `0x10008fff`. Both commits are ancestors of local `HEAD`. |
| 3.2 Fixes tag | There is no `Fixes:` trailer to follow. Inspection of
the original driver independently confirmed the missing readable ranges,
SRAM writes, and resume-time cache sync. |
| 3.3 Related history | `22937af75abb` introduced RAE parameter loading
and its deliberate tuning-window caching. `39dadd459c88` added sync-
error handling. Local `598f4ba4f38a` changed when initialization presets
run. All three leave the relevant cache classification intact. |
| 3.4 Author | Jack Yu is a recurring Realtek codec contributor. His
local RT1320 history includes base-clock support (`ef9c8eb30704`) and
gain handling (`2603ea46ce5c`). `MAINTAINERS` lists Oder Chiou for
Realtek codecs, and Liam Girdwood and Mark Brown for ASoC. |
| 3.5 Prerequisites | The callbacks, RT1321 version-register
definitions, RAE exception, and regmap behavior all exist locally. The
candidate needs no companion change. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched v2 by exact patch ID. It
found v1 on September 21 and v2 on September 24, 2026. Mark Brown
spotted that v1 would stop caching the RAE window. Jack Yu agreed and
excluded it in v2. Brown accepted v2. Neither thread contains an
outstanding objection or a stable nomination. [v1 review
exchange](https://lore.kernel.org/alsa-
devel/30dee5ebf4bc4594be6655f3f1587dd7@realtek.com/) · [v2
acceptance](https://lore.kernel.org/alsa-
devel/179027477362.149798.6244485054542986808.b4-ty@b4/) |
| 4.2 Recipients | `b4 dig -w` confirmed Brown, Girdwood, Oder Chiou,
`alsa-devel`, Lars-Peter Clausen, and Realtek developers were included.
Brown’s reply establishes his technical review. The recipient list alone
establishes only delivery. |
| 4.3 Bug report | The author’s submission reports the one-second delay.
I found no independent timing trace or affected-user count. A separate
search hit describes a mute delay while a stream is already open and
supplies no corroboration for SRAM replay. [Author’s
report](https://lore.kernel.org/alsa-
devel/20260924020510.3551163-1-jack.yu@realtek.com/) · [Separate mute
report](https://lists.openwall.net/linux-kernel/2026/04/29/243) |
| 4.4 Series | v1 and v2 are revisions of one patch. The maintainer’s
reply identifies v2 as `[1/1]`. |
| 4.5 Stable discussion | The stable-list mirror returned no exact-
subject match. A broader symptom search returned release and review
threads. I found no stable-specific nomination, objection, or technical
reason to withhold this fix. [Stable archive search](https://lore-
kernel.gnuweeb.org/stable/?q=s%3A%22make+SRAM+registers+readable%22) |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | The changed functions are `rt1320_readable_register()`
and `rt1320_volatile_register()`. |
| 5.2 Callers | Both are callbacks on the codec’s 8-bit SoundWire
regmap. Regmap invokes them when determining read and cache eligibility.
The 16-bit MBQ map has a separate configuration. [Driver regmap
configurations](/home/sasha/linux-
cve/sound/soc/codecs/rt1320-sdw.c:1044) |
| 5.3 Callees and data flow | The callbacks only switch on the address
and return a boolean. On SoundWire attachment, `rt1320_io_init()` can
run a preset and `rt1320_load_mcu_patch()` writes firmware bytes through
regmap. Separately, `rt1320_rae_load()` explicitly enables caching for
tuning writes. [MCU loader](/home/sasha/linux-
cve/sound/soc/codecs/rt1320-sdw.c:1786) · [Tuning-window
handling](/home/sasha/linux-cve/sound/soc/codecs/rt1320-sdw.c:2025) |
| 5.4 User reachability | A PCM device open reaches `__soc_pcm_open()`,
which acquires runtime PM references for the participating components
via `pm_runtime_get_sync()`. The codec’s resume callback calls
`regcache_sync()`. **Replay requires a dirty cache**. A clean cache
exits early, so the code establishes the trigger without implying that
every resume incurs the delay. [ASoC open](/home/sasha/linux-
cve/sound/soc/soc-pcm.c:966) · [Component PM](/home/sasha/linux-
cve/sound/soc/soc-component.c:1224) · [Codec resume](/home/sasha/linux-
cve/sound/soc/codecs/rt1320-sdw.c:3642) · [Cache
sync](/home/sasha/linux-cve/drivers/base/regmap/regcache.c:415) |
| 5.5 Similar patterns | A search of sibling Realtek SoundWire codec
files found these exact SRAM ranges only in `rt1320-sdw.c`. The local
example requiring different treatment is the RAE tuning window. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Tree and bug presence | `git describe HEAD` returned **v7.3.6**,
commit `1a0388846138`. The Makefile agrees. The local driver has the
narrow readable entries and broad volatile ranges that cause the
mismatch. [Readable entries](/home/sasha/linux-
cve/sound/soc/codecs/rt1320-sdw.c:893) · [Volatile
entries](/home/sasha/linux-cve/sound/soc/codecs/rt1320-sdw.c:998) |
| 6.2 Backport difficulty | `git apply --check --verbose` passed. The
local driver differs from the candidate’s parent by one unrelated
comment spelling. The patched `rt1320-sdw.o` built successfully against
the checkout. No adjustment is needed. |
| 6.3 Other fixes | The local history and live callback behavior show
that the mismatch persists. In particular, the advanced-mode
initialization fix changes the condition for running presets and leaves
both callbacks intact. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL**, specific to the Realtek
RT1320/RT1321 SoundWire audio driver. The common regmap layer explains
the behavior, but the patch changes only the codec driver. |
| 7.2 Activity | The last 20 local codec-subsystem commits include
runtime-PM, audio routing, and hardware fixes. The affected driver also
has recent initialization and sync-error changes. Blame establishes that
this particular mismatch predates them. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using `CONFIG_SND_SOC_RT1320_SDW` with a
matching RT1320 or RT1321 SoundWire device. The driver supports both
IDs. The timing report does not distinguish hardware revisions.
[Kconfig](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:1826) · [Device
IDs](/home/sasha/linux-cve/sound/soc/codecs/rt1320-sdw.c:3619) |
| 8.2 Trigger | SRAM writes entered the cache during initialization, the
codec autosuspended, and a subsequent resume synchronizes a dirty cache.
An ordinary application with permission to open the PCM device can
encounter this through normal audio use. The driver configures a 3,000
ms autosuspend delay. [Autosuspend setup](/home/sasha/linux-
cve/sound/soc/codecs/rt1320-sdw.c:3572) |
| 8.3 Severity | **MEDIUM.** The documented failure is a perceptible
delay at audio startup. The evidence establishes a synchronous I/O
latency issue. The author reports its approximate duration. |
| 8.4 Risk versus benefit | **Meaningful benefit for affected users, low
backport risk.** The fix removes unnecessary SoundWire transfers from a
path that can block PCM open. Its main compatibility constraint,
preserving the tuning-tool cache, was identified in review and verified
address by address. |

### Phase 9 — Decision

**9.1 Record:** The evidence for backporting is the locally verified
cache-policy error, its reachability from normal audio use, the author’s
latency report, the reviewed tuning exception, and a clean application
and build. The evidence weighing against it is limited to hardware-
specific scope, broader eligibility for direct register reads, and the
lack of an independent hardware timing test. The actual delay across
device revisions and the number of affected users remain unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | The patched object builds. A
compiled before-and-after test exercised the actual callbacks over all
affected addresses and adjacent gaps. |
| Fixes a real user-visible bug | **PASS** | Firmware writes can enter a
cache that is replayed during synchronous PCM startup. The author
reports the resulting delay. |
| Important issue | **PASS** | A roughly one-second delay on an ordinary
audio open is a material interactivity problem. The underlying register-
classification error is independently verifiable. |
| Small and contained | **PASS** | Five lines added and three removed in
two address switches in one driver. |
| No new feature or API | **PASS** | The diff corrects register metadata
for existing hardware. |
| Applies to this tree | **PASS** | Clean apply check and successful
patched-object build on v7.3.6. |

**9.3 Record:** No exception category is needed. This is an ordinary
driver correctness fix.

**9.4 Record:** The checked-out tree has the defect and all
prerequisites. Backport the reviewed v2 change as written.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit with a path-limited subject search. `git show`
confirmed the author, committer, body, and all three trailers. |
| 2 | Inspected both hunks, `--numstat`, RT1321 register definitions,
and the regmap read, write, volatility, and debugfs paths. The compiled
callback test found **43,008** addresses in the three firmware ranges,
**43,000** newly effectively volatile, and **2,048** tuning addresses
still cacheable. These are address counts, not measured bus
transactions. |
| 3 | Used targeted `git blame`, original source and diffs, path-limited
file and author history, and `git merge-base --is-ancestor`. Verified
the original mismatch, its first release, the RT1321 extension, and the
local RAE implementation. |
| 4 | Ran `b4 dig -c eb169cc54b87`, `-a`, and `-w`. Read both revision
threads and the separate mute report. Direct lore web queries returned
HTTP 403, and the first standalone b4-library lookup lacked
configuration. The initialized b4 client recovered both threads, and the
public-inbox mirror supplied the archive search results. |
| 5 | Semcode was unavailable. Source searches traced ALSA open,
component runtime PM, SoundWire attachment, firmware writes, dirty-cache
sync, Maple cache writeback, and SoundWire bus writes. A mistaken
`drivers/soundwire/driver.c` lookup was corrected by searching the
SoundWire directory and PM core. |
| 6 | Checked Git identity and Makefile version, compared the
candidate’s parent to `HEAD`, inspected related local fixes, dry-applied
the candidate, and built a temporary patched copy. A final `git diff
--exit-code` confirmed the checkout’s driver source was untouched. |
| 7 | Read `MAINTAINERS`, the driver ID table, Kconfig and Makefile
entries, and the latest 20 path-limited codec commits. |
| 8 | Verified autosuspend configuration, the PCM-open call path, and
the dirty-cache guard. The host exposed no enumerated SoundWire device.
**Unverified on hardware:** before-and-after latency, per-revision
behavior, and actual tuning-tool operation. |
| 9 | Checked the six criteria against the [local stable-kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8). Verified mainline ancestry and local applicability
separately. The initial sandbox launcher failed before running commands
because `/tmp` had exhausted its inodes. The checkout and verification
commands were rerun successfully. |

**YES**

 sound/soc/codecs/rt1320-sdw.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/sound/soc/codecs/rt1320-sdw.c b/sound/soc/codecs/rt1320-sdw.c
index 444a91755be98..0d96b0a2ae434 100644
--- a/sound/soc/codecs/rt1320-sdw.c
+++ b/sound/soc/codecs/rt1320-sdw.c
@@ -890,8 +890,9 @@ static bool rt1320_readable_register(struct device *dev, unsigned int reg)
 	case 0xf01e:
 	case 0xf717 ... 0xf719:
 	case 0xf720 ... 0xf723:
-	case 0x1000cd91 ... 0x1000cd96:
-	case RT1321_PATCH_MAIN_VER ... RT1321_PATCH_BETA_VER:
+	case 0x10000000 ... 0x10008fff:
+	case 0x1000c000 ... 0x1000cfff:
+	case 0x1000d800 ... 0x1000dfff:
 	case 0x1000f008:
 	case 0x1000f021:
 	case 0x20003000 ... 0x2000300f:
@@ -996,7 +997,8 @@ static bool rt1320_volatile_register(struct device *dev, unsigned int reg)
 	case 0xf717 ... 0xf719:
 	case 0xf720 ... 0xf723:
 	case 0x10000000 ... 0x10008fff:
-	case 0x1000c000 ... 0x1000dfff:
+	case 0x1000c000 ... 0x1000cfff:
+	case 0x1000d800 ... 0x1000dfff:
 	case 0x1000f008:
 	case 0x1000f021:
 	case 0x2000300e ... 0x2000300f:
-- 
2.53.0

