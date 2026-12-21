Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873620;
	b=INzXI7rK9stG1vnz5WN5+HxXQJv/juUJ2lHotRrD/jpzRv5AMvUPLY7Fv6qHkP9zoz5b
	 PxWkIPLdAkADJX4GigCA2D8kQxflnUIW9LPbQvE8K5oUjLQUH1sHv8aEgDSEtMjuBmHT4
	 tkwItPJd65aPCBb/PoHm22vux2PklPIy7hyzUJMgWfpJWZwiGaGaARkkD2YFUaZ1CCGq1
	 5oPAcIkDKjiPpHBuyzLBlVq3LV83TSMzV8Ty9tue/oYEaKDSbMbV0jWIg5LrVMmt+SDAH
	 9MV6/bDqWsBJUzX3JZrbxLTJVJkQ+mC8eS74T07MN6V2yvlCRkydcK3iY/pUyzqqskQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873620;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=wy3Pr9jUTSCv/XLCZQDBxncIFRBjHvlwepnr8RGJnm8=;
	b=Qb9CFbZy6/nVvvnb5O9WAMtnkFuWS92hzwk7803RFu+GB6yEoqq7SMe+YWvd1hEODOpZ
	 zZjSLgI1/wFcwXALlVEk6aj0GDiU00EtbHqCKjHuFya0lgjyC1SffkPiBTuEkKSNi3Hme
	 q4HGYGlRSHw2Kd/RricBvUEkxjjLYp2NnEx2CSJ29QCOekCbS1WYbNtN+Jkxi50Fdm0Fl
	 8O6FWYN/kMgIJLp0GYVta+noZMPPdggrM0qCCnTS0ivRJBO2qkttNWDP4gCXVtmQx5OL/
	 v9YO8sRHyNbwCAfzU70RTfkSz/TfImrqi4LeY+U+HtOBZ9fHXPK5yvt7v4GXgsL8s2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1pw8Kib;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4683F6099C1D;
	Mon, 21 Dec 2026 17:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1pw8Kib
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C91E81F000DA;
	Mon, 21 Dec 2026 17:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873619;
	bh=wy3Pr9jUTSCv/XLCZQDBxncIFRBjHvlwepnr8RGJnm8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L1pw8Kib6Ww/MF5nFNLeQbkztbVmfPoelme2RPiIoY76Hzz7xgXSdc5RYsJjtoY5b
	 3x3Hu9B/5ht3gy7mULsKoYN51jXN9ytIatN6dDlF0QQxqZnxAT4rtUmV0m7gHIwj2H
	 3UDCZl6WyXjtEWaOuT3zIZv3jD1uJVqiSLqavZysl+Ew0VYw3NrLKqSm1P5Jil/YTv
	 2f8YLI6EwFAj7mrMh7EwMZ4oHXzSKUYfOPm99XjBkCytZdLdaOMdHFRJx2cgZDkpCn
	 Af6je0D5FfDB1/Oaq/imHLhM8XKDhzTxidlbqjPHNQX944fWCeXE2IENwvL96XNBIY
	 xy0QT4gF190Uw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Moritz Hiller <m.hiller@pc-heini.de>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	axboe@fb.com,
	sagi@grimberg.me,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] nvme-pci: wait for MMIO to come back after resume from suspend
Date: Mon, 21 Dec 2026 11:52:24 -0500
Message-ID: <20261221171316.1184659-229-sashal@kernel.org>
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

From: Moritz Hiller <m.hiller@pc-heini.de>

[ Upstream commit b2e0423d643818158371825a998401cfd257c74d ]

On an ASUS ROG STRIX X570-F GAMING (BIOS 5044) with a Samsung 9100 PRO
attached directly to a CPU root port, the root NVMe drive sporadically
does not come back after resume from S3 (roughly 5-10% of resumes):

  nvme nvme0: Disabling device after reset failure: -19

