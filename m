Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874843;
	b=Nj80o+yiZHQk+wIs3t+Q5+atNZymISiBCJEKeYZUCt7qcONIGYjM5uOdnL+bDHGCyzrM
	 0cQjX8xzgXxScxMonKMwGW+iv85nMmf1BAEx43oXphJBjbSalyCJADvr9aTdEJldFMQsN
	 iHZm9Dg/0Z5GFp4keCjODtwi6lL5VMWYRk7cUIqqQgMTXOX+AUcclySSueheJO7sKgNSN
	 pj889bft8u2CqZFiCj+sIiTXjFpcni21TDE06ivPk7CJc55FBuwwM6DPT2dtx7Lhw0kZu
	 /IXEpgqnOSy4biYmAWlLZ5QFwiZvEsYeHfHCOgeouNxugt7MQQNStjCWG6SL/d8yuKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874843;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=7l6YYUGsXKllnFiqVwKMPCwum2R/eEis+Mn/zKF5R5M=;
	b=gnl3jfC4q3b/yG0bJCpP4bUclvSluAqXNOtY7FZUfw+VRaRxRsH/3Y6TqwK2cC3zP7Bf
	 kwH3lSnxazyt0YCYNS4oCsYb867LATF6CMUj8giR9eXVoyoyGJXMNpu3hq4m+L3aTUlxI
	 45RKe4iXCG1WGsP4KAMPTka8pArC2HbOoPzKimc1LLlIqpItvj/NeE7TgBAeBwayl0y6E
	 9I45w0R1z/DzlVL4n/NUCgssIsMr2M2xAQwTNPkqtSnscXN08P4DeWvTWAWx1VMnzuL6i
	 lmfhCrHcdTbfR0ubGM02mqMPT2g9WpFBCppxHBADvDpiqHuE58v+P3mgHlqNURqoqdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hmiT6/6j";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0901960A6F75;
	Mon, 21 Dec 2026 17:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hmiT6/6j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 705E81F000D9;
	Mon, 21 Dec 2026 17:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874842;
	bh=7l6YYUGsXKllnFiqVwKMPCwum2R/eEis+Mn/zKF5R5M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hmiT6/6jXE96K7tUF8NBD3XCN2lxCOyoUUIXDaRn+W55wS7lY/53Ls/k4CeeS8Ytr
	 r4V5LZxzyc3TwMtIsrPqsNkmaG4pqJUsma6V5kdTkVKMsifulRY+rkAI5dCgBKlUvQ
	 eug64d7rKR8l1xO3wK7t4HZ06jclOJAKuhip6kaNSY7rbUeY61DwPuCt3uEnEenqO+
	 Jveghfd+W8SiCBgzWZe3NkbBq4oLJQO0LRfn7t3Bq0/BgJbUcwjN5dnQ/v2Eli6kK7
	 P98c+RgjRu82BvaaNn47ZBnj/f2ELUuFKg1jiBI1v2uB4H60Fi/5+c8K0wiQTZPhiZ
	 5VyFb67jYLkKQ==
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
Subject: [PATCH AUTOSEL 7.3] wifi: ath12k: align QMI target memory to 64 KB
Date: Mon, 21 Dec 2026 12:03:27 -0500
Message-ID: <20261221171316.1184659-892-sashal@kernel.org>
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

[ Upstream commit f7f05c443361ebaa503e054e882633913273b3fa ]

ath12k_qmi_alloc_chunk() allocates the target memory chunks the firmware
requests via dma_alloc_coherent() and hands the resulting physical
addresses to the firmware. The firmware does not require every chunk to
be aligned, but each unaligned chunk consumes extra TLB entries when the
firmware maps it, and too many unaligned chunks exhaust the TLB and make
the firmware crash. The firmware team recommends aligning the chunks to
64 KB so that the TLB stays within budget. dma_alloc_coherent() only
guarantees page alignment, so a chunk can end up unaligned.

Align the physical address handed to the firmware to 64 KB. A natural
allocation is often already 64 KB aligned, so try the exact size first
and keep it when it happens to be aligned; only when it is not, free it
and over-allocate by SZ_64K - PAGE_SIZE and round the base up. Since the
DMA allocator already guarantees page alignment, that padding is enough
to reach the next 64 KB boundary. Record the raw allocation in
paddr_unaligned/vaddr_unaligned/total_size so the chunk can still be
freed correctly.

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c5-00302-QCAHMTSWPL_V1.0_V2.0_SILICONZ-1.115823.3
Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00074-QCACOLSWPL_V1_TO_SILICONZ-1

