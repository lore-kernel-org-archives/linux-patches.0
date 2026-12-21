Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874143;
	b=iMNSbeiYVaOqHa5OEZtWO5FqsWiNjVdNHX8v0X1ESIBORqWc/ZFORvRJMI2BV9w3ADex
	 vWeP/HrPxo7l9TAOF6nH4qubmtmmEVDc5p3ReVEFV75NUN8505mn1tYR7Lz56kf1/7y8k
	 RRHYqZsWanQ0awimEDjlon8RE1Kgk6MvKUG2K5ORcL/bxqzpD/GE4j7uPJbkAVDpS9/kR
	 gsJBfjsJfxIDJWmHQKPUyClvG/heOQkWex08DyQ+4dUE3lECG1rmrGH2X6CHDB79fkD10
	 V9b6X240LdN0XMWBE0IGTaYN47H3vhEBvaH6atCqD5tVv2fJuZAa1kAS+cze7cJmbYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874143;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=3/9ClSDhQ0f8vPCXp1Y3eqoEBfPyTC3GolD/8aUxU8M=;
	b=JcV2CyvwAkt8zppZXcyAvYxG0pEfBDEALCFFTFXOzRUbCqrutRWm1Y7IMCbETYgu2/sV
	 fyNopfn2jVUxy8j+p6/5gC+SXUITEyyzSoOFyOS7XNtaiyHLdBy5pts+n8sfG8eFxiLZ9
	 FXjv+Qp4f+3gId2sOEINpQBaNk+hTFOSg19MIFUOrQngTGYR2S+xT8Rv7eVn2MXJmVwhA
	 ztkHC8qFINwF1KzN9YyrK0zL9nmyhGug2IT2gnt6WsV5epmJcIgfO521ojWK8EmjWCHwR
	 cLtjnUGHSOtxg/lDTa61VE45CMCcs8OqTfysPWG4l9icsAfPh77lwgATzVWvFZECvkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h77jzogs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 306B86093160;
	Mon, 21 Dec 2026 17:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h77jzogs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA8E51F00AC4;
	Mon, 21 Dec 2026 17:29:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874143;
	bh=3/9ClSDhQ0f8vPCXp1Y3eqoEBfPyTC3GolD/8aUxU8M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h77jzogsQCjcs7jWYD9pAm8b9eyg7KEUOFpQuDUr8AhD3s9BrJ+r54A5KI9+fYPrP
	 VWN1BC+r/KklkJqPri55L/lAnOa0lRAKXCWypZwLQk0uZHaST9X5XCTU/BRx4C9Rpk
	 ImYflhXgF3ieUHWAX0jXNRRkzki61a3I7z7bPMd0PEpmD5WOw7OnyILH+BVfCVcvgq
	 BFgqSjNOSvS7hnOjkeX01OoTa7THRD+V3iPYidon1yNgX0SCL+rVvYGB8agIrxll6x
	 ah42Ro4UH/RF3pRatAILRvtacyRAm2G7U2MAsRp4Q4G2vYxmAgQn5oeMXcR2/TlxSp
	 eeJsD4rmJYSmw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ju Nan <junan76@163.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@pengutronix.de>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linus.walleij@linaro.org,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	linux-gpio@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] pinctrl: stm32: program the EXTI mux from .alloc instead of .activate
Date: Mon, 21 Dec 2026 11:56:56 -0500
Message-ID: <20261221171316.1184659-501-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Ju Nan <junan76@163.com>

[ Upstream commit f33a24cc012d34f25bb9942681bd478a1757b806 ]

