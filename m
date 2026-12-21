Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874584;
	b=hggsF1cOZTcmunLU9ZSfYDKqi+2IbBrRo9rPHH6kb1hYlO4m0k4IkgYDKSRXgBeDy9Cu
	 h4Ile7klaxA28e3CVLfwdPrYuPix6MswCscRxoiNxd+nc1hrID+iGHFYnQHXEGiymyNnE
	 qUFRSZccquVAUF3jzOv6jmiA8fn6OtNtM6K26+QFsSR+yHjq8Lu6/TXis6DqGzrZ8zDzv
	 uKUBZ8y8kf/mEge8JI261MrwfvJ9rdsZdYnF18IH5Q/D/HehmLeIv0M57RIJwn37rJhLP
	 j4OD7+SkrigBuOSeyaJw9GRxrpKCuGN+fIZFnELFtu+xxwJXkPiXfKmGteC7yB2kd4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874584;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=cmEP1/AH4cRuofSpzJo2AlfqrjkE2aje5mIggyyMBDI=;
	b=Db4Nogo2xjm28FsQ8v1TkzDz1kHy8M8TER3CR9LbmE/lJ2lxTqm+gnHyBVx46ky3KD6K
	 t/8frmXpCNwz7f3oXpQNW/LpeyjeqMojH4GFH9jYHdnlYUsqQpK0v78FioOQ9rPzgUjGu
	 vItVa6OyOAoWPcniK1zSKn5vqtdnoCp8mJ6iVB9mJAtuuFzvNKe4BNvYYxyOBluChWRlA
	 Fi2gvdWs7+FyLP4QzlBJ4CDNNtnW3aUbF9FuYetYvka/AgxIQ24eOXrKD8q5qX2FB7c+y
	 jjfpxpMJEbAkZ3wQtOYbpsn5WQkGXTMsZgR2gFRkKaea9RtGCaD/DYVoAYLgWtco8og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=THTQonES;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50204608060B;
	Mon, 21 Dec 2026 17:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=THTQonES
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CCC51F000DA;
	Mon, 21 Dec 2026 17:36:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874584;
	bh=cmEP1/AH4cRuofSpzJo2AlfqrjkE2aje5mIggyyMBDI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=THTQonESqZGg3BSPzcVDpkbQyTE73KjgDmkJlg8D+aVe2oDF/r/Wi3/+0B95slTF1
	 0pHMi8G1VQNrY1X5CnioWTyh4MZ0Ce2tiwhuIrD/+3C+yB0hsWl5HAsv9cmtWoWz2G
	 lAve2XiWPwzHi9bGSckotlVUVgK98iYYdJKgXRePUKkj37sbY4d2Bn6WRL+p6fwkkV
	 ZYfMxR7GvD8s0Jrj2WVKWwcoy8Lw3x57pXGnCmeTGGVgCYRWACmmK4uMZRUPyPzvQ9
	 ifA19EYHYG8gcFTufe6P9d+8lvvTc2+pYllWQfbeOUzCO94ppA/1PS08QOZ9WwAdKV
	 x8WqjaK5Wjiag==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zhang Yi <zhangyi@everest-semi.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] ASoC: codecs: ES8326: Adjust the delay during calibration
Date: Mon, 21 Dec 2026 12:01:04 -0500
Message-ID: <20261221171316.1184659-749-sashal@kernel.org>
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

From: Zhang Yi <zhangyi@everest-semi.com>

[ Upstream commit fd1cdd8a069919eeff44773b8d88c808b170a26c ]

During calibration, it is necessary to wait until the CSM reaches 'normal'
before continuing with the calibration; otherwise, pop noise will occur.
However, 50 ms is not enough for the CSM to reach 'normal'.
testing has shown that 200 ms is required.

