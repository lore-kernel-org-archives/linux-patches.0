Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873508;
	b=CGuemERnG0TrUGlaLRMQ+tLYi64zdIFUu6W5SMrsdqJu/1xMonWyH3+neimNSWJ1h8DK
	 tWE5SZQ5iUmLkc9nAEI6vtmKsFC1UrWL9Y7bSN5rhLd+74AIfQhN2+Rp7FIPs1vvKfo4I
	 vx6jqu0G9eZO/EH9EQ0m9KSHeq088buUB5IJFY66MElO+FCP6fW94fdlMba59Tdz173y3
	 b2VUpzHXefGPfsNsGThgX+oLDtmBfPjPmCLWI1UdEWp7Epu8uKtVAV9NSPHJhqos75zoz
	 eAbQI0Qd9KpJt44UvsrtLKGsF/sbIGRRLOWjBBEAFT98j3W48389jNAHX7JqJcfLS4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873508;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Ifdab+VYy1HJfv7llfvm1C94QRXUs52M5tIkKK58Ja0=;
	b=QtDvL4WyutpDTYu5MyNiudZ2IwSDrfdQI4g3vvqvkzS+6Cx08OXWYov8U0IEm98UwvWV
	 Xo9Wq0hDySfCzHO2amIHsprBiUi4joVVl2+PHpbRIFmUgT63HSdLp7StttRCGPxOYsi1e
	 lpQ1sPchKZc6lQ8Mz6sCL9N8wHhmo+NR1KiwpTm7ukOxPAjsD3t1DihAKakYRMClErY/u
	 xvF0wmLtwAHVWbPkAxZG0buyX0zIzwFxHCKWkC382o0TMw9YCVwtpnfGUVeT0mJuNGiWT
	 pJ/oyc5g6dwDyNgFjsDWas+Npz6ouixZwjofzi59PgBfNKLc+jlNkoGw/SedFWraUVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLrjrMmP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7701608A8C9;
	Mon, 21 Dec 2026 17:18:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLrjrMmP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE01F1F000DA;
	Mon, 21 Dec 2026 17:18:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873508;
	bh=Ifdab+VYy1HJfv7llfvm1C94QRXUs52M5tIkKK58Ja0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nLrjrMmPr8GSpKdClk752Hl9hMNY3o9I4yxJ2i6ypj/NgdtfZngd6Z1KpmY0fP25B
	 o2k2PbfbWH9GSUSaEv5PU1lVyUDj0nYsR55ad+qXTH0XfamEadPth9NHF8i0n2k9aH
	 bALN0M8Y97zBDcXtXq3Q4woveIs1GfQbRC71/m6DitJpOPkDx2FW3ciUpLUJVprRze
	 EvA1XFXaJooEr1ldRrHhOqFmQVR8xmolnBjWhYdBymkFyVk7TZ6Xoe7zPbAaVnpvG2
	 KHTLb4TI19kw6xzy4TsyDz44Fmk6GpsS4KgcZqGetXw43ybMw/7cVn2/R3ub3eRnmK
	 h87KYqvx1Bdaw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Bradley Morgan <include@grrlz.net>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	daniel.lezcano@linaro.org,
	tglx@linutronix.de,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] clocksource/drivers/timer-ti-dm: Unregister CPU PM notifier outside of the timer lock
Date: Mon, 21 Dec 2026 11:51:23 -0500
Message-ID: <20261221171316.1184659-168-sashal@kernel.org>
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

From: Bradley Morgan <include@grrlz.net>

[ Upstream commit 04cb4f75f314e137f0a0c38f9b4fd5c2b4b5667d ]

omap_dm_timer_remove() calls cpu_pm_unregister_notifier() with
dm_timer_lock held and interrupts disabled. Nothing sleeps in there
today, but it pins the helper into a context where it can never be
allowed to sleep, which is in the way of restoring the RCU grace
period on the cpu_pm notifier chain.

Do the list lookup under the lock and move the unregister after the
unlock. Nothing can race it at that point: remove() owns the device,
and once the timer is off the list nobody can reach it anymore.

