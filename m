Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873250;
	b=pO1yv7CvvGnrjxgQnAY6rxVEj0wmI25ZLbXllBiUnGQkgP3gxNgKcMIcRXQW/6sxrbuE
	 itO16I9nv2r7ECGbjgCVUFDTrn/rZ8zyKR0F7pUny0jm87+d0WDni56UWzDKrc1XMM5cx
	 UkLi1DVjSfLu5dg8exnW1TknRMvt+S+ej2Vp0jIrxaH1oMJduCeF+kFRba6k62GGpNeT+
	 8u+f2Hv2QPjhLRhD/G93aGuGLKRUkBl7BPaogLT3mZqhW3tWddWhawvW/gjKQpUE8K1C4
	 2l0DSGdMBRFhK0/lurso5UvM+sFpqv6XG90dw5JrumVJAGY1T2LAeqkLAUmvTf4i8rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873250;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=H/QCZeTDmwBfIxrjbGUp4Y5SwUO8/u9P48JFG2/aH68=;
	b=Mg02rcqxTB+BADwqHShO+73LD7+kQ4n7GJmjmSzwEy5/YTH0mrnMXM8ZDNQvL7SUan+3
	 IzbdmnF4HY2MH6jDyme/mDM3UwiWSvhasthn5gOVqNUGGfaZCsSWeEENKdG7679w4n3Rh
	 rhoJELoxNjzKworBqqUFeEx58D+UFcfJ8k3wQWbVCfQdkraOtufXdCKIELVLVGlhumsTq
	 dwliltr5xfElFOV+LV4v6fCYVYq7Dh/QbYTx7arwBaYOaVehHfSkNbEtpSq4hTUPlhjxa
	 E0qUAkGZOTR0DYPaUORATkio++9Hpurhb5hPi261giryazqcH+jGTfcOk2TWOdJLNZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDRG5mpT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537CB60A2615;
	Mon, 21 Dec 2026 17:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDRG5mpT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81AB11F000E4;
	Mon, 21 Dec 2026 17:14:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873249;
	bh=H/QCZeTDmwBfIxrjbGUp4Y5SwUO8/u9P48JFG2/aH68=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EDRG5mpTUsdZTeAS0got5xoCwn5VOW9Qbmtjyg/RlxxTB7KZ8r5eayurP4aVQ1vTD
	 YzcKxtkdeaB7ekr0KjXLrwW0TW9J8bIRdRYqeFaHWZrbHjTfCwOujeHgDzRZ8bPKrS
	 dMsN3BKIBL7RvMIr+CyY5dTjIo0mK0PcgWOFK/FJLmXUQ48VWMRUD+4G62gXSLJNpC
	 8AbNvVVxsB4c6YJEXObIiONghTlYEpW4pHhf7NbLly1b0Eyql5pBJNIMC1+E1YWr2I
	 S7PxAwK7rSOfHRIU4QtfEQPzkHh9b6uNdYNxK7TpZCwNqmBC69BgnGZcERh6NVXCUm
	 pC+5tx7Yd0/Ww==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Igor Velkov <iav@iav.lv>,
	Thomas Gleixner <tglx@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Sasha Levin <sashal@kernel.org>,
	tglx@linutronix.de,
	maz@kernel.org,
	khilman@baylibre.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH AUTOSEL 7.3-6.1] irqchip/meson-gpio: Allow the GPIO interrupts to wake the system
Date: Mon, 21 Dec 2026 11:49:04 -0500
Message-ID: <20261221171316.1184659-29-sashal@kernel.org>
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

From: Igor Velkov <iav@iav.lv>

[ Upstream commit 5b6e2a46b80ddbc93e72eb4f01519b0c8c3e0ef0 ]

meson_gpio_irq_chip has neither .irq_set_wake nor IRQCHIP_SKIP_SET_WAKE,
so enable_irq_wake() fails with -ENXIO for every interrupt routed through
it, and such an interrupt never gets IRQD_WAKEUP_STATE.

