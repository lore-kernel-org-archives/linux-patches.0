Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875221;
	b=EVPL8P5hXTsNlpXjWshxsVu53afGL8IuZCp+giRcPUhd/1RdboaCGJFg88eJLPRHj1In
	 27d6rV7LGyauMridJQ3yhX3V1dDGixxt3l8Upa/GDYHfu92hyWZmtYmUYTeLpdxblll9q
	 +ill/iIMNxHEmGRu9NzOoeNSDpEJw835Osj2DcIIIO0lW2qZO1bx0kzDk/0tXmys2mSi3
	 psH6km9swgNpSTbFqCiWCAyd52lCPnOx3inFhbqbb6qc7HP7MOxzURcAjXq4y23g9jfwJ
	 KHwQFGD9e4MEWs6ha4cgvfiFQDs6pEY5lVC5Yt2tpdwnkTAW41gKUYKwo0QmuQ4nwEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875221;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=oNSRup8Rj8yeBaYd7ar6kCY+TprCGN7CXSX2BDawxFo=;
	b=p0tOcRJs1slaq+jKDpGEP/lVERYuscGqxGvMpWTvk8AZCCqm8ugNzszsNpWngMwpW/4x
	 tIFCq6ZxSNVWbSWrOo8kvRwTebm20T8iHuIK4RM+6djTqHZIXA5aGk9javylDQ/qKVQu7
	 XwiR3G0IBJfF1C1L8O1TI7gABOlvczU7g/sKAc3GBigr0Qk/ycnMK4BvlerxRrKV9jvh3
	 DPEkZfuRfQ1gXceWx5UkYmSP6CFtZzKJyusEaCxLgaPenI2HKusgZLswxfl5hadLj+kQJ
	 27csapU65lvl5QEMX/kIpb1B2rGj+O62zan5plQv67oTZvcWpe4wMi0TE//DuxrmFHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEZa16es;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B12D618E625;
	Mon, 21 Dec 2026 17:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEZa16es
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D89D51F000D9;
	Mon, 21 Dec 2026 17:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875220;
	bh=oNSRup8Rj8yeBaYd7ar6kCY+TprCGN7CXSX2BDawxFo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AEZa16esnjZzhKcOV98LylB0S+24QWxb8EF3Wqx160RFhrgI7iATGVycp1K2Cysjp
	 6RflsxqzahARMW2yRO59LZtde31QQNLypD1s8AnZEJae7v170uniGp0ARomvxtQ2wz
	 /VRwsrH28B/VjX307mnVzHKjVgNNibRztYYQpQmdvOanl+vXBNPFz4WGSasDjC0Mxd
	 4k9rR44dq+09QD4FgX0cxY5gB1g5YrTkj1CsiKdkdCef//rZPzSnNfov4DfQsQsqR6
	 o+VyD0wVGu2TbUWzqxrJLs3kWqs2KPuwtNIt8ffsVLrCi+O6Ikvd/Bv2Gy3h7l8YFT
	 h5Y83JgRRGnyg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Li Youhong <liyouhong@kylinos.cn>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	bwarrum@linux.ibm.com,
	rituagar@linux.ibm.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] misc: ibmvmc: free IRQ when enabling interrupts fails
Date: Mon, 21 Dec 2026 12:07:00 -0500
Message-ID: <20261221171316.1184659-1105-sashal@kernel.org>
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

From: Li Youhong <liyouhong@kylinos.cn>

[ Upstream commit 933f37aff62f316863e1c556a17753ab6390abec ]

request_irq() may succeed while vio_enable_interrupts() fails.  The
shared error path freed the CRQ and killed the tasklet but left the IRQ
registered.  Call free_irq() before jumping to that path.

Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
Link: https://patch.msgid.link/20260828072040.209200-1-dayou5941@163.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.y. It's a one-line, obviously
correct fix for a leaked IRQ on a probe error path. The bug has been
there since the driver was added in v4.18, and the patch applies cleanly
to this tree.

**Tree:** `git describe HEAD` gives v7.3.6 (Makefile 7.3.6). The
upstream commit is 933f37aff62f3, which is in v7.4-rc1.

## Phase 1: Commit message
- **1.1 Subject.** Subsystem is `misc: ibmvmc:`. The verb is "free". It
  frees the IRQ when `vio_enable_interrupts()` fails.
- **1.2 Tags.** Author SoB is Li Youhong. Link:
  patch.msgid.link/20260828072040.209200-1-dayou5941@163.com. Greg KH
  committed it as char-misc maintainer. There is no Reported-by, Tested-
  by, Reviewed-by, Fixes: or Cc: stable.