stm32_gpio_domain_activate() writes the EXTI interrupt multiplexer
through a regmap obtained from the generic syscon driver. The irq core
calls .activate from __setup_irq() with the raw desc->lock held, so this
happens in a raw atomic section. regmap-mmio sets fast_io, and syscon
does not ask for a raw spinlock, so the regmap is protected by a
spinlock_t. On PREEMPT_RT that is a sleeping lock, which must not be
taken there. lockdep reports it as soon as a GPIO interrupt is
requested:

 [ BUG: Invalid wait context ]
 7.1.13 #7 Not tainted
 -----------------------------
 kworker/u8:1/29 is trying to lock:
 (syscon:117:(&syscon_config)->lock){....}-{3:3}, at: regmap_lock_spinlock
 other info that might help us debug this:
 context-{5:5}
 5 locks held by kworker/u8:1/29:
  #0: ((wq_completion)async){+.+.}-{0:0}, at: process_one_work
  #1: ((work_completion)(&entry->work)){+.+.}-{0:0}, at: process_one_work
  #2: (&dev->mutex){....}-{4:4}, at: __device_attach_async_helper
  #3: (&desc->request_mutex){+.+.}-{4:4}, at: __setup_irq
  #4: (&irq_desc_lock_class){-...}-{2:2}, at: __setup_irq

The driver was already aware of running in atomic context there: it uses
the _in_atomic() hwspinlock primitives around the very same access. The
syscon lock is the one lock in that section it does not control.

Program the mux from .alloc instead, which runs in a sleepable context.
That callback already owns this resource: it reserves the mux line in
pctl->irqmux_map under irqmux_lock, so writing the value it just claimed
is a natural fit, and the value only depends on the bank.

Nothing requires the mux to be reprogrammed at interrupt startup time:
the domain has no .deactivate, .free() only releases the irqmux_map bit
without touching the registers.

Keep the access inside the existing irqmux_lock section rather than
after it. hwspin_lock_timeout_in_atomic() deliberately skips the local
lock that the other hwspinlock modes take, so its caller is responsible
for disabling preemption and for excluding other local contexts; every
other hwspinlock user in this driver relies on bank->lock for that.
irqmux_lock plays the same role here, and it also turns the mux
reservation and the mux write into a single critical section. Nesting
the regmap spinlock_t inside irqmux_lock, itself a spinlock_t, is what
the wait-context checker expects.

Note that this bounds the semaphore hold time on !PREEMPT_RT only. On
PREEMPT_RT spinlock_t disables neither interrupts nor preemption, so the
hardware semaphore can be held across a preemptible section and a
coprocessor contending for it may poll for an unbounded time. That is
not introduced here: bank->lock is a spinlock_t too, so every existing
hwspinlock user in this driver behaves the same way on PREEMPT_RT.
Removing that exposure requires the EXTI mux regmap to be raw-spinlock
based, which the syscon core does not currently offer, and is left for a
separate change.

While moving the code, release the mux reservation when the hwspinlock
cannot be taken, which the .activate callback had no way of doing.

Reported-by: Uwe Kleine-König <u.kleine-koenig@pengutronix.de>
Closes: https://lore.kernel.org/all/20220202174430.pf37tt6lua2op3gc@pengutronix.de/
Signed-off-by: Ju Nan <junan76@163.com>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# pinctrl: stm32: program the EXTI mux from .alloc instead of .activate
(upstream f33a24cc012d3), evaluated for v7.3.6

**Recommendation: backport to this tree.** The patch fixes a raw-
spinlock nesting violation on PREEMPT_RT that lockdep reports on
stm32mp1 boards when a GPIO interrupt is requested. It applies cleanly
here. Its one prerequisite is already in 7.3.6. I found one narrow
suspend/resume edge case that the patch could break; it is not verified
on hardware and is described under "Concerns".

## Phase 1: Commit message

- **1.1 Subject:** subsystem `pinctrl: stm32:`. The verb is "program …
  from .alloc instead of .activate", a move of code that is really a
  locking fix.
- **1.2 Tags:**
  - Reported-by: Uwe Kleine-König (Pengutronix).
  - Closes: Uwe's 2022 lore report, titled "lockdep splat on stm32, v5.8
    .. v5.17-rc1".
  - Signed-off-by: Ju Nan (author) and Linus Walleij (pinctrl
    maintainer).
  - No Fixes:, Cc: stable, Tested-by or Reviewed-by tags. Sebastian
    Siewior's Acked-by on v3 was not carried into the commit.
