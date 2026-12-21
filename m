Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874841;
	b=nzA+LILb+Vs7AmUBTqheVx/I07ycug+7Og//4UG32cTSAAyl7hdMrve1P7+HUBTAgPzV
	 VJC53ZUnsBvXN6o2BUrch1ODRv+z+rQ2WS13vtpvhBehKmGLePpao6cdK+BAZd5ShfB8F
	 dYDnJ73tC1sDK6OMqnpNrT72YwAWy+Fh2RoE1jcodoBoC4HFzV9TZDj0bDqhaXqA2TdqC
	 dJ4GF85ZnkYH3XgbaO3f7Xr7jxp+hSvk4OuQS8Zjb8+DBX037bQuKM1I578fGP8STE6hr
	 sr/HiIOX3mdmPFjDtwx/z0apTWqE3dNZpgPonWmpo+xT2Jz7vMR66h8JR5hfxHaZW3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874841;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=DZENVvLkyxlBYk8axRL06wKmdaEDTZKN+Iawg6mUD+8=;
	b=uixYiLWgCdnpEj0XLGqATD+js5Equ3AJxNTm4qiHehLv24Yg6W7vg2hNDdP6Vlit58ST
	 sRmKD4A9/FoKPs+LQ5qQBN5/QY/phOvG8ILxwI7xelqJFcO7OkTrCMurFpP24eXekGq6j
	 orXujsH7cRlsh6E6Yx1E0Mo7jlP+8VPOz3mn6DRTvLxWHfxGjj6UGvv1tn7X7y8N0hxrB
	 /kK5jXohw/HJCLE0mTbAFPTYeueI7NbUPCdMlNcuxN0w+urYBgcPXSXtEAmfWlkrQyrXP
	 DvcdhlBPECuCjzPUBc3rbAW1JNU0SeXiy/w7TNNmA/lmafjeKFb+bNIgIRv23t22XHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbPmR5Z9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C1A615311D;
	Mon, 21 Dec 2026 17:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbPmR5Z9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B89E1F000E7;
	Mon, 21 Dec 2026 17:40:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874841;
	bh=DZENVvLkyxlBYk8axRL06wKmdaEDTZKN+Iawg6mUD+8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kbPmR5Z913AykbUQGPGxcT2Sz9FGwWfZ+rkiFI2IeSTTsuq/4Af1UB1eSlBeaR0Jd
	 pPtH6UqEziow9+dxaLePlTNFFrfZgl6c9OqqBZOmRVRXgWN/mo7wPeyFRHHL9GCFAE
	 auW09jr7WWFsclh8/QHiKNqRpPR1+H8vUCiYVIchNGMPmfRFejyQF7PhTz3E7jSH90
	 JHGhfhgZ6m0gPkpkGrvjsAYPcXvNuTPIVnfdSvzuDUUmtSdODT2vO5I6tT5W+1OJDE
	 P5I8ToaLkDlA8gJHUg5R78yZwqjih+pj/00m58IoFWiQulegjzi0vf9Atyr/2N701d
	 gimydN6OG2UqQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	agross@kernel.org,
	andersson@kernel.org,
	jejb@linux.ibm.com,
	martin.petersen@oracle.com,
	linux-arm-msm@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] scsi: ufs: ufs-qcom: Enable only lane clocks in lane clock APIs
Date: Mon, 21 Dec 2026 12:03:26 -0500
Message-ID: <20261221171316.1184659-891-sashal@kernel.org>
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

From: Nitin Rawat <nitin.rawat@oss.qualcomm.com>

[ Upstream commit f07317a8d57f382ec505597816271dd72ffa20c7 ]

ufs_qcom_enable_lane_clks() and ufs_qcom_disable_lane_clks() currently
use clk_bulk_prepare_enable()/clk_bulk_disable_unprepare() on the entire
host->clks array obtained from devm_clk_bulk_get_all(). This array
contains all device clocks, not just lane symbol clocks.