Signed-off-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Reviewed-by: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
Link: https://patch.msgid.link/20260730-ath12k-align-qmi-memory-v1-3-0fef98dda614@oss.qualcomm.com
Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `f7f05c443361` to the checked-out Linux v7.3.6 tree with a
small adaptation.** This tree passes the DMA address returned by
`dma_alloc_coherent()` directly to ath12k firmware. Qualcomm reports
that enough misaligned chunks can exhaust the firmware TLB and crash the
device. The candidate fixes that path, and the author records testing on
two PCI chipsets. I verified that an adaptation applies and compiles
without either preceding commit in the upstream series. I did not run it
on hardware. [Local allocator](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/qmi.c:2636) · [Original
submission](https://lore.kernel.org/ath12k/20260730-ath12k-align-qmi-
memory-v1-3-0fef98dda614@oss.qualcomm.com/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `wifi: ath12k`. Verb `align`. The driver
should give firmware a 64 KiB-aligned base for dynamically allocated QMI
target memory. |
| 1.2 Tags | `Tested-on:` WCN7850 hw2.0 PCI,
`WLAN.HMT.1.1.c5-00302-QCAHMTSWPL_V1.0_V2.0_SILICONZ-1.115823.3`.
`Tested-on:` QCC2072 hw1.0 PCI,
`WLAN.COL.1.0.c2-00074-QCACOLSWPL_V1_TO_SILICONZ-1`. `Signed-off-by:`
Baochen Qiang `<baochen.qiang@oss.qualcomm.com>`. `Reviewed-by:`
Rameshkumar Sundaram `<rameshkumar.sundaram@oss.qualcomm.com>`. `Signed-
off-by:` Jeff Johnson `<jeff.johnson@oss.qualcomm.com>`. The message has
no `Fixes:`, `Reported-by:`, `Tested-by:`, `Acked-by:`, or stable `Cc:`.
[Commit Link trailer](https://patch.msgid.link/20260730-ath12k-align-
qmi-memory-v1-3-0fef98dda614@oss.qualcomm.com) |
| 1.3 Body | The author attributes the firmware crash to the extra TLB
entries needed to map misaligned chunks. The message identifies the
firmware team’s recommended alignment and the tested firmware builds. It
gives no affected kernel version, crash trace, or observed failure rate.
|
| 1.4 Hidden fix | “Align” describes the implementation. The body
explicitly identifies firmware crash prevention as its purpose. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | `qmi.c` gains 61 lines and loses 18. `qmi.h` gains
four. Six hunks change three functions, one private structure, and an
include. |
| 2.2 Hunk behavior | **1.** Include `linux/sizes.h` for `SZ_64K`.
**2.** `ath12k_qmi_free_mlo_mem_chunk()` frees shared coherent memory
using the original allocation and clears the owner and alias records.
**3.** `ath12k_qmi_free_target_mem_chunk()` does the same for ordinary
chunks, preserving `iounmap()` for fixed memory. **4.**
`ath12k_qmi_alloc_chunk()` gains local variables for the raw allocation.
**5.** It frees mismatched old allocations using the saved tuple, tries
the exact size first, retries with padding only after a successful
misaligned allocation, and applies the same byte offset to the DMA and
CPU addresses. Diagnostics report the attempted size. **6.**
`target_mem_chunk` gains the raw DMA address, CPU pointer, and
allocation size. |
| 2.3 Mechanism | This is a firmware mapping constraint. The local DMA
documentation gives a size-dependent alignment guarantee, which does not
give every small allocation a 64 KiB base. From a 4 KiB-aligned base,
the maximum adjustment is 60 KiB. Saving the original tuple also
satisfies the DMA API’s free contract. [DMA
alignment](/home/sasha/linux-cve/Documentation/core-api/dma-api-
howto.rst:451) · [DMA free contract](/home/sasha/linux-
cve/Documentation/core-api/dma-api.rst:66) |
| 2.4 Quality and risk | The aligned fast path keeps the first
allocation. The fallback costs a second allocation and can fail under
memory pressure. I found one detail worth adjusting locally. When
retiring a mismatched chunk, upstream clears `v.addr` but leaves the old
public `paddr` until replacement succeeds. The local PCI dump code uses
`paddr` as its validity check. The verified adaptation clears `paddr` at
retirement too. I found no report of a crash from that stale field. [PCI
dump check](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/pci.c:1431) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `786f34b5b4a4` moved the allocation into its current
helper, first present in v6.14-rc1. The underlying behavior is older.
Initial ath12k commit `d889913205cf` already allocated the exact size
and sent the resulting address to firmware. It first appeared in
v6.3-rc1. Both commits are ancestors of this checkout. This dates the
host behavior. The first affected firmware build is unknown. |
| 3.2 Fixes tag | No `Fixes:` target to follow. Inspection of the
original driver and the helper-extraction commit established provenance
independently. |
| 3.3 Related changes | The candidate is patch 3/3. `4e286c780d75`
changes the retry-size threshold per device. `a1af8645cf2d` changes
ordinary teardown to use a local chunk pointer and clears `paddr` and
`size`. Neither commit is an ancestor of local `HEAD`. |
| 3.4 Author | Baochen Qiang co-developed the original driver and
authored `303c017821d8`, an earlier QMI allocation-lifetime fix for
resume. The local `MAINTAINERS` entry names final signatory Jeff Johnson
as ath12k maintainer. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:22297) |
| 3.5 Dependencies | Both earlier patches affect the textual context.
The alignment calculation needs neither the per-device threshold nor the
local pointer spelling. I verified a backport retaining v7.3.6’s
`ATH12K_QMI_MAX_CHUNK_SIZE` and indexed teardown accesses. The threshold
change addresses a separate retry-policy issue. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID.
Its revision search returned v1, posted July 30, 2026. In the six-
message thread, Sundaram reviewed the series and Johnson confirmed
upstream application. I found no objection, requested revision, or
stable nomination in that thread. [Series
thread](https://lore.kernel.org/ath12k/20260730-ath12k-align-qmi-
memory-v1-0-0fef98dda614@oss.qualcomm.com/) |
| 4.2 Recipients | `b4 dig -w` identified Baochen Qiang, Jeff Johnson,
`linux-wireless@vger.kernel.org`, and `ath12k@lists.infradead.org`.
Sundaram supplied the review in a reply to the cover letter. [Review rep
ly](https://lore.kernel.org/ath12k/65b0de31-7bce-4ef7-af43-
7f298d867bc9@oss.qualcomm.com/) |
| 4.3 Bug report | The commit link points to the patch. The archive
search for the TLB-exhaustion description returned that submission. The
firmware diagnosis and two test configurations are documented. An
independent incident report and affected-user count remain unverified. |
| 4.4 Series | Patch 1 explains the 512 KiB firmware retry size on
WCN7850 and QCC2072. Patch 2 explains its teardown cleanup. The cover
letter and all three patches were present in the retrieved mailbox.
[Patch 1](https://lore.kernel.org/ath12k/20260730-ath12k-align-qmi-
memory-v1-1-0fef98dda614@oss.qualcomm.com/) · [Patch
2](https://lore.kernel.org/ath12k/20260730-ath12k-align-qmi-
memory-v1-2-0fef98dda614@oss.qualcomm.com/) |
| 4.5 Stable discussion | Stable-list searches by exact subject and by
the TLB failure description returned no matches. No stable-specific
technical objection or nomination was verified. |

