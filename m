Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873572;
	b=riwTEpa/QrXNgkZuX1inf1ieXVBH6nEGQ2+ivLz1gUUYXbfrNsPgEczoMUHvd+mdNOCi
	 Tu3i7Ro9eO4woBprPwNGy3yA8gCTBHh7ZLyTad9oqIuzyhZm5jrWnf1uzVDmpFqNWmHMO
	 9EN7E9xW1hfvTy4gnfMTidy0j5R3E1CAVV4CLThmQP/JcrA5dXpVPp40pYKllESqdJxz0
	 MZsl7W0i8clFolhERe4He2FY2hebwMcXUkoCOwJlyYskMLrHuVd7ijaeEU76r6YSjUUOJ
	 oAaGujh0aOTVduAitTGqd1MLINPQxv2rcFZai0KKvbClFo98G1X7ySIXUWjGrsWn2ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873572;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=wvqy9VKeNlKU7DTinGkbSiOlxw4OR5zn65ms4WracTk=;
	b=cvXrnhg/rvFaO2klzwUFTDBVopwfy6ZyZYyoH6yI0ovdkfYn1ouMp7vQDQVTnBzPEGan
	 S9Iteh3PJ5AS+8kg3lYtRcahK0DFceJodixVJhsnc6GexlEKmHLJGTLynyC7B2K2UMsDD
	 uIlbH3Sk1MpV8vc80Na1zV3NG+6MeO17B/WDHadB/lSQVbe7q+ynoESKr+xkyijfxsB3T
	 eBAtne5UWLvM08i9hoYKUekAF3wiD/qTalI2tDjiPAoNph814JXBLMX7vGLzrrMyDq0cR
	 cXKf4t3egNROz63XpQ8ufGskfGb6mcwl//jNK82fQVX+IEJdHYxm9oHOQMGItfecxsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJoDoKc9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2716606CB9E;
	Mon, 21 Dec 2026 17:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJoDoKc9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 483F81F000DB;
	Mon, 21 Dec 2026 17:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873572;
	bh=wvqy9VKeNlKU7DTinGkbSiOlxw4OR5zn65ms4WracTk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gJoDoKc9/LIlOA5yyYuXlT3+d+5wgeBfQ+QR1K0A7+D65lGn+/+ByGcIV6ld8jI07
	 mVF4YhkdW/VJZ8I9/fwakHFOMzafafj1DAlukNA1HJb4AFZaaEjZM4NPNBeyaRVwJo
	 MoqX3WFnSz4UoU4bl0CL2bJxPFaQ0FLt8PuekwJVPdUteldGOfq2qWpKCJB88yuKqX
	 nI/p+O1gAJddB5tVqjVgh2gLmJMMS2ozImOAea5Wu07q0Jna1/r7dr40Q2Bd30bC8E
	 Vp9gGXAmVzKhgu+tgI6Nl6/ZcDI3WcWDK91ueY3KgtY3LcvUSnd2D+Us/ALq/RXRIi
	 n2D3SFI6Ww4Ow==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	leoyang.li@nxp.com,
	zw@zh-kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] dmaengine: fsldma: fix kernel-doc param names to match function signatures
Date: Mon, 21 Dec 2026 11:51:56 -0500
Message-ID: <20261221171316.1184659-201-sashal@kernel.org>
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

From: Rosen Penev <rosenp@gmail.com>

[ Upstream commit eb18901d481971c4ee938f59b0256ee8f02e0ce7 ]

Fix kernel-doc warnings where the documented parameter names
(@chan) no longer match the actual function signatures (@dchan),
and add the missing @cookie and @txstate parameters to
fsl_tx_status.

Assisted-by: opencode:big-pickle
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20260910202453.47887-1-rosenp@gmail.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `eb18901d48197` to the checked-out **Linux v7.3.6** tree. Its
copy of `drivers/dma/fsldma.c` exactly matches the candidate’s preimage.
The patch removes **10 distinct kernel-doc parameter warnings** and
changes the strict checker’s exit status from **3 to 0**. It applies
cleanly, changes only comments, and qualifies under the documentation-
fix exception.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `dmaengine: fsldma`, action `fix`. The
  stated intent is to make four kernel-doc comments agree with their
  function signatures.