Signed-off-by: Bradley Morgan <include@grrlz.net>
Link: https://patch.msgid.link/20260813074343.26460-2-include@grrlz.net
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `04cb4f75f314` to the checked-out v7.3.6 tree.** Local commit
`0a24ad2b5024d` restored `synchronize_rcu()` in
`cpu_pm_unregister_notifier()`, but the TI timer driver still calls that
helper while holding `dm_timer_lock` with interrupts disabled on non-RT
kernels. Removing a timer with a registered notifier therefore reaches a
potentially blocking RCU wait in atomic context. The candidate fixes
that ordering, applies cleanly, and passed an ARM OMAP build and four
isolated callback tests. [Timer removal](/home/sasha/linux-
cve/drivers/clocksource/timer-ti-dm.c:1534) · [CPU PM
unregister](/home/sasha/linux-cve/kernel/cpu_pm.c:83)

### Phase 1 — Commit message

- **1.1 · Record:** Subsystem `clocksource/drivers/timer-ti-dm`. Action
  `Unregister`. The stated intent is to move CPU PM notifier removal
  outside the timer-list spinlock.
- **1.2 · Record:** The complete trailers are `Signed-off-by: Bradley
  Morgan <include@grrlz.net>`, `Link:
  https://patch.msgid.link/20260813074343.26460-2-include@grrlz.net`,
  and `Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>`.
  There are no reporter, tester, reviewer, acknowledgment, `Fixes`, or
  stable trailers on this commit. [Original submission](https://patch.ms
  gid.link/20260813074343.26460-2-include@grrlz.net)
- **1.3 · Record:** The author explains that unregister ran with
  interrupts disabled and that restoring the RCU grace period would make
  this invalid. The message gives no affected version, observed crash,
  or stack trace. Its description of a non-sleeping helper applied to
  the submission baseline. The v7.3.6 helper explicitly documents that
  it may sleep. [Local helper](/home/sasha/linux-cve/kernel/cpu_pm.c:75)
- **1.4 · Record:** This was an explicit prerequisite upstream. With the
  grace-period change present locally, it directly fixes a reachable
  locking bug.

### Phase 2 — Diff

- **2.1 · Record:** One file, `drivers/clocksource/timer-ti-dm.c`, with
  **6 additions and 3 deletions**. Both hunks are in
  `omap_dm_timer_remove()`.
- **2.2 · Record:** The first hunk initializes `found` to `NULL`. The
  second removes the matched timer from the list and saves its pointer
  under the lock. After restoring IRQ state, it unregisters only a
  matched, non-always-on timer. Runtime PM disable still follows
  unregister. A failed lookup still takes the existing error path.
- **2.3 · Record:** The bug is a sleepable call inside a spinlocked
  section. The CPU PM helper releases its *own* raw spinlock before
  waiting for RCU, but the caller still holds the *driver’s* spinlock.
  Moving the call outside that outer lock addresses the violation.
  [Driver call site](/home/sasha/linux-cve/drivers/clocksource/timer-ti-
  dm.c:1540) · [Grace-period wait](/home/sasha/linux-
  cve/kernel/cpu_pm.c:88)
- **2.4 · Record:** Regression risk is low. List deletion remains
  serialized, so new list lookups cannot find the timer. An in-flight PM
  callback can still hold its notifier pointer. The timer is device-
  managed, unregister drains RCU readers, and the driver core releases
  managed resources after `.remove` returns. Those facts establish the
  saved pointer’s lifetime. [Timer allocation](/home/sasha/linux-
  cve/drivers/clocksource/timer-ti-dm.c:1421) · [Driver-core teardown
  order](/home/sasha/linux-cve/drivers/base/dd.c:1357)

### Phase 3 — Git history

- **3.1 · Record:** Blame identifies `b34677b0999a7` as introducing the
  under-lock unregister. It first appeared in v5.7, when the atomic-
  notifier implementation also waited for RCU. The later raw-notifier
  conversion `b2f6662ac08d` removed that wait. In the checked-out
  release line, `0a24ad2b5024d` restored it in **v7.3.4**.
- **3.2 · Record:** The candidate has no `Fixes:` target. I checked the
  driver introduction and the local grace-period restoration directly.
  Both are ancestors of `HEAD`.