### Phase 5 — Call paths

| Step | Record: |
|---|---|
| 5.1 Functions | `ath12k_qmi_alloc_chunk()`,
`ath12k_qmi_free_target_mem_chunk()`, and
`ath12k_qmi_free_mlo_mem_chunk()`. |
| 5.2 Callers | `ath12k_qmi_alloc_target_mem_chunk()` calls the
allocator for ordinary chunks and for the shared multi-link operation
(MLO) owner. Target cleanup is called from allocation failure,
allocation or assignment unwind, QMI deinitialization, and
`ath12k_qmi_free_resource()`. Its MLO branch calls the MLO free helper.
|
| 5.3 Callees and ownership | The helpers allocate and free coherent DMA
memory. Fixed mappings use `iounmap()`. The MLO group owns the
allocation, and the per-device record receives the usable address and
pointer. The group mutex covers dynamic allocation. [Allocation and MLO
ownership](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/qmi.c:2677) |
| 5.4 Reachability | QMI receive work dispatches the firmware memory-
request indication to `ath12k_qmi_msg_mem_request_cb()`. In dynamic mode
that callback allocates chunks, then queues the response event. The
response sends each chunk’s `paddr` and requested `size`. This is a
firmware startup or reload path. I found no direct unprivileged trigger.
[Request callback](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/qmi.c:3841) · [Firmware
response](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/qmi.c:2489) |
| 5.5 Similar patterns | ath12k’s data-ring code already keeps raw
addresses for freeing and derives an aligned usable address. The local
QMI target allocator has no equivalent alignment step. [Ring
allocation](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/dp.c:249) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target tree | `git describe HEAD` returned `v7.3.6`, commit
`1a0388846138e`. The Makefile agrees. The exact-size allocator and
direct address handoff are both present. [Kernel
Makefile](/home/sasha/linux-cve/Makefile:2) |
| 6.2 Backport difficulty | **Minor adaptation.** The unmodified
upstream diff fails `git apply --check` in ordinary teardown. The
adapted version passes the check against `HEAD`. I also applied it in
two stages to temporary copies of the local source and compiled `qmi.o`
after each stage. The checkout’s driver sources were untouched.
[Allocation bookkeeping
diff](/tmp/ath12k-alignment-v736.kQFsx8NF/01-track-allocation.diff) ·
[Alignment diff](/tmp/ath12k-alignment-v736.kQFsx8NF/02-align-
allocation.diff) |
| 6.3 Equivalent fix | The local source and path-limited history show
allocation reuse and smaller-chunk retry handling. Neither enforces the
firmware-facing 64 KiB alignment. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL**, specific to the ath12k Wi-Fi driver.
The exposure is on supported hardware using dynamic QMI target memory.
The callback sends fixed-region devices through a separate assignment
path. [Driver configuration](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/Kconfig:2) |
| 7.2 Activity | The 20 most recent local ath12k history entries include
DMA, IRQ, and resource-lifetime fixes. The driver is actively
maintained, while this allocation behavior dates to its introduction. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of ath12k devices running affected firmware in
dynamic-memory mode. The local hardware table includes both tested
chipsets. [WCN7850](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/wifi7/hw.c:451) ·
[QCC2072](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/wifi7/hw.c:718) |
| 8.2 Trigger | Firmware requests host memory and enough returned
addresses are misaligned to exhaust its mapping budget. The call path is
verified. The number of chunks needed, frequency in production, and
unprivileged reachability are unverified. |
| 8.3 Severity | **HIGH for the affected device.** The reported failure
is a Wi-Fi firmware crash. The PCI driver handles firmware crash
notifications through its recovery path. The evidence establishes no
host panic or security impact from the reported TLB exhaustion. [PCI
firmware crash handling](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/mhi.c:145) |
| 8.4 Trade-off | **High benefit, low-to-moderate regression risk.** The
fix prevents a reported device crash on a normal firmware path. The
costs are extra memory and another allocation attempt for misaligned
chunks, plus the need to preserve correct DMA ownership through reload
and teardown. |