That matters for suspend-to-idle. suspend_device_irqs() keeps only the
wakeup interrupts enabled; the rest are suspended and masked by the flow
handler when they first fire. A GPIO interrupt that fires during s2idle
therefore brings a CPU out of idle once, gets masked, and the system
sleeps on. For mem the firmware chooses the wakeup sources, and this
flag changes nothing there.

Set IRQCHIP_SKIP_SET_WAKE, like the other hierarchical irqchips with a
GIC parent. The GIC sets the same flag, so irq_chip_set_wake_parent()
would end there anyway.

Tested on ODROID-HC4 with the PCF8563 alarm interrupt routed through this
controller: with the flag the alarm wakes the board from s2idle 4/4, and
/sys/power/pm_wakeup_irq names it; without the flag the board stayed in
s2idle past the alarm until a power cycle (0/5).

Signed-off-by: Igor Velkov <iav@iav.lv>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Assisted-by: LLM
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Link: https://patch.msgid.link/20261010-meson-gpio-wake-v2-1-790ecc6df792@iav.lv
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.6. It's a one-line flag change that
lets Amlogic GPIO interrupts wake the board from suspend-to-idle, and it
applies cleanly. I couldn't delete my scratch directory `/tmp/meson-
wake-lei` (two small lore mbox files); a safety check blocked the `rm
-r`, so you can remove it yourself.

## Phase 1: Commit message

**Step 1.1:** Subsystem `irqchip/meson-gpio`. Verb: "Allow". It reads
like a feature, but the body describes a broken behaviour: wakeup does
not work.
Record: [irqchip/meson-gpio] [allow] [let interrupts behind the Amlogic
GPIO interrupt controller work as wakeup sources]

**Step 1.2:** Tags:
- Signed-off-by: Igor Velkov (author), Thomas Gleixner (irqchip
  maintainer, through tip `irq/drivers`)
- Reviewed-by: Neil Armstrong (Amlogic platform maintainer)
- Assisted-by: LLM
- Link: the v2 posting on patch.msgid.link
- No Fixes:, Cc: stable, Reported-by: or Tested-by: in the commit itself
  (expected for this review).
- On lore there is also a Tested-by from Shigeaki Asai on a second
  board, posted after the commit was applied.

Record: maintainer sign-off plus platform-maintainer review. A second
tester exists on the list.

**Step 1.3:** The chip has neither `.irq_set_wake` nor
`IRQCHIP_SKIP_SET_WAKE`. So `enable_irq_wake()` returns -ENXIO for every
interrupt routed through it, and `IRQD_WAKEUP_STATE` is never set.
- During s2idle, `suspend_device_irqs()` therefore suspends these
  interrupts.
- When one fires, the flow handler masks it and the system stays asleep.
- Test result: without the patch the board stayed in s2idle until a
  power cycle (0/5). With it, the board woke 4/4.
- The commit states mem suspend is unaffected, because the firmware
  picks the wakeup sources there.

Record: the bug is that wakeup-enabled interrupts cannot wake the system
from s2idle, so the device needs a power cycle. The root cause is a
missing flag on the irq_chip, present since the driver was added.

**Step 1.4:** This is a bug fix dressed as "Allow". `enable_irq_wake()`
always failing, and drivers' wakeup-source setup silently doing nothing,
is broken behaviour, not a missing feature.
Record: a hidden bug fix (broken wakeup / missing chip capability flag).

## Phase 2: Diff analysis

**Step 2.1:** One file, `drivers/irqchip/irq-meson-gpio.c`, +1/-1. Only
the `meson_gpio_irq_chip` static initializer changes.
Record: a one-line, single-file surgical change.

**Step 2.2:** Before the change, `.flags = IRQCHIP_SET_TYPE_MASKED`.
After it, `IRQCHIP_SET_TYPE_MASKED | IRQCHIP_SKIP_SET_WAKE`. The only
effect is in `set_irq_wake_real()` (`kernel/irq/manage.c:838-850`): it
now returns 0 early instead of -ENXIO.
Record: `enable_irq_wake()`/`disable_irq_wake()` on these interrupts now
succeed and set or clear `IRQD_WAKEUP_STATE`.

**Step 2.3:** This is a hardware-support/logic fix: a missing irqchip
capability flag.
- I checked `suspend_device_irq()` in `kernel/irq/pm.c`. When
  `irqd_is_wakeup_set()` it sets `IRQD_WAKEUP_ARMED` and leaves the
  interrupt enabled.
- Otherwise it marks it `IRQS_SUSPENDED` and calls `__disable_irq()`.
- So without the flag, no meson GPIO interrupt can ever be armed for
  wakeup.

A related symptom: `irq_set_irq_wake(..., 0)` WARNs ("Unbalanced IRQ %d
wake disable") when `wake_depth == 0`. Any driver that ignores the
failed enable and then calls disable on resume would hit that WARN. I
inferred this from the code and did not see it reported.
Record: [missing chip flag] [wakeup arming impossible, so s2idle wake
fails]

**Step 2.4:** The fix is obviously correct.
- About 40 irqchips in this tree set `IRQCHIP_SKIP_SET_WAKE`. That
  includes hierarchical GIC children such as `irq-ls-extirq.c`, with
  exactly `IRQCHIP_SET_TYPE_MASKED | IRQCHIP_SKIP_SET_WAKE`, and `irq-
  mtk-sysirq.c`.
- The GIC parent sets the same flag (`irq-gic.c:892/909`, `irq-
  gic-v3.c:1521/1540`).
- Regression risk is very low. The only behaviour change is that
  interrupts the drivers or DT deliberately marked as wakeup now
  actually stay armed, which is the documented intent.

Record: minimal and matches the established pattern. Very low regression
risk.

## Phase 3: Git history

**Step 3.1:** `git blame` shows the whole `meson_gpio_irq_chip`
initializer comes from 215f4cc0fb2086 (Jerome Brunet, 2017-09, the
original driver, around v4.15). The missing flag has been there since
the driver was added.
Record: the bug dates from the driver's introduction (around v4.15) and
is present in this tree.

**Step 3.2:** No Fixes: tag. The effective origin is 215f4cc0fb2086,
which is in this tree.

**Step 3.3:** Recent file history is SoC additions (A9, S6/S7, A4/A5,
C3, T7), one register fix (e8d3dcdf9f576) and treewide conversions. None
of them touch the flags line.
Record: standalone, no prerequisites.

**Step 3.4:** The author has no other commits in this area in the local
tree. The patch was reviewed by the Amlogic maintainer (Neil Armstrong)
and applied by the irqchip maintainer (Thomas Gleixner).

**Step 3.5:** No dependencies. `IRQCHIP_SKIP_SET_WAKE` has existed for
many years.

## Phase 4: Mailing list

**Step 4.1:** `b4 dig -a` found v1 (2026-10-08) and v2 (2026-10-10, the
applied version, picked up by tip-bot2 into `irq/drivers` on
2026-10-15). I read both threads through lei.
- **v1 review:** Neil Armstrong said the code "sound[s] valid". He
  questioned the test claim, because BL301 firmware picks the wake GPIOs
  for mem suspend.
- **Author's reply:** the test was s2idle, not mem. He explained the
  genirq mechanism (interrupt suspended, then masked by the flow handler
  on first fire, `pm_system_irq_wakeup()` never called). v2 reworded the
  message accordingly and repeated the negative test 0/5.
- **v2:** Neil gave Reviewed-by.
- **Shigeaki Asai, 2026-10-19:** Tested-by on an ODROID-GO Ultra
  (S922X). The RK818 RTC alarm woke the board from s2idle 4/4 and the
  RK817 power key 3/3; neither woke it without the patch.
- **sashiko-bot on v1:** suggested also adding
  `IRQCHIP_MASK_ON_SUSPEND`. That concerns the existing handling of non-
  wakeup interrupts, which this patch does not change. Nobody NAKed the
  patch.

Record: two revisions, the applied one is the latest. Maintainer review,
two independent hardware tests on different boards, no objections.

**Step 4.2:** Neil Armstrong (Amlogic) reviewed it and tglx applied it,
so the right maintainers were involved.

**Step 4.3:** No separate bug report. The reproduction is in the commit
(HC4 0/5 vs 4/4) and in the GO Ultra test.

**Step 4.4:** A single patch, not part of a series.

**Step 4.5:** A lei search of the stable list by subject only returned
unrelated release and review mails. There is no stable-specific
discussion.

## Phase 5: Code semantics

**Step 5.1:** No function bodies change, only the `meson_gpio_irq_chip`
flags.

**Step 5.2:** The chip is used for every interrupt whose DT `interrupt-
parent` is `&gpio_intc`. 36 Amlogic DT files do this (PHYs, PMICs, RTCs,
keys, Wi-Fi and so on). Callers of `enable_irq_wake()` include
`device_init_wakeup()`/`dev_pm_set_wake_irq()` users, gpio-keys, RTC
drivers and PMIC drivers.

**Step 5.3:** `set_irq_wake_real()` is the only consumer of the flag on
this path.

**Step 5.4:** The path is reachable from userspace: `echo freeze >
/sys/power/state` (s2idle) with a device wakeup-enabled through sysfs or
DT. The bug triggers on any s2idle attempt with such a device.

**Step 5.5:** The same flag is used by many sibling GIC-child irqchips;
meson-gpio was an outlier.

## Phase 6: Local tree (v7.3.6)

**Step 6.1:** `git describe` gives v7.3.6. The local file blob is
`91a9c337fe6d9`, exactly the patch's pre-image index, and the buggy
initializer is there unchanged.

**Step 6.2:** `git apply --check` passes. It applies cleanly.

**Step 6.3:** The flag is not set locally and no alternative fix exists.
Upstream there are no follow-ups or reverts between 5b6e2a46b80dd and
v7.4-rc5.

## Phase 7: Subsystem

**Step 7.1:** `drivers/irqchip`, the Amlogic GPIO interrupt controller.
It is platform-specific but used by many Amlogic SBCs, TV boxes and
handhelds (ODROID C4/HC4/N2/GO Ultra, Khadas, and others).

**Step 7.2:** The driver is moderately active (new SoC IDs). The
irq_chip definition itself has not changed since 2017.

## Phase 8: Impact and risk

**Step 8.1:** Users of Amlogic arm64/arm boards that use s2idle with a
GPIO-routed wakeup source.

**Step 8.2:** Triggered by entering s2idle with a wakeup-enabled device
behind gpio_intc. It is deterministic, not a race. Root is needed to
start the suspend.

**Step 8.3:** The board does not wake from s2idle (RTC alarm, power key
and the like are ignored) and needs a power cycle, according to the
commit and the tester. That is effectively a hang, so HIGH severity for
affected users. A possible "Unbalanced IRQ wake disable" WARN is a
secondary, unverified effect.

**Step 8.4:**
- **Benefit:** medium to high for affected boards. Wake from s2idle
  works only with this patch.
- **Risk:** very low. One flag, the same as the GIC parent and dozens of
  sibling chips. It only affects interrupts that are explicitly wakeup-
  enabled, and it changes nothing for mem suspend.

## Phase 9: Synthesis

**Step 9.1:**
- **For:** a real, reproducible bug (a board stuck in s2idle until power
  cycle), verified on two different boards by two people. One line,
  obviously correct, follows the established pattern, reviewed by the
  platform maintainer and applied by the irqchip maintainer. The bug has
  existed since about v4.15 and is present here, and the patch applies
  cleanly.
- **Against:** it can be read as enabling a capability, and it is
  limited to one platform.
- **Unresolved:** whether any in-tree driver hits the unbalanced wake-
  disable WARN today. This does not affect the decision.

**Step 9.2:**
1. Obviously correct and tested: PASS (one flag; tested 4/4 vs 0/5 on
   HC4, plus GO Ultra Tested-by)
2. Fixes a real bug: PASS (s2idle wakeup silently broken)
3. Important issue: PASS (system does not wake, needs power cycle; a
   hang-equivalent for the user)
4. Small and contained: PASS (+1/-1)
5. No new features or APIs: PASS (no new API; it makes the existing
   wakeup API work on this chip)
6. Applies to the local tree: PASS (pre-image blob identical, `git apply
   --check` clean)

**Step 9.3:** Close to the hardware workaround/quirk category: a missing
irqchip capability flag for existing hardware.

**Step 9.4:** Backport it to 7.3.y.

## Verification
- [Phase 1] Read the commit through `git show 5b6e2a46b80dd` (upstream,
  `git describe --contains` gives pm-7.4-rc1-2~10^2~15, so in 7.4-rc1).
  Tags as listed above.
- [Phase 2] Diff: one-line `.flags` change in `meson_gpio_irq_chip`.
  `kernel/irq/manage.c:838-850` confirms the -ENXIO without the flag.
  `irq_set_irq_wake()` read: WARN on unbalanced disable.
- [Phase 2] `kernel/irq/pm.c` `suspend_device_irq()` read: only
  `irqd_is_wakeup_set()` interrupts stay armed.
- [Phase 2] grep: GIC (`irq-gic.c`, `irq-gic-v3.c`) and about 40
  irqchips set `IRQCHIP_SKIP_SET_WAKE`; `irq-ls-extirq.c` uses the
  identical flag combination.
- [Phase 3] `git blame`: the initializer comes from 215f4cc0fb2086
  (2017-09, original driver).
- [Phase 3] `git log -- drivers/irqchip/irq-meson-gpio.c`: no
  prerequisites, no conflicting changes. `git log
  5b6e2a46b80dd..origin/master` on the file: no follow-ups or reverts up
  to v7.4-rc5.
- [Phase 4] `b4 dig -c 5b6e2a46b80dd -a`: v1 (2026-10-08), v2 applied
  via tip `irq/drivers`.
- [Phase 4] lei fetch of both threads: Neil's v1 concern answered, Neil
  R-b on v2, Shigeaki Asai Tested-by on S922X, sashiko-bot's
  MASK_ON_SUSPEND suggestion (concerns existing behaviour), no NAKs.
- [Phase 4] lei search of the stable list by subject: only unrelated
  release and review mails, no discussion of this patch.
- [Phase 5] 36 Amlogic DT files use `interrupt-parent = <&gpio_intc>`.
  The HC4 DT has the pcf8563 with `wakeup-source`.
- [Phase 6] `git describe HEAD` = v7.3.6. Local blob `91a9c337fe6d9`
  matches the patch pre-image. `git apply --check` is clean.
- UNVERIFIED: whether a current in-tree driver on meson hits the
  "Unbalanced IRQ wake disable" WARN; not used for the decision.

**YES**

 drivers/irqchip/irq-meson-gpio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-meson-gpio.c b/drivers/irqchip/irq-meson-gpio.c
index 91a9c337fe6d9..e0329ef5e4a21 100644
--- a/drivers/irqchip/irq-meson-gpio.c
+++ b/drivers/irqchip/irq-meson-gpio.c
@@ -538,7 +538,7 @@ static struct irq_chip meson_gpio_irq_chip = {
 #ifdef CONFIG_SMP
 	.irq_set_affinity	= irq_chip_set_affinity_parent,
 #endif
-	.flags			= IRQCHIP_SET_TYPE_MASKED,
+	.flags			= IRQCHIP_SET_TYPE_MASKED | IRQCHIP_SKIP_SET_WAKE,
 };
 
 static int meson_gpio_irq_domain_translate(struct irq_domain *domain,
-- 
2.53.0

