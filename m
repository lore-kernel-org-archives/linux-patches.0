Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873995;
	b=HU/Upae4OZqmQ0k8rEkYdowDW5DFRViRpKgHvwdZLkPrD5rPrZL3X+tf/UfWhz0OQDcc
	 Pa0XF+EIj++EZt5VbUO8di7k45nJni3NBTR2Y2cc2iPR26W0jfA/G9a1w+p7c/sFn9Dl6
	 FFZLRmDu/MUP7qpp0hx0DFFMG1bd0UjUfn/+ml8r4nKbhUOGlBVOUd3VMENrsoZ7gB+kr
	 +Xy6be7/DV+NzcRhvVEv0/CU7sxmscc3+vv4+IPoOc0AQTLU3Z7lqLdjLFNXgkdfEPfn+
	 l7/i/hk042fThnCOcBtdkxHPAzY9MS8r+g5KxjnG922FeuUTbG9n9eATxHkgqGSQ/nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873995;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=fOORM7YAR0G5XT9Yctp9o8mWi5QPCrzoQk1L+2Q/yC8=;
	b=5Dqh8TBDmxy13wxrHq5dwbhNu+qjfwpvVQtf5YQGb8HFiVTIouoRZnp0dKGenQkKXx+c
	 91bPRw3Nv6xe6oY5g/FlgjqDnVtIziQxn6bU2nKeIENvXJSxowPyAk94+CkuDLkupJmFR
	 E5AXD1a5j6QdgPaJT7Dw9hPYrEdXkSfXWj/YHkB8p47rSo5GMGDI+GZNyRDYWmINqfBXC
	 wUCP/Y0gnLvFGTvJU1KhJM5QTF+Hv6CpnUJou7H/B4ZEVyi7YxnWwzT5jjOUOIm++BkxU
	 6bzqrsJbWg2Y7Yw1KoJJA95tYfBiVcLLHFaERmUkZPCDIUat3Wrd3wNwLCnpmFTYgLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbNpMZFf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606D660D51E6;
	Mon, 21 Dec 2026 17:26:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbNpMZFf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C993D1F000DD;
	Mon, 21 Dec 2026 17:26:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873995;
	bh=fOORM7YAR0G5XT9Yctp9o8mWi5QPCrzoQk1L+2Q/yC8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KbNpMZFfqpeWUS4M/MUaLgdzr6v/LishT8ya5irW+NxlQOITMHsDsyPRnpFrmrjaw
	 r1JiUrz0/UE7FZh2bR7J8e4yEKiX1st+Wi9KpEa95kpCTXRkBuqwhP3z2Ri/YAfzMn
	 1KBMF0bDQ1BaWObBRrl7hNUx1JIx1cYhKD1Dudzzlk3VR9nDvvv7qEIUKXhnTM2UU3
	 KNjhAPt9Y2DQE6rQ0bV/JW96G8xtPIWracWMN4Jgq5jFHsnquYPnapHhB4RZEwMk3r
	 A83SHCKxAA7aIC0f7Uz3SoZUYbFJEgovOUzjxdPkRz574cL4bE8GurCWR16YJ4ewky
	 OgYlnkcw99J6A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] wifi: ath12k: clear chunk paddr and size in ath12k_qmi_free_target_mem_chunk()
Date: Mon, 21 Dec 2026 11:55:39 -0500
Message-ID: <20261221171316.1184659-424-sashal@kernel.org>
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

From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

[ Upstream commit a1af8645cf2dcdac5c6b3929e1dcb2274ca9f27e ]

paddr and size of a chunk are not cleared after the chunk is freed, which
is safe now since the code checks vaddr only and it is properly cleared
on free. However, leaving stale values can mislead diagnostics and future
maintenance. Clear both to reduce such risk, this also aligns with
ath12k_qmi_free_mlo_mem_chunk().

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c5-00302-QCAHMTSWPL_V1.0_V2.0_SILICONZ-1.115823.3
Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00074-QCACOLSWPL_V1_TO_SILICONZ-1

