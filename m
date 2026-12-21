Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874985;
	b=PIjiesd7FtD/Hell1+Fq4z/Ji+d6CldOqdGJWtce2PNzYlNA95RQU5DlrFf7mDBxQH5p
	 6pSfZ3QaBh0ds6uomoF/otMfl4AUoM1Yhoryad4rHYN9ZGkFywzQQAdWUscNCJxfzhAXM
	 UQWyB2Of28patwosUDKtD66ucdI35cQkjocxwB1Is3DTN3lI0tRHAaliXzuLwl/tQVg1j
	 qlXD+K/Yh8JjQaPtTJWw7TGX+/u7/TK55EiG/I4D6c61Vl5mY1XEZEAJ/Gqw4vRP5IZJE
	 B5KAvUb5n14hjUV85n7VuQ5smqKvuDUhHcJYBnfKgOA3WGwQZJGuTwgSlzIn8RRbKuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874985;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=9QGYaIiZZY5IvzkQE9QL4Co6Lqman6zk8wJeITFDsPw=;
	b=Pknw7017/yZ4bjiEMLtYYVRdRFXkq7c9TFvchu33rSyEeKDSj1+FzzXS+SxYHscIK1kF
	 3k4RVNeZgq1Prk6dNmBFqtw5o5e39l6E2/OXgBAcZZskGbu7esg7w1PuBmPbK0+r6UcZO
	 MZ3eVwvwuFryzjrC6fUi6obltulMS1s8YhAyJqy4Se8Piemf9Vw/bQ+Mi/E38kNU43mD1
	 mV3dUQ25Duyzmca++qIHU8OxLt7AJISQm+9o4Z4Tqu1zudVjw532RYvantya/64o98Juu
	 B8khffphZKOwSAbWcIcmltze8uAhcvhKDpIeIMV8x8TnqIqsrG8QMTKMLhT6VbAYE6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBxQKj1i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD6A60C6299;
	Mon, 21 Dec 2026 17:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBxQKj1i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 219D81F000D9;
	Mon, 21 Dec 2026 17:43:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874984;
	bh=9QGYaIiZZY5IvzkQE9QL4Co6Lqman6zk8wJeITFDsPw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JBxQKj1il/a28KmTEBTWOJ16gRVbTZWXg9K+5330bg1orBO6rlnnJTh7O6U2bHiW+
	 3gL4mW3r4jGF7zYMg2y6tw5uy15qqVMuaCzzmqbSNDDhXu61/lZK66OGlUwwA9qZac
	 GT++MMPp7MDUghor63WXH6bhvqow8fqtyHXHqXygo7ZRfqsz3SWTyS//c9jXN6938q
	 o1EpYX9p0Q1SMMnYJhzMCTC2Fjcd046zWhRHgOua4gxXxcS8ONPvXzgwCFd1ldoAnU
	 /XqoATdEQ6xeHU3/Hos/dvxgiiQcqBg1mxs6cNLNW+WfMKRZy4DzZCeSfS2w4oCrQt
	 BP22sjCxzvKSg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Finley Xiao <finley.xiao@rock-chips.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] mailbox: arm_mhuv3: Keep the combined IRQ enabled during system suspend
Date: Mon, 21 Dec 2026 12:04:51 -0500
Message-ID: <20261221171316.1184659-976-sashal@kernel.org>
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

From: Finley Xiao <finley.xiao@rock-chips.com>

[ Upstream commit 65dacbb315a2a842a21979b5c3f27eccd72b215a ]

When MHUv3 is used as the SCMI mailbox transport (arm,scmi-mailbox),
SCMI clock and power-domain operations still need to work in the noirq
phase of system suspend: genpd may power off a device's parent domain
from genpd_suspend_noirq(), which issues scmi_clock_config_set() /
scmi_power_state_set() and waits for the firmware reply via the mailbox
RX IRQ.

However, dpm_suspend_noirq() calls suspend_device_irqs() before running
the suspend_noirq callbacks, so the combined interrupts are already
masked at that point and the SCMI transfer times out while waiting for
the reply.

Both the PBX and MBX combined interrupts are requested as threaded
IRQs with only IRQF_ONESHOT. The MBX combined IRQ must stay enabled so
that firmware replies are delivered, and the PBX combined IRQ, used
for txdone by IRQ when not in polling mode, needs the same treatment.