- **1.3 Body:** `.activate` runs from `__setup_irq()` with the raw
  `desc->lock` held. It writes through a syscon regmap that is fast_io
  and protected by a `spinlock_t`. On PREEMPT_RT that lock sleeps, so
  taking it there is invalid. The message includes the lockdep "Invalid
  wait context" splat, reproduced on 7.1.13. As a side fix, the mux
  reservation is now released when the hwspinlock times out.
- **1.4 Hidden fix?** Yes. It reads like a code move, but it is a lock-
  context fix for a long-standing bug that was reported in 2022.

## Phase 2: Diff analysis

- **2.1 Scope:** one file, `drivers/pinctrl/stm32/pinctrl-stm32.c`,
  +19/−27. It removes `stm32_gpio_domain_activate()`, adds the mux write
  to `stm32_gpio_domain_alloc()` and drops `.activate` from
  `stm32_gpio_domain_ops`. Surgical, single file.
- **2.2 Flow change:**
  - **Before:** `.alloc` reserves the `irqmux_map` bit under
    `irqmux_lock`. On every `request_irq`, `.activate` takes the
    hwspinlock and calls `regmap_field_write()` inside the raw
    `desc->lock` region.
  - **After:** `.alloc` reserves the bit, takes the hwspinlock, writes
    the mux and releases the hwspinlock, all inside `irqmux_lock`. On
    hwspinlock timeout it clears the bit again.
  - The `-EBUSY` check still runs before the write, so a second bank
    asking for the same line cannot overwrite the mux.
- **2.3 Bug category:** synchronization / lock-context (wait-context)
  violation, plus a small reservation leak on the error path.
- **2.4 Quality:** small and readable, and the lock nesting is valid
  (`spinlock_t` inside `spinlock_t`). The real behaviour change is
  timing: the mux is now programmed once, when the mapping is allocated,
  not on each `request_irq`.

## Phase 3: Git history

- **3.1 Blame:** `.activate` comes from 0eb9f683336d (2016). The regmap
  write dates from 2018–2019 and the hwspinlock use from 290a9f937e5a
  (2020). The code is present in this tree.
- **3.2 Fixes: tag:** none, so there is nothing to follow.
- **3.3 Series:** this is patch 2/2 of v4. Patch 1/2 is 544b3f8042dd7
  ("Fix the unit of the hwspinlock timeout", which introduced the
  `HWSPNLCK_TIMEOUT_MS` name). It is already in 7.3.6 as 60b667cd95104.
- **3.4 Author:** Ju Nan, an occasional contributor. They also wrote the
  irqchip/stm32mp-exti timeout fix d31fbbade43f8.
- **3.5 Dependencies:** the only one is 1/2, which is present. The file
  blob at the upstream parent (`241684cd383b5`) is identical to the blob
  at HEAD, and `git apply --check` succeeds.

## Phase 4: Mailing list

- **4.1 Thread:** `b4 dig` found v4 at
  `20261014160917.139241-4-junan76@163.com`.
  - v1 used a raw-spinlock regmap approach and was dropped after review.
  - v2 and v3 moved the write to `.alloc`.
  - Sebastian Andrzej Siewior (PREEMPT_RT) acked v3: "It makes sense."
  - Antonio Borneo (ST) raised a concern on v3: PA5 and PB5 would both
    write the mux. v4 answers it by writing only after the `irqmux_map`
    check passes; I confirmed this in the diff.
  - The sashiko AI review of v4 2/2 found no issues. Its v4 findings
    were on 1/2 only, about the PREEMPT_RT hwspinlock behaviour that
    already exists.
  - Linus Walleij applied the series for 7.4 and said: "perfect is the
    enemy of good… follow up with separate fixes."
- **4.2 Reviewers:** the pinctrl maintainer, the ST pinctrl developer
  and the RT maintainer were all involved.
