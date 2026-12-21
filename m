Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873296;
	b=g5mJbJMHP+Xmg6wLl9AuLWIL4Vx8oW6jzf21Q0mQ6IWVour15S76UtT8B9zctLUCwRLm
	 a5zsh6a3by1pb5ZEX13fWJDblpM0dV/eVK6/Sfi6tHzg71nqilUhoaMrTFc+nzWYsZnvH
	 He5VmwzC69ngHLBLjg8L84GaOqC6bNDciV9SxZGincRHJ1qugXzdy0cjFaOSH/wYTSYfq
	 Wa/3VoVkRyNFSsy0Z7eSz02a8vrFRVEPXKgx1NkOo1xNsU8JmtneshHGfr6SGyVibexmB
	 /Zvl/7UUQpeg+avEHe5wnUeIBp1GSKL0Aiuwa/c2ycvbMkoRzJNZZHuJVAYNqkhqqmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873296;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=K62CwJib3MsaT2+WcgbDWWjoCIkHYbFrxtRT2siPlT8=;
	b=1wpO8QtVTOoewm4RpTovI2DR7I5SWR2Srz2HboUhRfb+4LS7dYuXjulscHOqlDMuKZWN
	 CuleqpROzSSz+Fzkr5KeVzGXxHTMOC0+oJRnHIEwtQMlIJAUOVpwvqGUVqeUakdFRPXAt
	 38unFW+Vc/+nhwPT+ouAh2xDxYP8U7EDKP7EoryVjAQ4EBc+moc6lVM52jXtPtz1Vhtnu
	 Q9I4HOfL2erxoDSo/vsUauVWhMgE3kKU7RYSc2msbpph/ggpxD30uPhPxNDWGEugpH0GO
	 0d8kMVIWVKOu8ZV+YtOSMrM4DZqN/ybmz91LDVIbl37Rc1D/yd55ajzNq+M6OUe3Law==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IfK8m0re;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE05606BA5A;
	Mon, 21 Dec 2026 17:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IfK8m0re
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A58A61F000DB;
	Mon, 21 Dec 2026 17:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873295;
	bh=K62CwJib3MsaT2+WcgbDWWjoCIkHYbFrxtRT2siPlT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IfK8m0reKyD4g6UTlK3PgrsKXgjXFKWtvMEOSRiVt/h7A3PMgCGAPob/3Vin4aHzp
	 AmjFE8m4tajnLiz7zXBc2z2iWNRedmMVftDRFiP2JKu6cVVEthPTRreE0EzkLfUS1M
	 J0MWLbzqZAgU6TZiLM/enQSIuOk9s1nomIc5QOpqMXeuK+3sgdT6HZ9bQDbeD4IXQd
	 7oaTazXT9503qSACr0ySv/5N93k83amvCcNFlp9TJIvS0e8Zfr+WChIiTTQq4Wr2u5
	 fVvMWZj9ABlWEfGNRG2SY7Y5cuKOaxD8fTEWacB6t+C/XuAKjYEMa9DhnI7qvo4hwb
	 wQxjHA4y6jXdQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Guo Zihao <guozh23@xiaopeng.com>,
	Liu Chao <liuc63@xiaopeng.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] media: saa7146: bound the page table build against its size
Date: Mon, 21 Dec 2026 11:49:28 -0500
Message-ID: <20261221171316.1184659-53-sashal@kernel.org>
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

From: Guo Zihao <guozh23@xiaopeng.com>

[ Upstream commit 07a721fe202f904f7b391c0675788a02ee8f1f1a ]

saa7146_pgtable_build_single() writes one entry per page of the DMA
buffer into the page table, without checking that the table has room for
them:

        ptr = pt->cpu;
        for_each_sg_dma_page(list, &dma_iter, sglen, 0) {
                *ptr++ = cpu_to_le32(sg_page_iter_dma_address(&dma_iter));
                nr_pages++;
        }

        /* safety; fill the page table up with the last valid page */
        fill = *(ptr-1);
        for (i = nr_pages; i < 1024; i++)
                *ptr++ = fill;

