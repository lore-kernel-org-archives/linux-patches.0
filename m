Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875143;
	b=xPxtE80LDggevgoF+X/MszRcq4ldrA0fa20Nxo87uMlqyCI+S422+FhRpm4NUO7RDy3S
	 pUwPvjH8aFG6yoe7V7+dHFGRDwDyL5CvhQ5bd65Up1YnnyvhqtCM1W4ynhAZsoTDTsrzA
	 oo5fFLCl5g5T3jQi4NWUgF40uvWq9Sd4ey9Y38/L4OV+B4+jPIi7OYwLNzXpvxzD9gQza
	 FHE7FoRP7kmv+sP1XkYSGMp54O1I8jwobZ3HLMvFaNzQzX9c4IJrvWeem+PVA4mTplyBr
	 R4zR1Tk/iYJvKSnACgwJLalaKA0R+rcSGT64DInTYeRUUmhlYAMZd9gJ6OxVj+trCKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875143;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=zznYzddD03STWJm0x/4P3TU0DUggr0Q1Y3z35wWInSM=;
	b=Zfzr0dBqYEpML09qfvioyuZ3DCU+DFQH5y05kVayZ+mKHKe4JHirCl10xr1GcpfxwjpG
	 13uzRWMhyX8EUAFqo9JUOES2SJkl7TzEU1V5nAErmg2LsL3HOoh0hSaR+Hh5r4JTnaJ0R
	 l9ZZkrXgqIwVAVuJ3KEib1P3RW4pRDh1SlQ8/DMOpF5fonjrdbwKXQpLwgCJyD4K4DKHL
	 EvBlaMAy4hMozTnVL4fTs9NNbi2vLvV7KpoW0tHxSyhB84otEMno+siFXTj9PTHlCqEQZ
	 K210lGkD3ir4XkX/Gga3KkIlogbHjy4ObzHuyrpPF447pxdMLl5+tJv5f387vSKsnlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZaCyQDn6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1ABA608A206;
	Mon, 21 Dec 2026 17:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZaCyQDn6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EB1E1F000DA;
	Mon, 21 Dec 2026 17:45:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875142;
	bh=zznYzddD03STWJm0x/4P3TU0DUggr0Q1Y3z35wWInSM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZaCyQDn6LX4KliPm99+bwnXHP6FLx81DBhbl/dpcnk3liKb4ibjwsq1xhyvV9SuTh
	 9k5UUAz2q9mk5uPMzMC7GPQfBI4s2m9DW1uldps8+frVse3dHgR2UBsW4snqMD0ev4
	 kb2aq3byLvDD12D2Uhpn9V3LarkzFn/wykL7EBrPDc8WTWcyPSo1nOyNUdznVnhjHG
	 giZOscVBAo0u2w74Xosg77GjCpxe6TTkrqP237S9+nbX187CNs3MHIFOLsuKIKU5PW
	 AMAcJT/I08Di7esoafK9NkIBJUbELgcStOgW8u87QO6NKovUJrg7Fs+WdDhAp1iT/N
	 v4mLDLmWiedzA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chunfa Zhang <zcf1810@163.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] spi: fix zero-length scatterlist entries for vmalloc buffers
Date: Mon, 21 Dec 2026 12:06:20 -0500
Message-ID: <20261221171316.1184659-1065-sashal@kernel.org>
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

From: Chunfa Zhang <zcf1810@163.com>

[ Upstream commit daa9bdb942a6d90f6560f94f4a4804c66430b1dc ]

spi_map_buf_attrs() sizes the sg table with

	DIV_ROUND_UP(len + offset_in_page(buf), desc_len)

but fills the entries with

	min(desc_len, min(len, PAGE_SIZE - offset_in_page(buf)))

Those two expressions only agree when a page boundary coincides with a
chunk boundary.  On 64K pages with a controller whose max_seg_size is
smaller than PAGE_SIZE, a buffer that is not page aligned produces a
table that is one or more entries too large, and the trailing entries are
filled with length 0.

dma_map_sgtable() maps every entry up to sgt->orig_nents, so such an
entry reaches dma_direct_map_sg() -> dma_direct_map_page(size = 0).
dma_capable() computes end = addr + size - 1, i.e. addr - 1 for a zero
sized mapping, which is false for any buffer above the device DMA mask,
and swiotlb_map() then calls swiotlb_tbl_map_single(size = 0) ->
swiotlb_do_find_slots(), where

	BUG_ON(!nslots);

fires because nr_slots(0) is 0.  On 4K pages desc_len always equals
PAGE_SIZE and the page boundary absorbs the offset, which is why this has
only been observed after switching to 64K pages.

Fix the entry count to match the way the loop consumes the buffer.