- **3.3 · Record:** The recent local TI changes `4ad5a8a10717b` and
  `0e74599f1842c` concern runtime-resume failure and AM654 clock
  registration. Neither changes the remove-side ordering. Upstream, the
  candidate is the direct parent of the CPU PM fix `61f7eee7d4664`.
- **3.4 · Record:** Bradley Morgan authored both patches. The scoped
  history search found those two commits and no earlier clocksource
  contribution by Morgan in `HEAD`. `MAINTAINERS` lists Daniel Lezcano
  and Thomas Gleixner for clocksource drivers and Rafael Wysocki for PM
  core. [Clocksource maintainers](/home/sasha/linux-
  cve/MAINTAINERS:6414) · [PM maintainer](/home/sasha/linux-
  cve/MAINTAINERS:21734)
- **3.5 · Record:** No prerequisite is missing for this candidate. The
  dependency runs the other way: the restored wait requires this caller
  to release its lock first.

### Phase 4 — Mailing-list evidence

- **4.1 · Record:** `b4 dig` matched the exact patch ID. `-a` found one
  revision, v1 dated August 13, 2026. Rafael explicitly said patch 2
  depended on patch 1 and that the review tool had identified only pre-
  existing issues. The retrieved thread contains no NAK or requested
  change to this patch. [Original thread](https://lore.kernel.org/all/20
  260813074343.26460-2-include@grrlz.net/) · [Rafael’s dependency assess
  ment](https://lore.kernel.org/all/CAJZ5v0iLnyRzM2g-
  k5ky0ofgVOttYU5w5Agb0EE21ejS_vWJ0g@mail.gmail.com/)
- **4.2 · Record:** `b4 dig -w` confirmed that Rafael, both clocksource
  maintainer addresses, `linux-pm`, and `linux-kernel` were recipients.
  Rafael’s explicit `Acked-by` in the discussion was for patch 2. I
  found no independent clocksource acknowledgment or hardware test
  report for patch 1. [Maintainer reply](https://lore.kernel.org/all/CAJ
  Z5v0jJDUZ6HH44GK6sGdVKNAY+i7EMsqdFPNcGvoW4d7W4kg@mail.gmail.com/)
- **4.3 · Record:** The commit link leads to the patch. The thread and
  targeted archive search yielded no separate TI removal failure report,
  affected-user count, or observed panic.
- **4.4 · Record:** The cover letter assigns the driver lock change to
  patch 1/2 and the RCU grace period to patch 2/2. The latter protects
  notifier readers. This candidate makes that protection safe to invoke
  from TI timer removal. [Cover letter](https://lore.kernel.org/all/2026
  0813074343.26460-1-include@grrlz.net/)
- **4.5 · Record:** The companion carried a stable nomination, and the
  stable archive contains its posting for this release line. The exact-
  subject search found no separate stable discussion of the driver
  patch. The verdict rests on the code in `HEAD`. [Companion submission]
  (https://lore.kernel.org/all/20260813074343.26460-3-
  include@grrlz.net/) · [Stable-list posting](https://lore.kernel.org/st
  able/20261107134943.513806777@linuxfoundation.org/)

### Phase 5 — Code semantics

- **5.1 · Record:** `omap_dm_timer_remove()` is the sole modified
  function.
- **5.2 · Record:** The OMAP platform driver registers it as `.remove`.
  The platform bus invokes it through `platform_remove()` during device
  teardown. [Driver registration](/home/sasha/linux-
  cve/drivers/clocksource/timer-ti-dm.c:1632) · [Platform
  dispatch](/home/sasha/linux-cve/drivers/base/platform.c:1518)
- **5.3 · Record:** The relevant operations are locked list lookup and
  deletion, CPU PM notifier unregister, then runtime PM disable.
  Unregister unlinks the notifier and calls `synchronize_rcu()` on
  success. Tree RCU checks that sleeping is permitted and can wait for
  completion. [Notifier unlink](/home/sasha/linux-
  cve/kernel/notifier.c:39) · [RCU wait](/home/sasha/linux-
  cve/kernel/rcu/tree.c:3315)