- **4.3 Bug report:** Uwe's 2022 report shows the splat on stm32mp1 DK2
  while booting 5.17-rc1, triggered when the stpmic1 PMIC probe requests
  its IRQ. That is a common boot path on that board.
- **4.4 Related:** this is 2/2 of the v4 series; 1/2 (the timeout fix)
  is already in 7.3.6 (Phase 3).
- **4.5 Stable discussion:** a lore search for the subject found only
  the v1–v3 posting threads, nothing on the stable list.

## Phase 5: Code semantics

- **5.1 Functions:** `stm32_gpio_domain_alloc()` is modified;
  `stm32_gpio_domain_activate()` is removed.
- **5.2 Old and new callers:**
  - Old path: `request_threaded_irq` → `__setup_irq`. That function
    takes `raw_spin_lock_irqsave(&desc->lock)` at
    `kernel/irq/manage.c:1596`, then calls `irq_activate()` at line
    1744, which reaches `__irq_domain_activate_irq` → `ops->activate`.
  - New path: `irq_create_fwspec_mapping()`, reached from
    `stm32_gpio_to_irq()` or from DT interrupt parsing. That path
    already sleeps (domain mutex).
- **5.3 Callees:**
  - The syscon regmap is fast_io; `drivers/mfd/syscon.c` sets no
    `use_raw_spinlock`.
  - On ARM, `PROVE_RAW_LOCK_NESTING` is `default y if ARCH_SUPPORTS_RT`
    and cannot be turned off there. Every lockdep kernel on this
    platform therefore hits the splat, and lockdep then disables itself.
- **5.4 Reachability:** any GPIO IRQ request on STM32, typically at
  boot.
- **5.5 Similar code:** every other hwspinlock user in this driver
  already runs under `bank->lock` (`spinlock_t`). The new `.alloc` code
  follows the same pattern.

## Phase 6: This tree

- **6.1** The tree is v7.3.6 and the buggy `.activate` is present. ARM
  and arm64 both `select ARCH_SUPPORTS_RT`, so PREEMPT_RT can be built
  here.
- **6.2** It applies cleanly (identical blob).
- **6.3** No alternative fix is in the tree. Mainline is at 7.4-rc5 and
  has no follow-up or Fixes: tag referencing f33a24cc012d3.

## Phase 7: Subsystem

- **7.1** STM32 pinctrl/GPIO IRQ, a peripheral driver. STM32MP1 is
  widely used in industrial systems, which is where PREEMPT_RT is
  common.
- **7.2** The file is actively maintained, with several fixes in the
  7.3.y line.

## Phase 8: Impact and risk

- **8.1 Who is affected:** STM32 (MP1, MP13, MP25, F4/F7/H7) users. The
  real benefit goes to PREEMPT_RT and lockdep kernels.
- **8.2 Trigger:** any GPIO interrupt request, for example at boot.
- **8.3 Severity:**
  - On RT, a sleeping lock is taken inside a raw, irqs-off section. That
    produces a might-sleep/lockdep splat on every request.
  - If the regmap lock is contended (async probing, which is the context
    in the reported splat), it becomes scheduling while atomic. That
    needs a race on a single register write.
  - On lockdep kernels the splat at boot disables lockdep for the rest
    of the run.
  - On !RT production kernels there is no functional bug.
- **8.4 Benefit vs. risk:** medium benefit for RT users, and the fix is
  small and single-file. The risk is low to medium because it changes
  when the hardware is programmed.

## Concerns

These are inferred from reading the code and are not verified on
hardware.

1. **Suspend edge case.** `stm32_pinctrl_restore_gpio_regs()` restores
   the irqmux only for pins where `gpiochip_line_is_irq()` is true at
   resume_early. Consider an IRQ that was mapped earlier but is not
   requested at suspend time, for example a gpio-cdev line event fd that
   was released, or a driver that calls `free_irq()` in suspend and
   `request_irq()` in resume. If the SoC loses EXTICR context, that IRQ:
   - was reprogrammed by `.activate` before this patch;
   - stays at the reset mux value after this patch.

   The window is narrow, it exists in mainline too, and nobody has