Signed-off-by: Chunfa Zhang <zcf1810@163.com>
Link: https://patch.msgid.link/179334613930.227576.16591083055909656623@163.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `daa9bdb942a6` to the checked-out `v7.3.6` tree.** Its SPI
mapper contains the faulty scatterlist count, and the patch applies
without modification. The change prevents a reported kernel `BUG()` by
making the allocation agree with the loop that fills it. The corrected
count passed independent arithmetic tests. Hardware validation of the
fix remains unverified.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `spi` is the subsystem and `fix` is the action. The
stated intent is to eliminate zero-length scatterlist entries when
mapping vmalloc buffers. |
| 1.2 Tags | `Signed-off-by: Chunfa Zhang <zcf1810@163.com>` and
`Signed-off-by: Mark Brown <broonie@kernel.org>`. The `Link` trailer
points to the [v2 submission](https://patch.msgid.link/179334613930.2275
76.16591083055909656623@163.com). These are the complete trailers. |
| 1.3 Body | The author describes a crash observed after switching to 64
KiB pages. The allocator counts the initial page offset as transfer
data, while the fill loop consumes only actual bytes and restarts
segmentation at each page boundary. An overcount can therefore send a
zero-length entry to DMA mapping. The body identifies the SWIOTLB
assertion but gives no kernel release or stack trace. |
| 1.4 Hidden fix | This is an explicit correctness fix. Its scope also
includes the `CONFIG_HIGHMEM` kmap case because that case shares the
vmalloc counting branch. |

## Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `drivers/spi/spi.c`, 18 insertions and 2
deletions, all in `spi_map_buf_attrs()`. |
| 2.2 Before and after | The old code rounds up `(len + offset) /
desc_len` once. The replacement counts the bytes in the first page, the
chunks needed for each subsequent full page, and the chunks in the final
partial page. This models the existing fill loop, which stops at either
the segment limit or the page boundary. [Local count and fill
loop](/home/sasha/linux-cve/drivers/spi/spi.c:1342) |
| 2.3 Mechanism | This is a scatterlist sizing error on the normal DMA
preparation path. An overcount can leave entries after all bytes have
been consumed. Independent arithmetic tests also found undercounts when
the segment size does not divide the page size. In that case the local
loop can exhaust its entry count with bytes left over. |
| 2.4 Quality | The fix changes only the count for page-backed buffers.
The revised calculation matched the fill loop in 113,712 exhaustive
reduced-page cases, 384 comparisons using 4 KiB and 64 KiB pages, and
30,000 compiled C comparisons. The C checks included zero lengths and
used the count and fill expressions extracted from the candidate. |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | `65598c13fd66` introduced the offset
formula in v4.3, when `desc_len` equalled `PAGE_SIZE`. `df88e91bbfd1`
first allowed a smaller device segment size in v4.6 while retaining that
formula. `ce99319a182f` supplied the present page-aware fill calculation
in v4.17. All three are ancestors of local `HEAD`. |
| 3.2 Fixes target | The candidate has no `Fixes:` trailer. Blame, the
historical diffs, and release-tag ancestry establish the sequence above
independently. |
| 3.3 Related history | Recent local changes address partial-map
rollback, DMA-device bookkeeping, and KUnit coverage. They leave the
count intact. The candidate was submitted as a standalone patch. |
| 3.4 Author | A path-limited author search found this candidate as
Chunfa Zhang’s only `drivers/spi/` commit in the inspected
`origin/master` history. Mark Brown is the listed SPI maintainer and
signed the commit. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:25838) |
| 3.5 Prerequisites | The patch uses existing local variables and
arithmetic helpers. The complete local `spi_map_buf_attrs()` body
matches the candidate’s parent. No prerequisite backport was identified.
|

## Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Revisions and review | `b4 dig` matched v2 by patch ID. It found
v1 on October 21 and v2 on October 30, 2026. The additional v1 posting
was a sign-off spelling resend. Brown objected to v1 returning success
for a wholly zero-length transfer because callers and KUnit rely on an
error. V2 dropped that early return. It was the latest revision found.
[Maintainer review](https://lore.kernel.org/r/179304133837.199157.673055
0891265304113.b4-review@b4) · [v2 submission](https://patch.msgid.link/1
79334613930.227576.16591083055909656623@163.com) |
| 4.2 Recipients | `b4 dig -w` identified Chunfa Zhang, Mark Brown,
`linux-spi@vger.kernel.org`, and `linux-kernel@vger.kernel.org`. Brown
reviewed v1 and acknowledged applying v2 to his SPI tree. [Maintainer re
ply](https://lore.kernel.org/r/179357789840.1716893.13299052372879866631
.b4-ty@b4) |
| 4.3 Bug report and testing | The v2 submission says a reporter hit the
`BUG()` on an arm64 board running 6.1.158 with 64 KiB pages. The author
reported 20,000 randomized comparisons against the fill loop and
explicitly said the fix had not been boot-tested on hardware. The number
of affected systems is unknown. [Author’s test notes](https://patch.msgi
d.link/179334613930.227576.16591083055909656623@163.com) |
| 4.4 Series | The maintainer identified the patch as `[1/1]`. The
review change concerned zero-length error handling. The sizing change
carried forward from v1. |
| 4.5 Stable discussion | Searches of the stable archive by exact
subject and by `spi_map_buf_attrs` plus `nslots` returned no matches.
Neither retrieved review thread contained a stable nomination or an
objection to backporting. |

