Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874691;
	b=CvHLtmSUAds1mgXNxjphDIEkqtqH7GcZ3wN2jTyzSjZ9lJWm2PDsVAKy3S0ZfLxvp/x+
	 yvEl+I4U/HXnySZjLggo/ddDr4XTlHI9sJ0gYj4oDgmnbBiE6Wn97BvbOMGJODclH8uIY
	 gxXeFE6AfFQ5UtF69u616m3TX/+wmqcFe/6ZsH4pmSLu6eX1OdTQRmW3VBc/SBXyl3Kjt
	 sXr6ugTIFDZjNlfwfGcbgNdY/TyASTgZv+EtvEOYTBnKfL3UEc5vSJPTLzvytOtX7spYl
	 6ME+B196MphLw11xzGlBmCdUptC95qhte7XLES2sPMhsnTxqzclcmkdb5XKKsOEuYfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874691;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=Poz5d5vSLqEnlk7+c1b0yMJ5XEfJvmDS8HC1XSFSrAU=;
	b=eaK54LNvsp6fBnrcQT6v4xYR8MLQCr7NxEgOzLjWlivVcSYD4fo3oscavMJr9jSk/2ef
	 dV2p6p2ZEV/kwfRm5UVJBh8MPMPzdSWFIRCFOfZ6q35ROGOQVMX+PS+LKaC2RmFQXrRUB
	 PwG67NlhoxwWAznKCw3vG8VjDIyalwMpAPK8wXjEhbQpx9bjIcpUGpCjetkRNJqyft4HR
	 g5HudclOdYaIjka2YpiWRqHg5+hAks4cPyDdCe/j/XTBHxlWCcgixX3TAkQlxUvmyXmP5
	 gMFsGv+DmaMt+WoU9NPwF/SvJZKNc7jWXQPtqjBrE1GXduQRwWr/6FNm2CXDspSTChQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRYXXA+c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD9060B5070;
	Mon, 21 Dec 2026 17:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRYXXA+c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D28231F000DC;
	Mon, 21 Dec 2026 17:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874691;
	bh=Poz5d5vSLqEnlk7+c1b0yMJ5XEfJvmDS8HC1XSFSrAU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oRYXXA+cR8uEE8Lw5Y/B81Sp09rM5PArp8UbWb7/js3qJxfoSwe/aTXZoBmdzmTmP
	 70ya8TEY0yf6MPonefCOv/AJ/Er2NuhLUMtLyk3FRrzhFWfVcHzYAi+njnMJwXNyXb
	 kciVU5c557lY1vljjr8I4zABKv1dNhGgTWDK7UzrN2mFcyATuaFQiovBt7pZ5Xo2UI
	 1SeTKmFcWv6kuBzWDIbsgGezXH+IuNqO7mU+WpO4Z/q8HC+SaGQ2iQrehrDIokq0Kz
	 9ZgEDvOakauhYWsZvZsQKIRhc3nDInnrJkskUg7Nmd5/HDsfFY50+sxxUQOSosq076
	 rhujeEcj/xkPQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	robdclark@gmail.com,
	quic_abhinavk@quicinc.com,
	dmitry.baryshkov@linaro.org,
	airlied@gmail.com,
	daniel@ffwll.ch,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] drm/msm/gem: Mmap imported dma-bufs via the exporter
Date: Mon, 21 Dec 2026 12:02:03 -0500
Message-ID: <20261221171316.1184659-808-sashal@kernel.org>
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

From: Rob Clark <robin.clark@oss.qualcomm.com>

[ Upstream commit 8eb4e2f0dd77e8a1b62702d1cf676e399689ddc0 ]