The single readl() of CSTS in nvme_pci_enable() returns all-ones about
200 ms after resume. At that point config space answers, the link is
up, the device is in D0 and there are no AER errors. The controller is
not dead, it just needs a few hundred milliseconds longer before its
MMIO space responds.

The platform apparently removes power from the device during S3 while
the PCI core still treats it as D3hot. pci_power_up() finds PMCSR
already in D0 and does not wait, and pci_bridge_wait_for_secondary_bus()
only runs after D3cold and only checks config space, so nothing waits
for MMIO to come back.

Move the CSTS check into a helper. If CSTS reads all-ones and the
controller was shut down for suspend (NVME_CC_SHN_NORMAL still set in
ctrl_config, the same test nvme_reset_work() uses), poll CSTS every
100 ms for up to 10 s while the device is still present. Controllers
that answer on the first read, probe and other resets are not affected.

Without the patch, 4 of 39 automated S3 cycles on the machine above
failed. With it, none of 45 failed (30 on a v7.3.4 based kernel, 15 on
v7.4-rc2), and whenever the wait triggered the controller answered
after 200-400 ms. This version has been running on the same machine
for several days of normal use: 9 resumes from S3, none failed, and
the wait triggered 4 times (200-400 ms).

The failure analysis, the code reading and this patch were done with
the help of an LLM assistant (Claude). I reviewed the change and ran
all tests on my hardware.

Link: https://lore.kernel.org/r/598ee2b4-32aa-4ad3-99c7-db7f9a7e7736@pc-heini.de
Signed-off-by: Moritz Hiller <m.hiller@pc-heini.de>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The 7.3 tree still fails a root NVMe on S3 resume when MMIO lags config
space. This wait belongs in that tree: it is the mainline fix, it is
small, and controllers that answer on the first CSTS read are unchanged.

This checkout is the 7.3 series (`git describe HEAD` is
`v7.3.6-9106-gd1461b6bd0c5b`, Makefile `7.3.6`). Upstream
`b2e0423d643818` is in v7.4 and is not in v7.3.10. v7.3.6 and v7.3.10
still give up on the first all-ones CSTS read in `nvme_pci_enable()`.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [nvme-pci] [wait] After S3, poll CSTS until MMIO
answers instead of disabling the controller on the first all-ones read.

**Step 1.2:** Record: No Fixes: tag (expected). No Reported-by tag; the
author is the reporter. Reviewed-by: Christoph Hellwig. Signed-off-by:
Moritz Hiller, Keith Busch. Link:
https://lore.kernel.org/r/598ee2b4-32aa-4ad3-99c7-db7f9a7e7736@pc-
heini.de. No Cc: stable (expected). No Tested-by tag; the body describes
the author’s own S3 runs.

**Step 1.3:** Record: On an ASUS ROG STRIX X570-F GAMING (BIOS 5044)
with a Samsung 9100 PRO on a CPU root port, the root NVMe is lost on
about 5–10% of S3 resumes. Symptom is `nvme nvme0: Disabling device
after reset failure: -19` (`-ENODEV`). About 200 ms after resume,
`readl(CSTS)` is all-ones while config space answers, the link is up,
the device is in D0, and there are no AER errors. `pci_power_up()` sees
PMCSR already in D0 and does not wait;
`pci_bridge_wait_for_secondary_bus()` runs only after D3cold and only
checks config space. Reproduced on a v7.3.4 kernel: 4 of 39 cycles
failed unpatched; 0 of 45 failed with the patch (200–400 ms when the
wait ran).

**Step 1.4:** Record: This is an explicit bug fix, not a cleanup. The
“wait” verb matches a missing timeout on resume.

## Phase 2: Diff analysis

**Step 2.1:** Record: `drivers/nvme/host/pci.c`, +37/−1. Adds
`<linux/delay.h>`, `nvme_pci_csts_readable()`, and replaces the one-shot
CSTS check in `nvme_pci_enable()`. Single-file, surgical.

