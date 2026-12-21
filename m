Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875208;
	b=G2TojJYO+INJUfiByCAS/ib1K8OEqxyKn6XIep5trk5QFHIOtw+VCp1fWQQCq+cpAbSL
	 IHPZx5rm+Lz31SDYeMHqkeaA5WR9iin0icf1m4tEfktdiFNhVRW5Ozfe/j5MrjbOhnBWN
	 NMnyiZGI/lHVNKd7I/dlb0P6aSE4kHtW7IVI9Odo7lhtOFYXu1OyX/3V6mGWNIf1ha8Ik
	 QkvCRr/ve4R2Vuy4BTwKwse8Xs8r2foSA2J59P0JBKf+zjW0Zug6PAs/a+KOxEWe6MloY
	 bQoyIuvcbXHEO+ZxZMb3tbw1016fZBjJFSihsRP4hOBoOJxby0Sxp0I44C8i/51CAsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875208;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=xdqj6B+sJ1B+fpULCfgibALsH5vi1vjTsI0r/FStAP8=;
	b=oK9+T8LV+oW4Hgj38NeE09wDtwS/9Eb3TMQ8pbt+64gQnz9Z9YyxJ9yWlG23wxpfBcit
	 2qfQT/oyaiVl7SmwZIPzEFQmcEqQWwDdDKp3V6ux+J7YesqnMNn2AaxY1ejuvHzaeNHTU
	 xFJXc/jRssbSfVYwpvN7WuSvyHX+xd81AsMTkAJnNY1mPv8jpENBuTxIuqh/zPzgKHZeb
	 HT7xxw3CrwL6gi9o+BJiaTYHHgOTh7DtSbBXo3g0BtTJq04b/C5tHPhLDu5O1BV9yocdu
	 59iyfG1aI8hVWQJYRZw6c+Ljf+MoqbwZS4pe2pSLLfWxTJab8qybZSl2WvIEoh+PALw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmzrwB9D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C7D60D0E1E;
	Mon, 21 Dec 2026 17:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmzrwB9D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7ACB1F000DA;
	Mon, 21 Dec 2026 17:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875208;
	bh=xdqj6B+sJ1B+fpULCfgibALsH5vi1vjTsI0r/FStAP8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gmzrwB9D8L+VQEHsaXO1iqrgEP9CH4xUXKe3PTRD4XHY7hnXXn6DIep9mYGaqWEL5
	 8ztNrKBtZmLCCw/T+bh6oZaci1nxJ4yjKoSohXdKaj6JkinZYJXafE7UaW4iGZX8VD
	 xVBDCCd1JwUiz6gSurQoQUx9sqKdReiq3AQ+G7MJpJET12EAmSQZnS7nJWT6lDvbeB
	 NhFQ+K68GyvkHgvBFOtRRqNFyVmg7wckZeNmIklkIAEzIGJdRAvKnW8Vzt480JyyBP
	 DjrkHm4g7mT7rK41GWGaskP2WRFCIVrWMnpci+Jvx9/4foaenqAcUbMSTNRHOUBZg5
	 /410KFu8eS2MQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Vidya Sagar <vidyas@nvidia.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	bhelgaas@google.com,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] PCI/MSI: Skip MSI/MSI-X programming while the channel is offline
Date: Mon, 21 Dec 2026 12:06:54 -0500
Message-ID: <20261221171316.1184659-1099-sashal@kernel.org>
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

From: Vidya Sagar <vidyas@nvidia.com>

[ Upstream commit 2e2f69fc8ae2b280e1c5e01d876c17bc06dbe23f ]

The MSI-X Table lives in device MMIO space behind a BAR and the MSI Mask
register in Configuration Space, so neither is reachable while the Link is
down. While a Downstream Port has the Link contained by DPC it completes
these accesses with Unsupported Request, and reads return all ones.

If the upstream Root Port implements the RP Extensions for DPC, it
additionally reports that UR completion as an RP PIO error and triggers a
second containment event, this time at the Root Port, which contains every
device below it. So a contained Link on one Downstream Port turns into a
far wider outage that takes down unrelated devices.