Since the UFS core framework already manages the non-lane clocks via the
setup_clocks callback, the bulk enable/disable in the lane clock APIs
resulted in duplicate reference count increments on those shared
clocks. The extra enable counts were never balanced by a corresponding
disable from the framework's clock gating path, preventing the clock
reference counts from reaching zero and ultimately blocking CXO shutdown
during low-power states.

Fix this by restricting the lane clock APIs to only prepare/enable and
disable/unprepare the three lane symbol clocks (tx_lane0_sync_clk,
rx_lane0_sync_clk, rx_lane1_sync_clk), leaving the handling of all other
clocks to the UFS core framework. The lane clocks are now acquired
individually via devm_clk_get() instead of being looked up in the bulk
clock array.

Signed-off-by: Nitin Rawat <nitin.rawat@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Link: https://patch.msgid.link/20260909053944.2827968-1-nitin.rawat@oss.qualcomm.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `f07317a8d57f` to the checked-out v7.3.6 tree.** On this
tree, resuming from an off link can enable the same clocks twice through
the Qualcomm driver. Its Boolean flag records only one enable, so a
later disable can leave a reference outstanding even after the UFS core
releases its own. The author reports that this prevents CXO shutdown.
The patch applies cleanly, the patched driver builds for ARM64, and a
focused test reproduced the reference imbalance before the fix and
verified the corrected behavior. [Qualcomm clock
helpers](/home/sasha/linux-cve/drivers/ufs/host/ufs-qcom.c:345) · [UFS
resume path](/home/sasha/linux-cve/drivers/ufs/core/ufshcd.c:10514) ·
[Original submission](https://lore.kernel.org/linux-
scsi/20260909053944.2827968-1-nitin.rawat@oss.qualcomm.com/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `scsi: ufs: ufs-qcom`. Action verb `Enable`.
  The stated intent is to restrict the Qualcomm lane-clock helpers to
  lane symbol clocks.
- **1.2 Record:** The complete trailers are `Signed-off-by: Nitin Rawat
  <nitin.rawat@oss.qualcomm.com>`, `Reviewed-by: Manivannan Sadhasivam
  <manivannan.sadhasivam@oss.qualcomm.com>`, `Link: https://patch.msgid.
  link/20260909053944.2827968-1-nitin.rawat@oss.qualcomm.com`, and
  `Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>`. There
  is no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc`
  trailer. [Upstream
  commit](https://git.kernel.org/mkp/scsi/c/f07317a8d57f)
- **1.3 Record:** The author reports that extra enable references on
  shared clocks block CXO shutdown during low-power states. The message
  gives the mechanism and symptom, with no affected release, board,
  power measurement, crash trace, or reproduction procedure.
  [Submission](https://lore.kernel.org/linux-
  scsi/20260909053944.2827968-1-nitin.rawat@oss.qualcomm.com/)
- **1.4 Record:** Despite the subject’s use of “Enable,” this is a clock
  reference-counting fix. The diff also restores the missing guard
  against repeated enables.

### Phase 2 — Diff analysis

- **2.1 Record:** `drivers/ufs/host/ufs-qcom.c` changes by **+39/−8**
  and `drivers/ufs/host/ufs-qcom.h` by **+3/−2**. The scope is three
  static functions and one private host structure.
- **2.2 Record:** `ufs_qcom_init_lane_clks()` switches from bulk
  acquisition to named lookups for TX0 and RX0, plus RX1 when
  `lanes_per_direction > 1`. Lookup errors propagate through
  `dev_err_probe()`. `ufs_qcom_enable_lane_clks()` now returns
  immediately when already enabled, enables those clocks in order, and
  unwinds earlier successes on failure. `ufs_qcom_disable_lane_clks()`
  releases them in reverse order. The header replaces the bulk array and
  count with three clock pointers. [Candidate
  diff](https://git.kernel.org/mkp/scsi/c/f07317a8d57f)
- **2.3 Record:** The local UFS core tracks its own enable for each
  clock in `clk_list_head`. The Qualcomm bulk helper independently
  increments those same clocks, including non-lane clocks. Two
  successful Qualcomm enables followed by one Qualcomm disable leave an
  extra reference. The common clock framework skips hardware disable
  while the count remains positive. [Core clock
  management](/home/sasha/linux-cve/drivers/ufs/core/ufshcd.c:9853) ·
  [Clock reference counting](/home/sasha/linux-
  cve/drivers/clk/clk.c:1251)
- **2.4 Record:** The unwind matches each successful enable. Single-lane
  and ACPI paths can leave clock pointers `NULL`, which the clock APIs
  accept. The main compatibility risk is stricter lookup during probe.
  All 25 Qualcomm ARM64 UFS controller nodes examined in this checkout
  had the names required for their lane count. [Clock
  API](/home/sasha/linux-cve/include/linux/clk.h:1188) · [Single-lane
  example](/home/sasha/linux-
  cve/arch/arm64/boot/dts/qcom/sm6115.dtsi:1206)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes bulk acquisition, both bulk
  operations, and the private bulk fields to `9caef8568831`, “Use
  clk_bulk APIs for managing lane clocks.” Its diff also removed the
  already-enabled guard. It first appeared in the v6.8 development cycle
  and is an ancestor of local `HEAD`.
- **3.2 Record:** There is no `Fixes:` target. I inspected
  `9caef8568831` directly. Its stated purpose was to simplify handling
  and rely on firmware to describe the clocks.
- **3.3 Record:** `c1553fc105df` subsequently added lane-clock handling
  during Hibern8 gating. The more recent local `7e7bd62d6dc7` changes
  the Milos suspend policy. Both leave the bulk operations in place.
- **3.4 Record:** Nitin Rawat is a recurring Qualcomm UFS contributor.
  His related changes include `5127be409c6c` on UFS power-down and
  `720fa0cb59e4` on `ufs_qcom_setup_clocks()`. Reviewer Manivannan
  Sadhasivam is the listed Qualcomm UFS maintainer. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:28105)
- **3.5 Record:** The patch uses existing clock APIs, the existing lane
  count, and the existing enable flag. I found no prerequisite commit.
  The clean application and ARM64 object build independently confirm
  source compatibility.

### Phase 4 — Mailing-list review

- **4.1 Record:** `b4 dig` found V1 dated July 13, 2026 and V2 dated
  September 9, 2026. Konrad Dybcio asked for direct clock acquisition
  and raised the downstream disable order. Rawat responded that the
  controller was suspended and adopted direct lookup in V2. V2 was the
  latest revision found, and its normalized patch ID matches the commit.
  [V1 discussion](https://lore.kernel.org/linux-
  scsi/20260713173434.883386-1-nitin.rawat@oss.qualcomm.com/) · [V2
  discussion](https://lore.kernel.org/linux-
  scsi/20260909053944.2827968-1-nitin.rawat@oss.qualcomm.com/)
- **4.2 Record:** Original recipients included Sadhasivam, Dybcio, James
  Bottomley, Martin Petersen, `linux-scsi`, `linux-arm-msm`, and LKML.
  Sadhasivam gave `Reviewed-by` and suggested a future cleanup to
  balance the callers directly. He accepted the guard in this fix.
  [Maintainer review](https://lore.kernel.org/linux-
  scsi/ogl5cq5updw4u3iy4tpnijozpengmkvskfuozxvfamgehtoobi@yb4a65wbuvbw/)
- **4.3 Record:** The `Link:` leads to the patch and review. The author
  describes the CXO symptom there. I found no independent hardware
  report, measurement, or affected-user count in either thread.
- **4.4 Record:** The maintainer’s application notice identifies V2 as
  **1/1**. The two submissions were revisions of one standalone patch.
  [Application notice](https://lore.kernel.org/linux-
  scsi/178952247944.2757716.10567000988538089004.b4-ty@b4/)
- **4.5 Record:** Neither recovered thread contains a stable nomination
  or NAK. Separate stable-archive searches returned HTTP 403, so
  discussion elsewhere on that list remains unverified.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The modified functions are
  `ufs_qcom_init_lane_clks()`, `ufs_qcom_enable_lane_clks()`, and
  `ufs_qcom_disable_lane_clks()`.
- **5.2 Record:** `ufs_qcom_init()` calls the lookup helper. HCE enable
  notification, resume, and clock setup call the enable helper. Suspend,
  clock setup, and driver exit call the disable helper. These are the
  normal Qualcomm variant’s registered callbacks. [Variant
  operations](/home/sasha/linux-cve/drivers/ufs/host/ufs-qcom.c:2919)
- **5.3 Record:** The relevant callees change from bulk
  get/enable/disable to `devm_clk_get()`, `clk_prepare_enable()`, and
  `clk_disable_unprepare()`. The core still manages its own clock list.
  The SM8150 device tree gives a concrete example where `ref_clk` maps
  to `RPMH_CXO_CLK` alongside the lane clocks. [SM8150
  controller](/home/sasha/linux-
  cve/arch/arm64/boot/dts/qcom/sm8150.dtsi:2072)
- **5.4 Record:** On link-off resume, `__ufshcd_wl_resume()` first
  invokes the Qualcomm resume callback, which enables lane clocks. It
  then calls `ufshcd_reset_and_restore()`. Host restoration reaches
  `ufshcd_hba_enable()`, whose pre-change notification enables lane
  clocks again. Separately, ordinary SCSI I/O completion can release the
  last request and queue the idle-gating worker. These are reachable PM
  and storage paths. [Resume](/home/sasha/linux-
  cve/drivers/ufs/core/ufshcd.c:10514) · [Host
  restoration](/home/sasha/linux-cve/drivers/ufs/core/ufshcd.c:8245) ·
  [Idle gating](/home/sasha/linux-cve/drivers/ufs/core/ufshcd.c:2107)
- **5.5 Record:** The nearby Rockchip UFS driver also acquires clocks in
  bulk, using `devm_clk_bulk_get_all_enabled()`. The search found no
  second Qualcomm-style lane helper in the host drivers examined.
  [Rockchip usage](/home/sasha/linux-cve/drivers/ufs/host/ufs-
  rockchip.c:182)

### Phase 6 — Applicability to the checkout

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, commit
  `1a0388846138`. The local file contains all three bulk operations and
  lacks the enable guard. [Local driver](/home/sasha/linux-
  cve/drivers/ufs/host/ufs-qcom.c:345)
- **6.2 Record:** The upstream diff passed `git apply --check --index`
  against both files. I applied it to an isolated copy of the local
  source and cross-compiled `ufs-qcom.o` with ARM64 defconfig and
  `CONFIG_SCSI_UFS_QCOM=m`. No backport edits were needed.
- **6.3 Record:** Path-limited history and direct source inspection
  found no equivalent fix in this checkout. The Hibern8 change adds
  another caller while retaining the faulty helper.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT** — Qualcomm UFS host-controller power
  management. The affected code is hardware-specific and participates in
  storage-controller initialization, suspend, resume, and idle gating.
  [Driver configuration](/home/sasha/linux-
  cve/drivers/ufs/host/Kconfig:57)
- **7.2 Record:** The local UFS subsystem is active. Its latest 20 path-
  limited commits include clock-scaling, Hibern8, error-handling, and
  Qualcomm suspend fixes. Blame dates this particular defect to the
  earlier bulk-clock conversion.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is Qualcomm UFS systems using
  the driver-managed clock path. ACPI skips lane lookup. The firmware-
  managed SA8255P variant has separate init, HCE, and PM callbacks.
  [Firmware-managed operations](/home/sasha/linux-
  cve/drivers/ufs/host/ufs-qcom.c:2948)
- **8.2 Record:** A link-off resume provides a concrete repeated-enable
  sequence. Normal I/O and platform PM reach clock gating without a
  special userspace interface. An unprivileged process’s ability to
  force a particular platform power state, and the frequency of the
  failure in deployments, remain unverified.
- **8.3 Record:** **MEDIUM** — a retained clock reference can defeat
  low-power operation. The reference imbalance is verified in code and
  in the focused test. CXO shutdown failure is author-reported. The
  available evidence gives no measured power delta.
- **8.4 Record:** **Meaningful benefit, low regression risk.** The fix
  removes a reproducible accounting error in a normal PM path. The
  principal risk is probe failure with firmware missing a newly
  mandatory clock name. The in-tree device descriptions, maintainer
  review, successful build, and error-path tests support backporting.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the locally
  reachable imbalance, successful before/after test, matching device-
  tree names, maintainer review, clean application, and ARM64 build. The
  remaining uncertainties are hardware power measurements, deployed
  firmware outside the checkout, and separate stable-list discussion.
- **9.2 Record:** The six requested checks give the following results.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Reference accounting and
  unwind verified with the actual helper bodies and mocked clocks. ARM64
  object built. |
  | Fixes a real user-affecting bug | PASS | Reachable duplicate enable,
  retained reference, and author-reported CXO shutdown failure. |
  | Important issue | PASS | A normal PM transition can leave hardware
  clocked during low-power operation. |
  | Small and contained | PASS | +42/−10 across one driver and its
  private header. |
  | No new features or APIs | PASS | Existing clock APIs and existing
  driver entry points. |
  | Applies to this tree | PASS | Exact patch applied and compiled on
  v7.3.6. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  driver bug fix.
- **9.4 Record:** Backport the upstream commit as written to this
  checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the commit object and trailers. Confirmed the subject,
author, reviewer, sign-offs, link, and reported symptom. |
| 2 | Inspected every diff hunk and `git show --numstat`. Checked NULL-
clock behavior, reference counting, rollback order, lane-count parsing,
bindings, and 25 local DT controller definitions. All five single-lane
and 20 dual-lane definitions examined contained the required names. |
| 3 | Ran line-limited blame on both files, inspected the introducing
commit, and used ancestry checks against `HEAD` and release tags. It is
absent from v6.7 and present in v6.8-rc1. Path-limited file, author, and
function history identified the related changes above. |
| 4 | Ran `b4 dig` with the default, `-a`, `-w`, and `-m` modes. Its
remote patch-ID search errored, but author/subject lookup recovered the
thread. Read both revision mboxes and independently matched V2’s
normalized patch ID, `3a560368f8dc`. Direct web viewing failed. Separate
stable-list queries returned 403. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and direct source
reads to trace the variant callbacks, link-off resume, HCE re-enable,
I/O completion, idle worker, core clock loop, and sibling bulk-clock
usage. |
| 6 | Verified the tag, Makefile version, local source, ancestry, clean
patch application, and successful AArch64 object build. The two reviewed
files in the working tree remained unchanged. |
| 7 | Read Kconfig, `MAINTAINERS`, and the latest 20 local UFS commits.
Confirmed driver scope, reviewer role, and subsystem activity. |
| 8 | Ran the original and patched helper bodies against counted mock
clocks. The original retained one non-lane reference after two enables
and the corresponding lane and core releases. The patch passed single-
lane, dual-lane, ACPI, repeated-call, lookup-error, enable-error,
unwind, and retry cases. Physical CXO behavior was not independently
measured. |
| 9 | Compared the verified results with the checkout’s stable rules.
The decision rests on the local defect, reachable call sequence, and
tested correction. |

**YES**

 drivers/ufs/host/ufs-qcom.c | 47 ++++++++++++++++++++++++++++++-------
 drivers/ufs/host/ufs-qcom.h |  5 ++--
 2 files changed, 42 insertions(+), 10 deletions(-)

diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index e013d96213c49..4d7e651bc749e 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -347,7 +347,9 @@ static void ufs_qcom_disable_lane_clks(struct ufs_qcom_host *host)
 	if (!host->is_lane_clks_enabled)
 		return;
 
-	clk_bulk_disable_unprepare(host->num_clks, host->clks);
+	clk_disable_unprepare(host->rx_lane1_sync_clk);
+	clk_disable_unprepare(host->rx_lane0_sync_clk);
+	clk_disable_unprepare(host->tx_lane0_sync_clk);
 
 	host->is_lane_clks_enabled = false;
 }
@@ -356,28 +358,57 @@ static int ufs_qcom_enable_lane_clks(struct ufs_qcom_host *host)
 {
 	int err;
 
-	err = clk_bulk_prepare_enable(host->num_clks, host->clks);
+	if (host->is_lane_clks_enabled)
+		return 0;
+
+	err = clk_prepare_enable(host->tx_lane0_sync_clk);
 	if (err)
-		return err;
+		goto out;
+
+	err = clk_prepare_enable(host->rx_lane0_sync_clk);
+	if (err)
+		goto out_disable_tx_lane0;
+
+	err = clk_prepare_enable(host->rx_lane1_sync_clk);
+	if (err)
+		goto out_disable_rx_lane0;
 
 	host->is_lane_clks_enabled = true;
 
 	return 0;
+
+out_disable_rx_lane0:
+	clk_disable_unprepare(host->rx_lane0_sync_clk);
+out_disable_tx_lane0:
+	clk_disable_unprepare(host->tx_lane0_sync_clk);
+out:
+	return err;
 }
 
 static int ufs_qcom_init_lane_clks(struct ufs_qcom_host *host)
 {
-	int err;
 	struct device *dev = host->hba->dev;
 
 	if (has_acpi_companion(dev))
 		return 0;
 
-	err = devm_clk_bulk_get_all(dev, &host->clks);
-	if (err <= 0)
-		return err;
+	host->tx_lane0_sync_clk = devm_clk_get(dev, "tx_lane0_sync_clk");
+	if (IS_ERR(host->tx_lane0_sync_clk))
+		return dev_err_probe(dev, PTR_ERR(host->tx_lane0_sync_clk),
+				     "failed to get tx_lane0_sync_clk\n");
+
+	host->rx_lane0_sync_clk = devm_clk_get(dev, "rx_lane0_sync_clk");
+	if (IS_ERR(host->rx_lane0_sync_clk))
+		return dev_err_probe(dev, PTR_ERR(host->rx_lane0_sync_clk),
+				     "failed to get rx_lane0_sync_clk\n");
 
-	host->num_clks = err;
+	/* In case of single lane per direction, don't read lane1 clocks */
+	if (host->hba->lanes_per_direction > 1) {
+		host->rx_lane1_sync_clk = devm_clk_get(dev, "rx_lane1_sync_clk");
+		if (IS_ERR(host->rx_lane1_sync_clk))
+			return dev_err_probe(dev, PTR_ERR(host->rx_lane1_sync_clk),
+					     "failed to get rx_lane1_sync_clk\n");
+	}
 
 	return 0;
 }
diff --git a/drivers/ufs/host/ufs-qcom.h b/drivers/ufs/host/ufs-qcom.h
index 1a20e007a546e..d2647695abe3a 100644
--- a/drivers/ufs/host/ufs-qcom.h
+++ b/drivers/ufs/host/ufs-qcom.h
@@ -331,8 +331,9 @@ struct ufs_qcom_host {
 	struct phy *generic_phy;
 	struct ufs_hba *hba;
 	struct ufs_pa_layer_attr dev_req_params;
-	struct clk_bulk_data *clks;
-	u32 num_clks;
+	struct clk *tx_lane0_sync_clk;
+	struct clk *rx_lane0_sync_clk;
+	struct clk *rx_lane1_sync_clk;
 	bool is_lane_clks_enabled;
 
 	struct icc_path *icc_ddr;
-- 
2.53.0