- **1.3 Body.** If `request_irq()` succeeds and
  `vio_enable_interrupts()` then fails, the shared `req_irq_failed` path
  frees the CRQ, kills the tasklet and unmaps and frees the queue page,
  but never calls `free_irq()`. The IRQ stays registered.
- **1.4 Hidden fix?** No. It says plainly that it fixes a leak on an
  error path.

## Phase 2: Diff
- **2.1 Scope.** One line added to `ibmvmc_init_crq_queue()` in
  `drivers/misc/ibmvmc.c`. It's a single-file surgical fix.
- **2.2 Before and after.** Before, failing `vio_enable_interrupts()`
  jumped to `req_irq_failed` with the handler still installed. After,
  `free_irq(vdev->irq, adapter)` runs first, then the existing cleanup.
- **2.3 Bug class.** Resource leak on an error path. What's leaked is an
  IRQ action whose handler (`ibmvmc_handle_event`) and dev_id (the
  static global `ibmvmc_adapter`) both live in module memory. Three
  consequences:
  - The probe returns -EPERM and `remove` is never called, so nothing
    frees the IRQ later.
  - A later probe (rebind or module reload) fails `request_irq()`,
    because the line was requested without IRQF_SHARED.
  - After rmmod, the IRQ descriptor still points at freed module text
    and data. The handler calls `tasklet_schedule(&adapter->work_task)`
    on a tasklet that was killed and on a CRQ that was freed.
  - The fix also gets the teardown order right: `free_irq()` now runs
    before `tasklet_kill()`, so the handler can't reschedule the tasklet
    after it has been killed.
- **2.4 Quality.** Obviously correct. `free_irq` is called with the same
  irq and dev_id that were just requested successfully. No double free
  is possible: `ibmvmc_release_crq_queue()` (which also calls
  `free_irq`) only runs from `remove`, and `remove` isn't reached after
  a failed probe. The return value -ENOMEM (-12) is not H_RESOURCE
  (-16), so the probe takes `crq_failed`. Regression risk is essentially
  zero.

## Phase 3: Git history
- **3.1 Blame.** The lines come from 0eca353e7ae75a, "misc: IBM Virtual
  Management Channel Driver (VMC)", which first shipped in v4.18 and is
  present here.
- **3.2 Fixes target.** There is no Fixes: tag. Blame gives the original
  driver commit as the origin.
- **3.3 File history.** Recent commits to the file: a503587751651,
  18189e5d84aa0 and fd62c1f591372. There are two later upstream ibmvmc
  commits, 6bdf9b24b3524 (kzalloc conversion) and 2022f170e5655 (HMC
  init order). Both are independent of this fix, and neither is a
  prerequisite.
- **3.4 Author.** I found only this one commit from Li Youhong in
  `drivers/misc`. The author is a drive-by contributor, not the
  maintainer.
- **3.5 Dependencies.** None. `git apply --check` of the upstream diff
  succeeds on this tree.

## Phase 4: Mailing list
- **4.1 Thread.** `b4 dig -a` finds a single v1 posting on 2026-08-28.
  The saved thread has the patch only, with no replies, no review
  comments and no NAKs. Greg applied it directly.
- **4.2 Reviewers.** No explicit review. It was taken by the char-misc
  maintainer.
- **4.3 Bug report.** There isn't one. The bug was found by reading the
  code.
- **4.4 Series.** It's a standalone single patch.
- **4.5 Stable list.** A `lei` query for "ibmvmc" on
  lore.kernel.org/stable/ returned nothing.

## Phase 5: Code semantics
- **5.1 Function.** `ibmvmc_init_crq_queue()`.
- **5.2 Caller.** Only `ibmvmc_probe()`, the vio bus probe for the
  "ibm,vmc" device.
- **5.3 Callees.** `request_irq` and `vio_enable_interrupts`. The latter
  calls `h_vio_signal(VIO_IRQ_ENABLE)`, a hypervisor call, and returns
  its rc.
- **5.4 Reachability.** The path runs only when the hypervisor rejects
  the interrupt-enable call during probe. Unprivileged users can't
  trigger it.
- **5.5 Similar code.** `ibmvscsi.c:381` has the same copied pattern and
  the same leak. This commit doesn't touch it.

## Phase 6: This tree
- **6.1 Code present?** Yes, byte-for-byte identical to the upstream
  pre-image.
- **6.2 Backport difficulty.** It applies cleanly.
- **6.3 Fix already here?** No equivalent fix is present.

