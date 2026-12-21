Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874072;
	b=A2G5EnJynF2O/CSN8VqfZFPwe7a5PY1eFyDTIYzeftYu4yFqHgaO6UIlZrr104lQxyo5
	 Tc5k2Kz+qamVODEFM6HIkctoJxk1Czu2ELI6RBwSH2In52CY7S3csCXg3K8hZijqHn8g5
	 0HnHh7gtvQZ5S2JuAlOD4rgp9HYP4EXww0Ve+/rDFqdzqg7zvCNOv5nXMRIZDPAMPZ0Si
	 u74zkYD1F5aPEdyMnSXwZ5QUAKmYZlZwOnU+p32WkwuhkIXSdu8C74CyOAZc2enFYG+pP
	 mEPk/UdFo5QRt/Y5n8gBDJKzfkdALSJDhRlV8wSznibYTWj/6aTfC0QOIPrQ1zOc7QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874072;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=GdvqOLtqp+DQ4e+uXVMbjfziSCWyM8LKOpWX5E3LM3w=;
	b=0FHSA6w7WFms33sMYpwhywrsdxQM50wKbBWWQmLwgZldVKmnh65euyNQY3EjeJk/7WhR
	 btgWz7q/V3y533VRyaq9GtvDykbYyYBpJP5yWEkMaf+6hW1m3yw8OnXswOIn9OAIlL8Y6
	 CXuq5a9mjNaxsaoDVmotddJSLOYMpvr7LmUEw8wbW4Lu68ke6qDZLGpM6/V5MuGTqmlO3
	 Jfh8ev+uYP+xPIPf+CQD39Jmp9FudgySbc9nD8g0dd+3eMmBZCrtUZDP8rYy9uTCESTu8
	 ph7V1aBf72ZkBGs4+nRaSjS4Ob9dS8YTFSd9OpIKnpzt92Q/upMELRPUVBVNe3J/Slw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFtYMToC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A70F96076886;
	Mon, 21 Dec 2026 17:27:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFtYMToC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22A391F000DA;
	Mon, 21 Dec 2026 17:27:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874072;
	bh=GdvqOLtqp+DQ4e+uXVMbjfziSCWyM8LKOpWX5E3LM3w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LFtYMToCL0v66wM5qfW5/huHXmo6KhhE4wPZ+EKZ4igGXaDUJy97Q21t6WwanF9W6
	 x3/17A1M8BohlyS0gFE4uyiQpuEJrS14aCqtqIYN5NOmmUH4YNezmbKw5gx4TIq4Wi
	 11UX1YqBZVDnHIkIOIJo2qxSJ8OAjcLwL4r/9IvfElB06K7yCaORK5e8QRo8OJ1zPg
	 IzpeOug10rfA88xNKH6Pu3SIAVQXN4Y275bImBb9N5yWBa7qDYG2dh5+mhiXIdSZKN
	 wxcw+Cv+KPzYyxysFW75z00hijqLsnePbD07eiXKjrfBFx1cLo4UbpDOGQ6CtT00eP
	 vYGNNe5m9DVXA==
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
Subject: [PATCH AUTOSEL 7.3] ASoC: rt712-sdca: extend settling time in PLL2 clock patch
Date: Mon, 21 Dec 2026 11:56:19 -0500
Message-ID: <20261221171316.1184659-464-sashal@kernel.org>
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

[ Upstream commit 3dc8e38d1bf0989a671f936fe9f4c5ab78df41ce ]

The 1 ms waits in rt712_sdca_clk_patch() are not long enough for the
root clock and PLL2 to settle on some platforms, so the DC calibration
can still time out. Extend the settling time for it.

Signed-off-by: Jack Yu <jack.yu@realtek.com>
Link: https://patch.msgid.link/20261208072555.3733015-1-jack.yu@realtek.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The 1 ms PLL2 waits in `rt712_sdca_clk_patch()` are already in this
7.3.6 tree, and they still leave DC calibration able to time out on
24.576 MHz platforms. Extending those waits is a small hardware timing
fix and should be backported here.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [ASoC: rt712-sdca] [extend] [lengthen PLL2 / root-clock settling
delays in `rt712_sdca_clk_patch()`]. The verb is “extend”; the body
describes a timeout that the existing waits fail to prevent.

**Step 1.2**
Record:
- Author Signed-off-by: Jack Yu `<jack.yu@realtek.com>`
- Link: `https://patch.msgid.link/20261208072555.3733015-1-
  jack.yu@realtek.com`
