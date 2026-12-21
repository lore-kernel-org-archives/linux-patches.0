Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874340;
	b=ElBf6Lw725Um9+OyxqnLBupoOkEPl2EE5dH6cOZGQDJ7A8HpX+TA6lWxyHK6ntPuxjRy
	 c2wP4h4AI422mVz1U3ZpH+wWg0cGM0HAKdpJIrIbjw1X4zWUxEkENXRbPrrrl8ANIOtu4
	 QEhLmMMkFYIdS/SLFHVBdSrxLanc0s1l1RRespPpVziPkgUYsge1+2F5XZXNit1Pr/CP3
	 gBTobVuCZWFkXFjupfRl59Zjnvqio798qJPKoekGO7fzfZD/OM+mfdCSgg3RiYkYuGAVt
	 to3brAyYiAHgFWkFVVmFNtmP10164WhLIFOxc3VrXVhEwt6fzIb+Lvjj6vn3JrCDIwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874340;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=yAJosSX1MJFOkQzfy/+NVqSdl17SkjjzvIhIpU+2fX0=;
	b=ejjWGoRj7TvMpBV5I7Tw4AP1Ocm1uRRdsiXrzJU5Dj/K/iP+O7Mfini2exzHjXHLxM2K
	 fGnZfkGHhl/dic9+uqM4E2CoiIU3i5qwo4hgl8k3ybbVPwxlTiN8QykqEwdWv60VByFgD
	 g8SqiadqV9hdDJsCr0EbX/4WLrGlmpQoEuzD9AOxnXLqeJ7agb4VWGeBfwiVebGnzlBW6
	 72YaaIwLEsGFvCYBQOtY68S6kb7uik1zVj55CuUYtHnZHZXTuIJc7ZiBKngGDWAqmDEx9
	 LzJQNw4GKdivA0CThAAweI6ipR5qhsnPuyoAQHjsJmYsWRuVsDeN59YIOaaouqYSNcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCEBMs80;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D180A609BFE7;
	Mon, 21 Dec 2026 17:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCEBMs80
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6EFF1F008B4;
	Mon, 21 Dec 2026 17:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874340;
	bh=yAJosSX1MJFOkQzfy/+NVqSdl17SkjjzvIhIpU+2fX0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aCEBMs801wN7uh3PZ5P1j00z6rgWR/2ToQF3rNxaMbmszqEt0kNL7VHZ0gNM9RhYy
	 +Acu3MGI7q6+WQr9xIw++7VydT/wzP4UCS8wVBg1UtI+K6BzCacdsPs294RR7ER7jE
	 fMo69RQZ+zseywbxNp/HzDM1mqkmwbMphW+eBKtjDGq3yLCLKYfw9u8TF/UkXJNtUy
	 9aQ8wqDy7F6ovbXA1RV21uma0Df3d5ajdhp0yTfoxKJp1Tvtyy2ztCy98yVbmLY7D7
	 JuDKS/Iw03Gwk/t+Qh9F/gr3Nbqfh2+pxeO4m8yrs3pXTyVr/JG6yldGTl9IbrURGA
	 twdbQP/QKKn9g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Yuho Choi <oss.patchbox@gmail.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] bus: mhi: ep: Use IRQF_NO_AUTOEN flag in request_irq()
Date: Mon, 21 Dec 2026 11:58:43 -0500
Message-ID: <20261221171316.1184659-608-sashal@kernel.org>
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

From: Yuho Choi <oss.patchbox@gmail.com>

[ Upstream commit 3ae2c076ed38afe76b4c223fbc2e87738a5b44dd ]

mhi_ep_register_controller() sets IRQ_NOAUTOEN on the doorbell IRQ
descriptor before request_irq(), and the flag is never cleared on the
error paths or in mhi_ep_unregister_controller(), so it stays on the
descriptor after the IRQ is freed.

Pass IRQF_NO_AUTOEN to request_irq() instead. It keeps the IRQ disabled
until mhi_ep_power_up() enables it, without leaving state behind on the
descriptor.

Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Link: https://patch.msgid.link/20260923235430.703236-1-oss.patchbox@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `3ae2c076ed38` to the checked-out **v7.3.6** tree. MHI sets
`IRQ_NOAUTOEN` on the doorbell IRQ descriptor before it knows whether
`request_irq()` will succeed. That setting survives both failed
registration and normal teardown. If a later owner requests the same
still-allocated descriptor and relies on automatic startup, the IRQ core
leaves its interrupt disabled. The patch fixes that specific failure
while preserving MHI’s explicit enable at power-up. It applies unchanged
and passed a local compile check. [MHI registration](/home/sasha/linux-
cve/drivers/bus/mhi/ep/main.c:1537) · [IRQ startup
decision](/home/sasha/linux-cve/kernel/irq/manage.c:1771) · [MHI power-
up](/home/sasha/linux-cve/drivers/bus/mhi/ep/main.c:1182)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `bus: mhi: ep`. Verb `Use`. The stated
  intent is to defer doorbell IRQ startup using a flag owned by the IRQ
  request.
