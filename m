Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874660;
	b=mK7Z1i5Umcl2qWUvEL8xJdWNM4d/7hYM3+KKpBbDg8dFJUI01JxR6WXKCoyBSGaSmLxa
	 K4+nhWsZn/IgXQxvwuQ0Atc6bXNkJVB/RXmdAEfuiRLtDH3TzL99cMCYbHTXG0muR3yRP
	 4x+xe713vipgsc2Dzm41SKhA9j11IBXNEgho2yjRb+wc0Oai4GE/GRAPInoNCesQ+IfVT
	 NE0dGcvL9RYvQgOqwbdHrSsDF0GTyenGZ1o60TveHq7gg5LqnLh0a33VEvtFJVUxcoLEb
	 YxkZNP35Z2EXFQSHrJUDniA43H1zsgjxuuz6g0c/QwrzOrZEPK1dwJwcHwkRCBjo5sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=1gSm8Yt8wwPfFjqOWVl4Pe0IDRtMacJ8CQb9asuRltY=;
	b=rvMTj6bdtBKMQKps1PGFA0VT8n73vC+NB8qjB6M8YjJmhcKOP+l7ZVEm70Q1fDs5L6Y5
	 5VjJeIvJABe5YTWp4PiBrlgdmqzOCHnupJtVBr3tw94XaVlWWv6l/cRMq7KrJj2OxyaKh
	 DIZiibk9jNRcYVZ1L3p0lY6Q9kF5RFPpPmysNWQU6/FEIP4axxPI1D3AnlMxu9VXQcRLk
	 ad8P4KNIh2quM+K6R8jfHx+TTfCiT292WoiKbwCDCGNFzToBGQG95ueTKeNXB3p10Q1J3
	 bBJujYppkMQKWgw6IszcazMUgK8/C2p/1HFFDyIFzNDzjxhzpoYRcJD4u+GcjuLqQbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGUUF8Em;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6533C6081449;
	Mon, 21 Dec 2026 17:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGUUF8Em
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 186901F00AC4;
	Mon, 21 Dec 2026 17:37:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874660;
	bh=1gSm8Yt8wwPfFjqOWVl4Pe0IDRtMacJ8CQb9asuRltY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fGUUF8EmTxvcOtI9ac34hbzpZLRZBDyjy4UAtyxruFPcDKTfiRNpi+DQwq0VXqSQK
	 5Rfk9D+GE7HHZqJRJirAfGFnW7Ydj4A3PcFTX8cFL5MVYwbMByHcAZXnPq/Qn5mHTk
	 fNJ2uHkbiJJxY2udUnGCMT+t+X+NwVULdOmWtHdgjhxyYhF8Ki+oenKaLHi5JStgjR
	 c0X8Nj6WktKgyJKfuxstd5KOLX2KrUwhOp1e17u5dYDmmPNocOaoy+3hpPhr4ff0hZ
	 KMtVCHVkAHi96RMH3oZbr2XTu8hv3HfZxI8YTtpTveLfShZqJH8rpEvRtvV7XjpFOz
	 OmIR8kIVrXenQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Adi Nata <adinata.softwareengineer@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	lorenzo@kernel.org,
	jic23@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] iio: humidity: hts221: fix division by zero in calibration parsing
Date: Mon, 21 Dec 2026 12:01:46 -0500
Message-ID: <20261221171316.1184659-791-sashal@kernel.org>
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

From: Adi Nata <adinata.softwareengineer@gmail.com>

[ Upstream commit 9c5b93e663ad3dfdd3ae9335c49f4871339eb2f5 ]

hts221_parse_rh_caldata() and hts221_parse_temp_caldata() divide by
(cal_x1 - cal_x0) without checking that the two calibration points
differ can cause division by zero.

Reject zero divisor with -EINVAL, logging the offending calibration
values. A device with such calibration data cannot produce meaningful
scale or offset values anyway.

Signed-off-by: Adi Nata <adinata.softwareengineer@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The division-by-zero bug is present in this 7.3.6 tree and the fix is a
small, self-contained probe-time oops fix that applies cleanly.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [iio: humidity: hts221] [fix] [reject calibration
data that would divide by zero while computing temperature and humidity
scale].

