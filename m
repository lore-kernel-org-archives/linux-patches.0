Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874817;
	b=kIUBA2BJLhbnp7RnweDurVoN8AsDllt3iQc/I8BnHgu0ASgXxEmvTI4ET0dS3Rf7EzOh
	 Msy2D197fTjTxIbzEw+RBWZV61NoYdSKmw7TMgRrNukF2e+TBVtwQoz7XEvjp8gua39Bb
	 DUrni0RPx49qsuhJ3vX6La//r91UMj1f5LF3mNOyyrN0PwKRFgIsAMNAmVyvSfZqmPknj
	 ZyPHvOxgQTh5Y13yX6TwioUWDw97A/sVVnPolVkMXa1NaBnZ8LbS1WYqWU9DXi+RKyzj0
	 kPVl+1rSLnkAyr1eEw4VsTONaIIWNB3BXtwKMIcTOLV1WUgD+zyi9ENsAAmMt/cgfbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874817;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=gvwwt2yAnnqBhzpTsoEG74D8a24Qlnbso/foCq6MG0Q=;
	b=UZGZ71U+jGRNyj7vRlPecfQDYZq2T6KdeLXanLbS9kFRNlZQoT0Gn+6iQp262IY2EgkI
	 K8GxrWKY0iYTVfUFd71escuDg5r7PYQ6LmgnKm5c2vnot0ZdR+ZdB5dCtciALzWv/H2A5
	 Z9k9Noho4RMuEqb6Yl6Pw3hIG1tW3pvtIf8rJ1bXkFQMug7wjJ+gGSpynh3bqvnk69FE5
	 2jEfWZNnD1kYZAHM3UZorQi31Oz7hFTvuZE/IrkLSWms14Hy8RhCKAxsDOEUsBlquJQka
	 vFDvn2Nt0wV2XjowISorrhJeGzuG1URqCN/6aU75y59jCzJsrXY2FZe4w5oMMnnxFHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWBk8aYV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95086614E70B;
	Mon, 21 Dec 2026 17:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWBk8aYV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 922041F000DA;
	Mon, 21 Dec 2026 17:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874817;
	bh=gvwwt2yAnnqBhzpTsoEG74D8a24Qlnbso/foCq6MG0Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dWBk8aYVeggPkGuU0urdeCC5AS+g6rDGGjI1LGW0kHLOal+wH6EiOtvP2H2Qq0GFW
	 GIoIair6sRnK6xy9eO0Al1Bqqth481Sxc97xjJ/Ebbe5sM3MSvLZSWNPOhMrwwlI9z
	 9Gdz0hmkHSxMM9Pu5I5i8zGT+AaOw91+nWfsPixpc1WbSf5kzmKkhWSWmi4zvboY5y
	 MhBzBoZXr8YPosBMg/uyDhYbjxi5jX/xnTIq5C2KxMislY7vly6auDAtRr/z0+sz1r
	 dhCgecYhKY+miR0CnUXaSVJqav363U97hbJFVFqYQC4uIrJf4DVTM3mVJ7UoLglwIh
	 bkild2yxhgTwQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Vladimir Murzin <vladimir.murzin@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	tglx@linutronix.de,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] irqchip/gic-v3: Ensure change to DS is visible
Date: Mon, 21 Dec 2026 12:03:12 -0500
Message-ID: <20261221171316.1184659-877-sashal@kernel.org>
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

From: Vladimir Murzin <vladimir.murzin@arm.com>

[ Upstream commit 254772534e40060abe5321093400947e03b13d54 ]

Sashiko reported missing GIC synchronization when the
FLAGS_WORKAROUND_INSECURE path modifies DS. Specifically, an immediate
read of the DS state after the write might not observe the effect of
that write, which can lead to misreporting the DS state.

