Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873261;
	b=SaLBrdjNJ3LoebrCGca+2hSlVTP0XL3Lu48KMuz08m55b/1KWb+pOX0mi+taZTf3OZo6
	 +zP4TtaDVK7LjkSFn2CZaW/gDms++zSI3rKrzzq3TCdfYUGyIz9FGbmI3MgoK/vFXpfvW
	 mCg0o4D5A/b/qw4aam9MCVfACZ6E/wTwR6zYAMlRLnYkG6v+8ssCzCwEkUq/t2Si1CwZp
	 Svpd6kKIc620gozyG7ox5O3lbcszoRTMG7tL/vw8Z/03QzPACgDtMLv506V+BbcAl9aW1
	 RaUUjeEM/H8zjG7jxvMAL4TvmOd7k26DoSN5j+ppatBvmsT2hQeIDbWcx3HvSFhSdMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873261;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=9MeMOTar+ckqO2B7uyYuaX12tMYoVzLsoJ38og6xdus=;
	b=pACFGrqJYo6bts2tNc4VfZwT55JmEGSzyMcpI+OhMi6YXyPfyAVrwpTiv7gbQnn15d7c
	 l/agIbejwhLydKh5SADuGN+3Sw8ppge7VJejJN/6WOiuaD8C4aysUgo3Hea8Yv71NggaO
	 4hutDKr3+R2aOdGK46/Iq92Wx1PVlueIEzkxiubGml9g3LICQ2cGHceeoUF7DGUc+npuD
	 +uw5XCJkkPEvWeF0gjjVbrkuQ6hiS8B9xWgR/AAsOENtiNCUwC9SouqJmv3FO1onCLxNR
	 heLn8JywN5RxHOWnh5zvsjKyYWeBX/YqVSgI83Yv69KYhHH58EbcynIPXzywZ0F9rmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIxvI92h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F92860A2625;
	Mon, 21 Dec 2026 17:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIxvI92h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADA971F000DC;
	Mon, 21 Dec 2026 17:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873261;
	bh=9MeMOTar+ckqO2B7uyYuaX12tMYoVzLsoJ38og6xdus=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RIxvI92hNv7gMw8CvcESpAT6EfKd8i0oKjg7gU35wA3JhYcL1B9+0fUa9Qb7UJMG4
	 za1pWvTcmZP9fPbdjA6cGl/bAWSTYWxiF3nM487gM/tGRAMYoSmgUf3MploN8mz6qw
	 EEFJ1q6XarbgfG7Hu/fe+zfDG8ulKvnzAUcpDyG7ZYpLrHQEngfriv1U8FLjmz34rJ
	 zZrLJMb51I/C16tqAuFyBjEJgFH8dVX7sWQbn/MSZbkgoIVyPIZZfk46LA4xWCvz+1
	 FWBVK45zKR4+nYZuHQQPUj6q00AwSRgQJUbh7jGI9DkZvr3vqrbYgGZl+EIzZHcZIl
	 dhOCwAKYdOqwQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Bastien Curutchet (Schneider Electric)" <bastien.curutchet@bootlin.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	woojung.huh@microchip.com,
	UNGLinuxDriver@microchip.com,
	andrew@lunn.ch,
	f.fainelli@gmail.com,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] net: dsa: microchip: fully save the periodic output request
Date: Mon, 21 Dec 2026 11:49:09 -0500
Message-ID: <20261221171316.1184659-34-sashal@kernel.org>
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

From: "Bastien Curutchet (Schneider Electric)" <bastien.curutchet@bootlin.com>

[ Upstream commit 1fadd469b628e5857ff2e7a42c4c5aa394cd3229 ]

When a periodic output is initialized, its period and start time are
stored to initialize it back in case of restart. These information
aren't enough if the request contains flags or targets a pin that isn't
the first output of the switch. At restarts, these two arguments are
always set to 0.

The 'flag issue' isn't concrete so far because the driver doesn't
advertise any .supported_perout_flags so any flag request gets rejected
by the upper layer.
I don't know if other switches use non-zero indexes but the KSZ8463 has
twelve periodic outputs, so this index has to also be saved from now on.

Save the full request when a periodic output is successfully started.
Use the saved request when the periodic output is restarted.

Signed-off-by: Bastien Curutchet (Schneider Electric) <bastien.curutchet@bootlin.com>
Link: https://patch.msgid.link/20260925-ksz-perout-v4-1-d675bd21ce49@bootlin.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Verdict: YES, with one strong counter-signal