## Phase 5 — Call paths and impact surface

| Step | Record: |
|---|---|
| 5.1 Function | `spi_map_buf_attrs()` is the sole modified function. |
| 5.2 Callers | `__spi_map_msg()` calls it for TX and RX buffers on
transfers accepted by the controller’s `can_dma()` callback. The other
direct caller is `spi_map_buf()`, used by the SPI-memory DMA helper.
[Message mapping](/home/sasha/linux-cve/drivers/spi/spi.c:1449) · [SPI-
memory mapping](/home/sasha/linux-cve/drivers/spi/spi-mem.c:39) |
| 5.3 Callees | The mapper allocates the table with `sg_alloc_table()`,
resolves each page with `vmalloc_to_page()` or `kmap_to_page()`, fills
entries with `sg_set_page()`, and calls `dma_map_sgtable()`. The DMA
layer passes `sgt->orig_nents` to the backend. [SPI
mapper](/home/sasha/linux-cve/drivers/spi/spi.c:1352) · [DMA
mapping](/home/sasha/linux-cve/kernel/dma/mapping.c:331) |
| 5.4 Reachability | The synchronous transfer path and SPI worker both
reach the message pump, which invokes `spi_map_msg()`. Userspace
`spidev` operations can reach the pump, but `spidev` allocates its
transfer buffers with `kmalloc()`. That trace establishes ordinary SPI
I/O reachability only. An unprivileged trigger for the affected buffer
branch was not verified. [Message pump](/home/sasha/linux-
cve/drivers/spi/spi.c:1990) · [spidev buffers](/home/sasha/linux-
cve/drivers/spi/spidev.c:589) |
| 5.5 Similar patterns | A search under `drivers/spi/` found the faulty
offset-plus-length expression only in this mapper. TX, RX, and the SPI-
memory wrapper share the correction. |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The old count and page-limited fill loop are both
present. [Local source](/home/sasha/linux-cve/drivers/spi/spi.c:1344) |
| 6.2 Apply check | `git apply --check --index --verbose` succeeded. The
sole hunk matched with a nine-line offset and required no edits. |
| 6.3 Other fixes | Local history includes fixes for element size,
integer types, and zero-length dummy transfers. None corrects this
count. Comparing the function with the candidate parent also ruled out
an equivalent local fix. |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**. This is shared SPI core code used by
DMA-capable controllers. Exposure depends on the transfer buffer and DMA
device. |
| 7.2 Activity | The latest 20 local `drivers/spi/` commits include DMA
setup and mapping-error fixes in OMAP and Meson drivers. The core file
also has recent DMA error-handling work. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Exposed systems use SPI DMA with a vmalloc or
qualifying highmem kmap buffer and a device segment limit smaller than
the page. The workspace’s current `.config` disables SPI. That
configuration cannot exercise the path, but the checked-out tree
supports affected configurations. |
| 8.2 Conditions | The mismatch depends on the page offset, length, and
segment limit. It is deterministic. The 64 KiB observation is credible,
but page size alone does not determine exposure. The local DMA helper
accepts a device-specific segment limit and defaults to 64 KiB.
Frequency and unprivileged reachability remain unverified. [DMA segment
limit](/home/sasha/linux-cve/include/linux/dma-mapping.h:667) |
| 8.3 Severity | **CRITICAL when the assertion fires.** The local
direct-mapping backend passes each entry’s length to
`dma_direct_map_phys()`. If an empty entry takes the bounce path and the
resulting allocation size is zero, this tree reaches `BUG_ON(!nslots)`
in `swiotlb_search_pool_area()`. These are the local function names
corresponding to the reporter’s stack description. [Direct DMA
mapping](/home/sasha/linux-cve/kernel/dma/direct.c:608) · [SWIOTLB
sizing](/home/sasha/linux-cve/kernel/dma/swiotlb.c:1586) ·
[Assertion](/home/sasha/linux-cve/kernel/dma/swiotlb.c:1174) |
| 8.4 Trade-off | **High benefit for exposed systems, low regression
risk.** The change prevents malformed DMA tables and a reported crash.
Its scope is one calculation, its arithmetic was independently checked,
and v2 addresses the maintainer’s error-handling concern. The main
residual uncertainty is hardware validation. |

## Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on the reported hardware
failure, the matching local defect and assertion, the tested correction,
maintainer review, and a clean apply. The limits are the configuration-
specific exposure, unknown incidence, and lack of a verified post-fix
hardware run.

**9.2 Record:** The candidate meets the requested stable criteria.
[Local stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The count models the existing
loop page by page. Both the author’s tests and independent comparisons
passed. |
| Fixes a real user-affecting bug | PASS | Reported arm64 board failure
and independently verified local counting error. |
| Important issue | PASS | A malformed DMA entry can reach a kernel
`BUG()`. |
| Small and contained | PASS | One function, one hunk, 18 additions and
2 deletions. |
| No new feature or API | PASS | Internal arithmetic change. |
| Applies to the local tree | PASS | Index-aware dry run succeeded
without adjustment. |

**9.3 Record:** No exception category is needed. This qualifies as a
runtime crash fix.

**9.4 Record:** Backport the reviewed v2 commit unchanged to `v7.3.6`.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, `HEAD`, Makefile version, and `git
describe`. Scoped subject searches located the upstream object on
`origin/master`. Read its full message and trailers. |
| 2 | Read the patch, `--numstat`, and the local fill loop. Compared old
and revised counts against loop consumption. All 113,712 reduced-page
cases and 384 page-size checks passed for the revision. Compiled the
extracted C expressions with undefined-behavior instrumentation and
passed 30,000 further comparisons across 4, 16, and 64 KiB pages. |
| 3 | Ran bounded line blame, inspected the introducing and intermediate
diffs, checked ancestry against release tags and `HEAD`, and searched
file and author history. Verified the count’s origin, the introduction
of sub-page segment limits, the later fill-loop fix, and the SPI
maintainer entry. |
| 4 | Ran `b4 dig` in patch-ID, revision, recipient, and mbox modes.
Read both review threads and the v1 resend. Direct web fetches failed,
and one `lei` query timed out. `b4` and its archive client recovered the
messages. Two scoped stable-archive searches returned the archive’s no-
match response. |
| 5 | With semcode unavailable, searched the source for direct callers,
wrapper callers, sibling expressions, and `spidev` buffer allocation.
Read the SPI pump, scatterlist allocator, DMA dispatch, direct mapper,
and SWIOTLB allocation path. |
| 6 | Compared the full local mapper with the candidate parent, searched
local history for equivalent fixes, and ran the index-aware apply check.
The function bodies matched, the patch applied, and the tracked worktree
had no changes. |
| 7 | Read `MAINTAINERS` and the latest 20 path-limited subsystem
commits to verify ownership and activity. |
| 8 | Checked `.config`, DMA segment defaults, bounce-buffer size and
alignment handling, and the zero-slot assertion. **Unverified:** post-
fix hardware behavior, incidence, and an unprivileged trigger. Kernel
KUnit tests were inspected but not run. |
| 9 | Compared the verified results with the checked-out stable rules.
The technical decision requires neither a stable nomination nor an
assumption about deployment prevalence. |

**YES**

 drivers/spi/spi.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
index 17bf07182358f..bd4d7cdd0634b 100644
--- a/drivers/spi/spi.c
+++ b/drivers/spi/spi.c
@@ -1340,8 +1340,24 @@ static int spi_map_buf_attrs(struct spi_controller *ctlr, struct device *dev,
 	int i, ret;
 
 	if (vmalloced_buf || kmap_buf) {
-		desc_len = min_t(unsigned long, max_seg_size, PAGE_SIZE);
-		sgs = DIV_ROUND_UP(len + offset_in_page(buf), desc_len);
+		size_t off = offset_in_page(buf);
+		size_t first = min_t(size_t, len, PAGE_SIZE - off);
+		size_t rest;
+
+		desc_len = min_t(size_t, max_seg_size, PAGE_SIZE);
+		/*
+		 * The buffer is first split at page boundaries, then every
+		 * piece is split into desc_len chunks.  Sizing the table with
+		 * DIV_ROUND_UP(len + off, desc_len) does not model that and
+		 * leaves zero-length entries whenever a page boundary does
+		 * not coincide with a chunk boundary (which trips
+		 * BUG_ON(!nslots) in swiotlb on 64K pages).
+		 */
+		sgs = DIV_ROUND_UP(first, desc_len);
+		rest = len - first;
+		sgs += (rest / PAGE_SIZE) * DIV_ROUND_UP(PAGE_SIZE, desc_len);
+		if (rest % PAGE_SIZE)
+			sgs += DIV_ROUND_UP(rest % PAGE_SIZE, desc_len);
 	} else if (virt_addr_valid(buf)) {
 		desc_len = min_t(size_t, max_seg_size, ctlr->max_dma_len);
 		sgs = DIV_ROUND_UP(len, desc_len);
-- 
2.53.0

