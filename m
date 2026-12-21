Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874946;
	b=qpbKnwQ78tdWx1MvhcXY6PbC8cP2aD2u7KWj/DmAtptc8H6IVPYMZQ567qb2gGQicMlO
	 8qSJsuzPwPR2B1m4Ts7tyx3jyFavPHHYpr9EFO0qzErCjrDwF/7GYjmN8DgD2Sv6wM/qF
	 bSCPoz4Ql9se5tVWICkSnSNosqg0zLU2ooNahvgDXnfPJqh/qYqQqZG449o5NvUJiKEyZ
	 c6Q76H76zV54d1O8eFzQviPX8Ow1ECwCGvygrGoxTqJM94qKOT6c0O2832rX0uH/NGLDG
	 e4EpmjU50A2YFsNtXmVlLCbzZq6N6hj8LvIsJvJdsFTYgc2MLfzYgZWDEo0odFSIHnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874946;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=IBZM46xwM4AJLmJKfywOB9lY3cV8vDlcDSA1o1/fm1g=;
	b=mG9fUBg8c6vw6KPwvO6znWIa0ptD9i0t8KG+lpOIJWHzKBzbRZcXXHGRL3Csx6xM6XYU
	 +L9AUtMQVC9HI7rvo/tDHp8yCs4fhUEt7Lth94vxViD0h3eSh0+Wr09SuAt5OK4KyBwy2
	 mrDfEL4BFVIgdMdU0m+on4GfjIDp3fVm0riYfNPE9WB5f/AOVR/0I7pc+LhC+915ys7QY
	 /E643tuv6/1VVn+Rcj7+iQSGD0kyESO50XInPSRFhiEnMsf/J4WwqfznhbOt5BVLryd2r
	 91tzcnh580eb/GXeBqdHZHxqTTVjmiVmip0Pc4R2+ic2n0ygXz9x9ylaMAG8qu+eQfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7PIvg1N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D863F6085E15;
	Mon, 21 Dec 2026 17:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7PIvg1N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D4E91F000D9;
	Mon, 21 Dec 2026 17:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874946;
	bh=IBZM46xwM4AJLmJKfywOB9lY3cV8vDlcDSA1o1/fm1g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K7PIvg1NSwP0jQd6sjBxe2Dy5pKEHKFZEjOa/VySw+BEHmr6QbLnN23BqdJe1Ldor
	 ZXsrvLAd/wMhOHIVatLN3bTHbzeh9m9AKpv1lwBxfjPtWTzMqVhsWL6o7SfX5GIGn3
	 +Q16zw+Z5uOWlrPJSJMCZPiOFMvn45R5+igHoWP/rnBY338u53skOi49CtX5vW4Epa
	 /C12GOnRtGA8L43X74yS4d4cMfpbhnvR4Ptd/Qymjt/kF1M13V6W6N15BGe9rzamNG
	 fMAAcvaEnvebgVyzkT00DOd3p3KO6GapvAMMrXVDe7iUheMSNckp/QxnoKa6timP6T
	 oJgVGsMrDMznQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
	=?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Yishai Hadas <yishaih@nvidia.com>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Alex Williamson <alex@shazbot.org>,
	kvm@vger.kernel.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>,
	alex.williamson@redhat.com
Subject: [PATCH AUTOSEL 7.3] vfio/xe: Add CRI and NVL device IDs
Date: Mon, 21 Dec 2026 12:04:28 -0500
Message-ID: <20261221171316.1184659-953-sashal@kernel.org>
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

From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

[ Upstream commit 60519dd563d91369bfae59f37895459a542eff66 ]

Crescent Island (CRI), Nova Lake-S (NVL-S) and Nova Lake-P (NVL-P)
support SR-IOV in the Xe driver. Add their PCI IDs to the xe-vfio-pci
device table, so that the generated vfio_pci module aliases allow
userspace to select this variant driver for their VFs.

Also reordered the table entries.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Yishai Hadas <yishaih@nvidia.com>
Cc: Shameer Kolothum <skolothumtho@nvidia.com>
Cc: Kevin Tian <kevin.tian@intel.com>
Cc: Alex Williamson <alex@shazbot.org>
Cc: kvm@vger.kernel.org
Cc: intel-xe@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
Reviewed-by: Michał Winiarski <michal.winiarski@intel.com>
Link: https://lore.kernel.org/r/20261014131849.157593-2-satyanarayana.k.v.p@intel.com
Signed-off-by: Alex Williamson <alex@shazbot.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Recommendation: YES for 7.3.6.** This is a device-ID-only patch to a
driver that already exists here, and the xe PF driver in this tree
already marks all three platforms SR-IOV capable. Nothing else is needed
for it to apply and build.