The local tree is v7.3.6. The upstream commit is 1fadd469b628e ("net:
dsa: microchip: fully save the periodic output request"), patch 01/11 of
the v4 KSZ8463 periodic-output series in net-next. It is not in this
tree.

The fix is small and real, and it applies cleanly. The counter-signal is
that Jakub Kicinski deliberately moved an earlier version of this fix
from `net` to `net-next` and asked for the Fixes: tag to be dropped
(details in Phase 4).

## Phase 1: Commit message

- **1.1 Subject:** `net: dsa: microchip:`, verb "fully save". It reads
  like an improvement but it is a hidden fix: the restart path loses the
  perout channel index and flags.
- **1.2 Tags:**
  - Author SoB: Bastien Curutchet (Bootlin).
  - Link: patch.msgid.link/20260925-ksz-perout-v4-1-….
  - Jakub Kicinski SoB.
  - No Fixes:, Reported-by:, Tested-by:, Reviewed-by: or Cc: stable.
- **1.3 Body:** after a restart (settime/adjtime), the saved state holds
  only the start time and period, and the restart always sends `index =
  0, flags = 0`. The author says the flags part is not concrete today,
  because the PTP core rejects flags the driver does not advertise. He
  gives the index part as the motivation for the KSZ8463, which has 12
  outputs.
- **1.4 Hidden fix?** Yes. In this tree the index bug is reachable on
  existing switches. The fix also closes a divide-error oops that the
  commit message never mentions (Phase 4 and Phase 8).

## Phase 2: Diff

- **2.1 Scope:** `ksz_ptp.c` (+19/−17) and `ksz_ptp.h` (two timespec
  fields replaced by `struct ptp_perout_request perout_request`). It
  touches `ksz_ptp_enable_perout()` and `ksz_ptp_restart_perout()`. One
  driver, surgical.
- **2.2 Flow change:**
  - **Before:** `ksz_ptp_enable_perout()` stored start and period before
    any validation. A later `-EINVAL` from the cycle-width or pulse
    check left a rejected request stored.
  - **After:** the full request is copied with memcpy only after
    `ksz_ptp_tou_start()` succeeds.
  - **Restart:** it now copies the saved request and replaces only the
    start time, so the index and flags survive. Before, they were forced
    to 0.
- **2.3 Bug class:** logic/state bug. Wrong channel on restart, plus
  validated-after-store, which leads to a truncated u32 divisor in
  `div_u64()`.
- **2.4 Quality:** obviously correct, and the restart arithmetic is
  unchanged. In this tree `request.flags` can only be 0, because
  `supported_perout_flags` is unset and the core rejects every flag. So
  copying the flags changes no behaviour, and the restart request is now
  fully initialised (before, `on`/`rsv` were stack garbage, though
  unused). Regression risk is very low.

## Phase 3: Git history

- **3.1 Blame:** the restart path, the `index = 0` line and
  `caps.n_per_out = 3` all come from 1f12ae5b67608 ("net: dsa:
  microchip: ptp: add periodic output signal"), merged for v6.3. Pin
  programming came in 343d3bd87a283, same release.
- **3.2 Fixes target:** none in the commit. The `net` v2 posting had
  `Fixes: 1f12ae5b6760`, which is in this tree.
- **3.3 Related commits:** 1fadd469b628e is the first commit of the
  series. The other ten (1599393bf3fff … 64854d9aab3a6) are refactors
  plus the KSZ8463 feature, and none is needed by this patch. `git diff
  1fadd469b628e~1 HEAD` on both files is empty, so this tree matches the
  parent exactly.
- **3.4 Author:** Bastien Curutchet, who has a run of microchip KSZ8463
  work (PTP, tail tag, port offsets).
- **3.5 Dependencies:** none. `git apply --check` passes cleanly.

## Phase 4: Mailing list

- **4.1 Revisions (`b4 dig -a`):** the series went v1 to v4, and this
  patch was first added as 01/11 in v4. It started as a standalone
  `[PATCH net v2]` on 2026-09-17 with Cc: stable and Fixes:
  1f12ae5b6760.
- **Paolo Abeni** pointed to a review finding: storing the request
  before validation lets a period of 0x100000000 ns reach `div_u64()`,
  whose divisor is u32, so it truncates to 0 and causes a divide error
  with `ptp_data->lock` held. He called it "bad". The author agreed and
  moved the save to after success "so both issues get fixed at once".
- **Jakub Kicinski** then wrote "- net / - Fixes / + net-next / + better
  commit msg". The author agreed, which is how it became v4 01/11.
- **v4 review (Sashiko bot):** it argued the index bug is user-visible
  on the KSZ9477 family today, because `n_per_out = 3`, and asked for
  Fixes: so stable could pick it up. The author pointed back to the
  agreement with Jakub. No NAKs; applied by Jakub on 2026-10-01.
- **4.2 Reviewers:** netdev maintainers Paolo and Jakub were involved;
  no formal Reviewed-by.
- **4.3 Bug report:** the author says he hit the reset problem on v6.12
  (the flags variant, from before d9f3e9ecc456 added the core flag
  check).
- **4.4 Series:** this patch stands alone; the rest is the KSZ8463
  feature.
- **4.5 Stable list:** a lei search of stable@vger for this patch found
  nothing.

## Phase 5: Code semantics

- **Callers:** `ksz_ptp_restart_perout()` is called from
  `ksz_ptp_settime()` and `ksz_ptp_adjtime()` when `tou_mode ==
  KSZ_PTP_TOU_PEROUT`. `ksz_ptp_enable_perout()` is called from
  `ksz_ptp_enable()`, which is reached through the `PTP_PEROUT_REQUEST`
  ioctl.
- **Index reachability:** `ptp_perout_request()` in `ptp_chardev.c` only
  rejects `index >= n_per_out`, which is 3, so indexes 1 and 2 reach the
  driver.
- **With perout on channel 1 or 2,** a clock step (clock_settime or
  ADJ_SETOFFSET, for example from ptp4l/phc2sys) goes one of two ways:
  - If no pin is mapped to channel 0, `ptp_find_pin(…, 0)` fails,
    settime/adjtime return `-EINVAL`, the `clock_time` cache update is
    skipped, and the real channel is never re-armed.
  - If a pin is mapped to channel 0, TOU0 is re-armed on that pin with
    the other channel's period.
- **Crash path** (needs ioctl access to `/dev/ptpN`; every value checked
  in this tree):
  1. Enable a valid perout.
  2. Issue a second request with period 4.294967296 s and a start in the
     past. The core does no range check, so the driver stores the values
     and then returns `-EINVAL`; `tou_mode` stays PEROUT.
  3. Step the clock. `div_u64(now - first, (u32)0)` raises a divide
     error, an oops with the mutex held.
- **Related, also fixed:** a rejected request (for example a pulse width
  not aligned to 4) poisons the saved state, so every later step fails
  with `-EINVAL`.
- **Not fixed** (pre-existing, outside scope): a period of `{-1 s, 1e9
  ns}` converts to 0 ns and passes validation. Only one active output is
  tracked.
- **Chips affected:** the KSZ9477/KSZ9563/KSZ8563, LAN937x and KSZ8463
  drivers all call `ksz_ptp_clock_register()`.

## Phase 6: Local tree

- **6.1** The buggy code has been present since v6.3 and is in this
  tree.
- **6.2** The patch applies cleanly; the files are byte-identical to the
  upstream parent.
- **6.3** No other fix for this is in the tree, and there are no
  upstream `Fixes: 1fadd469b628` follow-ups.

## Phase 7: Subsystem

- `drivers/net/dsa/microchip` PTP is a peripheral driver used on
  industrial and embedded switches. It is actively developed.

## Phase 8: Impact and risk

- **Who is affected:** users of Microchip KSZ/LAN937x switches with
  `NET_DSA_MICROCHIP_KSZ_PTP` enabled and a periodic output configured.
- **Trigger:**
  - Index bug: a non-zero perout channel plus any clock step. Niche but
    realistic for a board with two outputs.
  - Crash: a privileged user sending an invalid period after a valid
    one.
- **Severity:**
  - Index bug: medium. The PPS/perout output loses alignment after a
    step and settime/adjtime return errors.
  - Crash: high, but root-only (a divide-error oops with a mutex held).
- **Risk:** very low. About 36 lines, local state handling, no API
  change, and flags are always 0 in this tree.

## Phase 9: Synthesis

**For:**
- It fixes a real index bug reachable on existing hardware in this tree.
- It incidentally fixes a privileged-user divide-error oops and the
  "poisoned state" failure of later steps.
- It is tiny, applies cleanly and needs no other commits.
- The author first posted it as a stable fix after hitting the problem
  in the field, and the review bot argued it was stable-worthy.

**Against:**
- Jakub explicitly asked to drop Fixes: and route it via net-next.
- The commit message calls the flags issue not concrete and frames the
  patch as preparation for KSZ8463.
- The configuration that hits the bug is niche.

**Stable rules checklist:**

| Rule | Result |
|---|---|
| 1. Obviously correct | PASS |
| 2. Real bug | PASS (index loss on restart; divide error) |
| 3. Important | PASS, borderline (root-triggerable oops; broken perout
after a step) |
| 4. Small | PASS (19+/17−, one driver) |
| 5. No new features | PASS |
| 6. Applies to the local tree | PASS |

**Exception category:** none applies.

Jakub's objection was about routing (the flags issue being masked in
mainline), and it came before the divide-error analysis was settled. On
technical merit, the cheap, low-risk fix of a reachable oops plus a
broken restart path outweighs that.

## Verification
- [Phase 1] Read the full commit (1fadd469b628e): no Fixes:, Reported-
  by: or Cc: stable.
- [Phase 2] Read `ksz_ptp_enable_perout()` and
  `ksz_ptp_restart_perout()` in the local tree: start and period are
  stored before the cycle-width check, and the restart forces `index =
  0, flags = 0`.
- [Phase 3] `git blame`: the restart code and `n_per_out = 3` come from
  1f12ae5b67608 (`git describe --contains` puts it in the 6.3 merge
  window).
- [Phase 3] `git log 1fadd469b628e..origin/master` on both files: only
  the rest of the series; a grep for Fixes: 1fadd469b628 found nothing.
- [Phase 4] `b4 dig -a`: v1 to v3 were 10 patches; this patch appears as
  01/11 in v4.
- [Phase 4] lei fetch of the v4 thread: the Sashiko review asked for
  Fixes:/stable; the author pointed to the agreement with the
  maintainer; the patchwork bot reported it applied to net-next.
- [Phase 4] lei fetch of the `[PATCH net v2]` thread: Paolo's divide-
  error concern, the author's agreement to save only after success, and
  Jakub's "- net, - Fixes, + net-next".
- [Phase 4] lei search of stable@vger: 0 matches.
- [Phase 5] `ptp_chardev.c` `ptp_perout_request()`: only an index-bound
  check and a `supported_perout_flags` check, no period range check.
  `div_u64()` takes a u32 divisor (`include/linux/math64.h:145`).
  `TRIG_CYCLE_WIDTH_M` is `GENMASK(31, 0)`.
- [Phase 5] Callers of `ksz_ptp_clock_register()`: `ksz8.c`,
  `ksz9477.c`, `lan937x_main.c`.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git merge-base --is-
  ancestor` shows the commit is not in this tree. `git diff
  1fadd469b628e~1 HEAD` on both files is empty, and `git apply --check`
  passes.
- UNVERIFIED: how the KSZ TOU hardware phase behaves after a step when
  it is not re-armed. That analysis relies on the driver's own reason
  for having a restart path.
- UNVERIFIED: the divide error was not reproduced on hardware; it is
  derived from code reading. It was also raised by Paolo in the upstream
  review, and the author agreed.

**YES**

 drivers/net/dsa/microchip/ksz_ptp.c | 33 ++++++++++++++++-------------
 drivers/net/dsa/microchip/ksz_ptp.h |  3 +--
 2 files changed, 19 insertions(+), 17 deletions(-)

diff --git a/drivers/net/dsa/microchip/ksz_ptp.c b/drivers/net/dsa/microchip/ksz_ptp.c
index 39cc70d65900b..47cf397481d5e 100644
--- a/drivers/net/dsa/microchip/ksz_ptp.c
+++ b/drivers/net/dsa/microchip/ksz_ptp.c
@@ -189,6 +189,7 @@ static int ksz_ptp_enable_perout(struct ksz_device *dev,
 {
 	struct ksz_ptp_data *ptp_data = &dev->ptp_data;
 	u64 req_pulse_width_ns;
+	struct timespec64 tmp;
 	u64 cycle_width_ns;
 	u64 pulse_width_ns;
 	int pin = 0;
@@ -222,13 +223,9 @@ static int ksz_ptp_enable_perout(struct ksz_device *dev,
 		return 0;
 	}
 
-	ptp_data->perout_target_time_first.tv_sec  = request->start.sec;
-	ptp_data->perout_target_time_first.tv_nsec = request->start.nsec;
-
-	ptp_data->perout_period.tv_sec = request->period.sec;
-	ptp_data->perout_period.tv_nsec = request->period.nsec;
-
-	cycle_width_ns = timespec64_to_ns(&ptp_data->perout_period);
+	tmp.tv_sec = request->period.sec;
+	tmp.tv_nsec = request->period.nsec;
+	cycle_width_ns = timespec64_to_ns(&tmp);
 	if ((cycle_width_ns & TRIG_CYCLE_WIDTH_M) != cycle_width_ns)
 		return -EINVAL;
 
@@ -249,9 +246,10 @@ static int ksz_ptp_enable_perout(struct ksz_device *dev,
 	if (ret)
 		return ret;
 
+	tmp.tv_sec = request->start.sec;
+	tmp.tv_nsec = request->start.nsec;
 	ret = ksz_ptp_configure_perout(dev, cycle_width_ns, pulse_width_ns,
-				       &ptp_data->perout_target_time_first,
-				       pin);
+				       &tmp, pin);
 	if (ret)
 		return ret;
 
@@ -263,6 +261,8 @@ static int ksz_ptp_enable_perout(struct ksz_device *dev,
 	if (ret)
 		return ret;
 
+	memcpy(&ptp_data->perout_request, request,
+	       sizeof(struct ptp_perout_request));
 	ptp_data->tou_mode = KSZ_PTP_TOU_PEROUT;
 
 	return 0;
@@ -763,6 +763,7 @@ static int ksz_ptp_restart_perout(struct ksz_device *dev)
 	struct ptp_perout_request request;
 	struct timespec64 next;
 	struct timespec64 now;
+	struct timespec64 tmp;
 	unsigned int count;
 	int ret;
 
@@ -773,10 +774,14 @@ static int ksz_ptp_restart_perout(struct ksz_device *dev)
 		return ret;
 
 	now_ns = timespec64_to_ns(&now);
-	first_ns = timespec64_to_ns(&ptp_data->perout_target_time_first);
+	tmp.tv_sec = ptp_data->perout_request.start.sec;
+	tmp.tv_nsec = ptp_data->perout_request.start.nsec;
+	first_ns = timespec64_to_ns(&tmp);
 
 	/* Calculate next perout event based on start time and period */
-	period_ns = timespec64_to_ns(&ptp_data->perout_period);
+	tmp.tv_sec = ptp_data->perout_request.period.sec;
+	tmp.tv_nsec = ptp_data->perout_request.period.nsec;
+	period_ns = timespec64_to_ns(&tmp);
 
 	if (first_ns < now_ns) {
 		count = div_u64(now_ns - first_ns, period_ns);
@@ -791,12 +796,10 @@ static int ksz_ptp_restart_perout(struct ksz_device *dev)
 
 	/* Restart periodic output signal */
 	next = ns_to_timespec64(next_ns);
+	memcpy(&request, &ptp_data->perout_request,
+	       sizeof(struct ptp_perout_request));
 	request.start.sec  = next.tv_sec;
 	request.start.nsec = next.tv_nsec;
-	request.period.sec  = ptp_data->perout_period.tv_sec;
-	request.period.nsec = ptp_data->perout_period.tv_nsec;
-	request.index = 0;
-	request.flags = 0;
 
 	return ksz_ptp_enable_perout(dev, &request, 1);
 }
diff --git a/drivers/net/dsa/microchip/ksz_ptp.h b/drivers/net/dsa/microchip/ksz_ptp.h
index 7067ec9bd1e6f..eb3827203b962 100644
--- a/drivers/net/dsa/microchip/ksz_ptp.h
+++ b/drivers/net/dsa/microchip/ksz_ptp.h
@@ -29,8 +29,7 @@ struct ksz_ptp_data {
 	spinlock_t clock_lock;
 	struct timespec64 clock_time;
 	enum ksz_ptp_tou_mode tou_mode;
-	struct timespec64 perout_target_time_first;  /* start of first pulse */
-	struct timespec64 perout_period;
+	struct ptp_perout_request perout_request;
 };
 
 int ksz_ptp_clock_register(struct dsa_switch *ds);
-- 
2.53.0