This was always the way it was supposed to work, and when we drop the
page array for imported dma-bufs our fault handling path will no longer
work.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Patchwork: https://patchwork.freedesktop.org/patch/757703/
Message-ID: <20261002152948.85308-3-robin.clark@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `8eb4e2f0dd77` to the checked-out v7.3.6 tree.** With
`CONFIG_DMABUF_DEBUG=y` on arm64, MSM can successfully import a dma-buf
without obtaining valid page pointers for its CPU fault handler. The
candidate fixes that existing mapping error independently of the later
patch that removes the page array. It applies cleanly, and a Snapdragon
hardware test verified that the exporter-backed mapping exposed the
correct buffer contents. [Local import code](/home/sasha/linux-
cve/drivers/gpu/drm/msm/msm_gem.c:1303) · [Hardware test report](https:/
/lore.kernel.org/all/20260928053901.7270-1-liujianfeng1994@gmail.com/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `drm/msm/gem`. Action `Mmap`. The stated
  intent is to map imported buffers through their exporter.
- **1.2 Record:** The complete trailers are `Signed-off-by: Rob Clark
  <robin.clark@oss.qualcomm.com>`, `Reviewed-by: Christian König
  <christian.koenig@amd.com>`, `Patchwork:
  https://patchwork.freedesktop.org/patch/757703/`, and `Message-ID:
  <20261002152948.85308-3-robin.clark@oss.qualcomm.com>`. There are no
  `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, `Link`, or `Cc`
  trailers. [Original
  patch](https://patchwork.freedesktop.org/patch/757703/)
- **1.3 Record:** Clark explains that MSM's fault handler relies on an
  import page array the series will remove. The message gives no
  affected version, observed crash, or reproduction. [Patch submission](
  https://lore.kernel.org/all/20261002152948.85308-3-
  robin.clark@oss.qualcomm.com/)
- **1.4 Record:** The patch also fixes a present-day correctness issue.
  Allocating the array gives MSM no guarantee that the dma-buf
  attachment supplied any page pointers to put in it. The local debug
  wrapper deliberately withholds those pointers. [DMA-buf
  wrapper](/home/sasha/linux-cve/drivers/dma-buf/dma-buf.c:877) · [PRIME
  conversion](/home/sasha/linux-cve/drivers/gpu/drm/drm_prime.c:1055)

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/gpu/drm/msm/msm_gem.c`, with 24
  additions and no deletions. Three hunks cover a module namespace
  declaration, `msm_gem_fault()`, and `msm_gem_object_mmap()`. [Patch
  diff](https://patchwork.freedesktop.org/patch/757703/)
- **2.2 Record:** The first hunk imports the `DMA_BUF` symbol namespace.
  The second makes an unexpected imported-object fault warn once and
  return `VM_FAULT_SIGBUS`. The third clears MSM's VMA operations and
  private pointer, calls `dma_buf_mmap()` at buffer offset zero, and
  drops the mapping's GEM reference on success. On error, the callback
  returns the errno and DRM core drops the reference. Native objects
  continue through the existing MSM mapping code. [DRM reference
  handling](/home/sasha/linux-cve/drivers/gpu/drm/drm_gem.c:1231) ·
  [DMA-buf mmap](/home/sasha/linux-cve/drivers/dma-buf/dma-buf.c:1603)
- **2.3 Record:** The bug is use of invalid backing-page information. On
  arm64 the debug wrapper supplies DMA lengths separately and leaves the
  ordinary scatterlist lengths zero. The page iterator consequently
  yields no pages. `drm_prime_sg_to_page_array()` can still return
  success, and MSM's fault handler later uses an entry as a page
  pointer. Delegating the mapping lets the exporter use its own backing
  storage. [Debug wrapper](/home/sasha/linux-cve/drivers/dma-buf/dma-
  buf.c:900) · [Page iterator](/home/sasha/linux-
  cve/lib/scatterlist.c:739) · [MSM fault handler](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/msm_gem.c:356)
- **2.4 Record:** The reference handling matches the local DRM shmem
  helper. Clearing both VMA fields also handles exporters that leave
  them untouched. The compatibility change is observable: an exporter
  can reject a mapping, and an exporter without an mmap callback yields
  `-EINVAL`. [Shmem precedent](/home/sasha/linux-
  cve/drivers/gpu/drm/drm_gem_shmem_helper.c:751) · [DMA-buf callback
  check](/home/sasha/linux-cve/drivers/dma-buf/dma-buf.c:1609)

### Phase 3 — Git history

- **3.1 Record:** Blame and release ancestry place MSM's import page-
  array design in `05b849111c074` (“drm/msm: prime support”), first
  released in v3.13. `510410bfc034c` introduced the object mmap callback
  in v5.15. The specific debug-wrapper implementation examined here,
  `51db5336e16de`, was present by v7.0 and is an ancestor of this
  checkout.
- **3.2 Record:** There is no `Fixes:` target to follow. The history
  above identifies the origin of the relevant behavior.
- **3.3 Record:** This is patch 2 of 6. Patch 1, `fa0c0504e855`, adds a
  residency helper. Patch 6, `245bfde850a83`, removes the imported page
  array. Local fixes `e6863b085606f` and `df68029e639b4` concern import
  error handling and reservation setup. Neither changes CPU mmap
  dispatch. [Series cover letter](https://lore.kernel.org/all/2026100215
  2948.85308-1-robin.clark@oss.qualcomm.com/)
- **3.4 Record:** Rob Clark is the listed Qualcomm Adreno maintainer and
  authored both local import fixes above. Christian König, the reviewer,
  is a listed dma-buf maintainer. [Adreno
  maintainers](/home/sasha/linux-cve/MAINTAINERS:8278) · [DMA-buf
  maintainers](/home/sasha/linux-cve/MAINTAINERS:7682)
- **3.5 Record:** The candidate uses no helper introduced by patch 1.
  Its APIs and namespace exist locally. The dependency runs forward:
  removing the page array requires replacing the old fault path.
  Exporter mmap already works as a standalone change.

### Phase 4 — Mailing lists and testing

- **4.1 Record:** `b4 dig` matched the upstream patch by patch ID. It
  found v1 on September 26 and v2 on October 2, 2026. Both revisions of
  patch 2 and the commit have the same patch ID. König reviewed patch 2
  and acknowledged the rest of the series. I found no objection or
  stable nomination for patch 2 in either submission thread. [Review rep
  ly](https://lore.kernel.org/all/86ffe7f8-88f6-429f-bc4e-
  468fba5ed668@amd.com/) · [v2 submission](https://lore.kernel.org/all/2
  0261002152948.85308-3-robin.clark@oss.qualcomm.com/)
- **4.2 Record:** `b4 dig -w` confirmed the recipients included König,
  Sumit Semwal, Dmitry Baryshkov, Jianfeng Liu, and the `dri-devel`,
  `linux-arm-msm`, `freedreno`, and `linux-media` lists. König supplied
  the recorded review. [Submission
  headers](https://patchwork.freedesktop.org/patch/757703/)
- **4.3 Record:** Clark described limited foreign-import testing in v1.
  In a separate thread, Liu reported a targeted test on one Snapdragon
  X1E78100 with `DMABUF_DEBUG=y`: writes through the CMA-heap mapping
  were visible through MSM's GEM mapping and vice versa. He tested the
  series on a v7.3-rc4-based kernel. This verifies the changed CPU
  mapping path on hardware. [Clark's testing note](https://lore.kernel.o
  rg/all/20260926183051.25754-1-robin.clark@oss.qualcomm.com/) · [Liu's
  test results](https://lore.kernel.org/all/20260928053901.7270-1-
  liujianfeng1994@gmail.com/)
- **4.4 Record:** Liu separately documented GPU translation faults and
  IOMMU unmap warnings during video decode. Those involve device
  mappings outside the candidate. His proposed IOMMU follow-up was
  withdrawn after review. The CPU mmap change has no dependency on it.
  [Test matrix](https://lore.kernel.org/all/20260928053901.7270-1-
  liujianfeng1994@gmail.com/) · [Follow-up withdrawal](https://lore.kern
  el.org/all/20260929032744.37269-1-liujianfeng1994@gmail.com/)
- **4.5 Record:** Searches of the stable list by subject and underlying
  debug issue found no relevant nomination or technical objection.
  Direct archive searches had access failures, so this is limited to the
  results recovered through `lei` and the retrieved threads.

### Phase 5 — Code semantics

- **5.1 Record:** The modified functions are `msm_gem_object_mmap()` and
  `msm_gem_fault()`. MSM registers them as its GEM mmap callback and VMA
  fault callback respectively. [Callback tables](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/msm_gem.c:1184)
- **5.2 Record:** `drm_gem_mmap_obj()` invokes the object mmap callback
  for a DRM-file mapping. The VM invokes `msm_gem_fault()` through
  `vm_ops->fault` on an MSM-owned mapping. The PRIME export helper also
  calls the object mmap callback for exported GEM objects. PRIME re-
  export of a foreign import returns the original dma-buf. [DRM
  mmap](/home/sasha/linux-cve/drivers/gpu/drm/drm_gem.c:1222) · [PRIME
  mmap](/home/sasha/linux-cve/drivers/gpu/drm/drm_prime.c:761) · [Re-
  export](/home/sasha/linux-cve/drivers/gpu/drm/drm_prime.c:451)
- **5.3 Record:** The old fault path locks the object, obtains
  `get_pages()`, and passes a page-derived PFN to `vmf_insert_pfn()`.
  The new import path calls `dma_buf_mmap()`, which validates the range,
  sets the VMA file and offset, and invokes the exporter's mmap
  callback. The tested CMA exporter installs its own fault handler and
  uses its own pages. [MSM fault](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/msm_gem.c:330) · [CMA
  exporter](/home/sasha/linux-cve/drivers/dma-buf/heaps/cma_heap.c:168)
- **5.4 Record:** The imported mapping is reachable from ordinary
  userspace with access to the DRM render node and buffer. PRIME import
  and MSM GEM info are render-allowed. MSM's `GET_OFFSET` accepts the
  imported handle, and DRM mmap checks the caller's access to the
  object. [MSM GEM info](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/msm_drv.c:594) · [PRIME ioctl
  permissions](/home/sasha/linux-cve/drivers/gpu/drm/drm_ioctl.c:681) ·
  [DRM access check](/home/sasha/linux-
  cve/drivers/gpu/drm/drm_gem.c:1304)
- **5.5 Record:** Both the local shmem helper and Panthor already clear
  the VMA state, delegate to the exporter, and drop the GEM reference on
  success. The local PRIME helper documentation also warns against
  servicing imported-buffer faults from its page array. [Panthor
  precedent](/home/sasha/linux-
  cve/drivers/gpu/drm/panthor/panthor_gem.c:743) · [PRIME
  documentation](/home/sasha/linux-cve/drivers/gpu/drm/drm_prime.c:1048)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138`. The local `msm_gem_import()` allocates the array, and
  `msm_gem_fault()` consumes it. Commit `5e0ed1108504d` reverted
  enabling `DMABUF_DEBUG` by default on debug kernels. The option
  remains selectable and the page-stripping wrapper remains active when
  selected. [Local Kconfig](/home/sasha/linux-cve/drivers/dma-
  buf/Kconfig:43) · [Local import](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/msm_gem.c:1327)
- **6.2 Record:** `git apply --check --verbose` succeeded against the
  unmodified target file. No backport adjustment is needed.
- **6.3 Record:** The default-setting revert reduces exposure. The local
  object mmap callback still handles imports itself, and the later page-
  array removal is outside `HEAD` ancestry. No equivalent CPU mapping
  fix was found. [Local mmap callback](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/msm_gem.c:1125)

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT** — Qualcomm MSM DRM/GEM buffer sharing.
  The runtime change is confined to the driver's handling of imported
  buffers. [Driver configuration](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/Kconfig:3)
- **7.2 Record:** The last 20 local MSM commits show active maintenance
  across GPU power management, display, memory lifetime, and error
  handling. The page-array assumption itself dates to the original PRIME
  support.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is MSM users mapping foreign
  dma-bufs through GEM. The verified missing-page-information case is
  configuration-specific. Same-device MSM self-import can reuse the
  native GEM object. [MSM PRIME import](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/msm_gem_prime.c:65)
- **8.2 Record:** The failure requires an imported CPU mapping whose
  attachment supplies no usable page information. On arm64, enabling
  `DMABUF_DEBUG` establishes that condition directly. It is independent
  of timing. Deployment frequency is unknown.
- **8.3 Record:** **HIGH** for mapping correctness. The fault handler
  can derive its mapping from an array entry the import never populated
  with a valid exporter page. The evidence establishes that defect. A
  particular crash, disclosure, or corruption event on v7.3.6 remains
  unverified.
- **8.4 Record:** **High benefit for affected configurations, low-to-
  moderate compatibility risk.** The patch restores the exporter's
  control over CPU mappings and follows an existing DRM implementation.
  Userspace will receive the exporter's mapping restrictions, including
  refusal where applicable. The CMA exporter, for example, requires a
  shareable mapping. [CMA mmap policy](/home/sasha/linux-
  cve/drivers/dma-buf/heaps/cma_heap.c:184)

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes a reachable local
  defect, an independent hardware test of shared-buffer contents,
  relevant maintainer review, and a clean standalone application. The
  counterweights are the narrower exposure after the debug-default
  revert and the user-visible change in exporter permissions. The
  outstanding test limitation is that Liu exercised the series, and I
  did not build or run the isolated candidate on v7.3.6 hardware.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:6)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Matches the established DRM
  delegation and reference pattern. The identical mmap change was
  exercised on Snapdragon hardware. |
  | Fixes a real user-facing bug | PASS | Local MSM can accept an import
  without valid pages for its userspace fault handler. |
  | Important issue | PASS | Correct backing memory is essential to a
  shared CPU mapping. |
  | Small and contained | PASS | 24 added lines, one driver file, two
  functions. |
  | No new feature or API | PASS | Uses existing GEM and dma-buf
  interfaces. |
  | Applies to this tree | PASS | Clean `git apply --check` on v7.3.6. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  driver correctness fix.
- **9.4 Record:** The existing CPU mapping defect justifies taking the
  candidate independently. Its benefit does not depend on also taking
  the page-array removal or the GPU mapping work.

### Verification

| Phase | Verification actions and results |
|---|---|
| 1 | Located the commit on `origin/master` with a path-limited subject
search. `git show` verified its author, body, and four trailers. Both
supplied blob IDs matched the upstream commit. |
| 2 | Compared the two blobs, inspected all three hunks, and checked
`--numstat`. Read the local DRM reference success/error paths, dma-buf
namespace export, callback checks, and VMA handoff. |
| 3 | Ran line-limited `git blame`, inspected the introducing commits,
and checked release and `HEAD` ancestry with `git merge-base --is-
ancestor`. Reviewed path-limited file, author, and function history, the
six series commits, and the relevant `MAINTAINERS` entries. |
| 4 | Ran `b4 dig` in match, revisions, recipients, and mbox modes. Read
the v1/v2 threads, compared patch IDs, and checked Patchwork. Retrieved
Liu's test and follow-up discussion with `lei`. Direct web requests
encountered 403/503 or access errors, and the attempted Patchwork API
URL returned 404. The Patchwork page and mailing-list messages were
recovered. Targeted stable-list searches yielded no relevant discussion.
|
| 5 | Used source search and manual tracing for PRIME import/export, GEM
mmap, render permissions, MSM fault dispatch, and CMA exporter
callbacks. Cross-checked shmem and Panthor implementations and the PRIME
helper's documented restrictions. |
| 6 | Verified the release with `git describe HEAD` and the Makefile.
Inspected the local Kconfig revert and compared the worktree file with
`HEAD`. The upstream diff passed a read-only application check. |
| 7 | Read MSM Kconfig and maintainer entries and inspected the last 20
commits limited to `drivers/gpu/drm/msm`. |
| 8 | Traced the debug attachment wrapper, arm64's separate DMA length,
scatterlist page iteration, and PRIME conversion return value. Compared
those results with MSM's fault code and Liu's hardware observations.
Exact-tree runtime symptoms and prevalence remain unverified. |
| 9 | Checked the local stable rules against the verified diff,
applicability, runtime scope, review, and test evidence. No local build
or hardware test was performed. |

**YES**

 drivers/gpu/drm/msm/msm_gem.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index c4cff3d53d81b..fb111b06c5457 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -23,6 +23,8 @@
 #include "msm_gpu.h"
 #include "msm_kms.h"
 
+MODULE_IMPORT_NS("DMA_BUF");
+
 static void update_device_mem(struct msm_drm_private *priv, ssize_t size)
 {
 	uint64_t total_mem = atomic64_add_return(size, &priv->total_mem);
@@ -338,6 +340,9 @@ static vm_fault_t msm_gem_fault(struct vm_fault *vmf)
 	int err;
 	vm_fault_t ret;
 
+	if (drm_WARN_ON_ONCE(obj->dev, drm_gem_is_imported(obj)))
+		return VM_FAULT_SIGBUS;
+
 	/*
 	 * vm_ops.open/drm_gem_mmap_obj and close get and put
 	 * a reference on obj. So, we dont need to hold one here.
@@ -1126,6 +1131,25 @@ static int msm_gem_object_mmap(struct drm_gem_object *obj, struct vm_area_struct
 {
 	struct msm_gem_object *msm_obj = to_msm_bo(obj);
 
+	if (drm_gem_is_imported(obj)) {
+		int ret;
+
+		/* Reset both vm_ops and vm_private_data, so we don't end up with
+		 * vm_ops pointing to our implementation if the dma-buf backend
+		 * doesn't set those fields.
+		 */
+		vma->vm_private_data = NULL;
+		vma->vm_ops = NULL;
+
+		ret = dma_buf_mmap(obj->dma_buf, vma, 0);
+
+		/* Drop the reference drm_gem_mmap_obj() acquired.*/
+		if (!ret)
+			drm_gem_object_put(obj);
+
+		return ret;
+	}
+
 	vm_flags_set(vma, VM_PFNMAP | VM_DONTEXPAND | VM_DONTDUMP);
 	vma->vm_page_prot = msm_gem_pgprot(msm_obj, vma_get_page_prot(vma));
 
-- 
2.53.0