The table is allocated by saa7146_pgtable_alloc(), which asks
dma_alloc_coherent() for exactly PAGE_SIZE bytes and records the same
size in pt->size:

        pt->size = PAGE_SIZE;

That is 1024 __le32 entries, the number the fill loop already uses as a
literal. Buffers larger than 1024 pages therefore write past the end of
the coherent allocation, and the fill loop cannot compensate: by the
time it runs, ptr has already moved past the end.

The buffer size is reachable from userspace. vidioc_try_fmt_vid_cap()
accepts any bytesperline below (2 * PAGE_SIZE * depth) / 8 and any height
below the PAL/NTSC maximum, and derives sizeimage from them:

        if (f->fmt.pix.bytesperline > (2 * PAGE_SIZE * fmt->depth) / 8)
                f->fmt.pix.bytesperline = calc_bpl;

        f->fmt.pix.sizeimage = f->fmt.pix.bytesperline * f->fmt.pix.height;

With BGR32 (depth 32), bytesperline 32768 and height 576, sizeimage is
18874368 bytes, or 4608 pages. queue_setup() hands that size to vb2, so
a 4608 page buffer is allocated and the page table build writes 3584
entries past its end.

Reject a page table build that would not fit, and reject formats whose
sizeimage cannot fit in the tables, so the format is refused at
VIDIOC_S_FMT time rather than during buffer setup.

No Fixes tag. The page table layout and the 1024 entry literal come from
the original saa7146 driver.

Reviewed-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `07a721fe202f` to the checked-out Linux v7.3.6 tree with one
arithmetic adjustment.** The tree contains a userspace-reachable kernel
memory overwrite, and the candidate’s write-side check stops it. The
format-side check needs a `u64` byte limit. As submitted, its
multiplication wraps to zero on a supported 32-bit PowerPC configuration
and rejects every nonempty capture format. I verified that the adjusted
patch applies cleanly. [Checked backport
diff](/tmp/saa7146-review.5CdQgXAy/wide.patch)

### Phase 1 — Commit message

- **1.1 Record:** `media: saa7146`, verb `bound`. The stated intent is
  to keep DMA page-table writes within the allocated table and reject
  oversized capture formats early.
- **1.2 Record:** `Reviewed-by: Liu Chao <liuc63@xiaopeng.com>`.
  `Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>`. `Signed-off-by:
  Hans Verkuil <hverkuil+cisco@kernel.org>`. These are the complete
  trailers. There is no reporter, test, or bug-report trailer.
- **1.3 Record:** The author describes one 32-bit write per DMA page
  into a one-page allocation. On a 4 KiB-page kernel the table holds
  1,024 entries. Capture format negotiation can accept a buffer
  requiring more. The fill loop runs after those writes and cannot
  repair an overrun. The message gives a size calculation but no
  affected release, crash trace, or hardware test result.
- **1.4 Record:** This is an explicit memory-safety fix. The allocation,
  unchecked write, and subsequent fill are all visible in the local
  source. [Allocator and builder](/home/sasha/linux-
  cve/drivers/media/common/saa7146/saa7146_core.c:221)

### Phase 2 — Diff

- **2.1 Record:** `saa7146_core.c` adds 9 lines in
  `saa7146_pgtable_build_single()`. `saa7146_video.c` adds 11 in
  `vidioc_try_fmt_vid_cap()`. There are no deletions. Both hunks are
  confined to this driver.
- **2.2 Record:** The builder previously wrote every iterated entry. It
  now returns `-EIO` before the first write beyond capacity. Format
  negotiation previously accepted the computed `sizeimage`. It now
  returns `-EINVAL` above the byte limit. `S_FMT` propagates that error
  before storing the new format. [Format validation and
  setter](/home/sasha/linux-
  cve/drivers/media/common/saa7146/saa7146_video.c:404)
- **2.3 Record:** The defect is an out-of-bounds CPU write into coherent
  kernel memory. Counting entries at the write site protects the actual
  allocation even when the mapped buffer size differs from the
  negotiated image size.