- Signed-off-by: Mark Brown `<broonie@kernel.org>` (ASoC maintainer)
- No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Acked-by:, or Cc:
  stable tag. That absence is expected for this review and is not
  treated as a reason to reject the change.
- Upstream object `3dc8e38d1bf0989a671f936fe9f4c5ab78df41ce` matches
  this diff (stable patch-id
  `ff2fa49883b7f5223725337c8ff20ae791db8185`).

**Step 1.3**
Record: On some platforms the 1 ms delays are too short for the root
clock and PLL2 to settle, so headphone/Class-D DC calibration still
times out. The author lengthens the existing sleeps and inserts one more
wait after the PLL2 divider writes. No stack trace, no named kernel
version, no reproduction steps beyond that failure mode.

**Step 1.4**
Record: This is a direct bug fix, not a disguised cleanup. It is a
hardware settling-time workaround for a calibration timeout the previous
PLL2 sequence did not fully close.

## Phase 2: Diff analysis

**Step 2.1**
Record: `sound/soc/codecs/rt712-sdca.c`, +5/−4, one function
(`rt712_sdca_clk_patch`). Single-file surgical change.
`rt712_sdca_clk_patch2()` is left at 1 ms.

**Step 2.2**
Record:
- After writing root clock `0x03`: `usleep_range(1000, 1100)` becomes
  `usleep_range(20000, 21000)`.
- After writing root clock `0x02`: same, 1 ms becomes 20 ms.
- After programming `RT712_PLL2_CONF1` to `0x0001`, a new
  `usleep_range(10000, 11000)` runs before the root clock is written
  back to `0x03`.
- The wait after that write, and the wait after the PLL2 enable writes,
  grow from 1 ms to 10 ms.
Register values and order are unchanged. The path is codec init and the
DC-calibration retry, both already sleepable (`usleep_range` is already
used).

**Step 2.3**
Record: Hardware timing workaround. The 24.576 MHz PLL2 reconfiguration
sequence runs before the analog clocks are stable, so
`RT712_DAC_DC_CALI_TRIGGER` can stay set until
`rt712_sdca_calibration()` logs `calibration time-out!` and returns
`-ETIMEDOUT`. Callers log `calibration failed!` and continue, so the
jack and Class-D paths come up without a finished DC calibration.

**Step 2.4**
Record: The change is obvious and minimal. Extra time is about 66 ms (4
ms total before, about 70 ms after) and only when this sequence runs. It
cannot invert the register program. Regression risk is a slightly longer
SoundWire attach/init on 24.576 MHz parts. `linux/delay.h` is already
included. No new API, no lock, no change to userspace ABI.

## Phase 3: Git history

**Step 3.1**
Record: `git blame -L 76,100 v7.3.6 -- sound/soc/codecs/rt712-sdca.c`
attributes every line of `rt712_sdca_clk_patch()`, including the 1 ms
waits, to `d56fe35c1bce1` (Jack Yu, 2026-09-09), subject “ASoC:
rt712-sdca: reconfigure PLL2 to fix calibration time-out”. That commit
is an ancestor of `v7.3.6` (`git merge-base --is-ancestor` exit 0). `git
describe --contains` names `next-20260914~181^2~2`, so it landed in
linux-next in September 2026 and is in 7.3.

**Step 3.2**
Record: No Fixes: tag. The insufficient waits come from `d56fe35c1bce1`,
which is in this tree. Its message says the PLL2 sequence was added to
fix calibration timeout and to support a 24.576 MHz MCLK. This commit is
the follow-up because those 1 ms waits are still too short.

**Step 3.3**
Record: Recent history of this file includes the PLL2 sequence, a
duplicate-reset fix, JD2 pull-up, and (only after `v7.3.6`)
`d43a041c25fc5` “ASoC: rt712: add GPIOs for LED control”. That GPIO
commit inserts code after `rt712_sdca_clk_patch2()` and does not change
`rt712_sdca_clk_patch()`. It is not a prerequisite. This patch is a
single v1, not “patch X/Y”. No later commit in `40043e70aa27a..HEAD`
touches this file.

**Step 3.4**
Record: Jack Yu is the Realtek author of both the PLL2 sequence and this
delay fix. Other recent commits of his on this file are codec bug fixes
(`d56fe35c1bce1`, `dfb8bc1d286fd`). Mark Brown applied the patch.

