Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875077;
	b=dVl2pF8RQkwNjntPgqLbNevKFa9Y7aG+I4erckixoHMGrKXh7d9j6kqIxdPiQmuqwLkz
	 i4pka7gBCz0YEdaSPmbR3leebJd8pvqXGfbfD4FJez+FLxegx97ETpgYayv1UBApyQ1g3
	 6p+ERa5f5QAjke/iZ6q1ZY+6UtizC5mMzJO8YOfF9Zh5pI2MZP1pHaqQTAzvJO26EUnAf
	 Ccwib2VXW6zwZWtJeWomcGY/lvxdph9XE/jLaGCi3v08BzGGn4Xx5UXWoNxr3qndbmRZF
	 uH1/IyMIbSOP5aan4sl3kudt89IPeD6Yan8MiRNMbCXZGXXgP2Oy8wh5D2kjgO6BbmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875077;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=2/KZdA19RgalqjoDdx8jTpM59s6K3MRm8vnuT4wNPnI=;
	b=lmarZRBl8oXImKj+tMVgdw8dEj4ODADA0MbTlrb1Mr3FTMkkQIxNjdAVxFEL2wUlwl1+
	 ipWe4IFSMQUNPmIaR5RtHzkelJRwnUl+9VW3HmX0httj1/z7Hv888P2BDdj+tgYI7sKit
	 Kotqt6dM8P6HHMH2vEBbLRsibYNBZuaGhL9JhUIoAXl1BU76qUgHsTXcLTT6FC6cvAKbg
	 Z49g0ylGQsRLJXXxyoAFV3mSfV3iwAByk9gWv4AN+yfkMazNu+fXDUZKdGqH7G9bv/PSo
	 /cEZhuVbPQCEHw02roZ0iz4w8DRGynjVDp8CMfrscaNQko04UIRUCqAEPLG+v0OwU/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ov4/3BvT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00686178E6A;
	Mon, 21 Dec 2026 17:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ov4/3BvT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C517D1F000DB;
	Mon, 21 Dec 2026 17:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875077;
	bh=2/KZdA19RgalqjoDdx8jTpM59s6K3MRm8vnuT4wNPnI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ov4/3BvTifw+hQzgabm9XR0jQ2H1w/YKqM701lGcAs3rQE4y30nJxCXSBHHtTVjIu
	 M9t7fxvS/7nom2AhoXM5Q0S3H+IP2snPk1c3VQUVu+dz4q9Vn6kvEyR1g4WvE6dyHV
	 bxxJWJ0LKmHTtaom8rNppx5yfVXDiw4xTuu7Lgk9Nyt2VnNzBCGo7OfFw0qplhIqmi
	 tDD3OG5BMuRrv1CUH5owV8JDN6nt3UtJ9DD3KhHRgy27EzsUNH7jaB1rj8ZILyRZAz
	 vAKjTt5EngL73qZEcVICOqRTrpg1gtNtG8SMV5Fcok4whxy33VaZ3RQIMfqq1TkcTM
	 DNttrROp+gQQQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] regulator: rpi-panel-attiny: Fix probe failure after a host cold boot
Date: Mon, 21 Dec 2026 12:05:43 -0500
Message-ID: <20261221171316.1184659-1028-sashal@kernel.org>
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

From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>

[ Upstream commit ba83dd4a47bb47da3d2791b2ad6cd816a851b5d0 ]