Signed-off-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Reviewed-by: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
Link: https://patch.msgid.link/20260730-ath12k-align-qmi-memory-v1-2-0fef98dda614@oss.qualcomm.com
Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `a1af8645cf2d` to the checked-out v7.3.6 tree.** The commit
message overlooks a reader outside QMI. The ath12k PCI firmware coredump
code uses a nonzero `paddr` to decide whether to copy a segment, then
copies `size` bytes from `v.ioaddr`. QMI cleanup can leave precisely
that descriptor with a nonzero `paddr`, a positive `size`, and a NULL
`v.ioaddr`. Clearing the fields makes the dump skip a segment that has
already been freed. This is a code-verified failure path. I found no
report of this particular host fault in the patch discussion. [QMI
cleanup](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/qmi.c:2603) · [PCI coredump
copy](/home/sasha/linux-cve/drivers/net/wireless/ath/ath12k/pci.c:1431)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `wifi: ath12k`. Action `clear`. The stated
intent is to reset a target-memory chunk’s physical address and size
after freeing it. |
| 1.2 Tags | `Tested-on` WCN7850 hw2.0 PCI
`WLAN.HMT.1.1.c5-00302-QCAHMTSWPL_V1.0_V2.0_SILICONZ-1.115823.3`.
`Tested-on` QCC2072 hw1.0 PCI
`WLAN.COL.1.0.c2-00074-QCACOLSWPL_V1_TO_SILICONZ-1`. `Signed-off-by`
Baochen Qiang `<baochen.qiang@oss.qualcomm.com>`. `Reviewed-by`
Rameshkumar Sundaram `<rameshkumar.sundaram@oss.qualcomm.com>`. `Signed-
off-by` Jeff Johnson `<jeff.johnson@oss.qualcomm.com>`. The `Link`
trailer points to the [original
submission](https://patch.msgid.link/20260730-ath12k-align-qmi-
memory-v1-2-0fef98dda614@oss.qualcomm.com). There are no `Fixes`,
`Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc` trailers. |
| 1.3 Body | The author describes stale metadata, possible confusion
during diagnostics, and consistency with MLO cleanup. The message gives
no affected kernel version, observed symptom, or crash trace. |
| 1.4 Hidden fix | The author’s virtual-address argument holds for QMI’s
ordinary free and reuse checks. The local PCI coredump has a different
validity check. That gives the change a standalone correctness benefit.
|

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/net/wireless/ath/ath12k/qmi.c`,
**+16/−10**, one hunk. The only modified function is
`ath12k_qmi_free_target_mem_chunk()`. |
| 2.2 Before and after | `chunk` aliases `&ab->qmi.target_mem[i]`. For
fixed memory the helper calls `iounmap()` and clears `v.ioaddr`. For
coherent DMA it calls `dma_free_coherent()` with `prev_size`, `v.addr`,
and `paddr`, then clears `v.addr`. The patch adds `paddr = 0` and `size
= 0` after either release. The existing NULL-pointer `continue` still
skips both stores for an already-empty entry. |
| 2.3 Mechanism | The producer and consumer disagree about what marks a
released descriptor. QMI clears the virtual pointer. Both PCI dump
sizing and copying test the physical address. Clearing it on release
makes both passes skip that entry. [Dump sizing](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/pci.c:1317) · [Dump
copying](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/pci.c:1431) |
| 2.4 Quality | The two stores occur after the release has consumed its
arguments. A subsequent firmware request supplies a fresh size. The
change adds no locking, allocation, or interface change. Its protection
covers a dump examining a descriptor **after cleanup completes**. It
supplies no synchronization for a copy already in progress. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `d889913205cf` introduced ath12k’s pointer-only DMA
cleanup, first present in v6.3. `48090fae676e` added MLO handling and
`6757079c5890` added fixed-memory handling. The consequential PCI reader
arrived later, in `a9b46dd2e483`, first present in v6.13. All four are
ancestors of this checkout. |
| 3.2 `Fixes` target | Inapplicable. The candidate has no `Fixes`
trailer. Blame identified the producer and consumer independently. |
| 3.3 File history | `303c017821d8` documents QMI allocation failure
during resume and fixed an earlier crash by preserving the original DMA
allocation size in `prev_size`. It establishes that resume can reach
this cleanup path. Its crash trace is for a different fault. Recent
local changes include `ecb517f97e62` and `42399be44b13` in fixed-memory
assignment. |
| 3.4 Author | Baochen Qiang is a regular ath12k contributor and
authored the earlier resume fix. The local `MAINTAINERS` entry names
Jeff Johnson as ath12k maintainer. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:22297) |
| 3.5 Dependencies | This is patch 2/3. Patch 1, `4e286c780d75`, changes
the allocation retry threshold and is absent from `HEAD`. Patch 2 uses
none of its additions and passes the local apply check independently.
Patch 3, `f7f05c443361`, builds on this code for 64 KB alignment. |

### Phase 4 — Mailing list and external research

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched by exact patch ID.
`-a` found v1. The six-message thread contains a series review from
Rameshkumar Sundaram and an upstream application reply from Jeff
Johnson. I found no objection, requested revision, or stable nomination
in that thread. [Original thread and replies](https://lore-
kernel.gnuweeb.org/linux-wireless/179035001448.3875741.87162184549082837
54.b4-ty@oss.qualcomm.com/T/) |
| 4.2 Recipients | `b4 dig -w` identified Baochen Qiang, Jeff Johnson
`<jjohnson@kernel.org>`, `linux-wireless@vger.kernel.org`, and
`ath12k@lists.infradead.org`. The maintainer and both lists match the
local `MAINTAINERS` entry. |
| 4.3 Bug report | The commit links to the patch submission. The thread
supplies no independent report, affected-user count, or hardware
reproduction of the post-cleanup coredump fault. |
| 4.4 Series context | Patch 1 changes per-device retry thresholds.
Patch 3 addresses the firmware crash attributed to exhausting TLB
entries by aligning allocations to 64 KB. Patch 2’s independently
identifiable effect is on the **host’s handling of freed descriptors**.
[Series discussion](https://lore-kernel.gnuweeb.org/linux-wireless/17903
5001448.3875741.8716218454908283754.b4-ty@oss.qualcomm.com/T/) |
| 4.5 Stable discussion | Direct lore web queries returned HTTP 403. The
stable-list mirror returned no exact-subject match. A broader function-
name search returned a release diff with the helper in hunk context. I
found no stable-specific technical argument for or against this change.
|

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `ath12k_qmi_free_target_mem_chunk()` alone.
The MLO free helper and allocator visible in the supplied context are
unchanged. |
| 5.2 Callers | Five direct call sites exist in local `qmi.c`:
`ath12k_qmi_alloc_chunk()` on a large allocation failure,
`ath12k_qmi_alloc_target_mem_chunk()` on unwind,
`ath12k_qmi_assign_target_mem_chunk()` on assignment error,
`ath12k_qmi_deinit_service()` on teardown, and
`ath12k_qmi_free_resource()`. The last wrapper has no in-tree caller in
this checkout. |
| 5.3 Callees | MLO entries go to `ath12k_qmi_free_mlo_mem_chunk()`.
Ordinary entries use `iounmap()` or `dma_free_coherent()`. The virtual
addresses share a union, so clearing `v.addr` also leaves the dump’s
`v.ioaddr` NULL. [Descriptor definition](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/qmi.h:93) |
| 5.4 Reachability | The firmware memory-request callback sets the
segment count, type, and size before assignment or allocation. Error
cleanup frees existing segments while those entries remain within
`mem_seg_count`. Separately, an eligible MHI crash notification queues
reset work. `ath12k_core_reset()` calls `ath12k_coredump_collect()`,
which dispatches to the PCI dump. The worker requires
`ATH12K_FLAG_QMI_FW_READY_COMPLETE`. A previously initialized device can
retain that flag across the suspend/resume power cycle. Thus the
relevant case is a firmware dump following allocation unwind on a
previously ready device. I found no direct unprivileged userspace entry
point. [QMI request](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/qmi.c:3841) · [MHI
notification](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/mhi.c:151) · [Reset
worker](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/core.c:1661) |
| 5.5 Similar patterns | The MLO free helper already zeros both fields
on its release path. Inside ordinary QMI allocation, reuse requires a
live virtual pointer. The firmware-response path omits segments for a
delayed retry. The PCI dump is the decisive additional reader: it
explicitly includes host DDR, M3 dump, and pageable regions. [Dump type
mapping](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/coredump.c:12) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The Makefile independently gives `7.3.6`. The local tree
contains both the pointer-only cleanup and the physical-address-gated
PCI copy. |
| 6.2 Apply check | `git apply --check --verbose` succeeded against the
working tree and `--cached --check` succeeded against the index. The
sole hunk applied at line 2603 with a one-line offset. No backport
adjustment is needed. |
| 6.3 Alternate fixes | The earlier `prev_size` fix is present and
protects the DMA free length. Inspection of the current producer and
consumer confirms that the stale-`paddr` condition persists. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT, driver-specific.** The changed code
manages firmware memory for the Qualcomm ath12k Wi-Fi driver. The
concrete reader identified here is PCI coredump collection. |
| 7.2 Activity | The last 20 local ath12k commits include IRQ cleanup,
DMA fixes, RX/TX fixes, and resource-leak repairs. The subsystem is
actively maintained. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | The demonstrated consumer is present on ath12k PCI
systems built with `CONFIG_ATH12K_COREDUMP`. WCN7850 hw2.0 is one local
hardware entry with suspend support and a configured firmware dump size.
[Kconfig](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/Kconfig:53) · [WCN7850
parameters](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/wifi7/hw.c:450) |
| 8.2 Conditions | Cleanup must release a dumpable segment with a
nonzero DMA address, and dump collection must inspect it before it is
repopulated. Those operations may run sequentially. The frequency of
that combination and an unprivileged trigger remain unverified. |
| 8.3 Severity | **HIGH, conditional host fault.** Given that descriptor
state, the PCI code counts a freed segment and passes a NULL source with
a positive length to `memcpy_fromio()`. A kernel fault during device
recovery is the code-derived consequence. I found no field trace of this
exact sequence. |
| 8.4 Trade-off | The benefit is narrow but material: a firmware failure
should not cause the host dump collector to read through NULL.
Regression risk is low. The patch invalidates metadata only after a real
release, and the next memory request refreshes the size. |

### Phase 9 — Stable decision

**9.1 Record:** Evidence for backporting includes an existing consumer
of the stale value, an identified host-fault path, two reported hardware
tests, subsystem review, and a clean standalone apply. The limiting
evidence is the optional coredump configuration, the specific ordering
required, and the lack of a reported instance of this exact fault.
Runtime frequency and independent hardware reproduction remain unknown.

**9.2 Record:** Applying the local [stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:7) gives the following assessment.

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The stores follow release and
agree with the reader’s validity check. The author records tests on two
PCI devices. |
| Fixes a real bug affecting users | PASS | After completed cleanup, the
PCI dump can treat a freed descriptor as live and copy from its NULL
virtual address. |
| Important issue | PASS | The invalid copy can fault the host kernel
during firmware crash recovery. |
| Small and contained | PASS | One helper, one file, +16/−10, with two
substantive stores. |
| No new feature or API | PASS | Only internal cleanup state changes. |
| Applies to the local tree | PASS | Both apply checks succeeded without
edits. |

**9.3 Record:** No device-ID, hardware-quirk, device-tree, build, or
documentation exception applies.

**9.4 Record:** The existing PCI coredump reader gives this commit
sufficient standalone technical merit for v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, `HEAD`, Makefile, and project
instructions. The matching project directory had no `memory/` index.
Path-limited subject searches located upstream `a1af8645cf2d` on
`origin/master`. `git show` confirmed the supplied body, trailers, and
blob IDs. |
| 2 | `git show --numstat` and the full diff confirmed one file, one
hunk, +16/−10. Read the descriptor union and the complete free, reuse,
allocation, and assignment paths. |
| 3 | Ran line-limited blame on QMI cleanup and the PCI copy. Inspected
the introducing commits, the earlier resume fix, and both neighboring
series commits. Used `git merge-base --is-ancestor` against `HEAD` and
release tags to verify presence and release boundaries. Path-limited
file, author, and function-history searches established the related
changes and maintainer context. |
| 4 | Ran `b4 dig -c a1af8645cf2d`, `-a`, `-w`, and `-m`. Read the six-
message mbox and the mirrored thread. Followed the commit link and
searched for bug reports and stable discussion. The direct web fetch
failed, and the mirror supplied the thread and stable search results. |
| 5 | Semcode was unavailable. `git grep`, `rg`, and function-body
inspection identified the five direct call sites, the unused wrapper,
QMI response handling, and the two PCI `paddr` checks. Traced MHI
callback registration, reset work, firmware-ready flag handling, PCI
dispatch, and dump type selection. |
| 6 | `git describe HEAD`, the release commit subject, and the Makefile
agreed on v7.3.6. Checked the relevant files against `HEAD`, ran
working-tree and index apply checks, and inspected local history for
equivalent fixes. Both apply checks passed. |
| 7 | Read the ath12k `MAINTAINERS` and Kconfig entries and the last 20
path-limited subsystem commits. |
| 8 | Inspected suspend/resume, MHI power transitions, reset
eligibility, segment-count assignments, dump sizing, and the final copy.
These establish the conditional invalid read. **Unverified:** field
frequency, an unprivileged trigger, and a hardware occurrence of the
exact ordering. I did not build or run the patch on hardware. |
| 9 | Checked the local stable rules against the candidate’s scope,
reported testing, local applicability, and the verified
producer/consumer mismatch. The separate firmware-alignment fix was
excluded from the benefit assessment. |

**YES**

 drivers/net/wireless/ath/ath12k/qmi.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/qmi.c b/drivers/net/wireless/ath/ath12k/qmi.c
index ac62f1a9eba1f..6ac78db67b8eb 100644
--- a/drivers/net/wireless/ath/ath12k/qmi.c
+++ b/drivers/net/wireless/ath/ath12k/qmi.c
@@ -2602,27 +2602,33 @@ static void ath12k_qmi_free_mlo_mem_chunk(struct ath12k_base *ab,
 static void ath12k_qmi_free_target_mem_chunk(struct ath12k_base *ab)
 {
 	struct ath12k_hw_group *ag = ab->ag;
+	struct target_mem_chunk *chunk;
 	int i, mlo_idx;
 
 	for (i = 0, mlo_idx = 0; i < ab->qmi.mem_seg_count; i++) {
-		if (ab->qmi.target_mem[i].type == MLO_GLOBAL_MEM_REGION_TYPE) {
+		chunk = &ab->qmi.target_mem[i];
+
+		if (chunk->type == MLO_GLOBAL_MEM_REGION_TYPE) {
 			ath12k_qmi_free_mlo_mem_chunk(ab,
-						      &ab->qmi.target_mem[i],
+						      chunk,
 						      mlo_idx++);
 		} else {
 			if (test_bit(ATH12K_FLAG_FIXED_MEM_REGION, &ab->dev_flags) &&
-			    ab->qmi.target_mem[i].v.ioaddr) {
-				iounmap(ab->qmi.target_mem[i].v.ioaddr);
-				ab->qmi.target_mem[i].v.ioaddr = NULL;
+			    chunk->v.ioaddr) {
+				iounmap(chunk->v.ioaddr);
+				chunk->v.ioaddr = NULL;
 			} else {
-				if (!ab->qmi.target_mem[i].v.addr)
+				if (!chunk->v.addr)
 					continue;
 				dma_free_coherent(ab->dev,
-						  ab->qmi.target_mem[i].prev_size,
-						  ab->qmi.target_mem[i].v.addr,
-						  ab->qmi.target_mem[i].paddr);
-				ab->qmi.target_mem[i].v.addr = NULL;
+						  chunk->prev_size,
+						  chunk->v.addr,
+						  chunk->paddr);
+				chunk->v.addr = NULL;
 			}
+
+			chunk->paddr = 0;
+			chunk->size = 0;
 		}
 	}
 
-- 
2.53.0