- **2.4 Record:** The write guard passed exact-fit and over-capacity
  tests. The format guard has an independently verified regression. With
  256 KiB pages its mathematical limit is 16 GiB, and the submitted
  32-bit unsigned product evaluates to zero. The checked adjustment
  computes `const u64 max_sizeimage = (u64)(PAGE_SIZE / sizeof(__le32))
  * PAGE_SIZE` before comparing `sizeimage`. [Kernel page-size
  definition](/home/sasha/linux-cve/include/vdso/page.h:15)

### Phase 3 — Git history

- **3.1 Record:** The initial Git import, `1da177e4c3f4`
  (`v2.6.12-rc2`), already contains the one-page allocation, unchecked
  builder, 1,024-entry fill, and stride-derived image size. This is the
  earliest verified version. `b3b2dd372902` introduced the current DMA
  iterator, first released in v6.4.
- **3.2 Record:** There is no `Fixes:` target. Direct inspection of the
  original source and ancestry checks establish that the defect predates
  this checkout.
- **3.3 Record:** Relevant local changes include `0b6e30bd37ae` for
  videobuf2 conversion and `ff6dad2f95fb` for minimum format dimensions.
  Neither enforces table capacity.
- **3.4 Record:** Guo Zihao authored the patch. The scoped author search
  found no earlier local SAA7146 commit by Guo. Hans Verkuil, the final
  signatory, is the listed SAA7146 maintainer.
  [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:24253)
- **3.5 Record:** No prerequisite commit is needed. Both affected files
  at local `HEAD` are byte-for-byte identical to the candidate’s pre-
  patch files.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the exact patch ID to the September
  18, 2026 submission. `-a` found only v1. The retrieved thread
  contained one message, with no reply raising an objection or
  requesting stable inclusion. [Original
  submission](https://lore.kernel.org/linux-
  media/20260918071743.2421975-1-guozh23@xiaopeng.com/)
- **4.2 Record:** `b4 dig -w` identified Guo Zihao, Mauro Carvalho
  Chehab, Hans Verkuil, Liu Chao, `linux-media`, and `linux-kernel`.
  Liu’s review trailer appears in the original submission.
- **4.3 Record:** The submission supplies the author’s code analysis. It
  identifies no separate bug report, affected-user count, or observed
  crash.
- **4.4 Record:** The archive identifies a standalone `[PATCH]`. The
  revision and author searches found no companion patch.
- **4.5 Record:** Exact-subject archive search returned the media
  submission. I could not verify a separate stable-list discussion.
  Direct stable-archive access returned HTTP 403, and stable-specific
  exact queries produced no matching message.

### Phase 5 — Code semantics

- **5.1 Record:** The two modified functions are the single-table
  builder and capture-format validator identified in Phase 2.
- **5.2 Record:** The builder has three direct in-tree callers: packed-
  video table construction, VBI buffer initialization, and
  `saa7146_vmalloc_build_pgtable()`. The format validator serves the
  `TRY_FMT` callback and is called by `S_FMT`.
- **5.3 Record:** The builder iterates mapped DMA pages and stores
  little-endian addresses. Video and VBI initialization free their page
  tables on builder failure. The vmalloc caller unmaps and unwinds its
  allocations. [Video cleanup](/home/sasha/linux-
  cve/drivers/media/common/saa7146/saa7146_video.c:606) · [VBI
  cleanup](/home/sasha/linux-
  cve/drivers/media/common/saa7146/saa7146_vbi.c:263) · [Vmalloc
  cleanup](/home/sasha/linux-
  cve/drivers/media/common/saa7146/saa7146_core.c:186)
- **5.4 Record:** V4L2 format dispatch reaches the setter. The capture
  queue passes the saved `sizeimage` to videobuf2, whose buffer
  initialization invokes the driver’s table builder. This establishes
  reachability through ordinary capture-device operations. [Driver queue
  setup](/home/sasha/linux-
  cve/drivers/media/common/saa7146/saa7146_video.c:556) · [Videobuf2
  initialization](/home/sasha/linux-
  cve/drivers/media/common/videobuf2/videobuf2-core.c:537)