pci_free_irq_vectors() is called from driver error_detected() and
prepare-for-reset callbacks, i.e. while the Link is contained and before
the reset and the pci_restore_state() that follows it, and it masks every
descriptor. Skip the programming when pci_channel_offline(), which also
covers surprise removal. The msix_ctrl and msi_mask caches are still
updated, so the restore paths replay the intended state once the Link is
back up, and report_slot_reset() clears the offline state before the driver
callback runs, so recovery is unaffected.  pci_msix_write_tph_tag() flushes
its Vector Control update with an unconditional read, so return -EIO there
rather than issue it for a write that was skipped; the caller disables TPH
in response. error_state is only set once containment has occurred, so this
covers the case where the kernel knows the Link is down; it is not mutual
exclusion against a containment event that begins concurrently.

This does not attempt to make every Configuration Space access safe while
the Link is contained.

Signed-off-by: Vidya Sagar <vidyas@nvidia.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20260909164908.2562818-1-vidyas@nvidia.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# PCI/MSI: Skip MSI/MSI-X programming while the channel is offline —
backport review for v7.3.6

The answer is YES: the patch fixes a real problem in error recovery, the
change is small, and it applies cleanly to this tree. The main thing to
know is that only bots reviewed it on the list, and Thomas Gleixner
applied it through `irq/core`, not as an urgent fix.

## Phase 1: Commit message forensics

**Step 1.1 Record:** Subsystem `PCI/MSI`. Action verb "Skip". It stops
MSI/MSI-X hardware programming while `pci_channel_offline()` is true,
which means a DPC-contained link or a surprise-removed device.

**Step 1.2 Record:** Tags:
- Signed-off-by: Vidya Sagar (NVIDIA, the author).
- Signed-off-by: Thomas Gleixner (irq/MSI maintainer, who applied it).
- Link: patch.msgid.link/20260909164908.2562818-1-vidyas@nvidia.com.
- No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Acked-by: or Cc:
  stable.

**Step 1.3 Record:**
- **Bug:** a driver's `error_detected()` callback runs while a
  Downstream Port has its link contained by DPC. It calls
  `pci_free_irq_vectors()`, which masks every MSI-X vector: an MMIO
  write plus a non-posted flush `readl()`, or an MSI mask config write.
- **What the DSP does:** it completes these accesses with Unsupported
  Request (UR).
- **Escalation:** if the Root Port implements the DPC RP extensions, it
  reports that UR as an RP PIO error. That triggers a second containment
  at the Root Port, which takes down every device below it.
- **Symptom:** a single-port error becomes a Root Port-wide outage that
  hits unrelated devices.
- The patch also covers surprise removal, since `perm_failure` makes
  `pci_channel_offline()` true.

**Step 1.4 Record:** This is a bug fix in error-containment and recovery
behaviour. It is not a cleanup or a feature.

## Phase 2: Diff analysis

**Step 2.1 Record:** `msi.c` +13/-2 and `msi.h` +8, 21 insertions in
total. Functions touched:
- `pci_msi_update_mask()`
- `__pci_write_msi_msg()`
- `pci_msix_write_tph_tag()`
- `pci_msix_write_vector_ctrl()`
- `pci_msix_mask()`

It is a surgical change inside one subsystem.

**Step 2.2 Record:**
- `pci_msi_update_mask()`: the cached mask is always updated; the config
  write is skipped when offline.
- `__pci_write_msi_msg()`: the existing guard was
  `pci_dev_is_disconnected()`. It becomes `pci_channel_offline()`, which
  covers that case and frozen as well. `entry->msg` is still cached.
- `pci_msix_write_vector_ctrl()`: returns early when offline.
- `pci_msix_mask()`: updates `msix_ctrl`, then skips both the write and
  the flush `readl` when offline.
- `pci_msix_write_tph_tag()`: returns -EIO when offline, checked under
  `irq_desc->lock`. In this tree the caller `pcie_tph_set_st_entry()`
  disables TPH on error (`drivers/pci/tph.c:325-335`).

**Step 2.3 Record:** Category is logic/correctness in error handling.
The kernel was touching hardware it already knew was unreachable, and
the non-posted read is what triggers the escalation.

**Step 2.4 Record:** The fix is minimal and correct by construction:
only hardware accesses are skipped, and the caches still record what was
intended.

Regression risk depends on whether anything restores MSI state while
`error_state` is still non-normal. I checked every recovery path:
- `report_slot_reset()` (`drivers/pci/pcie/err.c:156`) sets the state to
  normal before the driver's `slot_reset` runs.