Updates to the DS bit are tracked by RWP, so poll it after the write
before proceeding to read back the DS state.

Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Marc Zyngier <maz@kernel.org>
Link: https://patch.msgid.link/20260930161123.46368-1-vladimir.murzin@arm.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis of "irqchip/gic-v3: Ensure change to DS is visible" for the
local tree (v7.3.6)

### Phase 1: Commit message forensics
- **1.1** Subsystem `irqchip/gic-v3`. The verb is "Ensure", a word that
  usually marks a fix. The commit adds a missing write-completion (RWP)
  poll after setting GICD_CTLR.DS. Record: [irqchip/gic-v3] [ensure]
  [wait for RWP before reading back DS]
- **1.2** Tags: SoB Vladimir Murzin (Arm); SoB Thomas Gleixner (tip
  maintainer); Reviewed-by Marc Zyngier (GICv3 maintainer); Link to
  patch.msgid.link/20260930161123.46368-1-vladimir.murzin@arm.com. There
  is no Reported-by tag, but the body credits "Sashiko", the AI review
  bot. No Fixes:, Tested-by or Cc: stable.
- **1.3** The bug: in the FLAGS_WORKAROUND_INSECURE path, the code
  writes DS=1 to GICD_CTLR and reads it straight back. The write may not
  have taken effect yet, so the read can report DS=0 and the kernel
  misreports the DS state. DS updates are tracked by GICD_CTLR.RWP. No
  stack trace, no versions named.
- **1.4** This is a real fix, a missing hardware synchronisation. It was
  found by code review, not by a user hitting it.

### Phase 2: Diff analysis
- **2.1** One file, +2/-0: a forward declaration of
  `gic_dist_wait_for_rwp()` and a single call in `gic_prio_init()`
  (`__init`). Surgical.
- **2.2** Before: `writel_relaxed(DS)`, then an immediate
  `readl_relaxed(GICD_CTLR) & DS`. After: write, poll RWP until clear
  (bounded to 1 s), then read.
- **2.3** Category: synchronisation / hardware ordering. If the readback
  is stale:
  - `cpus_have_security_disabled = false`.
  - Because `cpus_have_group0` is true on this path, `dist_prio_irq` is
    set to `__gicv3_prio_to_ns(0xc0)` = 0xe0 (lines 224-226), even
    though the distributor now runs with DS=1 and uses priorities
    unshifted.
  - With pseudo-NMI enabled, the unmasked PMR is `GICV3_PRIO_UNMASKED` =
    0xe0. Interrupts at priority 0xe0 are then never below the PMR, so
    all normal IRQs stay masked.
  - That is exactly the "dead machine" that 773c05f417fa1 was written to
    prevent.
  - Secondary CPUs would also trip `WARN_ON(gic_dist_security_disabled()
    != cpus_have_security_disabled)` at line 1174.
- **2.4** Obviously correct. It matches the existing pattern in
  `gic_dist_init()` (GICD_CTLR write followed by
  `gic_dist_wait_for_rwp()`, lines 928-929 and 966-967). It runs once at
  boot, only on rk3399 with DS=0 and Group0 available. Worst case is a 1
  s poll timeout with a ratelimited error. Regression risk is
  essentially nil.