IRQ threads are not frozen during system suspend, so with
IRQF_NO_SUSPEND the threaded combined-IRQ handlers still run in the
noirq phase.

Add IRQF_NO_SUSPEND to the MHUv3 combined IRQ registrations so that
SCMI remains functional throughout the suspend/resume cycle. Note that
this only keeps the IRQs functional during the suspend/resume cycle and
does not make the mailbox a wakeup source.

Signed-off-by: Finley Xiao <finley.xiao@rock-chips.com>
Reviewed-by: Sudeep Holla <sudeep.holla@kernel.org>
Signed-off-by: Jassi Brar <jassisinghbrar@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend **YES** for this tree (v7.3.6). The patch only adds a flag
to two IRQ requests, it applies cleanly, and the MHUv3 maintainer
reviewed it.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem is `mailbox: arm_mhuv3`. The verb is "Keep
  … enabled", which describes a fix. Record: [mailbox/arm_mhuv3] [keep]
  [combined IRQs stay live through system suspend so SCMI replies arrive
  in the noirq phase].
- **1.2 Tags.** Author Signed-off-by Finley Xiao (Rock-chips). Reviewed-
  by Sudeep Holla, who is the MHUv3 maintainer (checked in MAINTAINERS).
  Signed-off-by Jassi Brar, the mailbox maintainer. There are no Fixes:,
  Reported-by:, Tested-by: or Link: tags. Record: maintainer review,
  nothing else notable.
- **1.3 Body.** With MHUv3 as the SCMI mailbox transport,
  `genpd_suspend_noirq()` can power off a parent domain. That issues
  SCMI clock or power-state commands and waits for the reply on the
  mailbox RX IRQ. By then `dpm_suspend_noirq()` has already run
  `suspend_device_irqs()`, so the IRQ is masked and the SCMI transfer
  times out. Record: the symptom is SCMI timeouts during suspend, which
  leave the clock or power-domain operation undone. No versions are
  named.
- **1.4 Hidden fix?** It is not hidden. The message plainly describes a
  functional failure.

## Phase 2: Diff

- **2.1** One file, +4/−2. The functions changed are `mhuv3_setup_pbx()`
  and `mhuv3_setup_mbx()`. It is a surgical change.
- **2.2** Both `devm_request_threaded_irq()` calls change from
  `IRQF_ONESHOT` to `IRQF_ONESHOT | IRQF_NO_SUSPEND`. Nothing else
  changes.
- **2.3** Category: a suspend/resume IRQ-handling fix, the same pattern
  as other mailbox drivers (see 5.5).
- **2.4** It is obviously correct.
  - The IRQ lines are not shared, so the shared-action NO_SUSPEND
    consistency check in `kernel/irq/pm.c` is not involved.
  - `__setup_irq` only rejects NO_SUSPEND combined with COND_SUSPEND
    (`kernel/irq/manage.c:2164`), which this patch does not do.
  - The driver has no PM ops, so the hardware is never quiesced by the
    driver and handlers running in noirq are safe.
  - The flag does not make the IRQ a wakeup source.
  - Record: very low regression risk.

## Phase 3: Git history