**Step 2.2:** Record:
- Before: one `readl(CSTS) == -1` returns `-ENODEV` and the reset path
  disables the controller.
- After: that read lives in `nvme_pci_csts_readable()`. A non-all-ones
  read returns immediately. All-ones with `NVME_CC_SHN_NORMAL` clear
  (probe and ordinary resets) still fails immediately. All-ones with
  `NVME_CC_SHN_NORMAL` set polls every 100 ms for up to 10 s while
  `pci_device_is_present()` is true. The resume path is the one that
  changes; the fast path is the same read.

**Step 2.3:** Record: Hardware resume timing. After a suspend shutdown,
MMIO can lag config space. `NVME_CC_SHN_NORMAL` is the same bit
`nvme_reset_work()` already uses as `was_suspend`. It is set by
`nvme_disable_ctrl(..., shutdown=true)` and cleared only later when
`nvme_enable_ctrl()` rewrites `ctrl_config`. If CSTS is `0xffffffff`,
`nvme_pci_ctrl_is_dead()` treats CFS as set, so the resume reset skips
`nvme_disable_ctrl(false)` and leaves `NVME_CC_SHN_NORMAL` set for the
new helper. `-19` is `ENODEV` (`include/uapi/asm-generic/errno-base.h`).

**Step 2.4:** Record: The fix is obvious and minimal. Unaffected
controllers take the same first-read success path. A controller that
stays all-ones after a real shutdown now waits up to 10 s under
`shutdown_lock` before the existing failure path. `msleep` runs from
`nvme_probe` (process context, and the shutdown bit is clear so it does
not sleep) or `nvme_reset_work` (workqueue). `nvme_wait_ready()` already
sleeps in `nvme_dev_disable()` while that mutex is held. No API or
structure change. Regression risk is a longer failed resume, bounded at
10 s, and only when the device is still present and was shut down for
suspend.

## Phase 3: Git history

**Step 3.1:** Record: On v7.3.10, `if (readl(dev->bar + NVME_REG_CSTS)
== -1)` is from `7a67cbea653e44` (Christoph Hellwig, 2015-11-20).
`was_suspend` is from `a98e58e54fbd0c` (Scott Bauer, 2017-02-03). Both
are in this tree. The debug string was added later by `78723fe309f189`
and is also present.

**Step 3.2:** Record: No Fixes: tag. The failing check has been in
`nvme_pci_enable()` since 2015, so there is no newer introducing commit
to require.

**Step 3.3:** Record: Upstream follow-ups through v7.4 only add
unrelated quirks (`13af0fe8022a9`, `ddd6548154167`). Nothing else
touches `nvme_pci_csts_readable()`. Standalone, not a series.

**Step 3.4:** Record: Moritz Hiller has this one NVMe commit. Christoph
Hellwig reviewed it. Keith Busch applied it to `nvme-7.4` as
`b2e0423d643818` (committer date 2026-11-30). It is in v7.4
(`v7.4-rc1-118`).

**Step 3.5:** Record: No prerequisite commit. `pci_device_is_present()`,
`NVME_CC_SHN_NORMAL`, `ctrl_config`, and the CSTS read all exist on
v7.3.6. The parent of the change in this checkout still has the one-shot
`readl(...) == -1` check and the `was_suspend` test. Patch-id of
upstream and of this tree’s copy match
(`93626acfb313e0a304f52385f689cce58600226d`).

## Phase 4: Mailing list