### Phase 3: Git history
- **3.1** Blame on lines 175-189: 4cb77793842a ("Fix rk3399 workaround
  when secure interrupts are enabled", Feb 2025, Cc: stable). That
  commit restructured code from 773c05f417fa1 ("Work around insecure GIC
  integrations", v6.13-rc3, also stable-tagged).
- **3.2** No Fixes: tag. The logical origin is 773c05f417fa1, and
  `merge-base --is-ancestor` confirms it is in this tree.
- **3.3** Recent file history (UBSAN shift fix, redistributor and
  partition-node fixes) does not touch `gic_prio_init`. The patch is
  standalone.
- **3.4** The author (Arm) has no other commits to irq-gic-v3.c in
  v7.3..origin/master. The reviewer is the GIC maintainer.
- **3.5** No dependencies. `gic_dist_wait_for_rwp()` exists here (line
  356). The patch applies cleanly (`git apply --check` passed on
  v7.3.6).

### Phase 4: Mailing list
- **4.1** `b4 dig -a` finds a single v1 (2026-09-30) and the tip-bot2
  irq/drivers notice (2026-10-15). It landed upstream as 254772534e400,
  in v7.4-rc1.
- **4.2** Recipients were linux-arm-kernel, LKML, tglx and Radu Rendec.
  Marc Zyngier replied "Ah, well spotted" and gave his Reviewed-by.
- **4.3** No bug report. The source is the Sashiko review bot.
- **4.4** Standalone patch, not part of a series.
- **4.5** The thread has no stable nomination and no objections. A `lei`
  subject search returned only unrelated hits, so I could not check the
  stable list properly (marked unverified).

### Phase 5: Code semantics
- **5.1** Modified function: `gic_prio_init()`.
- **5.2** Its only caller is `gic_init_bases()` at line 2048, once at
  boot, before `gic_dist_init()`. That ordering means no RWP wait
  happens between the DS write and the readback.
- **5.3** Callees: `gic_dist_security_disabled()` (GICD_CTLR read) and
  `gic_do_wait_for_rwp()` (`readl_relaxed_poll_timeout_atomic`).
- **5.4** Reachability: boot only, with
  `of_machine_is_compatible("rockchip,rk3399")` (line 1867), firmware
  leaving DS=0, and Group0 accessible. The fatal outcome additionally
  needs pseudo-NMI (`irqchip.gicv3_pseudo_nmi=1`). No userspace trigger.
- **5.5** Every other GICD_CTLR write in the driver is already followed
  by an RWP wait. This one was the outlier.

### Phase 6: Local tree
- **6.1** The tree is v7.3.6 (`git describe`, Makefile 7.3.6). The buggy
  code is present at lines 175-189 and has been since v6.13/v6.14.
- **6.2** Clean apply verified.
- **6.3** No equivalent fix is present (`git log v7.3..origin/master`
  shows the fix only upstream).

### Phase 7: Subsystem
- **7.1** The arm64 GICv3 interrupt controller is an important driver.
  The affected path is platform-specific (RK3399).
- **7.2** Actively maintained; this function was touched for stable-
  tagged rk3399 fixes in 2024-25.

### Phase 8: Impact and risk
- **8.1** Affects RK3399 boards (the 773c commit calls the SoC
  "relatively popular").
- **8.2** Trigger: every boot on affected RK3399 firmware, but it only
  fails if the GIC-500 has not finished the DS write when the readback
  happens. That timing is hardware-dependent and I could not verify it.
  773c05f417fa1 was tested by Chen-Yu Tsai and worked, which suggests
  the stale read is not common in practice.
- **8.3** If it hits: with pseudo-NMI, priorities are mis-programmed and
  IRQs stay masked, so the machine hangs (critical). Without pNMI, DS is
  silently misreported and IRQ priority becomes 0xe0, still below the
  default PMR of 0xf0, so the effect is low.
- **8.4** Small benefit (makes a stable-tagged hardware workaround
  robust); risk close to zero (2 lines, `__init`, platform-gated). The
  trade favours backporting.

### Phase 9: Synthesis
- **For:** obviously correct per the GICv3 architecture (RWP tracks DS
  writes) and the driver's own pattern; reviewed by the GIC maintainer;
  2 lines; applies cleanly; protects a workaround that itself went to
  stable and whose failure mode is a dead machine; no dependencies.
- **Against:** no user report (an AI review finding); the failure
  depends on hardware timing; it only matters on RK3399 and is fatal
  only with pseudo-NMI.
- **Unresolved:** whether real RK3399 GIC-500 silicon ever returns a
  stale DS on immediate readback.
- **Stable rules:**
  1. Obviously correct: PASS.
  2. Real bug: PASS (missing architecturally required sync).
  3. Important: PASS, conditionally (hang with pNMI on RK3399).
  4. Small: PASS (+2).
  5. No new features: PASS.
  6. Applies: PASS.
- **Exception category:** none, though it is effectively a hardening of
  a hardware workaround.

**Conclusion:** This is a minimal, maintainer-reviewed hardware-
synchronisation fix to a stable-tagged RK3399 workaround. Without it,
the workaround can misdetect DS and hang the machine with pseudo-NMI.
Regression risk is negligible.

### Verification
- [Phase 1] `git show 254772534e400`: tags match the candidate (Murzin,
  tglx, Marc Zyngier R-b, Link); no Reported-by, no Fixes.
- [Phase 2] Read `drivers/irqchip/irq-gic-v3.c:160-231`: `ds` feeds
  `cpus_have_security_disabled`, which selects the
  `__gicv3_prio_to_ns()` remap; `GICV3_PRIO_IRQ`=0xc0 and
  `GICV3_PRIO_UNMASKED`=0xe0 (arm-gic-v3-prio.h:28-29).
- [Phase 2] Line 1174 WARN_ON compares DS against
  `cpus_have_security_disabled` when NMI is supported.
- [Phase 2] `gic_dist_init` lines 928-929 and 966-967 already pair
  GICD_CTLR writes with `gic_dist_wait_for_rwp()`.
- [Phase 3] `git blame -L 168,195`: code from 4cb77793842a (Cc: stable,
  Fixes 773c05f417fa1) and 773c05f417fa1.
- [Phase 3] `git merge-base --is-ancestor 773c05f417fa1 HEAD`: in tree.
  `git describe --contains`: 773c is v6.13-rc3-era, 4cb7 is irq-
  urgent-2025-02-22.
- [Phase 3] `git log v7.3..origin/master -- irq-gic-v3.c`: the fix is
  upstream as 254772534e400, an ancestor of v7.4-rc1.
- [Phase 3] `git apply --check` of the upstream diff on v7.3.6: applies
  cleanly.
- [Phase 4] `b4 dig -a`: a single v1 plus the tip-bot2 notice. `b4 dig
  -m`: Marc Zyngier "Ah, well spotted", R-b; no NAKs, no stable
  discussion.
- [Phase 5] `gic_prio_init()` is called once from `gic_init_bases()`
  (line 2048), before `gic_dist_init()`. The flag is set only by
  `gic_enable_quirk_rk3399()` (lines 1863-1868).
- [Phase 6] `git describe HEAD` is v7.3.6 and the Makefile says 7.3.6.
- UNVERIFIED: whether RK3399 GIC-500 hardware actually returns a stale
  DS on immediate readback.
- UNVERIFIED: whether there was any stable-list discussion (the lei
  query returned unrelated results).

**YES**

 drivers/irqchip/irq-gic-v3.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/irqchip/irq-gic-v3.c b/drivers/irqchip/irq-gic-v3.c
index 187bd149f68c0..08fdff928ec3c 100644
--- a/drivers/irqchip/irq-gic-v3.c
+++ b/drivers/irqchip/irq-gic-v3.c
@@ -164,6 +164,7 @@ static inline bool gic_dist_security_disabled(void)
 
 static bool cpus_have_security_disabled __ro_after_init;
 static bool cpus_have_group0 __ro_after_init;
+static void gic_dist_wait_for_rwp(void);
 
 static void __init gic_prio_init(void)
 {
@@ -179,6 +180,7 @@ static void __init gic_prio_init(void)
 			val = readl_relaxed(gic_data.dist_base + GICD_CTLR);
 			val |= GICD_CTLR_DS;
 			writel_relaxed(val, gic_data.dist_base + GICD_CTLR);
+			gic_dist_wait_for_rwp();
 
 			ds = gic_dist_security_disabled();
 			if (ds)
-- 
2.53.0