### Phase 9 — Stable decision

**9.1 Record:** The deciding evidence is the firmware team’s diagnosis,
the exact matching host behavior in v7.3.6, hardware testing on two
supported devices, and a build-verified local adaptation. The concerns
are increased allocation pressure, the upstream diff’s size with
context, and the stale-`paddr` detail addressed in the adaptation.
Incident frequency and local hardware behavior remain unverified.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Correct and tested | **PASS.** The padding covers the maximum offset,
coherent frees use the original tuple, upstream records two hardware
tests, and the local adaptation compiles. |
| Real user-affecting bug | **PASS.** The author reports firmware TLB
exhaustion and a device crash. The relevant host path exists locally. |
| Important issue | **PASS.** Loss of Wi-Fi firmware operation is a
serious device failure. |
| Small and contained | **PASS for the split backport.** The change is
confined to ath12k QMI. The single upstream diff exceeds the local
rule’s 100-line limit with context. The two verified local diffs are 96
and 81 lines including headers and context. [Stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) |
| No new feature or API | **PASS.** The change affects private
allocation metadata and the address placed in the existing QMI response.
|
| Applies to this tree | **PASS with adaptation.** Both stages apply and
compile against v7.3.6. |

**9.3 Record:** This qualifies as a firmware workaround for a hardware-
specific crash.