reported it.
2. **Failed parent allocation.** When `irq_domain_alloc_irqs_parent()`
   fails (for example `-EPERM` for an EXTI event reserved for the secure
   world or another CID), the mux has now already been written. Whether
   the hardware ignores non-secure writes for such lines is not
   verified. Before this patch no write happened in that case. Reaching
   it requires a DT misconfiguration.

## Phase 9: Decision

**9.1 Evidence**
- For:
  - It is a real, reported bug that has been reproducible since 5.8.
  - The RT maintainer acked it, and the ST review concern was addressed.
  - It is small, applies cleanly, and its prerequisite is already in the
    tree.
  - There is precedent for PREEMPT_RT sleeping-lock fixes in irq paths
    going to stable, for example gpio: sch raw_spinlock.
- Against:
  - There is no functional benefit on !RT.
  - It shifts hardware programming to a different time, which opens the
    edge cases above.
- Unresolved: whether EXTICR context is actually lost in the suspend
  modes in use.

**9.2 Stable rules checklist**

| # | Criterion | Result | Notes |
|---|-----------|--------|-------|
| 1 | Obviously correct and tested | PASS | Reproduced and tested by the
author; reviewed |
| 2 | Fixes a real bug | PASS | Reported 2022, reproduced 2026 |
| 3 | Important issue | PASS (medium) | Invalid atomic sleep on RT;
possible scheduling while atomic |
| 4 | Small and contained | PASS | +19/−27, one file |
| 5 | No new features or APIs | PASS | |
| 6 | Applies to the local tree | PASS | Clean apply |

**9.3 Exception category:** none applies.

**9.4 Decision:** YES, with the suspend edge case recorded as a known
residual risk.

## Verification

- [Phase 1] Read the full upstream message with `git show
  f33a24cc012d3`. It has Reported-by and Closes tags; Fixes: and Cc:
  stable are absent.
- [Phase 2] Diff: +19/−27 in `pinctrl-stm32.c`. The write happens only
  after the `-EBUSY` check, and the bit is cleared on hwspinlock
  failure.
- [Phase 3] `git blame`: `.activate` from 0eb9f683336d (2016) and the
  hwspinlock from 290a9f937e5a (2020). The prerequisite 544b3f8042dd7 is
  present as 60b667cd95104 (`[ Upstream commit … ]`).
- [Phase 3] `git log f33a24cc012d3..origin/master --
  drivers/pinctrl/stm32/` shows only the unrelated treewide
  4dd10fbbeb9c3, so there is no follow-up fix. Mainline is at 7.4-rc5.
- [Phase 4] `b4 dig -a` found the v4 series. Read the v4 thread: the
  sashiko review of 2/2 was clean and Walleij applied it. Read the v1–v3
  thread: Siewior's Acked-by on v3, Antonio Borneo's PA5/PB5 concern,
  and v4's cover letter addressing it.
- [Phase 4] Read Uwe's 2022 report: the stm32mp1 DK2 boot splat via
  stpmic1 → `__setup_irq` → `stm32_gpio_domain_activate`.
- [Phase 4] A lore subject search found no stable-list discussion.
- [Phase 5] `kernel/irq/manage.c:1596` and `:1744` confirm
  `irq_activate` runs under the raw `desc->lock`. `irqdomain.c:1978`
  shows `.activate` is optional.
- [Phase 5] `syscon.c` sets no `use_raw_spinlock`. In
  `lib/Kconfig.debug`, `PROVE_RAW_LOCK_NESTING` is forced on with
  `ARCH_SUPPORTS_RT`.
- [Phase 5] The resume restore at `pinctrl-stm32.c:2048` and `:2088`
  keys on `gpiochip_line_is_irq()`. It was added by e2f3cf18c3e2 to cope
  with register loss across suspend.