## Phase 1: Commit message
- **1.1** Record: [vfio/xe] [add] adds the Crescent Island (CRI), Nova
  Lake-S (NVL-S) and Nova Lake-P (NVL-P) PCI IDs to the xe-vfio-pci
  variant driver table.
- **1.2** Record: tags are SoB from Satyanarayana K V P (Intel) and from
  Alex Williamson, the VFIO maintainer. Reviewed-by is Michał Winiarski,
  who wrote xe-vfio-pci. The Link: points at the lore submission. There
  are Cc's to the NVIDIA and Intel VFIO people, kvm and intel-xe. No
  Reported-by, Tested-by, Fixes or stable tag.
- **1.3** Record: these platforms already support SR-IOV in xe, but
  their VFs don't get the vfio_pci aliases. So userspace that picks a
  variant driver by modalias (libvirt managed hostdev, for example)
  can't select xe-vfio-pci for them. The fallback is plain vfio-pci,
  which has no VF live migration and no PF notification on VF reset. The
  table was also reordered.
- **1.4** Record: not a hidden bug fix. It is the standard "new device
  IDs for an existing driver" case.

## Phase 2: Diff
- **2.1** Record: one file, `drivers/vfio/pci/xe/main.c`, +4/-1. Only
  the `xe_vfio_pci_table[]` initializer changes. Surgical.
- **2.2** Record: before, the table held PTL, WCL and BMG. After, it
  holds BMG, CRI, NVLS, NVLP, PTL and WCL. BMG only moved. The only
  effect is new module aliases and new driver_override matches.
- **2.3** Record: category (h), hardware enablement through a device ID
  table.
- **2.4** Record: obviously correct, since all it does is expand macros
  that already exist. The new IDs can't affect any other device, so
  regression risk is close to zero.