- **1.2 Record:** The complete trailers are `Signed-off-by: Yuho Choi
  <oss.patchbox@gmail.com>`, `Signed-off-by: Manivannan Sadhasivam
  <manivannan.sadhasivam@oss.qualcomm.com>`, `Reviewed-by: Manivannan
  Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>`, and the `Link`
  below. There is no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or
  stable `Cc` trailer. [Commit’s Link trailer](https://patch.msgid.link/
  20260923235430.703236-1-oss.patchbox@gmail.com)
- **1.3 Record:** The author identifies the root cause as descriptor
  state that MHI sets and never clears. The message gives no affected
  version, field incident, crash trace, or reproducer.
- **1.4 Record:** This is a correctness fix despite the neutral subject.
  The choice of flag determines whether one IRQ owner changes startup
  behavior for the next.

### Phase 2 — Diff and IRQ semantics

- **2.1 Record:** One hunk in `mhi_ep_register_controller()` in
  `drivers/bus/mhi/ep/main.c`, with two lines added and two removed.
- **2.2 Record:** Previously, registration set the descriptor bit and
  then requested a high-level IRQ. A request failure jumped directly to
  `err_ida_free`. Later initialization failures and normal unregister
  called `free_irq()`. None cleared the bit. The patch instead passes
  `IRQF_TRIGGER_HIGH | IRQF_NO_AUTOEN` in the request. [Registration and
  unwind](/home/sasha/linux-cve/drivers/bus/mhi/ep/main.c:1537) ·
  [Unregister](/home/sasha/linux-cve/drivers/bus/mhi/ep/main.c:1595)
- **2.3 Record:** This is an IRQ configuration lifetime bug.
  `__setup_irq()` starts the first handler’s IRQ only if the action
  permits startup **and** the descriptor permits it. Otherwise, for this
  IRQ, it sets disable depth to one. `free_irq()` removes and frees the
  action while leaving the descriptor’s `IRQ_NOAUTOEN` setting intact.
  [Descriptor test](/home/sasha/linux-cve/kernel/irq/settings.h:146) ·
  [Startup decision](/home/sasha/linux-cve/kernel/irq/manage.c:1771) ·
  [Action teardown](/home/sasha/linux-cve/kernel/irq/manage.c:1873)
- **2.4 Record:** The replacement selects the same deferred-start branch
  for MHI. The doorbell request is non-shared, retains its trigger and
  handler, and still reaches `enable_irq()` after successful endpoint
  initialization. Regression risk is low. [Request
  flags](/home/sasha/linux-cve/include/linux/interrupt.h:66) · [Explicit
  enable](/home/sasha/linux-cve/drivers/bus/mhi/ep/main.c:1182)

### Phase 3 — Git history

- **3.1 Record:** Blame and the introducing diff identify
  `4799e71b08261`, *bus: mhi: ep: Add support for processing MHI
  endpoint interrupts*. It introduced the descriptor write, request, and
  free paths together. Ancestry checks place it in v5.19-rc1 and v5.19,
  outside v5.18, and in local `HEAD`. The first mainline release
  containing it was v5.19.
- **3.2 Record:** There is no `Fixes` trailer to follow. The independent
  blame result establishes that the introducing commit is in this
  checkout.
- **3.3 Record:** Recent file history includes `5993e10b82a4b` for async
  disconnect handling and `6f12862600bb7` for a device reference leak.
  The candidate changes neither path. Its original submission was a
  single patch.
- **3.4 Record:** Yuho Choi previously authored both `6f12862600bb7` in
  the endpoint and `0d5b9e66591d4` in the host driver. The listed MHI
  maintainer is Manivannan Sadhasivam, who reviewed this change. [MHI
  maintainers](/home/sasha/linux-cve/MAINTAINERS:17644)