## Phase 7: Subsystem
- **7.1** `drivers/misc`, the IBM POWER Virtual Management Channel. It's
  PERIPHERAL, `PPC_PSERIES` only.
- **7.2** The driver gets low activity, mostly treewide changes and
  occasional hardening fixes.

## Phase 8: Impact and risk
- **8.1 Who's affected.** Only pseries LPARs that use the VMC device,
  which is how the HMC manages the system.
- **8.2 Trigger.** A rare hypervisor failure during probe. It isn't
  user-triggerable.
- **8.3 Severity.** On its own it's a leak plus a failed reprobe. If the
  IRQ fires after module unload, it's a dangling handler and a use-
  after-free. I'd call it MEDIUM: realistically low, but the worst case
  is a crash.
- **8.4 Risk vs benefit.** Benefit is low to medium, risk is very low
  (one line, error path only). That's favourable.

## Phase 9: Synthesis
- **9.1 For:**
  - It's a real error-path leak of an IRQ that points into module
    memory.
  - The fix is one obviously correct line, applied by the maintainer.
  - The bug has existed since v4.18 and is present here.
  - It applies cleanly and has no dependencies.

  **Against:**
  - The trigger is rare and comes from a hypervisor failure.
  - It's an obscure platform driver.
  - There's no review or test tags.

  **Unresolved:** whether real systems ever see H_VIO_SIGNAL fail at
probe.
- **9.2 Stable rules:**
  1. Obviously correct: PASS.
  2. Fixes a real bug: PASS.
  3. Important issue: PASS, but marginal. It's a leaked handler with a
     possible use-after-free after unload, and reprobe is blocked.
  4. Small and contained: PASS, one line.
  5. No new features: PASS.
  6. Applies to this tree: PASS.
- **9.3 Exception category:** none.
- **9.4 Decision:** This is the kind of minimal, risk-free error-path
  fix that stable takes. The cleanup was incomplete and left a live
  handler pointing at module code and data.

## Verification
- [Phase 1] Read the commit message: only author SoB, Link: and Greg's
  SoB. No Reported-by, Tested-by or Reviewed-by.
- [Phase 2] Read `ibmvmc_init_crq_queue()` and `ibmvmc_probe()` (around
  lines 2126–2300) and `ibmvmc_release_crq_queue()` (line 142).
  Confirmed that nothing frees the IRQ after a failed probe, and that
  probe goes to `crq_failed` because -ENOMEM is not H_RESOURCE (-16,
  `hvcall.h:52`).
- [Phase 2] Read `ibmvmc_handle_event()`: it calls
  `vio_disable_interrupts` and `tasklet_schedule` on the adapter.
- [Phase 3] `git blame` attributes the lines to 0eca353e7ae75a. `git
  describe --contains` places it in v4.18. `merge-base` confirms it's in
  HEAD.
- [Phase 3] `git log v7.3..origin/master` on the file shows the upstream
  fix 933f37aff62f3 (in v7.4-rc1) plus two unrelated later commits.
- [Phase 4] `b4 dig -a` found the single v1 submission. The mbox has
  only the patch, no replies.
- [Phase 4] `lei` search of lore.kernel.org/stable/ for "ibmvmc": no
  results.
- [Phase 5] `vio_enable_interrupts()`
  (`arch/powerpc/platforms/pseries/vio.c:1710`) returns the
  `h_vio_signal` rc. Kconfig shows the driver depends on PPC_PSERIES.
- [Phase 5] `ibmvscsi.c:381` has the identical leaking pattern.
- [Phase 6] `git describe HEAD` is v7.3.6. `git apply --check` of the
  upstream diff succeeds.
- UNVERIFIED: how often H_VIO_SIGNAL actually fails on real systems.
  Whether the IRQ can fire after unload depends on hypervisor behaviour,
  so the use-after-free consequence is plausible but not demonstrated.

**YES**

 drivers/misc/ibmvmc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/misc/ibmvmc.c b/drivers/misc/ibmvmc.c
index 76d408120a8dd..b91f6e06c8772 100644
--- a/drivers/misc/ibmvmc.c
+++ b/drivers/misc/ibmvmc.c
@@ -2176,6 +2176,7 @@ static int ibmvmc_init_crq_queue(struct crq_server_adapter *adapter)
 	rc = vio_enable_interrupts(vdev);
 	if (rc != 0) {
 		dev_err(adapter->dev, "Error %d enabling interrupts!!!\n", rc);
+		free_irq(vdev->irq, (void *)adapter);
 		goto req_irq_failed;
 	}
 
-- 
2.53.0