attiny_i2c_probe() reads REG_ID with attiny_i2c_read(), a function added
in commit e4a7e3f741f7 ("regulator/rpi-panel-attiny: Use two
transactions for I2C read") specifically for fixing REG_ID read failures
at probe.

On TI's BeagleY-AI (but also on other TI boards tested) with the
Raspberry Pi 7-inch touchscreen, the first I2C transfer to the attiny
after a cold boot of the board usually fails, so the probe fails.
Retrying the transfer once fixes the problem.

It is unclear why this happens, but as the earlier commit adding
attiny_i2c_read() shows, attiny seems to have i2c issues. It is not out
of the question that the issue could be on the TI i2c side, but as the
other i2c peripherals (like sensors) work fine, adding this workaround
to attiny driver feels sensible.

Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Link: https://patch.msgid.link/20261016-attiny-probe-fix-v1-1-96337ba58dfa@ideasonboard.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: regulator: rpi-panel-attiny: Fix probe failure after a host
cold boot

Upstream commit: ba83dd4a47bb4 (first in v7.4-rc1). Tree checked here:
**v7.3.6**.

### Phase 1: Commit message
- **1.1** Subsystem `regulator: rpi-panel-attiny:`. Verb "Fix". Claimed
  intent: make probe stop failing after a cold boot of the host.
- **1.2** Tags: author's SoB (Tomi Valkeinen), `Link:` to the
  patch.msgid thread, SoB from Mark Brown (regulator maintainer). There
  is no Reported-by, Tested-by, Reviewed-by, Fixes: or Cc: stable.
- **1.3** On TI BeagleY-AI and other TI boards with the Raspberry Pi 7"
  touchscreen, the first I2C transfer to the ATtiny after a cold boot
  usually fails. `attiny_i2c_probe()` then fails and the panel's
  power/backlight regulator never comes up, so the display does not
  work. Retrying the transfer once fixes it. The author does not know
  the root cause; it may be in the ATtiny or in the TI I2C controller.
  The commit refers to e4a7e3f741f7, an earlier workaround for flaky
  REG_ID reads in the same function.
- **1.4** This is not a hidden fix. It is an openly stated hardware
  workaround.

### Phase 2: Diff
- **2.1** One file, +6 lines (4 of them a comment, 2 of code), no
  removals. Only `attiny_i2c_read()` changes. It is a single-file
  surgical change.
- **2.2** Before: if the address-write `i2c_transfer()` fails, the
  function returns -EIO at once. After: a failed write is retried once,
  and -EIO is returned only if the retry also fails. The read phase is
  unchanged.
- **2.3** Category (h), a hardware workaround (retry quirk). Without it,
  probe returns -EIO (`drivers/regulator/rpi-panel-attiny-
  regulator.c:304-307`). That is not -EPROBE_DEFER, so the driver core
  never retries and the device stays dead until a manual rebind.
- **2.4** The change is obviously correct. `i2c_transfer()` returns the
  number of messages sent or a negative errno, and the retry uses the
  same check as the original. The only cost is one extra failed transfer
  when the device is truly absent. It adds no locking and no state.
  Regression risk is close to zero.

### Phase 3: Git history
- **3.1** `attiny_i2c_read()` came from e4a7e3f741f79 (v5.18-rc1, 2022).
  It is present in this tree unchanged.
- **3.2** There is no Fixes: tag. The commit it refers to
  (e4a7e3f741f79) is in this tree.
- **3.3** Recent changes to the file are GPIO callback renames, lock
  guards and devres conversions. None touch `attiny_i2c_read()`. The
  patch is standalone, a v1 single patch with no series.
- **3.4** Tomi Valkeinen is an established display/panel developer
  (prior panel-dsi-cm work). He is not the regulator maintainer, but
  Mark Brown applied the patch.
- **3.5** There are no prerequisites. `HEAD:drivers/regulator/rpi-panel-
  attiny-regulator.c` is blob 3020839b9ef10, exactly the pre-image in
  the upstream diff (`index 3020839b9ef10..`).

### Phase 4: Mailing list
- **4.1** `b4 dig -a` finds only v1 (2026-10-16), and the applied
  version is that v1. The saved thread holds just the patch and Mark
  Brown's "Applied to" reply. There were no objections and no stable
  nomination.
- **4.2** Recipients: Liam Girdwood and Mark Brown (regulator
  maintainers), Cc Devarsh Thakkar (TI) and LKML.
- **4.3** There is no separate bug report. The issue was found by the
  author on TI hardware.
- **4.4** No related patches.
- **4.5** A lei search of lore for "attiny" since 2026-09-01 finds only
  this thread. There has been no stable discussion.

### Phase 5: Code semantics
- **5.1** Modified function: `attiny_i2c_read()`.
- **5.2** It has one caller, `attiny_i2c_probe()`, which reads REG_ID at
  line 304.
- **5.3** Callees: `i2c_transfer()` and `usleep_range()`.
- **5.4** The path runs at device probe (boot or module load) on any
  board whose DT has `raspberrypi,7inch-touchscreen-panel-regulator`. It
  is not reachable by unprivileged users and has no security angle.
- **5.5** The in-tree DT users are stm32mp15 DHSOM and i.MX8MM/8MP
  Venice overlays. BeagleY-AI and other TI boards use it through
  overlays.

### Phase 6: This tree
- **6.1** The code being changed exists in 7.3.6 exactly as in mainline
  before the patch.
- **6.2** `git apply --check` succeeds, so it applies cleanly.
- **6.3** No other fix for this is present.

### Phase 7: Subsystem
- **7.1** It is a regulator driver for a specific display panel, so
  impact is peripheral.
- **7.2** The driver is mature and changes rarely, apart from treewide
  conversions.

### Phase 8: Impact and risk
- **8.1** Affected users are those with the Raspberry Pi 7" DSI
  touchscreen on non-RPi hosts (TI boards confirmed by the author).
- **8.2** The trigger is a cold boot of the host, which the author says
  "usually" fails. Users cannot trigger it themselves.
- **8.3** The failure is that the panel regulator does not probe, so the
  display is non-functional after a cold boot. Severity is MEDIUM:
  hardware does not work, but there is no crash or corruption.
- **8.4** Benefit is moderate: it makes existing hardware work reliably.
  Risk is very low: two lines on a failure path in probe only.

### Phase 9: Synthesis
**For backporting:**
- It is a real, user-visible hardware failure (the display does not come
  up), reproduced on several TI boards by the author.
- It is a tiny, obviously correct retry quirk of the same kind as the
  earlier e4a7e3f741f7 workaround in this function.
- It applies cleanly to this tree, and the buggy code has been here
  since v5.18.
- The regulator maintainer applied it without objection.

**Against backporting:**
- There is no Tested-by from other users, and the root cause is unknown.
- It is not a crash or security fix, and it affects a narrow user base.

**Stable rules checklist:**
1. Obviously correct and tested: PASS. The retry is trivially correct,
   and the author tested it on TI boards.
2. Fixes a real bug: PASS. The panel fails to probe after a cold boot.
3. Important issue: PASS, as a hardware quirk that makes a device work.
   Severity is medium.
4. Small and contained: PASS, +2 lines of code.
5. No new features or APIs: PASS.
6. Applies to this tree: PASS. The blob is identical and `git apply
   --check` succeeds.

**Exception category:** hardware quirk or workaround for a misbehaving
device.

**Decision:** This is a minimal workaround that makes existing hardware
probe reliably. It carries essentially no regression risk, and it falls
under the quirk/workaround class the stable rules accept.

### Verification
- [Phase 1] Read the commit message of ba83dd4a47bb4 in origin/master.
  Tags are only SoB (author), Link and SoB (Mark Brown).
- [Phase 2] Read `attiny_i2c_read()` and the probe error path (lines
  239-307). On failure, probe returns -EIO, not -EPROBE_DEFER.
- [Phase 3] `git describe --contains e4a7e3f741f79` gives a
  v5.18-rc1-era merge, and the commit is in this tree. `git log` on the
  file shows no intervening change to `attiny_i2c_read()`.
- [Phase 3] `git describe --contains ba83dd4a47bb4` gives
  v7.4-rc1~173^2, so the commit is not in 7.3.
- [Phase 4] `b4 dig -a`: only v1. The saved mbox holds 2 messages (the
  patch and Mark Brown's "Applied"), with no stable mention and no NAK.
- [Phase 4] `lei q` on lore for "attiny" since 2026-09-01: only this
  thread.
- [Phase 5] grep: the only caller is `attiny_i2c_probe()`. The DT
  compatible is used in stm32mp15 and i.MX8M Venice dts files.
- [Phase 6] `git describe HEAD` is v7.3.6. The HEAD blob is
  3020839b9ef10, matching the upstream pre-image, and `git apply
  --check` succeeds.
- Not found: e4a7e3f741f7 does not appear in ~/stable-queue/releases, so
  the earlier attiny workaround was apparently never taken into stable.
  That is informational only.
- Unverified: whether the failure also happens on non-TI hosts, and the
  root cause (ATtiny or TI I2C controller).

**YES**

 drivers/regulator/rpi-panel-attiny-regulator.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/regulator/rpi-panel-attiny-regulator.c b/drivers/regulator/rpi-panel-attiny-regulator.c
index 3020839b9ef10..77da916852e1b 100644
--- a/drivers/regulator/rpi-panel-attiny-regulator.c
+++ b/drivers/regulator/rpi-panel-attiny-regulator.c
@@ -249,7 +249,13 @@ static int attiny_i2c_read(struct i2c_client *client, u8 reg, unsigned int *buf)
 	msgs[0].len = ARRAY_SIZE(addr_buf);
 	msgs[0].buf = addr_buf;
 
+	/*
+	 * The first transfer after a power-up of the host usually fails on
+	 * (at least) some TI boards, so retry the transfer on failure.
+	 */
 	ret = i2c_transfer(client->adapter, msgs, ARRAY_SIZE(msgs));
+	if (ret != ARRAY_SIZE(msgs))
+		ret = i2c_transfer(client->adapter, msgs, ARRAY_SIZE(msgs));
 	if (ret != ARRAY_SIZE(msgs))
 		return -EIO;
 
-- 
2.53.0