**Step 3.5**
Record: No referenced prerequisite commit. `usleep_range`, the PLL2
registers, `RT712_CLK_FREQ_24_576MHZ` (value 3, matching the `0x03`
root-clock write), and both call sites exist in `v7.3.6`. The pre-change
context strings are present in `v7.3.6:sound/soc/codecs/rt712-sdca.c`,
and `usleep_range(20000, 21000)` is absent there. The patch applies on
its own.

## Phase 4: Mailing list

**Step 4.1**
Record: `b4 dig -c 3dc8e38d1bf0989a671f936fe9f4c5ab78df41ce` found one
revision:
https://patch.msgid.link/20261208072555.3733015-1-jack.yu@realtek.com
`b4 dig -a` shows only v1 (2026-12-08, Jack Yu). The saved mbox has two
messages: the patch, and Mark Brown’s apply reply the same day (“Applied
to … sound.git for-7.4”, commit `3dc8e38d1bf0`). No NAK, no requested
changes, no reviewer demand for a stable tag. WebFetch of lore returned
403; the mbox from `b4 dig -m` is the discussion source.

**Step 4.2**
Record: `b4 dig -w` recipients: Mark Brown, Liam Girdwood, alsa-devel,
Lars-Peter Clausen, and Realtek codec developers (Shuming Fan, the
driver author, plus Oder Chiou, Derek Fang, flove). The subsystem
maintainer applied it.

**Step 4.3**
Record: No Reported-by and no bugzilla/syzbot link. The only problem
statement is the vendor commit text: DC calibration still times out when
the 1 ms waits are used.

**Step 4.4**
Record: Standalone patch. No companion patches in the thread.

**Step 4.5**
Record: A lore stable search for `rt712-sdca settling` did not find this
patch or a rejection. The hits were unrelated stable announcements.
Nothing on the list argues against backporting it.

## Phase 5: Code paths

**Step 5.1**
Record: Only `rt712_sdca_clk_patch()` is modified. No semcode tools are
available; callers were found with git grep.

**Step 5.2**
Record: In `v7.3.6` the function is called from:
- `rt712_sdca_calibration()` when the DC-cal trigger is still set after
  100 × 10 ms polls and the root clock read is
  `RT712_CLK_FREQ_24_576MHZ` (lines 157–159 at the tag)
- `rt712_sdca_vb_io_init()` whenever that same clock value is read
  (lines 1851–1853)
`rt712_sdca_calibration()` is called from version-A and version-B io
init. Both io-init paths are called from `rt712_sdca_io_init()`, which
`rt712_sdca_update_status()` runs when the SoundWire slave is attached
and `hw_init` is false (boot, resume, re-attach). The calibration call
holds `calibrate_mutex`. The version-B pre-cal call does not.
`rt712_sdca_jack_init()` also takes that mutex, so a longer retry only
delays jack setup during init.

**Step 5.3**
Record: The function writes vendor index `0x65`, `RT712_SDW_ROOT_CLK`
(reg `0x004d`), and `RT712_PLL2_CONF1/2/3` (`0x2f3a`, `0x2f3d`,
`0x2f41`), then sleeps. No allocation and no new lock.

**Step 5.4**
Record: Reachable on every attach of an RT712 SDCA SoundWire codec whose
root clock is 24.576 MHz (version B always runs the patch; version A
runs it on the calibration retry). `SND_SOC_RT712_SDCA_SDW` depends on
`SOUNDWIRE`. This is the laptop codec init path, not a direct
unprivileged syscall.

**Step 5.5**
Record: `rt712_sdca_clk_patch2()` still uses 1 ms waits. The commit text
limits the change to `rt712_sdca_clk_patch()`. No sibling driver in this
diff needs the same edit for the fix to work.

## Phase 6: This tree

**Step 6.1**
Record: Checked-out tree is `v7.3.6-9106-gd1461b6bd0c5b`; Makefile is
`VERSION = 7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`. Tag `v7.3.6` is
`1a0388846138e` (2026-11-23). The 1 ms sequence and both call sites are
in that tag. The driver file has been in-tree since `6c39710da75ca`
(2023-02-09). The bug being fixed was introduced in 7.3 by
`d56fe35c1bce1`.

**Step 6.2**
Record: Clean apply to `v7.3.6`. The three pre-change context blocks are
in the tag blob. The GPIO commit that sits only on the later autosel
history does not touch this function. `git apply --check --reverse` of
the upstream diff succeeds on current HEAD, confirming the committed
diff matches the source that already contains the longer waits.

**Step 6.3**
Record: No other commit in this tree replaces these delays. `v7.3.6`
still has the 1 ms waits. A path-limited log shows no follow-up after
this change.