**Step 4.1:** Record: `b4 dig -c b2e0423d643818` found the bug report
and the patch. Bug report (2026-11-15):
https://patch.msgid.link/598ee2b4-32aa-4ad3-99c7-db7f9a7e7736@pc-
heini.de. Patch (2026-11-27):
https://patch.msgid.link/20261127104637.219891-1-m.hiller@pc-heini.de.
Hellwig asked that the first CSTS read move into the helper; the
submitted patch does that. Hellwig: “Looks good,” Reviewed-by. Keith:
“Thanks, applied to nvme-7.4.” Bjorn Helgaas replied after it was
merged: the behavior resembles `pci_suspend_retains_context()`, the PCIe
spec does not require extra MMIO delay after
`pci_bridge_wait_for_secondary_bus()`, and `PCI_POSSIBLE_ERROR()` would
be clearer than `!= -1`. That is a style note on top of the existing `==
-1` pattern. No NAK. No newer unapplied revision. No Cc: stable in the
thread.

**Step 4.2:** Record: Recipients included Keith Busch, Jens Axboe,
Christoph Hellwig, Sagi Grimberg, Bjorn Helgaas, Rafael J. Wysocki,
linux-nvme, linux-pci, and linux-pm.

**Step 4.3:** Record: One reporter, same machine, root NVMe gone on
resume, captured via netconsole because the root filesystem disappears.
Automated runs: 4/39 failed unpatched, 0/45 with the patch. The author
says the same slot misbehaved for about a year, possibly with the
previous SSD. Severity from the reporter: the machine loses its root
disk.

**Step 4.4:** Record: One patch, not a multi-patch series. The proof-of-
concept in the bug report was rewritten into the committed helper.

**Step 4.5:** Record: lore.kernel.org returned 403 to both WebFetch and
curl, so a stable-list search could not be read. The retrieved thread
has no stable nomination and no reason to keep it out.

## Phase 5: Code paths

**Step 5.1:** Record: `nvme_pci_csts_readable()` added;
`nvme_pci_enable()` modified. No semcode tools in this session; callers
come from git grep.

**Step 5.2:** Record: `nvme_pci_enable()` has two callers, both in
`drivers/nvme/host/pci.c`: `nvme_reset_work()` (resume, hibernate
thaw/restore, and other resets) and `nvme_probe()`. Resume reaches it
from `nvme_resume()` / `nvme_simple_resume()` via
`nvme_try_sched_reset()`.

**Step 5.3:** Record: The helper uses `readl`, `pci_device_is_present`,
`msleep`, and `dev_warn`. `nvme_suspend()` calls
`nvme_disable_prepare_reset(ndev, true)` when the platform does not
retain context, which sets `NVME_CC_SHN_NORMAL`.

**Step 5.4:** Record: A user-triggered S3 suspend of an NVMe system disk
reaches this path. Probe does not sleep: `ctrl_config` does not have
`NVME_CC_SHN_NORMAL` yet, so an all-ones read still returns false
immediately.

**Step 5.5:** Record: The driver already treats CSTS `== -1` as “device
not there” in `nvme_pci_enable()`. No sibling copy of this resume wait
was added elsewhere through v7.4.

## Phase 6: This tree

**Step 6.1:** Record: The buggy one-shot check is in v7.3.6
(`drivers/nvme/host/pci.c` around line 3220) and in v7.3.10 (line 3224),
with the same `was_suspend` test. Upstream `b2e0423d643818` is not an
ancestor of v7.3.10. The all-ones failure path dates from 2015, well
before 7.3.

**Step 6.2:** Record: Clean apply. The change is the same 37-line diff
as mainline, and every symbol it uses is already in v7.3.6, including
`pci_suspend_retains_context()` on the suspend path that forces a full
shutdown.

**Step 6.3:** Record: No other fix for this CSTS resume failure is in
v7.3.10 or in this checkout’s pre-change code.

## Phase 7: Subsystem

**Step 7.1:** Record: NVMe PCI driver (`drivers/nvme/host/pci.c`).
Important: it is the driver for the system disk on a large share of
machines. Criticality: IMPORTANT.

**Step 7.2:** Record: The file is actively maintained (quirks and
suspend fixes through 7.3 and 7.4). The failing check itself is old.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific and platform-specific. Any NVMe
that was shut down for suspend and whose MMIO returns all-ones while
config space is already live. Reported on one X570 board and a Samsung
9100 PRO; the author suspects the slot, not only that SSD. Everyone else
takes the original single read.