- powerpc EEH sets normal before `slot_reset` (`eeh_driver.c:1033`), and
  `eeh_clear_pe_frozen_state` does so before `eeh_dev_restore_state`.
- s390 sets normal before `slot_reset` (`pci_event.c:188`).

One narrow window remains: on EEH and s390, MMIO is thawed during
`mmio_enabled` while the state is still frozen. A mask, unmask or
affinity change in that window would be cached but not written. If
recovery then ends without a reset, nothing replays it. I found no
driver that reprograms MSI in `mmio_enabled`, but this is a theoretical
risk.

## Phase 3: Git history

**Step 3.1 Record:** Blame shows the touched lines are long-standing:
- The `pci_msix_mask()` and `pci_msix_write_vector_ctrl()` helpers date
  from c93fd5266cff (2022, v6.2 era).
- The `pci_msi_update_mask()` write dates from 2021.
- The `__pci_write_msi_msg()` guard dates from 2008/2015.

The bug has existed for many releases.

**Step 3.2 Record:** Not applicable; there is no Fixes: tag.

**Step 3.3 Record:** Recent history of `drivers/pci/msi/` in this tree
(231c7a57d1930, 42ec65b46a4fc, 68ea85df15d11) contains no prerequisite.
Upstream it is a single standalone patch, landed between genirq typo
fixes in `irq/core`.

**Step 3.4 Record:** The author is a regular NVIDIA PCIe contributor
(Tegra/DPC), not the MSI maintainer. The maintainer applied it.

**Step 3.5 Record:** It only uses `pci_channel_offline()`
(`include/linux/pci.h:620`) and `msi_desc_to_pci_dev()`. `msi.h` already
includes `linux/pci.h` and `linux/msi.h`. No dependencies.

## Phase 4: Mailing list

**Step 4.1 Record:** `b4 dig -a` found V1 (2026-08-18) through V4
(2026-09-09); the applied version is V4. The tip-bot `irq/core`
notification is dated 2026-10-15. Upstream it is 2e2f69fc8ae2b, first in
v7.4-rc1.

How the patch changed across versions:
- V2 added `-EIO` in the TPH path.
- V3 moved that check under `irq_desc->lock`.
- V4 switched to `pci_channel_offline()` and added the MSI mask path.

All three changes came from sashiko-bot findings. The bot found no
issues in V4.

**Step 4.2 Record:** No human Reviewed-by or Acked-by. The author pinged
on 2026-09-30, and Thomas Gleixner applied it.

**Step 4.3 Record:** No public bug report. The author's V1 reply
describes the scenario from the code paths.

**Step 4.4 Record:** Standalone, not part of a series.

**Step 4.5 Record:** A `lei` search shows no mention of stable@ and no
stable nomination.

## Phase 5: Semantic analysis

**Step 5.1 Record:** The five functions listed in Step 2.1.

**Step 5.2 Record:**
- `pci_msix_mask()` and `pci_msi_update_mask()` are reached from
  `pci_msi_mask_irq()` (the irqchip callback), from
  `pci_msix_shutdown()`/`pci_msi_shutdown()` via
  `pci_free_irq_vectors()`, and from the restore paths.
- `__pci_write_msi_msg()` is reached from irq domain activate/deactivate
  and affinity changes.

**Step 5.4 Record:** A concrete, common trigger exists in this tree:
1. `nvme_error_detected(frozen)` (`drivers/nvme/host/pci.c` ~4071-4078)
2. → `nvme_dev_disable()`
3. → `pci_free_irq_vectors()` (`pci.c:3341`)
4. → MSI-X mask plus `readl` against the contained link.

So any NVMe drive behind a DPC-capable switch port goes through this
path on containment.

**Step 5.5 Record:** The commit openly leaves other config accesses
unguarded, for example `pci_msix_clear_and_set_ctrl`. So it is a
targeted fix, not a complete one.

## Phase 6: This tree (v7.3.6)

**Step 6.1 Record:** All the touched code exists verbatim; I checked
`msi.c:124-138`, `246-262`, `948-984` and `msi.h:36-56`.

**Step 6.2 Record:** `git apply --check` of the upstream patch succeeds
cleanly.

**Step 6.3 Record:** No equivalent fix is present in this tree.