**Step 1.2.** Tags on mainline commit `9c5b93e663ad3`:
- Signed-off-by: Adi Nata `<adinata.softwareengineer@gmail.com>`
  (author)
- Reviewed-by: Andy Shevchenko `<andriy.shevchenko@intel.com>`
- Signed-off-by: Jonathan Cameron `<jonathan.cameron@oss.qualcomm.com>`
  (IIO maintainer, committer)
- No Fixes:, Reported-by:, Tested-by:, Link:, or Cc: stable. That
  absence is expected for this review and is not a reason to reject the
  patch.

**Step 1.3.** Record: Both `hts221_parse_temp_caldata()` and
`hts221_parse_rh_caldata()` divide by `(cal_x1 - cal_x0)` with no check
that the points differ. Symptom is a division by zero. The patch returns
`-EINVAL` and logs the values. The author states that identical points
cannot produce a meaningful scale or offset. No affected version range
is given. Root cause is missing validation of factory calibration
registers before the division.

**Step 1.4.** Record: This is an explicit bug fix, not a disguised
cleanup. It was submitted as patch 5/5 of a series whose cover letter
also contains style and logging changes; those other patches are
separate commits.

## Phase 2: Diff analysis

**Step 2.1.** Record: One file, `drivers/iio/humidity/hts221_core.c`,
+22/−0. Functions modified: `hts221_parse_temp_caldata()`,
`hts221_parse_rh_caldata()`. Single-file surgical fix.

**Step 2.2.** Record:
- After both calibration X values are read, `cal_x1 == cal_x0` returns
  `-EINVAL` via `dev_err_probe()` instead of dividing.
- After `*slope = ((cal_y1 - cal_y0) * 8000) / (cal_x1 - cal_x0)`, a
  zero slope also returns `-EINVAL`.
- Both functions run from probe, before the IIO device is registered.

**Step 2.3.** Record: [logic / arithmetic safety] Equal X calibration
points make the existing `/ (cal_x1 - cal_x0)` a divisor of zero (lines
285 and 324 in this tree). A zero slope is then used as the divisor in
`hts221_get_sensor_offset()` (`div_s64(..., slope)` at line 381).
`div_s64()` is implemented as a plain signed `/`
(`include/linux/math64.h`). On x86, a kernel-mode divide error reaches
`die()` (`arch/x86/kernel/traps.c` `do_trap_no_signal()`).

**Step 2.4.** Record: Obviously correct and minimal. Valid distinct
points with a non-zero slope behave as before. `hw->dev` is assigned in
`hts221_probe()` before either parser runs, and `dev_err_probe()` is
already used in this file. Regression risk is low: only degenerate
calibration fails probe instead of oopsing. Probe still logs its own
"failed to get … calibration data" message, so the new `dev_err_probe()`
line adds a second log; that is noisy, not a behavior bug. No API or
structure changes.

## Phase 3: Git history