- **3.1** Both lines come from `ca1a8680b134b` ("mailbox: arm_mhuv3: Add
  driver"), merged for v6.10. Record: the bug has existed since the
  driver was added.
- **3.2** No Fixes: tag. In effect it fixes `ca1a8680b134b`, which is in
  this tree.
- **3.3** Local history of the file has only four commits: the driver
  add, a no_free_ptr change, a typo fix and a dev_err cleanup. Upstream,
  v7.3..origin/master has this commit (`65dacbb315a2a`) and the later
  treewide devm_kmalloc_obj conversion, which does not touch these
  lines. Record: standalone single patch (the RFC "1/1").
- **3.4** The author is a Rockchip SoC contributor (pmdomain, nvmem,
  DTS). The reviewer is the MHUv3 maintainer.
- **3.5** No dependencies. `git apply --check` against v7.3.6 returns
  rc=0.

## Phase 4: Mailing list

- **4.1** `b4 dig -a` finds one revision only: `[RFC PATCH v1 1/1]`,
  2026-09-30, <20260930033657.312266-2-finley.xiao@rock-chips.com>. The
  final commit message adds the "not a wakeup source" sentence, which
  came out of review.
- **4.2** Recipients were Sudeep Holla, Cristian Marussi, Jassi Brar,
  linux-arm-kernel and LKML.
- **4.3** Sudeep asked whether only functional IRQs (not wakeup) were
  needed, Finley confirmed, and Sudeep gave Reviewed-by and asked Jassi
  to take it "for next cycle". There were no NAKs and nobody mentioned
  stable.
- **4.4** No series.
- **4.5** I did not search the stable list.

## Phase 5: Code semantics

- **5.1** Changed functions: `mhuv3_setup_pbx()` and
  `mhuv3_setup_mbx()`. Both are probe-time IRQ registration called from
  `mhuv3_irqs_init()`.
- **5.2 / 5.4** Path to the bug: system suspend → `dpm_suspend_noirq()`
  → `suspend_device_irqs()` (`drivers/base/power/main.c:1667`) →
  `dpm_noirq_suspend_devices()` → `genpd_suspend_noirq()` →
  `genpd_finish_suspend()` → `genpd_sync_power_off()`
  (`drivers/pmdomain/core.c:1571`) → the SCMI power-domain/clock op →
  the mailbox transport waits for the reply IRQ.
  - The SCMI mailbox transport has no atomic or sync-on-return mode,
    only `.max_rx_timeout_ms = 30` plus `poll_done`, so normal transfers
    wait on the completion IRQ.
  - Any user who suspends the system triggers this on a platform that
    routes SCMI power domains or clocks through MHUv3.
- **5.3** The threaded handlers do MMIO and call the mailbox RX/TX-done
  callbacks.
- **5.5** Other mailbox drivers already use `IRQF_NO_SUSPEND` for the
  same reason: bcm2835, qcom-cpucp, cix, imx, sprd, tegra-hsp and qcom-
  ipcc. Precedent:
  - `dc09f007caed3` ("mailbox: bcm2835: Fix timeout during suspend
    mode") and `bfa0e78da8ef5` ("mailbox: qcom-cpucp: Mark the irq with
    IRQF_NO_SUSPEND flag") are both in linux-6.18.y and linux-7.0.y.
  - `80784b4279702` (cix, v7.1-rc2) is not in 7.0.y.

## Phase 6: This tree

- **6.1** v7.3.6 has the driver and both unpatched `IRQF_ONESHOT`
  requests (lines 981–983 and 1018–1019).
- **6.2** It applies cleanly (rc=0).
- **6.3** No related fix is present.

## Phase 7: Subsystem

- **7.1** `drivers/mailbox` is PERIPHERAL: Arm platforms using MHUv3 as
  the SCMI transport. In-tree DT user: `arch/arm64/boot/dts/arm/zena-
  css.dtsi`, where SCMI uses `mbox_db_tx`/`mbox_db_rx` and the reply
  comes in on the MBX combined IRQ. The Rockchip platform that triggered
  this is not in-tree.
- **7.2** The driver gets few changes.

## Phase 8: Impact and risk

- **8.1** Affected: MHUv3 + SCMI platforms only.
- **8.2** Trigger: every system suspend where SCMI clock or power-domain
  traffic happens in the noirq phase. It is deterministic, not a race.
- **8.3** Failure mode: SCMI timeouts during suspend, so domains or
  clocks are not turned off, or suspend fails or gets stuck in a bad
  state. Severity MEDIUM-HIGH: broken suspend/resume on affected
  platforms.
- **8.4** Benefit is moderate for a specific group of users. Risk is
  very low (two flag additions, the driver has no PM ops, the same
  pattern is already in stable for sibling drivers).

## Phase 9: Synthesis

**For backporting:**
- It fixes a real, deterministic suspend failure.
- It is a two-flag change.
- The MHUv3 maintainer reviewed it.
- Identical NO_SUSPEND fixes for sibling mailbox drivers are already in
  stable.
- The driver has been in this tree since v6.10.
- It applies cleanly.

**Against:**
- No in-tree DT shows the exact genpd-over-SCMI noirq case. Zena CSS
  uses SCMI only for DVFS.
- No Reported-by or Tested-by tag.
- The maintainer said "next cycle", which reads as not urgent, not as a
  rejection.

**Stable rules checklist:**
1. Obviously correct: PASS.
2. Real bug: PASS (the mechanism checks out in this tree's PM core and
   genpd code).
3. Important: PASS (suspend/resume is broken).
4. Small: PASS (+4/−2).
5. No new features: PASS (not a wakeup source, no API change).
6. Applies: PASS.

**Exception category:** it is effectively a hardware/platform suspend
workaround, the same kind as the sibling mailbox NO_SUSPEND fixes.

## Verification

- [Phase 1] Read the upstream commit `65dacbb315a2a`: tags are author
  SoB, Sudeep Holla Reviewed-by, Jassi Brar SoB. No
  Fixes/Reported/Tested/Link.
- [Phase 2] Diff: +4/−2, only adds `IRQF_NO_SUSPEND` to two
  `devm_request_threaded_irq()` calls.
- [Phase 2] `kernel/irq/manage.c:2164` rejects only
  NO_SUSPEND+COND_SUSPEND. `grep` found no PM ops in `arm_mhuv3.c`.
- [Phase 3] `git log` on the file shows the driver came from
  `ca1a8680b134b`, `git describe --contains` puts it in the 6.10 merge
  window. Upstream v7.3..origin/master has only `65dacbb315a2a` and the
  later treewide conversion.
- [Phase 3] `git describe --contains 65dacbb315a2a` → next-20261021, so
  it is in mainline for v7.4.
- [Phase 4] `b4 dig -a`: one RFC v1 1/1. `b4 dig -m`: read Sudeep's
  review and Finley's reply. No NAK, no stable mention.
- [Phase 5] `drivers/base/power/main.c:1667` calls
  `suspend_device_irqs()` before `dpm_noirq_suspend_devices()`.
  `drivers/pmdomain/core.c` shows `genpd_suspend_noirq` →
  `genpd_finish_suspend` → `genpd_sync_power_off`.
- [Phase 5] The SCMI mailbox transport has `max_rx_timeout_ms = 30` and
  no atomic mode, so it is IRQ-completion based.
- [Phase 5] Sibling fixes `dc09f007caed3` and `bfa0e78da8ef5` are in
  stable-push/linux-6.18.y and linux-7.0.y.
- [Phase 6] `git describe HEAD` = v7.3.6. Unpatched lines are present.
  `git apply --check` rc=0.
- [Phase 7] MAINTAINERS: MHUv3 maintainers are Sudeep Holla and Cristian
  Marussi. zena-css.dtsi wires SCMI through MHUv3.
- UNVERIFIED: whether any in-tree platform hits SCMI clock/genpd traffic
  in noirq over MHUv3. The reporting Rockchip platform is out of tree,
  and Zena uses SCMI DVFS only.
- UNVERIFIED: I did not search the stable list for this patch.

**YES**

 drivers/mailbox/arm_mhuv3.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/mailbox/arm_mhuv3.c b/drivers/mailbox/arm_mhuv3.c
index 6569c3dda3775..b9addd9e2c41f 100644
--- a/drivers/mailbox/arm_mhuv3.c
+++ b/drivers/mailbox/arm_mhuv3.c
@@ -980,7 +980,8 @@ static int mhuv3_setup_pbx(struct mhuv3 *mhu)
 
 		ret = devm_request_threaded_irq(dev, mhu->cmb_irq, NULL,
 						mhuv3_pbx_comb_interrupt,
-						IRQF_ONESHOT, "mhuv3-pbx", mhu);
+						IRQF_ONESHOT | IRQF_NO_SUSPEND,
+						"mhuv3-pbx", mhu);
 		if (ret)
 			return ret;
 
@@ -1016,7 +1017,8 @@ static int mhuv3_setup_mbx(struct mhuv3 *mhu)
 				     "MBX combined IRQ is missing !\n");
 
 	ret = devm_request_threaded_irq(dev, mhu->cmb_irq, NULL,
-					mhuv3_mbx_comb_interrupt, IRQF_ONESHOT,
+					mhuv3_mbx_comb_interrupt,
+					IRQF_ONESHOT | IRQF_NO_SUSPEND,
 					"mhuv3-mbx", mhu);
 	if (ret)
 		return ret;
-- 
2.53.0