## Phase 3: Git history
- **3.1** Record: the table came from 1f5556ec8b9ef ("vfio/xe: Add
  device specific vfio_pci driver variant…", merged through drm-
  next-2025-12-05). Its pre-image (PTL/WCL/BMG) is byte-identical in
  this tree. `has_sriov` was enabled for CRI in 5e0de2dfbc1bd (drm-
  next-2025-12-03) and for NVL-S/NVL-P in 86ebfbf1fb152 ("drm/xe/sriov:
  Mark NVL as SR-IOV capable", next-20260519). Both are present in
  7.3.6.
- **3.2** Record: no Fixes: tag. Not applicable.
- **3.3** Record: standalone, single patch (`[PATCH]`, not part of a
  series). The only post-v7.3 change in this tree under
  `drivers/vfio/pci/xe/` is 210156f67547a, which is unrelated.
- **3.4** Record: the author is an Intel xe SR-IOV contributor. The
  reviewer is the driver's author, and the maintainer applied it.
- **3.5** Record: there are no dependencies. `INTEL_CRI_IDS`,
  `INTEL_NVLS_IDS` and `INTEL_NVLP_IDS` exist in
  `include/drm/intel/pciids.h:891-918`. `git apply --check` succeeds
  with offset -1.

## Phase 4: Mailing list
- **4.1** Record: `b4 dig` by subject found no local commit, because the
  patch isn't in local master. I fetched the thread by message-id with
  `lei`. Alex replied "LGTM. Michał?", then Michał gave his Reviewed-by,
  then Alex wrote "Applied to vfio next branch for v7.4." There was one
  revision and no objections.
- **4.2** Record: the VFIO maintainer and the xe-vfio-pci author both
  reviewed it. kvm and intel-xe were Cc'd. Intel CI (BAT, FULL, KUnit)
  reported success.
- **4.3** Record: no bug report. This is enablement.
- **4.4** Record: standalone patch.
- **4.5** Record: there was no stable discussion in the thread.

## Phase 5: Code semantics
- **5.1** Record: no functions change. Only data changes.
- **5.2–5.4** Record: the table only matters to PCI matching and
  modalias generation. The VF probe path is `xe_vfio_pci_init_dev()` →
  `xe_vfio_pci_vf_init()`, which needs `xe_sriov_vfio_get_pf()`. VFs can
  only exist when the PF is bound to xe, so this can't put a device into
  a broken state. Migration is offered only when
  `xe_sriov_pf_migration_supported()` says so, and that check is generic
  (memirq), not tied to a platform list.
- **5.5** Record: in this tree the xe PF table (`xe_pci.c:532-537`)
  already lists all six platform families. This patch brings the vfio
  table in line with it.

## Phase 6: This tree
- **6.1** Record: the tree is v7.3.6. The variant driver, the ID macros
  and SR-IOV support for all three platforms are all present.
- **6.2** Record: the patch applies cleanly (offset -1).
- **6.3** Record: no earlier version of this change is present.

## Phase 7: Subsystem
- **7.1** Record: VFIO PCI variant driver for Intel GPUs. Peripheral: it
  only matters for Intel GPU SR-IOV virtualization.
- **7.2** Record: active driver, with several fixes since it was added.

## Phase 8: Impact and risk
- **8.1** Record: affects users of CRI, NVL-S or NVL-P who assign SR-IOV
  VFs to VMs.
- **8.2** Record: without the patch, these VFs fall back to generic
  vfio-pci and lose migration support. CRI and NVL-P still need
  `force_probe` for the PF in this tree, so in practice the main
  beneficiary is NVL-S.
- **8.3** Record: missing functionality, not a crash. Severity is
  moderate for the affected users.
- **8.4** Record: benefit is hardware enablement. Risk is very low (4
  table lines, no logic change).

## Phase 9: Synthesis
- **9.1** Evidence for: a pure device-ID addition to an existing driver.
  The PF side already supports these platforms here, the patch applies
  cleanly, and it was reviewed by the maintainer and the driver author.
  Evidence against: it is not a bug fix, the platforms are new, and two
  of them are still force-probe only. Unresolved: whether real users on
  7.3.y will run these platforms under VFIO.
- **9.2** Stable rules:
  1. Obviously correct and tested: PASS (trivial, Intel CI green).
  2. Fixes a real issue: PASS under the device-ID exception.
  3. Important issue: FAIL as a bug, but the exception covers it.
  4. Small: PASS (+4/-1).
  5. No new features or APIs: PASS (new IDs only).
  6. Applies to this tree: PASS.
- **9.3** Record: exception category is "new device IDs for an existing
  driver".
- **9.4** Decision: YES.

## Verification
- [Phase 1] Parsed the tags: Reviewed-by from Michał Winiarski, SoB from
  Alex Williamson, Link: to lore. No Fixes, Reported-by or stable tag.
- [Phase 2] Diff touches only `xe_vfio_pci_table[]` (+4/-1).
- [Phase 3] `git describe HEAD` gives v7.3.6. `git blame` on `xe_pci.c`
  puts SR-IOV for CRI at 5e0de2dfbc1bd and for NVL at 86ebfbf1fb152,
  both in this tree. The variant driver is 1f5556ec8b9ef, with the same
  PTL/WCL/BMG table.
- [Phase 3] `grep pciids.h`: all three new ID macros exist (lines 891,
  901, 909).
- [Phase 4] Read the thread via `lei q
  m:20261014131849.157593-2-satyanarayana.k.v.p@intel.com`: Alex LGTM,
  Michał R-b, "Applied to vfio next branch for v7.4", no objections, CI
  success.
- [Phase 4] `b4 dig -c <subject>` failed because the commit isn't in
  local master. I used the lei lookup above instead.
- [Phase 5] Read `xe_vfio_pci_vf_init()` and
  `xe_sriov_pf_migration_supported()`: the probe needs an xe-bound PF,
  and migration support has no platform list.
- [Phase 6] `git apply --check` on the hunk: applies with offset -1.
- [Phase 8] `nvlp_desc` and `cri_desc` have `require_force_probe = true`
  in this tree. `nvls_desc` has no such line.
- UNVERIFIED: how many 7.3.y users actually deploy these platforms with
  VF passthrough.

**YES**

 drivers/vfio/pci/xe/main.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/vfio/pci/xe/main.c b/drivers/vfio/pci/xe/main.c
index fa6a29d8dfd2c..7dab3e024aa8a 100644
--- a/drivers/vfio/pci/xe/main.c
+++ b/drivers/vfio/pci/xe/main.c
@@ -577,9 +577,12 @@ static void xe_vfio_pci_remove(struct pci_dev *pdev)
 }
 
 static const struct pci_device_id xe_vfio_pci_table[] = {
+	INTEL_BMG_IDS(INTEL_PCI_VFIO_DEVICE),
+	INTEL_CRI_IDS(INTEL_PCI_VFIO_DEVICE),
+	INTEL_NVLS_IDS(INTEL_PCI_VFIO_DEVICE),
+	INTEL_NVLP_IDS(INTEL_PCI_VFIO_DEVICE),
 	INTEL_PTL_IDS(INTEL_PCI_VFIO_DEVICE),
 	INTEL_WCL_IDS(INTEL_PCI_VFIO_DEVICE),
-	INTEL_BMG_IDS(INTEL_PCI_VFIO_DEVICE),
 	{}
 };
 MODULE_DEVICE_TABLE(pci, xe_vfio_pci_table);
-- 
2.53.0