- [Phase 5] The parent `stm32mp_exti_domain_alloc()` returns `-EPERM`
  for reserved events (line 514).
- [Phase 6] `git describe` gives v7.3.6. The blob is identical to the
  upstream parent and `git apply --check` succeeds.
- UNVERIFIED: whether the STM32 low-power modes in use actually lose
  EXTICR, so whether Concern 1 can happen in practice.
- UNVERIFIED: whether non-secure EXTICR writes for secure-reserved lines
  are ignored by the hardware (Concern 2).

**YES**

 drivers/pinctrl/stm32/pinctrl-stm32.c | 46 +++++++++++----------------
 1 file changed, 19 insertions(+), 27 deletions(-)

diff --git a/drivers/pinctrl/stm32/pinctrl-stm32.c b/drivers/pinctrl/stm32/pinctrl-stm32.c
index 241684cd383b5..98cf9c6f4b598 100644
--- a/drivers/pinctrl/stm32/pinctrl-stm32.c
+++ b/drivers/pinctrl/stm32/pinctrl-stm32.c
@@ -600,30 +600,6 @@ static int stm32_gpio_domain_translate(struct irq_domain *d,
 	return 0;
 }
 
-static int stm32_gpio_domain_activate(struct irq_domain *d,
-				      struct irq_data *irq_data, bool reserve)
-{
-	struct stm32_gpio_bank *bank = d->host_data;
-	struct stm32_pinctrl *pctl = dev_get_drvdata(bank->gpio_chip.parent);
-	int ret = 0;
-
-	if (pctl->hwlock) {
-		ret = hwspin_lock_timeout_in_atomic(pctl->hwlock,
-						    HWSPNLCK_TIMEOUT_MS);
-		if (ret) {
-			dev_err(pctl->dev, "Can't get hwspinlock\n");
-			return ret;
-		}
-	}
-
-	regmap_field_write(pctl->irqmux[irq_data->hwirq], bank->bank_ioport_nr);
-
-	if (pctl->hwlock)
-		hwspin_unlock_in_atomic(pctl->hwlock);
-
-	return ret;
-}
-
 static int stm32_gpio_domain_alloc(struct irq_domain *d,
 				   unsigned int virq,
 				   unsigned int nr_irqs, void *data)
@@ -645,10 +621,27 @@ static int stm32_gpio_domain_alloc(struct irq_domain *d,
 	if (pctl->irqmux_map & BIT(hwirq)) {
 		dev_err(pctl->dev, "irq line %ld already requested.\n", hwirq);
 		ret = -EBUSY;
-	} else {
-		pctl->irqmux_map |= BIT(hwirq);
+		goto unlock;
+	}
+
+	pctl->irqmux_map |= BIT(hwirq);
+
+	if (pctl->hwlock) {
+		ret = hwspin_lock_timeout_in_atomic(pctl->hwlock,
+						    HWSPNLCK_TIMEOUT_MS);
+		if (ret) {
+			dev_err(pctl->dev, "Can't get hwspinlock\n");
+			pctl->irqmux_map &= ~BIT(hwirq);
+			goto unlock;
+		}
 	}
 
+	regmap_field_write(pctl->irqmux[hwirq], bank->bank_ioport_nr);
+
+	if (pctl->hwlock)
+		hwspin_unlock_in_atomic(pctl->hwlock);
+
+unlock:
 	spin_unlock_irqrestore(&pctl->irqmux_lock, flags);
 	if (ret)
 		return ret;
@@ -683,7 +676,6 @@ static const struct irq_domain_ops stm32_gpio_domain_ops = {
 	.translate	= stm32_gpio_domain_translate,
 	.alloc		= stm32_gpio_domain_alloc,
 	.free		= stm32_gpio_domain_free,
-	.activate	= stm32_gpio_domain_activate,
 };
 
 /* Pinctrl functions */
-- 
2.53.0