- **5.5 Record:** Planar video has a separate table-writing loop. The
  format check covers negotiated planar `sizeimage`, but that loop does
  not gain the per-write guard. The candidate therefore provides a
  stronger guarantee for the shared single-table builder. [Planar
  builder](/home/sasha/linux-
  cve/drivers/media/common/saa7146/saa7146_video.c:137)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. Both the unchecked write and the permissive format
  calculation are present.
- **6.2 Record:** `git apply --check` passed for both the submitted
  patch and the width-corrected backport. No context adaptation was
  required.
- **6.3 Record:** Path-limited history and inspection of the current
  function bodies found no equivalent capacity check.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL**, the SAA7146 PCI media driver. Capture
  exposure requires the corresponding hardware and driver configuration.
  [Driver Kconfig](/home/sasha/linux-
  cve/drivers/media/common/saa7146/Kconfig:2)
- **7.2 Record:** The last 20 driver-directory changes show continuing
  maintenance, including IRQ initialization, allocation cleanup, and
  V4L2 fixes. The table-capacity defect spans those changes.

### Phase 8 — Impact and risk

- **8.1 Record:** Users of enabled SAA7146 capture devices are affected.
  The checkout’s existing x86 `.config` disables media support. I
  separately verified a valid configuration enabling the driver, PCI,
  and 256 KiB pages together.
- **8.2 Record:** The overwrite requires a mapped capture buffer with
  more pages than its table can hold. It is independent of timing. The
  inspected capture path has no driver-specific privilege check beyond
  access to the device. Real-world frequency is unverified.
- **8.3 Record:** **CRITICAL** for kernel memory corruption. The
  unchecked store establishes the failure mode directly. A hardware
  crash or privilege escalation was not observed or used to reach the
  verdict.
- **8.4 Record:** Benefit is high for affected users. The unchanged
  candidate carries a demonstrated format-negotiation regression on
  PPC32. With the byte limit widened, the remaining backport risk is
  low: the write-site change is bounded, existing callers handle its
  error, and the format check preserves ordinary formats in the
  configurations tested.

### Phase 9 — Synthesis

- **9.1 Record:** The case for backporting rests on the verified
  overwrite, userspace reachability, existing cleanup paths, and exact
  source match. The case against taking the patch unchanged is the PPC32
  arithmetic regression. Remaining uncertainties are hardware behavior,
  incident frequency, and the extent of protection on the separate
  planar path.
- **9.2 Record:** The checklist below applies to this checkout. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9)

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **FAIL as submitted. PASS with the
verified arithmetic adjustment** for the targeted bounds. Testing
covered compilation and isolated boundary behavior. |
| Fixes a real user-reachable bug | **PASS** — capture buffer
initialization reaches the unchecked write. |
| Fixes an important issue | **PASS** — kernel memory corruption. |
| Small and contained | **PASS** — 20 added lines in two driver files
upstream, plus one local declaration for the adjusted limit. |
| No new feature or API | **PASS** — existing operations reject sizes
that exceed capacity. |
| Applies to this checkout | **PASS** — both apply checks succeeded. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  memory-corruption fix.
- **9.4 Record:** Take the width-corrected backport for v7.3.6. The
  adjusted comparison preserves ordinary capture on the verified PPC32
  configuration while retaining the entry bound.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the supplied subject on `origin/master`, read the commit