**Step 8.2:** Record: S3 resume, and the same shutdown bit on hibernate
thaw/restore. About 5–10% of resumes on the reported machine. Not a
privilege boundary; it is ordinary system suspend. When it hits the root
disk, userspace is gone.

**Step 8.3:** Record: Controller disabled, namespaces marked dead, root
filesystem lost. Failure mode is loss of the system disk after resume.
Severity: HIGH.

**Step 8.4:** Record: Benefit is high for affected machines (resume
works instead of dropping the root NVMe) and zero on the common path.
Risk is low: one file, under 100 lines, maintainer-reviewed, hardware-
tested, and the only new delay is on the path that already failed the
device.

## Phase 9: Synthesis

**Step 9.1:** Record:
- For: Real, repeated loss of the root NVMe after S3; reproduced on
  v7.3.4; fix tested across 45 cycles plus normal use; reviewed by
  Hellwig and applied by Busch; in mainline v7.4; fast path unchanged;
  code and the shutdown-bit test are in this 7.3 tree; patch matches
  upstream and applies as-is.
- Against: One public reporter; a dead controller after shutdown now
  takes up to 10 s to fail; the wait holds `shutdown_lock`; Bjorn would
  prefer `PCI_POSSIBLE_ERROR()` and wondered whether PCI core should
  wait instead. No PCI-core replacement exists. The 10 s bound only runs
  when the alternative is disabling the device.
- Unresolved: The stable mailing list could not be fetched (lore 403).
  Nothing in the nvme/pci/pm thread argues against backporting.

**Step 9.2:** Stable rules in this tree:
1. Obviously correct and tested? PASS. Maintainer review, and the
   author’s before/after S3 counts.
2. Fixes a real bug that affects users? PASS. Root NVMe disabled after
   resume (`-ENODEV`).
3. Important (hardware quirk / device lost)? PASS. Severity HIGH. The
   local rules list a hardware quirk as stable material.
4. Small and contained? PASS. 37 lines, one file, under the 100-line
   rule.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. Same CSTS check and `NVME_CC_SHN_NORMAL`
   test as v7.3.6 and v7.3.10; identical patch-id to mainline.

**Step 9.3:** Record: This is a hardware resume workaround in an
existing driver. It is not a new device ID, a new driver, or a userspace
API.

**Step 9.4:** The 7.3 driver declares a live controller dead when MMIO
is merely late after S3. The mainline fix waits only in that shutdown
case, leaves every other enable path alone, and is already proven on a
v7.3.4 kernel. It should be backported here.

Verification:
- [Phase 1] Parsed the message: ASUS X570-F + Samsung 9100 PRO,
  `Disabling device after reset failure: -19`, 4/39 vs 0/45, Reviewed-by
  Hellwig, Link to the bug report.
- [Phase 2] Diff is `drivers/nvme/host/pci.c` +37/−1: helper polls CSTS
  only when `NVME_CC_SHN_NORMAL` is set.
- [Phase 2] `ENODEV` is 19 in `include/uapi/asm-generic/errno-base.h`.
  `nvme_disable_ctrl()` sets `NVME_CC_SHN_NORMAL` only for shutdown.
  `nvme_reset_work()` reads that bit before `nvme_pci_enable()`.
- [Phase 3] `git blame` on v7.3.10: CSTS `== -1` from `7a67cbea653e44`
  (2015); `was_suspend` from `a98e58e54fbd0c` (2017).
- [Phase 3] `git merge-base --is-ancestor b2e0423d643818 v7.4`
  succeeded; the same check against `v7.3.10` and `v7.4-rc2` did not.
  `git describe` of that commit is `v7.4-rc1-118-gb2e0423d64381`.
- [Phase 3] `git log -S nvme_pci_csts_readable b2e0423d643818..v7.4` is
  empty. Patch-ids of upstream and the local copy match.