**9.4 Record:** Backport the alignment fix to v7.3.6 using the local
allocation and teardown interfaces. Its technical benefit is independent
of the separate retry-threshold change.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | A path-limited subject search located `f7f05c443361` on an
upstream ref. `git show` matched the supplied subject, mechanism,
firmware builds, and trailers. |
| 2 | `git show --numstat --patch` confirmed six hunks and `+65/−18`.
Read all three functions, the private structure, DMA documentation, and
the PCI dump checks. Enumerated page-aligned offsets for 4, 8, 16, 32,
and 64 KiB pages. In each case the maximum offset equaled `64 KiB −
PAGE_SIZE`. |
| 3 | Range-limited `git blame`, original-file inspection, and `git
merge-base --is-ancestor` established the driver and helper release
boundaries. Path-limited file, function, and author histories identified
the reuse fix, the two series predecessors, and the author’s driver
work. Checked the maintainer entry. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m` and read all six retrieved
messages. Direct archive page fetches failed, including an HTTP 403 on
retry. Mailbox queries recovered the original discussion. The exact-
subject and list-filtered stable queries returned the archive’s no-match
response. |
| 5 | Semcode was unavailable. Searched the driver and read the QMI
dispatcher, callback registration, allocator, event worker, response
builder, ordinary and MLO cleanup, and sibling DMA-ring implementation.
|
| 6 | Checked `git describe HEAD`, the Makefile, source blobs, recent
file history, and worktree differences. The original apply check failed.
The adapted combined check passed. Both split diffs applied sequentially
and produced an x86-64 `qmi.o` at each stage. The resulting source
matched the combined adaptation. |
| 7 | Read ath12k `Kconfig`, `MAINTAINERS`, hardware entries in
`wifi7/hw.c`, and the last 20 path-limited driver commits. |
| 8 | Cross-checked the author’s failure description against the local
allocation, firmware response, and PCI recovery paths. Hardware testing
is upstream-reported. Local validation covered compilation and source
inspection. |
| 9 | Read the checkout’s stable rules, counted the upstream diff with
context, and measured both split diffs. No local firmware run,
independent crash count, or direct unprivileged trigger was verified or
used to justify the verdict. |

**YES**

 drivers/net/wireless/ath/ath12k/qmi.c | 79 +++++++++++++++++++++------
 drivers/net/wireless/ath/ath12k/qmi.h |  4 ++
 2 files changed, 65 insertions(+), 18 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/qmi.c b/drivers/net/wireless/ath/ath12k/qmi.c
index 6ac78db67b8eb..2549a35be9eab 100644
--- a/drivers/net/wireless/ath/ath12k/qmi.c
+++ b/drivers/net/wireless/ath/ath12k/qmi.c
@@ -14,6 +14,7 @@
 #include <linux/of_address.h>
 #include <linux/ioport.h>
 #include <linux/of_reserved_mem.h>
+#include <linux/sizes.h>
 
 #define SLEEP_CLOCK_SELECT_INTERNAL_BIT	0x02
 #define HOST_CSTATE_BIT			0x04
@@ -2583,20 +2584,28 @@ static void ath12k_qmi_free_mlo_mem_chunk(struct ath12k_base *ab,
 		mlo_chunk->v.ioaddr = NULL;
 	} else if (mlo_chunk->v.addr) {
 		dma_free_coherent(ab->dev,
-				  mlo_chunk->size,
-				  mlo_chunk->v.addr,
-				  mlo_chunk->paddr);
+				  mlo_chunk->total_size,
+				  mlo_chunk->vaddr_unaligned,
+				  mlo_chunk->paddr_unaligned);
+		mlo_chunk->vaddr_unaligned = NULL;
 		mlo_chunk->v.addr = NULL;
 	}
 
 	mlo_chunk->paddr = 0;
+	mlo_chunk->paddr_unaligned = 0;
 	mlo_chunk->size = 0;
-	if (fixed_mem)
+	mlo_chunk->total_size = 0;
+
+	if (fixed_mem) {
 		chunk->v.ioaddr = NULL;
-	else
+	} else {
 		chunk->v.addr = NULL;
+		chunk->vaddr_unaligned = NULL;
+	}
 	chunk->paddr = 0;
+	chunk->paddr_unaligned = 0;
 	chunk->size = 0;
+	chunk->total_size = 0;
 }
 
 static void ath12k_qmi_free_target_mem_chunk(struct ath12k_base *ab)
@@ -2621,14 +2630,17 @@ static void ath12k_qmi_free_target_mem_chunk(struct ath12k_base *ab)
 				if (!chunk->v.addr)
 					continue;
 				dma_free_coherent(ab->dev,
-						  chunk->prev_size,
-						  chunk->v.addr,
-						  chunk->paddr);
+						  chunk->total_size,
+						  chunk->vaddr_unaligned,
+						  chunk->paddr_unaligned);
+				chunk->vaddr_unaligned = NULL;
 				chunk->v.addr = NULL;
 			}
 
 			chunk->paddr = 0;
+			chunk->paddr_unaligned = 0;
 			chunk->size = 0;
+			chunk->total_size = 0;
 		}
 	}
 
@@ -2641,6 +2653,10 @@ static void ath12k_qmi_free_target_mem_chunk(struct ath12k_base *ab)
 static int ath12k_qmi_alloc_chunk(struct ath12k_base *ab,
 				  struct target_mem_chunk *chunk)
 {
+	dma_addr_t paddr;
+	size_t size;
+	void *vaddr;
+
 	/* Firmware reloads in recovery/resume.
 	 * In such cases, no need to allocate memory for FW again.
 	 */
@@ -2650,29 +2666,56 @@ static int ath12k_qmi_alloc_chunk(struct ath12k_base *ab,
 			goto this_chunk_done;
 
 		/* cannot reuse the existing chunk */
-		dma_free_coherent(ab->dev, chunk->prev_size,
-				  chunk->v.addr, chunk->paddr);
+		dma_free_coherent(ab->dev, chunk->total_size,
+				  chunk->vaddr_unaligned, chunk->paddr_unaligned);
 		chunk->v.addr = NULL;
+		chunk->vaddr_unaligned = NULL;
+		chunk->paddr_unaligned = 0;
+		chunk->total_size = 0;
 	}
 
-	chunk->v.addr = dma_alloc_coherent(ab->dev,
-					   chunk->size,
-					   &chunk->paddr,
+	/*
+	 * Each unaligned chunk costs the firmware extra TLB entries when
+	 * mapping it, and too many unaligned chunks exhaust the TLB and
+	 * crash the firmware, so align the base to 64 KB. The DMA
+	 * allocator only guarantees page alignment, but a natural
+	 * allocation is often already 64 KB aligned. Try the exact size
+	 * first and keep it when it happens to be aligned; only fall back
+	 * to over-allocating and rounding up when it is not.
+	 */
+	size = chunk->size;
+	vaddr = dma_alloc_coherent(ab->dev, size, &paddr,
+				   GFP_KERNEL | __GFP_NOWARN);
+	if (vaddr && !IS_ALIGNED(paddr, SZ_64K)) {
+		dma_free_coherent(ab->dev, size, vaddr, paddr);
+
+		size = chunk->size + SZ_64K - PAGE_SIZE;
+		vaddr = dma_alloc_coherent(ab->dev, size, &paddr,
 					   GFP_KERNEL | __GFP_NOWARN);
-	if (!chunk->v.addr) {
+	}
+
+	if (!vaddr) {
 		if (chunk->size > ab->hw_params->qmi_max_chunk_size) {
 			ab->qmi.target_mem_delayed = true;
 			ath12k_warn(ab,
-				    "qmi dma allocation failed (%u B type %u), will try later with small size\n",
-				    chunk->size,
+				    "qmi dma allocation failed (%zu B type %u), will try later with small size\n",
+				    size,
 				    chunk->type);
 			ath12k_qmi_free_target_mem_chunk(ab);
 			return -EAGAIN;
 		}
-		ath12k_warn(ab, "memory allocation failure for %u size: %u\n",
-			    chunk->type, chunk->size);
+		ath12k_warn(ab, "memory allocation failure for %u size: %zu\n",
+			    chunk->type, size);
 		return -ENOMEM;
 	}
+
+	chunk->vaddr_unaligned = vaddr;
+	chunk->paddr_unaligned = paddr;
+	chunk->total_size = size;
+
+	chunk->paddr = ALIGN(paddr, SZ_64K);
+	chunk->v.addr = (u8 *)vaddr + (chunk->paddr - paddr);
+
 	chunk->prev_type = chunk->type;
 	chunk->prev_size = chunk->size;
 this_chunk_done:
diff --git a/drivers/net/wireless/ath/ath12k/qmi.h b/drivers/net/wireless/ath/ath12k/qmi.h
index 6da10f3cb597c..1b1c88906f1e9 100644
--- a/drivers/net/wireless/ath/ath12k/qmi.h
+++ b/drivers/net/wireless/ath/ath12k/qmi.h
@@ -100,6 +100,10 @@ struct target_mem_chunk {
 		void __iomem *ioaddr;
 		void *addr;
 	} v;
+
+	dma_addr_t paddr_unaligned;
+	void *vaddr_unaligned;
+	u32 total_size;
 };
 
 struct target_info {
-- 
2.53.0