body and trailers with Git, and verified upstream ancestry. |
| 2 | Inspected both blob diffs, line counts, allocation, iterator,
setter, and error returns. Both patched translation units compiled as
x86-64 kernel objects. |
| 3 | Ran line-limited blame, inspected the initial import and later
commits, checked release ancestry with `merge-base --is-ancestor`, and
searched path-limited file and author history. |
| 4 | Ran `b4 dig` in default, revision, recipient, and mbox modes.
Independently fetched the thread with `b4 mbox -c` and searched the
archive by subject, author, and stable-list context. The direct web
fetch failed; the `b4` thread retrieval succeeded. |
| 5 | Traced V4L2 dispatch, driver queue registration, videobuf2
allocation and initialization, all three shared-builder callers, their
error handling, and the separate planar loop in local source. |
| 6 | Verified the tag and Makefile version, compared the two pre-patch
blob IDs, and ran both apply checks. The reviewed driver files remained
unchanged in the checkout. |
| 7 | Read `MAINTAINERS`, driver Kconfig, board configuration, and the
last 20 driver-directory commits. |
| 8 | Ran the patched builder with a mock DMA iterator at 1, 1,023,
1,024, and 1,025 entries on 4 KiB pages. Return values, padding, and the
end sentinel all passed. Resolved a PPC32/256 KiB/Hexium configuration
with Kconfig. Compiler checks on the actual format function showed an
ordinary 640×480 format returning `-EINVAL` with the submitted
expression and success with the named `u64` limit. |
| 9 | Checked the adjusted arithmetic on PPC32 with 64 KiB and 256 KiB
pages and on x86-64 with 4 KiB pages. Compiled the adjusted video object
and checked it against the local stable rules. Full hardware capture and
independent runtime-test reports remain unverified. |

**YES**

 drivers/media/common/saa7146/saa7146_core.c  |  9 +++++++++
 drivers/media/common/saa7146/saa7146_video.c | 11 +++++++++++
 2 files changed, 20 insertions(+)

diff --git a/drivers/media/common/saa7146/saa7146_core.c b/drivers/media/common/saa7146/saa7146_core.c
index 70d6ca00513f8..b705c4bcaffa9 100644
--- a/drivers/media/common/saa7146/saa7146_core.c
+++ b/drivers/media/common/saa7146/saa7146_core.c
@@ -252,6 +252,15 @@ int saa7146_pgtable_build_single(struct pci_dev *pci, struct saa7146_pgtable *pt
 
 	ptr = pt->cpu;
 	for_each_sg_dma_page(list, &dma_iter, sglen, 0) {
+		/*
+		 * The page table is exactly PAGE_SIZE large, i.e. it holds
+		 * PAGE_SIZE / sizeof(__le32) entries. Buffers needing more
+		 * pages would overflow it.
+		 */
+		if (nr_pages >= PAGE_SIZE / sizeof(__le32)) {
+			pr_err("page table too small\n");
+			return -EIO;
+		}
 		*ptr++ = cpu_to_le32(sg_page_iter_dma_address(&dma_iter));
 		nr_pages++;
 	}
diff --git a/drivers/media/common/saa7146/saa7146_video.c b/drivers/media/common/saa7146/saa7146_video.c
index 733e18001d0d4..c895c90b13785 100644
--- a/drivers/media/common/saa7146/saa7146_video.c
+++ b/drivers/media/common/saa7146/saa7146_video.c
@@ -410,6 +410,17 @@ static int vidioc_try_fmt_vid_cap(struct file *file, void *fh, struct v4l2_forma
 		f->fmt.pix.bytesperline = calc_bpl;
 
 	f->fmt.pix.sizeimage = f->fmt.pix.bytesperline * f->fmt.pix.height;
+
+	/*
+	 * The DMA page tables hold one entry per page and are exactly
+	 * PAGE_SIZE large. Reject formats whose buffer would need more
+	 * entries than the tables can hold.
+	 */
+	if (f->fmt.pix.sizeimage > PAGE_SIZE / sizeof(__le32) * PAGE_SIZE) {
+		DEB_D("sizeimage %d too large\n", f->fmt.pix.sizeimage);
+		return -EINVAL;
+	}
+
 	DEB_D("w:%d, h:%d, bytesperline:%d, sizeimage:%d\n",
 	      f->fmt.pix.width, f->fmt.pix.height,
 	      f->fmt.pix.bytesperline, f->fmt.pix.sizeimage);
-- 
2.53.0