## Phase 7: Subsystem

**Step 7.1 Record:** PCI MSI core plus AER/DPC recovery. This is
IMPORTANT to CORE for server platforms.

**Step 7.2 Record:** Moderately active and mature code.

## Phase 8: Impact and risk

**Step 8.1 Record:**
- **Who is affected:** systems with DPC on switch Downstream Ports and
  Root Ports that implement the RP PIO extensions (server and
  Grace/Tegra-class platforms), plus surprise-removal on any platform.
- **Trigger:** any DPC containment where the driver tears down
  interrupts in `error_detected`, NVMe being the common case. It is
  hardware-error driven, not something an unprivileged user can trigger
  directly.
- **Failure mode:** escalation to Root Port containment takes down every
  unrelated device below the Root Port. That means lost I/O and devices
  that may not come back. Severity is HIGH (availability, possibly data
  loss on the bystander devices).

**Step 8.4 Record:**
- **Benefit:** medium-high on affected platforms.
- **Risk:** low. The change is 21 lines, only skips hardware access
  while the device is already known to be unreachable, keeps the caches,
  and recovery restores happen after the state returns to normal.

## Phase 9: Synthesis

**For backporting:**
- It fixes a real escalation that turns one port's error into an outage
  under the whole Root Port, through a common driver path (NVMe).
- Small and self-contained, applies cleanly, no new API.
- The maintainer applied it, and it has been in mainline since v7.4-rc1
  with no follow-up fixes up to v7.4-rc5.
- The recovery restore paths are verified unaffected.

**Against:**
- Not tagged for stable, and routed through `irq/core`.
- No human review tags.
- Only a partial fix: config accesses are not guarded.
- Theoretical divergence in the EEH/s390 `mmio_enabled` window.

**Unresolved:** whether real platforms leave Cfg UR unmasked in RP PIO,
which would mean the remaining config accesses still escalate.

**Stable rules checklist:**
1. Obviously correct: PASS. Restore ordering is verified on every path.
2. Real bug: PASS. The cascading containment is concrete, and the NVMe
   path is verified.
3. Important: PASS. A multi-device outage on error recovery.
4. Small: PASS. 21 lines in 2 files.
5. No new features: PASS.
6. Applies to this tree: PASS. Clean `git apply --check`.

**Exception category:** none applies.

## Verification
- [Phase 1] Read the full upstream commit 2e2f69fc8ae2b in ~/linux.
  Tags: only the two SoBs and Link.
- [Phase 2] Compared the diff hunks against this tree's `msi.c` and
  `msi.h`; the code is identical.
- [Phase 2] `drivers/pci/tph.c:325-335`: `pcie_tph_set_st_entry()` calls
  `pcie_disable_tph()` on error.
- [Phase 2] Recovery paths: `report_slot_reset()` and `report_resume()`
  set the normal io_state before the callbacks (`err.c:156,175`). EEH
  `eeh_set_channel_state(normal)` precedes `slot_reset`
  (`eeh_driver.c:1033`), and `eeh_pe_state_clear(ISOLATED)` resets
  `error_state` before `eeh_dev_restore_state`. s390 sets normal before
  `slot_reset` (`pci_event.c:188`).
- [Phase 2] `__pci_restore_msi_state()` and `__pci_restore_msix_state()`
  replay `entry->msg`, `msi_mask` and `msix_ctrl` from the caches.
- [Phase 3] `git blame`: helpers from c93fd5266cff (2022), the mask
  write from 2021, the write-msg guard from 2008/2015.
- [Phase 3] `git describe --contains` shows the upstream commit is in
  the `pm-7.4-rc1-2` lineage (merged for v7.4-rc1). `git log
  v7.3..v7.4-rc5 -- drivers/pci/msi drivers/pci/tph.c` shows no follow-
  up fixes.
- [Phase 4] `b4 dig -a`: V1 through V4, V4 applied. The mbox shows only
  sashiko-bot reviews plus author replies, and the tip-bot `irq/core`
  notification.
- [Phase 4] `lei` query: no stable@ discussion.
- [Phase 5] `nvme_error_detected(frozen)` → `nvme_dev_disable()` →
  `pci_free_irq_vectors()` (`drivers/nvme/host/pci.c:3341`).