Signed-off-by: Zhang Yi <zhangyi@everest-semi.com>
Link: https://patch.msgid.link/20261119112647.6728-5-zhangyi@everest-semi.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `fd1cdd8a0699` to the checked-out **Linux v7.3.6** tree
(`1a0388846138`). Its ES8326 driver still waits only 50 ms when the
codec reports that it has not reached the normal state. The author
traced an audible headphone pop to that interval and reports testing 200
ms. The upstream patch applies cleanly. Its cost is 150 ms of additional
requested sleep only when calibration takes that branch. [Local
calibration code](/home/sasha/linux-cve/sound/soc/codecs/es8326.c:1021)
· [Original submission](https://lore.kernel.org/all/20261119112647.6728-
5-zhangyi@everest-semi.com/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `ASoC: codecs: ES8326`. The verb is “Adjust.” The stated
intent is to give the codec enough time to settle during calibration. |
| 1.2 Tags | `Signed-off-by: Zhang Yi <zhangyi@everest-semi.com>`,
`Link:` to the [patch submission](https://patch.msgid.link/2026111911264
7.6728-5-zhangyi@everest-semi.com), and `Signed-off-by: Mark Brown
<broonie@kernel.org>`. These are the complete trailers. Testing is
described in the body. |
| 1.3 Body | The author says that continuing calibration before the CSM
reaches normal causes a pop and that testing showed 50 ms was
insufficient and 200 ms was required. The message gives no affected
kernel version, board model, failure rate, or independent test result. |
| 1.4 Hidden fix | The neutral subject understates a functional fix. The
author identifies both an audible symptom and the hardware timing
condition that causes it. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/soc/codecs/es8326.c`. One hunk in
`es8326_calibrate()`, with one insertion and one deletion. |
| 2.2 Before and after | The driver reads `ES8326_CSM_MUTE_STA`. If
`(reg & 0xf0) != 0x40`, it requests a 200 ms sleep in place of 50 ms
before writing `0xd4` to `ES8326_HP_CAL`. A status nibble of `0x40`
skips this sleep entirely. |
| 2.3 Mechanism | Hardware settling time during headphone offset
calibration. The two existing 200 ms delays occur *after* calibration
register writes. They cannot supply the missing wait before the first
write. |
| 2.4 Quality and risk | The patch changes one timing constant in an
existing sleepable path. The trade-off is extra probe or
reinitialization latency when the status check takes the delay. The
driver samples status once, so the case for 200 ms rests on the author’s
hardware test. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `0663286e58e6` introduced the status check and
`msleep(50)` together when adding version-B headset offset calibration.
Ancestry checks place it in v6.6-rc1 and v6.6, after v6.5, and confirm
it is an ancestor of the local checkout. |
| 3.2 Introducing commit | There is no `Fixes:` trailer. Inspection of
the blame-identified commit independently confirms the origin of the
exact lines. |
| 3.3 File history | Recent local changes include `4cb4aead9838` for
capture pop and `1969ee5fe262` for resume error handling. Their diffs
affect other paths. The 50 ms calibration wait survived both. |
| 3.4 Author | Path-limited history shows Zhang Yi regularly contributes
Everest codec changes, including the local capture-pop fix. Mark Brown,
the second signatory, is listed as an ASoC maintainer. |
| 3.5 Prerequisites | The candidate was submitted as patch 4/4. Its
three siblings modify clock coefficients, capture mute timing, and ADC
high-pass-filter configuration. None supplies code needed by this hunk.
The entire local `es8326_calibrate()` body matches the upstream parent.
|

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the November 19 patch
by patch ID. The same one-line edit appeared standalone on October 16,
was resent October 28, and became patch 4/4 on November 19. The
retrieved threads contain Mark Brown’s upstream acceptance and no
technical objection, requested revision, or stable nomination. November
19 was the latest matching submission found. [October original](https://
lore.kernel.org/all/20261016110339.17028-1-zhangyi@everest-semi.com/) ·
[Resend](https://lore.kernel.org/all/20261028031203.24245-1-
zhangyi@everest-semi.com/) · [Maintainer reply](https://lore.kernel.org/
all/179511021913.116416.5542166973790534976.b4-ty@b4/) |
| 4.2 Recipients | `b4 dig -w` and the message headers identify `linux-
sound` and Mark Brown as direct recipients, with Takashi Iwai and Zhang
Yi copied. Brown confirmed upstream application. The thread contains no
independent `Reviewed-by` or `Tested-by`. |
| 4.3 Bug report | The commit link resolves to the patch itself. The
October and November posts describe the same author-tested symptom. The
number of affected users and boards is unknown. |
| 4.4 Series | The original standalone posting and the November sibling
diffs independently support taking patch 4 by itself. [Series cover lett
er](https://lore.kernel.org/all/20261119112647.6728-1-zhangyi@everest-
semi.com/) |
| 4.5 Stable archive | Targeted searches found older calibration-support
and other pop-noise patches. I found no stable-specific request,
objection, or deferral concerning this 50-to-200 ms change. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Function | `es8326_calibrate()` is the only modified function. |
| 5.2 Callers | Its only direct caller is `es8326_init()`. Component
probe calls initialization. Component resume also calls it when a
successful read of `ES8326_CLK_RESAMPLE` returns a value other than
`0x05`. [Probe](/home/sasha/linux-cve/sound/soc/codecs/es8326.c:1215) ·
[Resume decision](/home/sasha/linux-cve/sound/soc/codecs/es8326.c:1137)
|
| 5.3 Callees and state | The function reads the chip version, programs
codec registers, waits, reads the left and right headphone offsets,
writes them back, and marks the codec calibrated. The changed block
requires `version >= ES8326_VERSION_B` and `calibrated == false`.
[Function and guards](/home/sasha/linux-
cve/sound/soc/codecs/es8326.c:993) |
| 5.4 Reachability | The verified paths are ASoC card probe → component
probe → codec initialization → calibration, and deferred system resume →
component resume → conditional initialization → calibration. Suspend
clears `calibrated`. I found no direct PCM or unprivileged userspace
entry point to this helper. [ASoC probe dispatch](/home/sasha/linux-
cve/sound/soc/soc-component.c:328) · [Resume
dispatch](/home/sasha/linux-cve/sound/soc/soc-core.c:778) · [Suspend
reset](/home/sasha/linux-cve/sound/soc/codecs/es8326.c:1167) |
| 5.5 Similar code | A search of the nearby Everest codec drivers found
this CSM test only in `es8326_calibrate()`. The ES8326 unmute callback
has a separate 30 ms forced-calibration sequence with no such status
test. [Unmute path](/home/sasha/linux-cve/sound/soc/codecs/es8326.c:641)
|

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe --exact-match HEAD` identified `v7.3.6`,
consistent with the Makefile. The committed driver contains `msleep(50)`
at line 1023. |
| 6.2 Application | `git apply --check --verbose` succeeded against the
exact driver blob from `1a0388846138`. The hunk moved by 135 lines
relative to upstream and required no edit. |
| 6.3 Equivalent fix | The local history contains other pop-noise fixes.
Direct comparison shows that the affected function is byte-for-byte
identical to the upstream pre-fix function, including its status check,
wait, and next register write. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **Peripheral** by impact scope. This is the Everest
ES8326 ASoC codec driver. Kconfig ties it to `CONFIG_SND_SOC_ES8326` and
I²C. [Kconfig](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:1293) |
| 7.2 Activity | The last 20 commits under `sound/soc/codecs/` show
active codec maintenance. Blame dates this particular calibration delay
to July 2023. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of ES8326 hardware that enters the version-B-
or-later calibration branch. |
| 8.2 Trigger | On probe or a resume requiring full reinitialization,
calibration must be pending and the CSM status must still differ from
normal. The author reports a pop when calibration proceeds too early.
Its frequency in deployed systems is unknown. |
| 8.3 Severity | **Medium** for affected hardware. The documented
failure is an audible headphone pop during calibration. The report
describes no crash, data loss, or security impact. |
| 8.4 Trade-off | **Moderate benefit, low risk.** The patch addresses a
directly observable audio defect. The nominal 150 ms increase is
confined to the hardware state that needs settling, outside the PCM
streaming path. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is the reported hardware
test, the exact pre-fix function in v7.3.6, and clean standalone
application. The cost is conditional initialization latency. Independent
hardware confirmation, the tested board model, and the field failure
rate remain unverified.

**9.2 Record:** The checkout’s stable rules explicitly include hardware
quirks among qualifying real bugs. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The wait precedes the
calibration write identified by the author, who reports testing the
required interval. |
| Fixes a real user-visible bug | PASS | The author reports audible pop
noise during calibration. |
| Important enough for stable | PASS | A concrete audio defect qualifies
under the hardware-quirk criterion. |
| Small and contained | PASS | One constant in one codec function,
`+1/−1`. |
| No new feature or API | PASS | The diff changes only the argument to
an existing `msleep()`. |
| Applies to this tree | PASS | Dry-run application succeeded against
the exact v7.3.6 source. |

**9.3 Record:** Hardware-specific timing workaround in an existing
driver.

**9.4 Record:** Backport the single commit to v7.3.6. The other three
patches in the submission are unnecessary for this fix.

### Verification

- **Phase 1.** A path-limited subject search and `git show` identified
  `fd1cdd8a0699`, its author, the full message, and all three trailers.
  An ancestry check confirmed the commit is in the locally available
  Torvalds `origin/master`.
- **Phase 2.** `git show --numstat` and the full hunk confirmed the one-
  line replacement. Reading the enclosing function verified the status
  test and the order of all three waits.
- **Phase 3.** Line-limited blame, `git show 0663286e58e6`, and `git
  merge-base --is-ancestor` established origin and release ancestry.
  File-, function-name-, and author-limited history, sibling diffs, and
  `MAINTAINERS` established the related changes and maintainer role.
- **Phase 4.** `b4 dig -c`, `-a`, `-w`, and `-m` recovered the patch
  match, submissions, recipients, and thread. The combined options were
  rejected, so I ran them separately. Direct web opens and some archive
  queries failed. Lore mbox downloads and narrower `lei` searches
  succeeded, including the stable-list search. I read the October posts,
  November series, and maintainer reply.
- **Phase 5.** Semcode was unavailable. Source searches and callback-
  body inspection verified the callers, register operations, calibration
  guards, suspend reset, and separate unmute sequence.
- **Phase 6.** The exact tag, Makefile, and committed driver established
  the target. I compared the function with the upstream parent and
  repeated the apply check on an isolated copy of the target commit’s
  driver blob.
- **Phase 7.** The codec Kconfig, Makefile, `MAINTAINERS`, and path-
  limited 20-commit history verified build scope, ownership, and
  subsystem activity.
- **Phase 8.** The callback paths and register guard establish when the
  extra delay can run. The author’s posts establish the reported symptom
  and test result. I did not independently measure audio output or wall-
  clock latency.
- **Phase 9.** I checked the local stable rules against the verified
  diff, mainline ancestry, reported hardware test, and successful
  application check. No local kernel build or hardware test was
  performed.

**YES**

 sound/soc/codecs/es8326.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/es8326.c b/sound/soc/codecs/es8326.c
index 61396671cf9f3..78330b6799981 100644
--- a/sound/soc/codecs/es8326.c
+++ b/sound/soc/codecs/es8326.c
@@ -1020,7 +1020,7 @@ static int es8326_calibrate(struct snd_soc_component *component)
 		regmap_write(es8326->regmap, ES8326_HP_OFFSET_CAL, ES8326_HP_OFF);
 		regmap_read(es8326->regmap, ES8326_CSM_MUTE_STA, &reg);
 		if ((reg & 0xf0) != 0x40)
-			msleep(50);
+			msleep(200);
 
 		regmap_write(es8326->regmap, ES8326_HP_CAL, 0xd4);
 		msleep(200);
-- 
2.53.0