## Phase 7: Subsystem

**Step 7.1**
Record: ASoC / Realtek SoundWire codec (`sound/soc/codecs`).
Criticality: IMPORTANT for machines with this codec, peripheral relative
to the whole kernel. It is a production codec driver, not staging.

**Step 7.2**
Record: The file is actively maintained (calibration, jack, reset, and
clock fixes through late 2026). The bug is in code that entered this
stable series with 7.3, not in a brand-new subsystem missing from the
tree.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific and clock-specific. Affected users are systems
with the RT712 SDCA SoundWire codec running a 24.576 MHz root clock,
which is the case the September PLL2 patch added support for. Version B
runs the short waits on every io init; both versions run them again if
DC calibration times out.

**Step 8.2**
Record: Trigger is device attach/init (and the calibration retry), not a
rare error injection. “Some platforms” still miss the 1 ms window. A
local user does not invoke it through a syscall; the SoundWire core does
when the codec attaches.

**Step 8.3**
Record: Failure mode is `calibration time-out!` / `-ETIMEDOUT`. Init
continues with HP and Class-D DC calibration unfinished. That is a real
functional failure of the audio device (offset, pop, or a path that
never comes up cleanly). Severity: HIGH for those machines. It is not an
oops, deadlock, or memory-safety bug.

**Step 8.4**
Record: Benefit is high for the affected laptops: the vendor’s own
earlier timeout fix remains incomplete in 7.3.6 until these waits are
long enough. Risk is very low: nine lines, same register sequence, sleep
in a context that already sleeps, about 66 ms extra during init. Benefit
outweighs risk.

## Phase 9: Synthesis

**Step 9.1**
For: real calibration timeout; buggy sequence is in `v7.3.6`; vendor
author of that sequence wrote the follow-up; ASoC maintainer applied it;
tiny, no API change; hardware timing workaround; applies cleanly.
Against: no independent Tested-by, no user report beyond the vendor
statement, failure is a logged timeout rather than a crash, and only
24.576 MHz platforms hit it.
Unresolved: no third-party test report in the thread. That does not
outweigh the vendor mechanism and the code already in this tree.

**Step 9.2**
1. Obviously correct and tested? PASS — delay-only change to a sequence
   that already sleeps; maintainer applied the only submitted revision.
   No separate Tested-by.
2. Fixes a real bug that affects users? PASS — DC calibration still
   times out when PLL2 has not settled.
3. Important issue? PASS — device init leaves headphone and Class-D DC
   calibration incomplete. Severity HIGH for that hardware, covered by
   the hardware-workaround exception.
4. Small and contained? PASS — one function, +5/−4.
5. No new features or APIs? PASS.
6. Can apply to this tree? PASS — pre-change code is in `v7.3.6` and the
   context matches.

**Step 9.3**
Record: Hardware quirk / timing workaround for an existing codec driver.
The driver and the PLL2 sequence are already in this tree; only the
settle times change.

**Step 9.4**
This 7.3 tree contains the short waits and the calibration path that
depends on them. The patch gives the root clock and PLL2 time to lock
before DC calibration, without changing programming or adding an
interface. It belongs in this stable tree.

Verification:
- [Phase 1] Commit message tags parsed from `git show -s
  --format=fuller` of upstream
  `3dc8e38d1bf0989a671f936fe9f4c5ab78df41ce`: Jack Yu author, Mark Brown
  committer, msgid link, no Fixes/Reported-by/Cc stable.
- [Phase 1] Stable patch-id of upstream and of the diff under review are
  both `ff2fa49883b7f5223725337c8ff20ae791db8185`.
- [Phase 2] Diff is `sound/soc/codecs/rt712-sdca.c` +5/−4 inside
  `rt712_sdca_clk_patch()`: 1 ms waits become 20/20/10/10/10 ms, plus
  one new 10 ms wait after `RT712_PLL2_CONF1`.
- [Phase 2] `linux/delay.h` is included; `rt712_sdca_clk_patch2()` still
  uses `usleep_range(1000, 1100)`.
- [Phase 3] `git blame -L 76,100 v7.3.6` shows the 1 ms function was
  added entirely by `d56fe35c1bce1`.
- [Phase 3] `git merge-base --is-ancestor d56fe35c1bce1 v7.3.6` exit 0.
  `git describe --contains` → `next-20260914~181^2~2`.