- **3.5 Record:** No prerequisite was identified. The local header
  defines the flag, the IRQ core implements it, and the local file
  matches the candidate’s entire preimage. The other registration fix
  found by function-name search, `27711860c54cc`, corrects a slab-cache
  pointer check.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID. It found only v1.
  The three-message thread contains the submission, the maintainer’s
  review, and his application acknowledgment. There was no objection,
  revision request, or stable nomination in the thread. [Submission](htt
  ps://lore.kernel.org/r/20260923235430.703236-1-oss.patchbox@gmail.com)
  · [Maintainer review](https://lore.kernel.org/r/higpepbcvcvrninh44qnsz
  4m25i6qbfi2ewf3r7diur6uj24wo@vwk66v6hqqoo)
- **4.2 Record:** Original recipients included MHI maintainer Manivannan
  Sadhasivam, designated reviewer Jeff Hugo, and the MHI, Linux ARM MSM,
  and Linux kernel lists. Manivannan supplied the review.
- **4.3 Record:** The commit link leads to the patch submission. Below
  the commit-message separator, the author reported compile testing on
  **x86-64 and arm64**, using defconfig plus `CONFIG_MHI_BUS_EP=m` and
  `W=1`. No independent hardware test, bug report, or affected-user
  count surfaced. [Original test statement](https://lore.kernel.org/r/20
  260923235430.703236-1-oss.patchbox@gmail.com)
- **4.4 Record:** The acknowledgment identifies the patch as `1/1`. An
  author-and-subsystem archive search returned the same thread. The
  maintainer’s later pull request independently describes the stale
  descriptor flag. [Acknowledgment](https://lore.kernel.org/r/1790422730
  52.239868.1261675349569927282.b4-ty@b4) · [MHI pull request](https://l
  ore.kernel.org/r/ctnmebhstfosmpc2togw2xeiqrcj2f2ffdmfqgragsuizlftmk@kr
  dvivv7lqjv)
- **4.5 Record:** Stable-archive searches by subject and by function
  plus flag found no matching discussion. A control query retrieved the
  v7.3.6 announcement from that archive. This establishes the search
  result, not the absence of every possible discussion.

### Phase 5 — Call paths

- **5.1 Record:** `mhi_ep_register_controller()` is the only modified
  function.
- **5.2 Record:** The sole in-tree direct caller found was
  `pci_epf_mhi_link_up()`. It registers the controller on PCI endpoint
  link-up. Link-down, controller deinitialization, unbind, and the bus-
  master-enable error path can unregister it. [Endpoint
  callbacks](/home/sasha/linux-cve/drivers/pci/endpoint/functions/pci-
  epf-mhi.c:779)
- **5.3 Record:** Registration initializes channels and work items,
  programs MMIO, allocates a controller ID, requests the IRQ, then
  creates the controller device. This ordering matters because device
  creation can still fail after IRQ acquisition. [Registration
  function](/home/sasha/linux-cve/drivers/bus/mhi/ep/main.c:1463)
- **5.4 Record:** On the Qualcomm path, the threaded controller IRQ
  reports link-up through `dw_pcie_ep_linkup()` and `pci_epc_linkup()`
  to the MHI callback. Bus-master enable subsequently calls
  `mhi_ep_power_up()`. This verifies hardware-event reachability. I
  found no direct unprivileged userspace trigger. [Qualcomm event
  handler](/home/sasha/linux-cve/drivers/pci/controller/dwc/pcie-qcom-
  ep.c:686) · [Endpoint dispatch](/home/sasha/linux-
  cve/drivers/pci/endpoint/pci-epc-core.c:881)
- **5.5 Record:** The doorbell request is the sole descriptor
  `IRQ_NOAUTOEN` write in MHI endpoint code. The MHI host code documents
  its separate shared-IRQ handling. The neighboring Qualcomm controller
  also sets `IRQ_NOAUTOEN` on its PERST IRQ, a different interrupt.
  [Host handling](/home/sasha/linux-cve/drivers/bus/mhi/host/init.c:210)
  · [PERST request](/home/sasha/linux-
  cve/drivers/pci/controller/dwc/pcie-qcom-ep.c:783)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138e`. The buggy write is present at line 1537. [Local
  source](/home/sasha/linux-cve/drivers/bus/mhi/ep/main.c:1537)
- **6.2 Record:** `git apply --check --index` passed. Applying the patch
  to a temporary copy produced `da498570113a3`, the exact upstream
  postimage. The patched composite `mhi_ep.o` compiled locally for
  x86-64 with `W=1`. No backport edits were necessary.
- **6.3 Record:** The local file blob is `db7ee6547eefa`, the exact
  upstream preimage. Inspection of MHI cleanup and generic IRQ teardown
  found no equivalent fix elsewhere in those paths.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in exposure. The change affects the MHI
  endpoint bus driver. The existing PCI endpoint function depends on
  `PCI_ENDPOINT && MHI_BUS_EP`; its ID table includes SA8775P, SDX55,
  and SM8450. [Kconfig](/home/sasha/linux-
  cve/drivers/pci/endpoint/functions/Kconfig:42) · [Function
  IDs](/home/sasha/linux-cve/drivers/pci/endpoint/functions/pci-epf-
  mhi.c:952)
- **7.2 Record:** The endpoint subsystem is actively maintained. Its
  recent history includes transfer, reference-counting, and state-lock
  fixes in 2026. Blame dates this particular IRQ setup to 2022.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is device- and configuration-specific. A
  subsequent IRQ consumer is affected only if it receives the same
  surviving descriptor and expects default automatic startup.
- **8.2 Record:** The stale bit is left by ordinary MHI teardown or by
  registration failure after the descriptor write. No race is required.
  MHI’s own next power-up explicitly enables its IRQ. How often a
  different consumer inherits this descriptor on deployed hardware is
  unverified.
- **8.3 Record:** **MEDIUM overall.** For a later consumer that relies
  on automatic startup, the IRQ request can succeed while interrupt
  delivery remains disabled. That is a functional device failure. The
  evidence does not establish a system crash, corruption, or security
  impact.
- **8.4 Record:** Benefit is meaningful within that narrow exposure.
  Risk is low because the patch preserves MHI’s startup timing, uses an
  existing IRQ facility, and changes one non-shared request. The balance
  favors backporting.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence in favor includes the verified persistent
  bit, the IRQ core’s startup decision, exact local applicability,
  maintainer review, and compile coverage. The limiting evidence is the
  lack of a documented hardware incident, a runtime test, or a measured
  frequency of descriptor reuse.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Both flag forms defer MHI
startup. Author-reported two-architecture compile tests and an
independent local object build passed. |
| Fixes a real bug | PASS | The driver writes descriptor state that
survives its ownership. |
| Important issue | PASS | A later default request can succeed with its
interrupt disabled. |
| Small and contained | PASS | One function, one hunk, `+2/−2`. |
| No new feature or API | PASS | Uses the existing `IRQF_NO_AUTOEN`
request flag. |
| Applies to this tree | PASS | Index applicability check, exact
postimage, and local compile succeeded. |

- **9.3 Record:** No exception category is needed. This is a driver
  correctness fix.
- **9.4 Record:** Take the upstream change unchanged for the checked-out
  v7.3.6 tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked repository root, `HEAD`, Makefile version, and matching
project-memory location. The project had no memory directory. A path-
limited subject lookup found the candidate on `origin/master`; the older
local `master` lookup returned no match. `git show` confirmed the body
and all trailers. |
| 2 | Read the full candidate diff and numstat, local registration and
unwind paths, the IRQ flag definitions, `request_threaded_irq()`,
`__setup_irq()`, `__free_irq()`, `free_irq()`, and `irq_shutdown()`.
These establish where each flag lives and which one survives teardown. |
| 3 | Ran line-range blame, inspected the introducing diff, and checked
ancestry against `HEAD` and release tags. Path-limited file, function,
and author histories identified the neighboring changes. Author-name
lookup found earlier MHI contributions under a different email. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes, then read all
three archived messages. An initial combined `-a -w` invocation was
rejected because the options are exclusive. Direct web access failed,
including HTTP 403 from `curl`. The configured Lore archive supplied the
thread and searches; direct `liblore` queries also recovered after a
standalone b4 cache-configuration error. Stable-specific queries
returned no matches, and the control query succeeded. |
| 5 | Semcode was unavailable. `git grep`, repository-wide C-source
search, and direct function reads established the caller, event
dispatch, power-up, teardown, and sibling IRQ patterns. |
| 6 | Verified tag and Makefile version, compared Git blob IDs, ran the
index apply check, applied the patch in a temporary directory, and built
the patched endpoint object. `file` identified an x86-64 relocatable
object. |
| 7 | Read `MAINTAINERS`, both relevant Kconfig entries, the endpoint ID
table, and the last 20 path-limited endpoint history entries. |
| 8 | Cross-checked request failure, post-request unwind, normal
unregister, explicit enable, and first-handler startup. **Unverified:**
hardware runtime behavior, a deployed second consumer, trigger
frequency, user count, and a direct unprivileged trigger. |
| 9 | Compared the findings against the checkout’s stable rules and each
requested criterion. The decision rests on the verified state leak and
startup semantics. |

**YES**

 drivers/bus/mhi/ep/main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/bus/mhi/ep/main.c b/drivers/bus/mhi/ep/main.c
index db7ee6547eefa..da498570113a3 100644
--- a/drivers/bus/mhi/ep/main.c
+++ b/drivers/bus/mhi/ep/main.c
@@ -1534,8 +1534,8 @@ int mhi_ep_register_controller(struct mhi_ep_cntrl *mhi_cntrl,
 
 	mhi_cntrl->index = ret;
 
-	irq_set_status_flags(mhi_cntrl->irq, IRQ_NOAUTOEN);
-	ret = request_irq(mhi_cntrl->irq, mhi_ep_irq, IRQF_TRIGGER_HIGH,
+	ret = request_irq(mhi_cntrl->irq, mhi_ep_irq,
+			  IRQF_TRIGGER_HIGH | IRQF_NO_AUTOEN,
 			  "doorbell_irq", mhi_cntrl);
 	if (ret) {
 		dev_err(mhi_cntrl->cntrl_dev, "Failed to request Doorbell IRQ\n");
-- 
2.53.0