- [Phase 4] `b4 dig -c b2e0423d643818` saved the thread to `/tmp/nvme-
  mmio.mbox`. Hellwig requested the helper shape, then sent Reviewed-by.
  Keith applied `b2e0423d643818`. Bjorn’s post-merge note suggests
  `PCI_POSSIBLE_ERROR()` (`include/linux/pci.h`).
- [Phase 4] WebFetch and curl to lore.kernel.org returned 403. Stable-
  list discussion was not readable.
- [Phase 5] `nvme_pci_enable()` callers are `nvme_reset_work()` and
  `nvme_probe()` only. Suspend uses `nvme_disable_prepare_reset(ndev,
  true)` when context is not retained.
- [Phase 6] `git describe HEAD` is `v7.3.6-9106-gd1461b6bd0c5b`.
  Makefile is 7.3.6. v7.3.6 line 3220 and v7.3.10 line 3224 are the one-
  shot CSTS failure. The pre-change file in this checkout has that same
  check.
- [Phase 8] Reset failure warns `Disabling device after reset failure`
  and moves the controller to `NVME_CTRL_DEAD`.
- UNVERIFIED: Whether anyone discussed this on the stable list (lore
  returned 403). That gap does not change the code or the test results.

**YES**

 drivers/nvme/host/pci.c | 38 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index d09d1380cefcb..422fa787decc3 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -9,6 +9,7 @@
 #include <linux/blkdev.h>
 #include <linux/blk-mq-dma.h>
 #include <linux/blk-integrity.h>
+#include <linux/delay.h>
 #include <linux/dmi.h>
 #include <linux/init.h>
 #include <linux/interrupt.h>
@@ -3210,6 +3211,41 @@ static bool nvme_pci_update_nr_queues(struct nvme_dev *dev)
 	return true;
 }
 
+/*
+ * A controller that was shut down for suspend may have lost power while the
+ * PCI core still treats it as D3hot, so nothing waited for it to come back.
+ * Config space can already answer while MMIO still reads all-ones. Give such
+ * a controller some time instead of declaring it dead on the first read.
+ */
+#define NVME_RESUME_MMIO_TIMEOUT_MS	10000
+#define NVME_RESUME_MMIO_POLL_MS	100
+
+static bool nvme_pci_csts_readable(struct nvme_dev *dev)
+{
+	struct pci_dev *pdev = to_pci_dev(dev->dev);
+	unsigned int waited = 0;
+
+	if (readl(dev->bar + NVME_REG_CSTS) != -1)
+		return true;
+
+	/* Same test nvme_reset_work() uses to detect a resume. */
+	if (!(dev->ctrl.ctrl_config & NVME_CC_SHN_NORMAL))
+		return false;
+
+	while (waited < NVME_RESUME_MMIO_TIMEOUT_MS &&
+	       pci_device_is_present(pdev)) {
+		msleep(NVME_RESUME_MMIO_POLL_MS);
+		waited += NVME_RESUME_MMIO_POLL_MS;
+		if (readl(dev->bar + NVME_REG_CSTS) != -1) {
+			dev_warn(dev->ctrl.device,
+				 "CSTS read all-ones after resume, controller ready after %u ms\n",
+				 waited);
+			return true;
+		}
+	}
+	return false;
+}
+
 static int nvme_pci_enable(struct nvme_dev *dev)
 {
 	int result = -ENOMEM;
@@ -3221,7 +3257,7 @@ static int nvme_pci_enable(struct nvme_dev *dev)
 
 	pci_set_master(pdev);
 
-	if (readl(dev->bar + NVME_REG_CSTS) == -1) {
+	if (!nvme_pci_csts_readable(dev)) {
 		dev_dbg(dev->ctrl.device, "reading CSTS register failed\n");
 		result = -ENODEV;
 		goto disable;
-- 
2.53.0