- **5.4 · Record:** The verified userspace path is driver sysfs unbind →
  `device_driver_detach()` → driver-core removal → `platform_remove()` →
  `omap_dm_timer_remove()`. The unbind attribute is owner-write-only
  (`0200`). `CONFIG_DEBUG_TEST_DRIVER_REMOVE` can also invoke removal
  during probe. [Sysfs entry](/home/sasha/linux-
  cve/drivers/base/bus.c:235) · [Probe-time removal](/home/sasha/linux-
  cve/drivers/base/dd.c:740)
- **5.5 · Record:** The other clocksource caller found was
  `arch_timer_cpu_pm_deinit()`, reached during initialization error
  handling. Its unregister has no surrounding timer-list lock. [Sibling
  caller](/home/sasha/linux-
  cve/drivers/clocksource/arm_arch_timer.c:994)

### Phase 6 — Local applicability

- **6.1 · Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. The checked-out driver contains the under-lock call,
  and the checked-out helper contains the successful-unregister RCU
  wait. Both files match `HEAD`.
- **6.2 · Record:** `git apply --check --verbose` accepted the upstream
  diff. Both hunks applied with a five-line offset. No edits or
  prerequisite cherry-picks were needed.
- **6.3 · Record:** The related CPU PM fix is present as
  `0a24ad2b5024d`. Direct inspection of the callback rules out an
  equivalent local driver fix.

### Phase 7 — Subsystem context

- **7.1 · Record:** **PERIPHERAL**, in the scope of this decision. The
  change is specific to the TI dual-mode timer platform driver. The
  shared CPU PM and RCU implementations are outside the diff.
- **7.2 · Record:** The recent 20-commit clocksource history shows
  active driver maintenance, including both TI changes above and fixes
  in other timer drivers. The under-lock call itself dates to 2020.

### Phase 8 — Impact and risk

- **8.1 · Record:** Exposure requires a bound TI dual-mode timer with a
  registered CPU PM notifier. Probe registers one for timers without
  `OMAP_TIMER_ALWON`. With `CONFIG_CPU_PM` disabled, unregister is a
  stub. The ARM OMAP configuration used for verification enables
  `CONFIG_OMAP_DM_TIMER`, `CONFIG_CPU_PM`, SMP, and Tree RCU. [Probe
  condition](/home/sasha/linux-cve/drivers/clocksource/timer-ti-
  dm.c:1473) · [CPU PM configuration guard](/home/sasha/linux-
  cve/include/linux/cpu_pm.h:60)
- **8.2 · Record:** The trigger is removal of a matching timer with
  successful notifier unregister. It requires neither a concurrent PM
  event nor a narrow timing window. Ordinary timer use does not enter
  `.remove`. No unprivileged trigger was verified.
- **8.3 · Record:** **HIGH** for an affected removal. On a non-RT SMP
  kernel the driver enters the wait with IRQs and preemption disabled.
  Debugging code can report an invalid sleep. If the scheduler detects
  scheduling while atomic, its error path honors `panic_on_warn`. A
  field panic or hang on TI hardware remains unverified. [Spinlock
  implementation](/home/sasha/linux-
  cve/include/linux/spinlock_api_smp.h:148) · [Scheduler
  diagnostic](/home/sasha/linux-cve/kernel/sched/core.c:6075) ·
  [Conditional panic](/home/sasha/linux-cve/kernel/panic.c:528)
- **8.4 · Record:** High benefit on the affected path, low regression
  risk. The change releases the list lock before the potentially long
  wait while preserving list exclusion, notifier draining, and resource-
  release order.

### Phase 9 — Synthesis

- **9.1 · Record:** Evidence for backporting includes the verified
  caller/helper mismatch, reachable teardown path, maintainer-confirmed
  dependency, clean application, ARM build, and callback tests. The
  limitations are hardware-specific exposure, unknown field incidence,
  and no on-device runtime test.