- [Phase 3] `d43a041c25fc5` (GPIO) is not an ancestor of `v7.3.6` (exit
  1) and its hunk starts after `rt712_sdca_clk_patch2()`.
- [Phase 3] `git log --oneline --author='Jack Yu' -15 --
  sound/soc/codecs/rt712-sdca.c` shows this author owns the PLL2 timeout
  work.
- [Phase 4] `b4 dig -c 3dc8e38d1bf0` found v1 only; `b4 dig -w` lists
  Brown, Girdwood, alsa-devel, and Realtek maintainers.
- [Phase 4] mbox `/tmp/rt712-thread.mbox`: patch plus Mark Brown
  “Applied to for-7.4” on 2026-12-08. No NAK.
- [Phase 4] WebFetch of lore returned 403. Stable lore search via curl
  for `rt712-sdca settling` returned no matching patch thread.
- [Phase 5] `git grep` on `v7.3.6`: calls at `rt712-sdca.c:158` and
  `:1852`; `rt712_sdca_io_init` called from `rt712_sdca_update_status()`
  in `rt712-sdca-sdw.c`.
- [Phase 5] Header: `RT712_CLK_FREQ_24_576MHZ = 3`, `RT712_SDW_ROOT_CLK
  0x004d`, PLL2 regs `0x2f3a/0x2f3d/0x2f41`.
- [Phase 5] Calibration holds `calibrate_mutex`; on timeout it logs
  `calibration time-out!` and returns `-ETIMEDOUT`. io_init logs
  `calibration failed!` and continues. Kconfig `SND_SOC_RT712_SDCA_SDW`
  depends on `SOUNDWIRE`.
- [Phase 6] `git describe HEAD` = `v7.3.6-9106-gd1461b6bd0c5b`. Makefile
  `7.3.6`. Tag date 2026-11-23.
- [Phase 6] Python search of the `v7.3.6` blob: all three pre-change
  snippets FOUND; `usleep_range(20000, 21000)` absent.
- [Phase 6] `git apply --check --reverse` of the upstream diff succeeded
  on HEAD.
- [Phase 6] `git log 40043e70aa27a..HEAD --
  sound/soc/codecs/rt712-sdca.c` is empty.
- [Phase 8] Failure mode taken from the calibration and io_init source,
  not from an external bug report. No separate user count was found.

**YES**

 sound/soc/codecs/rt712-sdca.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
index a4b3dd11d36bb..7ef8e25385cf2 100644
--- a/sound/soc/codecs/rt712-sdca.c
+++ b/sound/soc/codecs/rt712-sdca.c
@@ -77,20 +77,21 @@ static void rt712_sdca_clk_patch(struct rt712_sdca_priv *rt712)
 {
 	rt712_sdca_index_write(rt712, RT712_VENDOR_REG, 0x65, 0x0000);
 	regmap_write(rt712->regmap, RT712_SDW_ROOT_CLK, 0x03);
-	usleep_range(1000, 1100);
+	usleep_range(20000, 21000);
 	regmap_write(rt712->regmap, RT712_SDW_ROOT_CLK, 0x02);
-	usleep_range(1000, 1100);
+	usleep_range(20000, 21000);
 	regmap_update_bits(rt712->regmap, RT712_PLL2_CONF2, 0x0080, 0x0000);
 	regmap_update_bits(rt712->regmap, RT712_PLL2_CONF2, 0x001f, 0x0017);
 	regmap_update_bits(rt712->regmap, RT712_PLL2_CONF3, 0x0010, 0x0000);
 	regmap_update_bits(rt712->regmap, RT712_PLL2_CONF1, 0x0081, 0x0001);
+	usleep_range(10000, 11000);
 	regmap_write(rt712->regmap, RT712_SDW_ROOT_CLK, 0x03);
-	usleep_range(1000, 1100);
+	usleep_range(10000, 11000);
 	regmap_update_bits(rt712->regmap, RT712_PLL2_CONF1, 0x0081, 0x0081);
 	regmap_update_bits(rt712->regmap, RT712_PLL2_CONF2, 0x0080, 0x0080);
 	regmap_update_bits(rt712->regmap, RT712_PLL2_CONF2, 0x001f, 0x0000);
 	regmap_update_bits(rt712->regmap, RT712_PLL2_CONF3, 0x0010, 0x0010);
-	usleep_range(1000, 1100);
+	usleep_range(10000, 11000);
 	rt712_sdca_index_write(rt712, RT712_VENDOR_REG, 0x65, 0x0081);
 }
 
-- 
2.53.0