- **1.2 Record:** The complete trailers are `Assisted-by: opencode:big-
  pickle`, `Signed-off-by: Rosen Penev <rosenp@gmail.com>`, `Reviewed-
  by: Frank Li <Frank.Li@nxp.com>`, `Link:
  https://patch.msgid.link/20260910202453.47887-1-rosenp@gmail.com`, and
  `Signed-off-by: Vinod Koul <vkoul@kernel.org>`. There is no `Fixes`,
  `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc` trailer.
  [Original submission](https://patch.msgid.link/20260910202453.47887-1-
  rosenp@gmail.com)
- **1.3 Record:** Four comments document `chan` where the formal
  parameter is `dchan`. The status callback also omits `cookie` and
  `txstate`. The reported symptom is kernel-doc warnings. The message
  gives no affected release, crash trace, or runtime symptom.
- **1.4 Record:** The fix is explicit. Inspection of every changed line
  found only kernel-doc parameter entries.

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/dma/fsldma.c`, with **6 insertions
  and 4 deletions** across four comment blocks. No function body or
  declaration changes. [Driver source](</home/sasha/linux-
  cve/drivers/dma/fsldma.c:683>)
- **2.2 Record:** The allocation, free, and issue-pending hunks each
  replace `@chan` with `@dchan`. The `fsl_tx_status` hunk makes the same
  replacement and adds `@cookie` and `@txstate`. All four edits affect
  documentation processing only.
- **2.3 Record:** Each name mismatch produces two distinct diagnostics:
  an undocumented `dchan` and an excess `chan`. The two missing status
  arguments produce one each, accounting for all ten.
- **2.4 Record:** Every replacement matches the local declaration. The
  patched file passes `scripts/kernel-doc -none -Werror`. The edits are
  confined to the reported problem and present negligible runtime
  regression risk.

### Phase 3 — Git history

- **3.1 Record:** `173acc7ce8538` introduced the driver in **v2.6.25**
  with channel comments that already named the wrong variable and a
  status callback that omitted `cookie`. `a1c0331901806` established the
  current `@chan`/`dchan` spelling in **v2.6.34**. `0793448187643`
  introduced `fsl_tx_status` and its undocumented `txstate` argument in
  **v2.6.35**. All three commits are ancestors of local `HEAD`.
- **3.2 Record:** There is no `Fixes` target. The three contributing
  changes above were identified from blame and checked against their
  actual diffs.
- **3.3 Record:** Recent file history includes allocation-helper
  conversions `bf4afc53b77ae` and `69050f8d6d075` and DMA-mask
  correction `00ff4d68a9ae4`. The four mismatches persist at `HEAD`. The
  mailing-list series history is relevant to provenance, but none of its
  other patches is required here.
- **3.4 Record:** Rosen Penev is a recurring DMAengine contributor. The
  author-filtered history includes `fsl_raid` and `mv_xor` changes
  around the submission date. Local `MAINTAINERS` lists Zhang Wei for
  this driver, Vinod Koul as DMAengine maintainer, and Frank Li as
  DMAengine reviewer. [Driver maintainership](</home/sasha/linux-
  cve/MAINTAINERS:10379>) · [DMAengine
  maintainership](</home/sasha/linux-cve/MAINTAINERS:7700>)
- **3.5 Record:** The candidate references no prerequisite commit. The
  patch uses only parameter names already present locally, and the
  unmodified upstream diff passes `git apply --check`.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the September 10 standalone
  `[PATCHv2]` by patch ID. Its revision search also found the June v1,
  v3, and v4 series. The retrieved v3 and v4 postings contain this fix
  as patch 15/15. The v1 message identified by `b4` concerns a different
  change. In June, Frank Li reviewed the documentation fix and asked
  that it appear first so it could be picked independently. In
  September, Vinod Koul confirmed the standalone patch’s upstream commit
  ID. The retrieved patch-specific replies contain no objection or
  explicit stable nomination. [Frank Li’s
  review](https://lore.kernel.org/dmaengine/airYBcTxaSuCMIhj@lizhi-
  Precision-Tower-5810/) · [September
  submission](https://lists.openwall.net/linux-kernel/2026/09/10/2798) ·
  [Maintainer reply](https://lists.openwall.net/linux-
  kernel/2026/09/15/2708)
- **4.2 Record:** `b4 dig -w` lists Rosen Penev, Zhang Wei, Vinod Koul,
  Frank Li, and the `dmaengine`, `linuxppc-dev`, and `linux-kernel`
  lists. Frank Li supplied the review. [Submission
  headers](https://lists.openwall.net/linux-kernel/2026/09/10/2798)
- **4.3 Record:** The `Link` identifies the patch submission. It
  describes the warnings directly. No separate bug report or affected-
  user count was identified. [Original submission](https://patch.msgid.l
  ink/20260910202453.47887-1-rosenp@gmail.com)
- **4.4 Record:** The earlier series included driver lifecycle and
  resource-management changes. The author explicitly recorded that the
  September revision split this fix from the series. The exact preimage
  match and local apply check independently establish that it stands
  alone. [June series](https://lists.openwall.net/linux-
  kernel/2026/06/11/177) · [Standalone
  revision](https://lists.openwall.net/linux-kernel/2026/09/10/2798)
- **4.5 Record:** No stable-specific rationale surfaced in the
  accessible results. Direct stable-archive searches returned access or
  retrieval errors, so the existence of a separate stable-list
  discussion is **unverified**.

### Phase 5 — Code semantics

- **5.1 Record:** The four documented functions are
  `fsl_dma_alloc_chan_resources`, `fsl_dma_free_chan_resources`,
  `fsl_dma_memcpy_issue_pending`, and `fsl_tx_status`.
- **5.2 Record:** `fsldma_of_probe` installs all four as DMAengine
  callbacks. `dma_chan_get` and `dma_chan_put` dispatch allocation and
  release. Pending work is dispatched through `dma_async_issue_pending`,
  `dma_issue_pending_all`, and `dma_run_dependencies`. Status is queried
  through `dmaengine_tx_status` and `dma_async_is_tx_complete`.
  [Callback registration](</home/sasha/linux-
  cve/drivers/dma/fsldma.c:1245>) · [DMAengine core](</home/sasha/linux-
  cve/drivers/dma/dmaengine.c:477>) · [DMAengine
  wrappers](</home/sasha/linux-cve/include/linux/dmaengine.h:1375>)
- **5.3 Record:** Allocation calls `dma_pool_create`. Release cleans
  descriptors and destroys the pool. Issue-pending calls
  `fsl_chan_xfer_ld_queue` under `desc_lock`. Status passes `dchan`,
  `cookie`, and `txstate` to `dma_cookie_status` and can clean
  descriptors before querying again. These bodies confirm the meaning of
  the documented arguments. [Allocation](</home/sasha/linux-
  cve/drivers/dma/fsldma.c:690>) · [Release](</home/sasha/linux-
  cve/drivers/dma/fsldma.c:743>) · [Issue and
  status](</home/sasha/linux-cve/drivers/dma/fsldma.c:878>)
- **5.4 Record:** The diagnostic path is Kbuild’s optional extra-warning
  check, or a direct userspace invocation of kernel-doc, parsing the
  driver source. It requires neither a syscall into the driver nor
  Freescale hardware. [Kbuild checker](</home/sasha/linux-
  cve/scripts/Makefile.build:170>) · [Compile rule](</home/sasha/linux-
  cve/scripts/Makefile.lib:270>)
- **5.5 Record:** Nearby `fsldma_free_desc_list` correctly documents its
  actual `chan` argument. The full-file checker found no parameter
  warnings after the patch. With `-Wall`, four distinct return-value
  documentation warnings persist outside the parameter corrections.
  [Sibling function](</home/sasha/linux-cve/drivers/dma/fsldma.c:715>)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. The Makefile independently reports `7.3.6`. The
  incorrect entries are present at lines 684, 741, 876, and 889.
  [Version](</home/sasha/linux-cve/Makefile:2>) · [First affected
  comment](</home/sasha/linux-cve/drivers/dma/fsldma.c:684>)
- **6.2 Record:** **Clean apply.** Local `HEAD` and the candidate’s
  parent both use file blob `22d62d958abd9`. `git apply --check
  --verbose` accepted the upstream patch. No backport adjustment is
  needed.
- **6.3 Record:** A path-limited history search found no equivalent
  correction. The local preimage and reproduced diagnostics directly
  confirm the issue persists.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, specific to the Freescale Elo
  DMAengine driver. `CONFIG_FSL_DMA` selects `fsldma.o` and depends on
  `FSL_SOC`. [Kconfig](</home/sasha/linux-cve/drivers/dma/Kconfig:207>)
  · [Driver Makefile](</home/sasha/linux-cve/drivers/dma/Makefile:36>)
- **7.2 Record:** The last 20 local `drivers/dma/` changes show active
  subsystem maintenance, including `ste_dma40` fixes. The most recent
  local change to `fsldma.c` itself dates to February 2026. Blame
  establishes the much greater age of these particular comments.

### Phase 8 — Impact and risk

- **8.1 Record:** The direct beneficiaries are people reading or
  validating this driver’s documentation and builders running kernel-doc
  checks on this file.
- **8.2 Record:** Parsing the source reproduced the warnings
  deterministically as an ordinary user. Kbuild invokes this check for
  in-tree sources with extra warnings enabled and accepts checker flags
  through `KDOCFLAGS`. [Kbuild rule](</home/sasha/linux-
  cve/scripts/Makefile.build:170>) · [KDOCFLAGS
  documentation](</home/sasha/linux-
  cve/Documentation/kbuild/kbuild.rst:180>)
- **8.3 Record:** **LOW severity.** The ordinary checker exits
  successfully while reporting ten distinct parameter warnings. With
  `-Werror`, the same file fails with exit status 3. The patched file is
  silent and exits 0 in both modes. No runtime failure is claimed.
- **8.4 Record:** The benefit is narrow and demonstrated: accurate
  parameter documentation and a passing strict check. Regression risk is
  negligible because all ten changed lines are inside comments. That
  trade-off favors inclusion under the requested documentation
  exception.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for inclusion is the reproduced strict-check
  failure, verified correction, subsystem review, exact file match, and
  lack of dependencies. The limiting factor is low severity for ordinary
  builds and deployed kernels. A separate stable-list discussion and a
  full kernel build were not verified. Neither is needed to establish
  the measured documentation defect.
- **9.2 Record:** The six requested criteria evaluate as follows. The
  local rules require user benefit and exclude trivial edits without it.
  The strict-check result supplies a concrete benefit here. [Local
  stable rules](</home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:8>)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Entries match the
  declarations. The before/after checker test passes. |
  | Fixes a real bug affecting users | PASS | Ten distinct diagnostics
  reproduced, including a failing strict check. |
  | Important operational issue | FAIL | Low-severity documentation
  defect. No crash, corruption, or runtime malfunction identified. |
  | Small and contained | PASS | One file, four comments, +6/−4. |
  | No new feature or API | PASS | Every edited line is a comment. |
  | Applies to the local tree | PASS | Identical preimage and successful
  apply check. |

- **9.3 Record:** **Documentation correction.** The user’s stated
  exception covers incorrect comments. The measured strict-check
  improvement gives this correction value beyond wording alone.
- **9.4 Record:** The technical evidence supports backporting the
  standalone patch to v7.3.6 as written.

### Verification

| Phase | Actions performed and results |
|---|---|
| 1 | Checked the repository root, Makefile, `HEAD`, and project-memory
location. The matching project has no `memory/` directory. Initial
sandbox commands could not start because `/tmp` had exhausted its
inodes. Read-only retries succeeded. A path-limited search on `master`
returned no match and the `linus/master` ref was unavailable. Named
release and origin refs identified `eb18901d48197`; its message and
trailers match the supplied candidate. |
| 2 | Inspected the commit stat, blob diff, all four hunks, and adjacent
declarations. Confirmed +6/−4 in one file. The candidate passed the diff
whitespace check. |
| 3 | Ran bounded line-range blame, inspected the three historical
changes, and checked ancestry against `HEAD` and adjacent release tags.
Examined the last 20 file changes, path-limited subject searches, ten
author-filtered DMAengine commits, and the two maintainer entries. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. Checked the submission, June
review, September reply, and original recipients using b4 and archive
copies. Some direct web and b4 fetches failed. A b4 library query
initially lacked configuration and succeeded after initialization.
Direct stable-list and mirror queries did not yield a verifiable result.
|
| 5 | Semcode was unavailable. Used source searches and function-body
reads to trace callback registration, dispatch, callees, the neighboring
comment, and Kbuild’s checker invocation. |
| 6 | Compared the working file, `HEAD` blob, and candidate-parent blob.
Ran the upstream diff through `git apply --check --verbose`. Confirmed
the working driver file was unchanged after the tests. |
| 7 | Read the driver Kconfig and Makefile entries and compared path-
limited driver and subsystem histories. |
| 8 | Ran the local checker on the working source and a temporary copy
of the exact candidate blob. `-none` returned 0 before and after, with
ten distinct parameter diagnostics before and zero after. `-none
-Werror` changed from 3 to 0. The checker printed each diagnostic twice.
With `-Wall`, four distinct return-value warnings persisted. |
| 9 | Read the checkout’s stable rules and assessed all six requested
criteria against the diff, checker output, and apply test. No full
kernel build or hardware test was performed. |

**YES**

 drivers/dma/fsldma.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/fsldma.c b/drivers/dma/fsldma.c
index 22d62d958abd9..6ce0e5668dc2a 100644
--- a/drivers/dma/fsldma.c
+++ b/drivers/dma/fsldma.c
@@ -681,7 +681,7 @@ static void fsldma_cleanup_descriptors(struct fsldma_chan *chan)
 
 /**
  * fsl_dma_alloc_chan_resources - Allocate resources for DMA channel.
- * @chan : Freescale DMA channel
+ * @dchan : Freescale DMA channel
  *
  * This function will create a dma pool for descriptor allocation.
  *
@@ -738,7 +738,7 @@ static void fsldma_free_desc_list_reverse(struct fsldma_chan *chan,
 
 /**
  * fsl_dma_free_chan_resources - Free all resources of the channel.
- * @chan : Freescale DMA channel
+ * @dchan : Freescale DMA channel
  */
 static void fsl_dma_free_chan_resources(struct dma_chan *dchan)
 {
@@ -873,7 +873,7 @@ static int fsl_dma_device_config(struct dma_chan *dchan,
 
 /**
  * fsl_dma_memcpy_issue_pending - Issue the DMA start command
- * @chan : Freescale DMA channel
+ * @dchan : Freescale DMA channel
  */
 static void fsl_dma_memcpy_issue_pending(struct dma_chan *dchan)
 {
@@ -886,7 +886,9 @@ static void fsl_dma_memcpy_issue_pending(struct dma_chan *dchan)
 
 /**
  * fsl_tx_status - Determine the DMA status
- * @chan : Freescale DMA channel
+ * @dchan : Freescale DMA channel
+ * @cookie : DMA transaction identifier
+ * @txstate : DMA transaction state
  */
 static enum dma_status fsl_tx_status(struct dma_chan *dchan,
 					dma_cookie_t cookie,
-- 
2.53.0