- **9.2 · Record:** Applying the requested checklist to the [local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:7):

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Lock and lifetime ordering
  checked, patched ARM object compiled, four isolated callback cases
  passed |
  | Fixes a real user-affecting bug | PASS | Device removal reaches a
  sleepable helper under the driver spinlock |
  | Important issue | PASS | Invalid scheduling context with a
  conditional panic path |
  | Small and contained | PASS | One callback, six additions, three
  deletions |
  | No new feature or API | PASS | Only teardown ordering and a local
  pointer change |
  | Applies to this tree | PASS | Both upstream hunks applied cleanly |

- **9.3 · Record:** No exception category is needed. This qualifies as a
  locking correctness fix.
- **9.4 · Record:** The technical reason to take the candidate is the
  combination of the restored grace-period wait and the old TI caller in
  this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified `HEAD` with `git describe`, `git rev-parse`, and the
Makefile. Matched the subject in path-limited upstream history and read
the complete commit body and trailers with `git show`. |
| 2 | Read the standard and function-context diffs and checked
`--numstat`. Inspected the probe allocation, callback, list readers, and
driver-core teardown to verify scope and object lifetime. |
| 3 | Blamed both the driver call and helper wait. Read the introducing
and restoring commits, checked direct parentage, and ran path-limited
file, author, and subject histories. `git merge-base --is-ancestor`
bracketed the driver introduction between v5.6 and v5.7-rc1 and the
local restoration between v7.3.3 and v7.3.4. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m` and read the eight-message
thread. Direct web opens and some archive queries failed. The thread
mbox and configured lore client supplied the discussion and stable-list
results. No independent TI failure report was verified. |
| 5 | Semcode was unavailable. `git grep` and source inspection traced
driver-core dispatch, permissions, notifier removal, RCU waiting, and
the sibling clocksource caller. |
| 6 | Compared the relevant files with `HEAD`, inspected local file
history, and ran `git apply --check --verbose`. Applied the patch to a
temporary source copy and cross-compiled `timer-ti-dm.o` with Clang and
`omap2plus_defconfig`. ARM disassembly confirmed the IRQ-restoring
unlock precedes unregister on the matching path. |
| 7 | Read the clocksource and PM `MAINTAINERS` entries, driver Kconfig
and Makefile, and the latest 20 clocksource history entries. |
| 8 | Checked the generated ARM configuration, non-RT spinlock
implementation, Tree RCU wait, and scheduler diagnostics. An isolated
test of the patched callback passed all four cases: empty list,
unmatched device, always-on match, and notifier-bearing match. The test
used stand-ins for locking and PM calls. |
| 9 | Checked the six criteria against the local stable rules. Hardware
runtime behavior and field incidence remain unverified. No checkout
changes were retained. |

**YES**

 drivers/clocksource/timer-ti-dm.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/clocksource/timer-ti-dm.c b/drivers/clocksource/timer-ti-dm.c
index 8012d3f3e1a3f..c6aea234572cc 100644
--- a/drivers/clocksource/timer-ti-dm.c
+++ b/drivers/clocksource/timer-ti-dm.c
@@ -1533,7 +1533,7 @@ static int omap_dm_timer_probe(struct platform_device *pdev)
  */
 static void omap_dm_timer_remove(struct platform_device *pdev)
 {
-	struct dmtimer *timer;
+	struct dmtimer *timer, *found = NULL;
 	unsigned long flags;
 	int ret = -EINVAL;
 
@@ -1541,14 +1541,17 @@ static void omap_dm_timer_remove(struct platform_device *pdev)
 	list_for_each_entry(timer, &omap_timer_list, node)
 		if (!strcmp(dev_name(&timer->pdev->dev),
 			    dev_name(&pdev->dev))) {
-			if (!(timer->capability & OMAP_TIMER_ALWON))
-				cpu_pm_unregister_notifier(&timer->nb);
 			list_del(&timer->node);
+			found = timer;
 			ret = 0;
 			break;
 		}
 	spin_unlock_irqrestore(&dm_timer_lock, flags);
 
+	/* Unregister outside the lock: cpu_pm_unregister_notifier() may sleep. */
+	if (found && !(found->capability & OMAP_TIMER_ALWON))
+		cpu_pm_unregister_notifier(&found->nb);
+
 	pm_runtime_disable(&pdev->dev);
 
 	if (ret)
-- 
2.53.0