- [Phase 6] `git describe`: v7.3.6. `git apply --check` is clean.
  `msi.h` includes `linux/pci.h`.
- UNVERIFIED: real-world reproduction on specific hardware, and whether
  RP PIO Cfg-UR masking on deployed platforms makes this partial fix
  enough on its own.
- UNVERIFIED: whether any driver reprograms MSI during `mmio_enabled` on
  EEH/s390. I found none, but did not do an exhaustive audit.

**YES**

 drivers/pci/msi/msi.c | 15 +++++++++++++--
 drivers/pci/msi/msi.h |  8 ++++++++
 2 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/msi/msi.c b/drivers/pci/msi/msi.c
index 80a9db417dc87..8a0133a6a2863 100644
--- a/drivers/pci/msi/msi.c
+++ b/drivers/pci/msi/msi.c
@@ -133,7 +133,9 @@ void pci_msi_update_mask(struct msi_desc *desc, u32 clear, u32 set)
 	raw_spin_lock_irqsave(lock, flags);
 	desc->pci.msi_mask &= ~clear;
 	desc->pci.msi_mask |= set;
-	pci_write_config_dword(dev, desc->pci.mask_pos, desc->pci.msi_mask);
+	/* Cached either way, for __pci_restore_msi_state() to replay */
+	if (!pci_channel_offline(dev))
+		pci_write_config_dword(dev, desc->pci.mask_pos, desc->pci.msi_mask);
 	raw_spin_unlock_irqrestore(lock, flags);
 }
 
@@ -249,7 +251,7 @@ void __pci_write_msi_msg(struct msi_desc *entry, struct msi_msg *msg)
 {
 	struct pci_dev *dev = msi_desc_to_pci_dev(entry);
 
-	if (dev->current_state != PCI_D0 || pci_dev_is_disconnected(dev)) {
+	if (dev->current_state != PCI_D0 || pci_channel_offline(dev)) {
 		/* Don't touch the hardware now */
 	} else if (entry->pci.msi_attrib.is_msix) {
 		pci_write_msg_msix(entry, msg);
@@ -976,6 +978,15 @@ int pci_msix_write_tph_tag(struct pci_dev *pdev, unsigned int index, u16 tag)
 	if (!msi_desc || msi_desc->pci.msi_attrib.is_virtual)
 		return -ENXIO;
 
+	/*
+	 * The tag update below is a write to the MSI-X Table followed by a
+	 * flush read, neither of which can be completed while the Link is
+	 * down. Check as late as possible, as the Link can go down at any
+	 * point. Let the caller disable TPH.
+	 */
+	if (pci_channel_offline(pdev))
+		return -EIO;
+
 	FIELD_MODIFY(PCI_MSIX_ENTRY_CTRL_ST, &msi_desc->pci.msix_ctrl, tag);
 	pci_msix_write_vector_ctrl(msi_desc, msi_desc->pci.msix_ctrl);
 	/* Flush the write */
diff --git a/drivers/pci/msi/msi.h b/drivers/pci/msi/msi.h
index 0b420b319f50f..f987cf897264e 100644
--- a/drivers/pci/msi/msi.h
+++ b/drivers/pci/msi/msi.h
@@ -36,6 +36,10 @@ static inline void pci_msix_write_vector_ctrl(struct msi_desc *desc, u32 ctrl)
 {
 	void __iomem *desc_addr = pci_msix_desc_addr(desc);
 
+	/* The Table is unreachable while the Link is down */
+	if (pci_channel_offline(msi_desc_to_pci_dev(desc)))
+		return;
+
 	if (desc->pci.msi_attrib.can_mask)
 		writel(ctrl, desc_addr + PCI_MSIX_ENTRY_VECTOR_CTRL);
 }
@@ -43,6 +47,10 @@ static inline void pci_msix_write_vector_ctrl(struct msi_desc *desc, u32 ctrl)
 static inline void pci_msix_mask(struct msi_desc *desc)
 {
 	desc->pci.msix_ctrl |= PCI_MSIX_ENTRY_CTRL_MASKBIT;
+
+	if (pci_channel_offline(msi_desc_to_pci_dev(desc)))
+		return;
+
 	pci_msix_write_vector_ctrl(desc, desc->pci.msix_ctrl);
 	/* Flush write to device */
 	readl(desc->pci.mask_base);
-- 
2.53.0