**Step 3.1.** Record: The divisions come from `e4a70e3e7d846a` ("iio:
humidity: add support to hts221 rh/temp combo device", 2016-10-23). `git
blame` attributes the divisor lines to that commit. It is an ancestor of
HEAD. The 2018 commit `bf388e3a9429b` only fixed sparse endian warnings
in these functions; it did not add a zero check.

**Step 3.2.** Record: No Fixes: tag. The introducing commit is the
driver addition above, and it is in this tree.

**Step 3.3.** Record: On mainline the fix is `9c5b93e663ad3`, the last
commit touching this file. It sits after three other Adi Nata commits
(`read_avail`, unknown-whoami fallback, `dev_err_probe()` conversion).
`git describe` places it at `v7.3-rc1-16-g9c5b93e663ad3`, and it is not
an ancestor of v7.3 or of this 7.3.6 checkout. No later follow-up
touches the file. The fix is standalone: `git apply --check` of
`9c5b93e663ad3` against this tree succeeds even though the whoami and
`dev_err_probe()` commits are absent. `read_avail` is already here as
`64bc7075c11e0`.

**Step 3.4.** Record: Adi Nata’s only hts221 commits are that four-patch
set. Review and commit came from Andy Shevchenko and Jonathan Cameron,
not from a one-off unreviewed change.

**Step 3.5.** Record: The diff uses `hw->dev` and `dev_err_probe()`,
both already present. It does not require the other series commits. It
can be applied alone.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig -c 9c5b93e663ad3` found [PATCH v2 5/5] at
`https://patch.msgid.link/20260813153129.12423-6-
adinata.softwareengineer@gmail.com`. Series revisions: v1 (2026-08-08)
and v2 (2026-08-13). The applied patch matches v2. Cover letter: "No
HTS221 hardware was available." Build of the three modules plus i2c-stub
with registers preloaded via `i2cset` exercised the calibration error
path. Jonathan Cameron applied the series to iio.git testing
(2026-08-17); Andy Shevchenko sent Reviewed-by for the series. No NAK.
No reviewer asked for Cc: stable. The cover letter groups this fix with
style and logging work; only this commit is the divisor check.

**Step 4.2.** Record: Recipients included Lorenzo Bianconi (original
driver author), Jonathan Cameron, David Lechner, Nuno Sá, Andy
Shevchenko, linux-iio, and linux-kernel-mentees. Andy reviewed; Jonathan
applied.

**Step 4.3.** Record: No Reported-by and no bugzilla or syzbot link. The
defect was found by inspection and checked with i2c-stub, not from a
field oops report.

**Step 4.4.** Record: Series mates are read_avail (already in this
tree), a blank-line style patch, an unknown-whoami behavior change, and
a `dev_err_probe()` conversion. Those last two are not in 7.3.6 and are
not needed for this fix.

**Step 4.5.** Record: The matched thread never mentions stable. A
separate stable-list search could not be completed (lore returned an
Anubis challenge). UNVERIFIED whether anyone later nominated it on
stable@.

## Phase 5: Code semantic analysis

**Step 5.1.** Record: `hts221_parse_temp_caldata`,
`hts221_parse_rh_caldata`. The slope result is consumed by
`hts221_get_sensor_scale` and `hts221_get_sensor_offset`.

**Step 5.2.** Record: Both parsers are called only from `hts221_probe()`
(lines 584 and 598). Probe is called from `hts221_i2c_probe()` and
`hts221_spi_probe()`, which are the I2C and SPI driver `.probe` hooks.
Offset is reached from `hts221_read_raw()` → `__hts221_read_raw()` →
`hts221_get_sensor_offset()` on `IIO_CHAN_INFO_OFFSET`.

**Step 5.3.** Record: Parsers use `regmap_read` / `regmap_bulk_read`,
then integer division into `slope` and `b_gen`. Offset uses
`div_s64(b_gen * 1000000000LL, slope)`.

**Step 5.4.** Record: Equal X values oops in probe when the driver binds
(boot or module load) if calibration registers match, including both
zero. A non-zero X delta with a truncated-to-zero slope probes
successfully and oopses later when userspace reads the channel offset. A
normal factory-calibrated part never hits either path. Binding the
driver is not a typical unprivileged syscall; the offset read is a
normal sysfs read only after a degenerate device has probed.

**Step 5.5.** Record: The same unchecked pattern is duplicated for
temperature and humidity, and this commit fixes both. No other copy in
this driver.

## Phase 6: This tree

**Step 6.1.** Record: This checkout is v7.3.6 (`Makefile`
VERSION/PATCHLEVEL/SUBLEVEL, `git describe HEAD`), detached at
`stable/linux-7.3.y`. The unguarded divisions are at `hts221_core.c:285`
and `:324`. The bug has been in-tree since the 2016 driver addition.
`9c5b93e663ad3` is not an ancestor of HEAD.

**Step 6.2.** Record: Clean apply. `git apply --check` of the mainline
patch against this tree succeeded. The file differs from the patch
parent only in whoami handling and probe `dev_err` vs `dev_err_probe`
logging, outside the hunks.

**Step 6.3.** Record: No other commit on this file mentions division by
zero. The check is not already present.

## Phase 7: Subsystem

**Step 7.1.** Record: [IIO humidity, `CONFIG_HTS221` in
`drivers/iio/humidity/Kconfig`, not staging] [PERIPHERAL]. Users are
boards with an ST HTS221 on I2C or SPI.

**Step 7.2.** Record: The driver is mature (added 2016). Recent history
is small: read_avail, direct-mode helpers, devm regulator. Not a fast-
moving subsystem.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific and config-specific
(`CONFIG_HTS221` plus an I2C or SPI device).

**Step 8.2.** Record: Trigger is calibration registers with `x1 == x0`,
or a slope that divides to zero. Normal parts ship with two distinct
factory points, so this is uncommon. It is realistic for blank, corrupt,
or stuck-at calibration data and for a device that returns identical
register values. Not a general unprivileged syscall bug.

**Step 8.3.** Record: [kernel oops via divide error during probe, or on
a later offset read] [CRITICAL when it happens]. A sensor on the board
can take down boot or module load instead of failing probe.

**Step 8.4.** Record: Benefit is high for affected boards (crash becomes
a logged `-EINVAL` and probe failure) and zero for healthy devices. Risk
is very low: 22 added lines, no lock, no API, no change for valid
calibration. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1.** For: real divide-by-zero, kernel `die()` on x86, bug
present since 2016 and still in 7.3.6, 22-line fix, applies cleanly,
reviewed by Andy Shevchenko, applied by the IIO maintainer, error path
exercised with i2c-stub, no follow-up fix.

Against: no field report or syzbot; only bad calibration data triggers
it; peripheral driver; not tested on physical HTS221 hardware; series
neighbors include non-fixes that must not be pulled in with it.

Unresolved: whether stable@ was discussed outside the iio thread.

**Step 9.2.**
1. Obviously correct and tested? PASS. The checks match the two
   divisors; i2c-stub covered the error path; maintainer applied it.
2. Fixes a real bug that affects users? PASS. Identical or degenerate
   calibration oopses the kernel on driver bind or offset read.
3. Important issue? PASS. Kernel oops, severity critical when triggered.
   Trigger is uncommon.
4. Small and contained? PASS. +22 in one file, two functions.
5. No new features or APIs? PASS. Failed probe with `-EINVAL` only.
6. Can apply to this tree? PASS. `git apply --check` succeeded.
   `dev_err_probe` and `hw->dev` already exist.

**Step 9.3.** Record: Not a device-ID, quirk, DT, build, or
documentation exception. It qualifies as a normal bug fix.

**Step 9.4.** Backport this commit alone to 7.3.y. Do not take the
whoami fallback or the probe-logging conversion with it; they are
separate behavior and cleanup changes, and this patch does not need
them.

## Verification

- [Phase 1] Parsed `9c5b93e663ad3` message: fix subject, SOB Adi Nata,
  Reviewed-by Andy Shevchenko, SOB Jonathan Cameron; no Fixes/Reported-
  by/Cc stable
- [Phase 2] Diff is +22/−0 in `hts221_core.c`; adds `cal_x1 == cal_x0`
  and `!*slope` returns of `-EINVAL` in both parsers
- [Phase 2] Current tree lines 285 and 324 divide by `(cal_x1 - cal_x0)`
  with no check; line 381 `div_s64(..., slope)`
- [Phase 2] `div_s64()` in `include/linux/math64.h` uses `/`; x86
  `do_trap_no_signal()` calls `die()` for kernel-mode traps
- [Phase 2] `hw->dev` set at `hts221_probe()` line 553, before the
  parsers; `dev_err_probe` already used at line 530
- [Phase 3] `git blame`: divisor lines from `e4a70e3e7d846a`
  (2016-10-23); ancestor of HEAD
- [Phase 3] `bf388e3a9429b` only removed sparse `__le16` warnings
- [Phase 3] `git merge-base --is-ancestor 9c5b93e663ad3 HEAD` is false;
  same for `ceeae1f9fc296` and `e873c4919eceb`
- [Phase 3] `git apply --check` of `9c5b93e663ad3` against this tree:
  APPLY_OK
- [Phase 3] No commits on this file after `9c5b93e663ad3` on
  `origin/master`
- [Phase 4] `b4 dig -c 9c5b93e663ad3`: v2 5/5, lore
  `20260813153129.12423-6-adinata.softwareengineer@gmail.com`; v1 and v2
  only
- [Phase 4] `b4 dig -w`: IIO maintainers and linux-iio were addressed
- [Phase 4] Thread: Jonathan applied the series; Andy Reviewed-by;
  i2c-stub test stated; no stable nomination and no NAK in the saved
  mbox
- [Phase 5] Callers: parsers only from `hts221_probe`; probe from
  `hts221_i2c_probe` and `hts221_spi_probe`; offset from
  `hts221_read_raw`
- [Phase 6] `git describe HEAD` = v7.3.6; Makefile 7.3.6; buggy code
  present; fix absent
- [Phase 6] `git describe 9c5b93e663ad3` = `v7.3-rc1-16-g9c5b93e663ad3`;
  commit is in `v7.3..origin/master` for this file
- [Phase 7] `CONFIG_HTS221` in `drivers/iio/humidity/Kconfig`, not
  staging
- [Phase 8] Failure mode: kernel divide-error oops on probe or offset
  read
- UNVERIFIED: stable@ archive search (lore Anubis challenge). Not used
  as a reason to accept or reject

**YES**

 drivers/iio/humidity/hts221_core.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/iio/humidity/hts221_core.c b/drivers/iio/humidity/hts221_core.c
index 76a391f421f5e..e1096e259227d 100644
--- a/drivers/iio/humidity/hts221_core.c
+++ b/drivers/iio/humidity/hts221_core.c
@@ -249,6 +249,7 @@ int hts221_set_enable(struct hts221_hw *hw, bool enable)
 
 static int hts221_parse_temp_caldata(struct hts221_hw *hw)
 {
+	struct device *dev = hw->dev;
 	int err, *slope, *b_gen, cal0, cal1;
 	s16 cal_x0, cal_x1, cal_y0, cal_y1;
 	__le16 val;
@@ -279,10 +280,20 @@ static int hts221_parse_temp_caldata(struct hts221_hw *hw)
 		return err;
 	cal_x1 = le16_to_cpu(val);
 
+	if (cal_x1 == cal_x0)
+		return dev_err_probe(dev, -EINVAL,
+				     "invalid temperature calibration points (x0 %d, x1 %d)\n",
+				     cal_x0, cal_x1);
+
 	slope = &hw->sensors[HTS221_SENSOR_T].slope;
 	b_gen = &hw->sensors[HTS221_SENSOR_T].b_gen;
 
 	*slope = ((cal_y1 - cal_y0) * 8000) / (cal_x1 - cal_x0);
+	if (!*slope)
+		return dev_err_probe(dev, -EINVAL,
+				     "invalid temperature calibration slope (y0 %d, y1 %d)\n",
+				     cal_y0, cal_y1);
+
 	*b_gen = (((s32)cal_x1 * cal_y0 - (s32)cal_x0 * cal_y1) * 1000) /
 		 (cal_x1 - cal_x0);
 	*b_gen *= 8;
@@ -292,6 +303,7 @@ static int hts221_parse_temp_caldata(struct hts221_hw *hw)
 
 static int hts221_parse_rh_caldata(struct hts221_hw *hw)
 {
+	struct device *dev = hw->dev;
 	int err, *slope, *b_gen, data;
 	s16 cal_x0, cal_x1, cal_y0, cal_y1;
 	__le16 val;
@@ -318,10 +330,20 @@ static int hts221_parse_rh_caldata(struct hts221_hw *hw)
 		return err;
 	cal_x1 = le16_to_cpu(val);
 
+	if (cal_x1 == cal_x0)
+		return dev_err_probe(dev, -EINVAL,
+				     "invalid rh calibration points (x0 %d, x1 %d)\n",
+				     cal_x0, cal_x1);
+
 	slope = &hw->sensors[HTS221_SENSOR_H].slope;
 	b_gen = &hw->sensors[HTS221_SENSOR_H].b_gen;
 
 	*slope = ((cal_y1 - cal_y0) * 8000) / (cal_x1 - cal_x0);
+	if (!*slope)
+		return dev_err_probe(dev, -EINVAL,
+				     "invalid rh calibration slope (y0 %d, y1 %d)\n",
+				     cal_y0, cal_y1);
+
 	*b_gen = (((s32)cal_x1 * cal_y0 - (s32)cal_x0 * cal_y1) * 1000) /
 		 (cal_x1 - cal_x0);
 	*b_gen *= 8;
-- 
2.53.0

