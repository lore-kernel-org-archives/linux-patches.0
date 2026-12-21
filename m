Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874037;
	b=tcIWLQx+msFStCQJzKMs2eUthb6XcWWZ0nnlZLLvoh7wLadlXQ8vpieRAxHfagyt9sxV
	 C6Z1LzUZ45HZVXT17J2C/KODWBn+QfHdvko1jMcHhDdb7KbksQWpaxd1Vyn9ulfaiH4bu
	 0dVMSbbICvA9jP+lANQ27I6tZjpd0Ibbppw8/j9b0CYkNSDLFjFvReSnvqlee8q84dGXU
	 MNmMdgt/LNaEOAG/jEbI/n62bCSPnAtjTb9q3a/qLy3lUuctOsFsw7ypXj6xC9aFpAIkn
	 kjCofpUWpT5NUadHHU73tWkNAiw86lDM0sUBqB/yRQlCWz7CwaeMbt0jYQYfJwumaeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=dYrzUmckpsSq20W9zWuse2z5AGrqi9OkSos18LsVOFk=;
	b=R/jaeN0vZu1uTuT9XQHoza4VsqLHCfqFcwfD5dkyFGSWYt7dN0EmK+JESRZxyx8g8hBu
	 0GQ8QKc74WY9wnGCF6U9gpNmsgyIAhCv3/etQg59WGar3urqH1AtM7Osdanrk1UPhunwx
	 eYGr19RtqB5hCrW2iGeJDvEIWtRqktRgWlk4twT2jCZF2OQiUgRQjolrJu1DazYlo5NAL
	 B89D/X3eo+C+Ky65Wm9v2vzta3nXDroYgl9fHnGgJ45gDB3MSqb2N4GafVwsZ7/Qo8liv
	 gTLOqgTWCGNsHMrHNRbaiC/DLwpH+8D2OfOopP+dsXUcUITxcNvuoiSFVGyzjN7fqnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7lhIyKx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D7A60DAA0E;
	Mon, 21 Dec 2026 17:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7lhIyKx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D735F1F008B4;
	Mon, 21 Dec 2026 17:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874036;
	bh=dYrzUmckpsSq20W9zWuse2z5AGrqi9OkSos18LsVOFk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O7lhIyKxVddv0qBIhEyVpJoJaoSdVTbprL2xssjn+n9GkaNqBgakAareJXdX+q7by
	 oJatCTPYzySZXDydUekTXxEZNsiKZuK9t+0a/+SJH184vmitbvv6YDKlGaRC+ydMSC
	 n+FJH6py3Sho1E4fjF6KNQ5aJMSLWr5KxMYUWlsufgphvG84IlUOFcXzqXccJ3BVkf
	 zTiRf8k3TUPr+6bPeij7lII7Me0esn0qa0CNn+cC7rNIzgo941oVtHVuxtVHOYKiIb
	 lT2khtLO2eFAM8USQ6cK5N8iWyaFREBmbKTimVJoXBuK1VmRWmDAbH5TLaYAw3WQFw
	 Z/JnmOkUEFKRg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Yuehong Wu <wuyuehong@cmss.chinamobile.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] block: fix kernel-doc warnings in blk-map.c and blk-mq-dma.c
Date: Mon, 21 Dec 2026 11:55:59 -0500
Message-ID: <20261221171316.1184659-444-sashal@kernel.org>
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

From: Yuehong Wu <wuyuehong@cmss.chinamobile.com>

[ Upstream commit aa977f5d96745d5ce61eb2da4b121a3299004ca8 ]

make W=1 reports excess kernel-doc parameters for bio_copy_kern()
and blk_rq_integrity_dma_map_iter_next():

  block/blk-map.c:366: warning: Excess function parameter 'op' description in 'bio_copy_kern'
  block/blk-mq-dma.c:379: warning: Excess function parameter 'state' description in 'blk_rq_integrity_dma_map_iter_next'

bio_copy_kern() derives the operation from @rq and has no @op argument,
and blk_rq_integrity_dma_map_iter_next() lost its @state argument in
commit 91e1c1bcf0f2 ("block, nvme: remove unused dma_iova_state function
parameter").  Drop the stale parameter descriptions.

While at it, fix the "ft" typo in the return value description of
blk_rq_dma_map_iter_start() and blk_rq_dma_map_iter_next().

Signed-off-by: Yuehong Wu <wuyuehong@cmss.chinamobile.com>
Link: https://patch.msgid.link/20261029091047.3085558-1-wuyuehong@cmss.chinamobile.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Linux v7.3.6 would benefit from this backport.** The checked-out tree
contains both incorrect parameter descriptions. I reproduced both
warnings with its kernel-doc checker. With `-Werror`, each affected file
failed with exit status 3. After applying the exact upstream patch to
copies of the local files, both passed with exit status 0 and no
diagnostics. All four edits are inside comments.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `block` is the subsystem and `fix` is the verb. Commit
`aa977f5d9674` claims to correct kernel-doc warnings in two block-layer
files. |
| 1.2 Trailers | `Signed-off-by: Yuehong Wu
<wuyuehong@cmss.chinamobile.com>`; `Link:` to the [original submission](
https://patch.msgid.link/20261029091047.3085558-1-
wuyuehong@cmss.chinamobile.com); `Signed-off-by: Jens Axboe
<axboe@kernel.dk>`. These are the complete trailers. |
| 1.3 Body | The author reports that `make W=1` flags `op` and `state`
as excess parameter descriptions. The body also identifies two `ft`
typos. It gives no affected release or runtime failure. Its explanation
for `op` matches the code. Its attribution for `state` is incorrect, as
detailed in Phase 3. |
| 1.4 Hidden fix | The stated documentation defect accounts for every
changed line. The diff contains no executable change. |

## Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | `block/blk-map.c` has 0 additions and 1 deletion.
`block/blk-mq-dma.c` has 2 additions and 3 deletions. Four comment edits
cover four functions in one subsystem. |
| 2.2 Before and after | In `bio_copy_kern()`, the patch removes `@op`
because the function obtains the operation from `req_op(rq)`. In
`blk_rq_dma_map_iter_start()` and `blk_rq_dma_map_iter_next()`, it
changes “ft” to “if” in each return description. In
`blk_rq_integrity_dma_map_iter_next()`, it removes `@state` because the
signature takes only `req`, `dma_dev`, and `iter`. |
| 2.3 Mechanism | Kernel-doc compares documented parameters with the C
signatures. The two excess entries produce diagnostics. The two spelling
corrections affect only the text readers see. |
| 2.4 Quality | Each removal agrees with the local signature. Both DMA
*start* functions still document the `state` argument they actually
take. The patch changes no allocation, mapping operation, return value,
or error path. |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Origins | `05ce4c584cc6` made `op` a local variable and left `@op`
behind, first released in v6.19. `fec9b16dc555` introduced the integrity
next iterator with a `@state` comment and a three-argument signature,
first released in v6.18. Both `ft` typos trace to `858299dc6160`, first
released in v6.17. |
| 3.2 Referenced commit | There is no `Fixes:` trailer. I checked the
body’s reference, `91e1c1bcf0f2`. It removed `state` from
**`blk_rq_dma_map_iter_next()`**, including that function’s `@state`
comment. The integrity iterator already lacked the argument when
introduced. The mistaken attribution does not affect the proposed edit.
|
| 3.3 Related changes | `6d7e3870af11` previously corrected the function
*name* in the integrity iterator’s comment and left `@state` in place.
Recent local changes to DMA state initialization and bio cleanup also
leave these comments in place. |
| 3.4 Author | The path-limited author search through the candidate
found this submission as Yuehong Wu’s only matching `block/` commit.
`MAINTAINERS` identifies signer Jens Axboe as the block-layer
maintainer. |
| 3.5 Dependencies | The relevant signatures and comments exist at
`HEAD`. The exact patch applies on its own. It needs no code
prerequisite or backport adjustment. |

## Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the exact patch ID. `-a` found one
revision, v1. The retrieved thread contains the submission and Axboe’s
upstream acceptance. Neither message raises an objection, requests a
revision, or nominates it for stable. [Patch
thread](https://lore.kernel.org/linux-
block/20261029091047.3085558-1-wuyuehong@cmss.chinamobile.com/) |
| 4.2 Recipients | `b4 dig -w` and the message headers confirm that Wu
sent the patch to `linux-block` and copied Axboe and `linux-kernel`.
Axboe replied. The thread contains no separate test or review
endorsement. |
| 4.3 Bug report | The linked submission itself reports the two
diagnostics. I found no separate report establishing how many builders
encountered them. |
| 4.4 Series | The submission is an unnumbered `[PATCH]`, and the
maintainer’s reply identifies it as `[1/1]`. The revision and author
searches found no companion patch. |
| 4.5 Stable discussion | Targeted stable-archive searches by Message-
ID, filenames, and function names found no patch-specific discussion.
The verdict relies on the local source and checker results. |

## Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The four documented functions are `bio_copy_kern()`,
`blk_rq_dma_map_iter_start()`, `blk_rq_dma_map_iter_next()`, and
`blk_rq_integrity_dma_map_iter_next()`. |
| 5.2 Callers | `blk_rq_map_kern()` calls `bio_copy_kern()` on its copy
path. In the NVMe PCI driver, `nvme_map_data()` calls the ordinary start
iterator, `nvme_pci_prp_iter_next()` and `nvme_pci_setup_data_sgl()`
call ordinary next, and `nvme_pci_setup_meta_iter()` calls integrity
next. |
| 5.3 Callees | `bio_copy_kern()` gets the operation from the request,
allocates the bio and pages, and copies data for writes. Ordinary start
initializes the iterator and calls `blk_dma_map_iter_start()`. Both next
functions call `blk_map_iter_next()` and select bus or direct DMA
mapping. |
| 5.4 Reachability | NVMe request preparation reaches the data and
metadata mapping paths. The defect itself is reached when a builder runs
kernel-doc on the source files. It requires no device, I/O request, or
privileged runtime operation. |
| 5.5 Sibling comparison | Both start iterators accept `state`. Both
next iterators omit it. The integrity iterator comments also provide the
correctly spelled return wording used by the patch. |

## Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 Local evidence | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The stale entries are at [blk-map.c line
360](/home/sasha/linux-cve/block/blk-map.c:360) and [blk-mq-dma.c line
366](/home/sasha/linux-cve/block/blk-mq-dma.c:366). The typos are at
lines 218 and 248 of the latter file. |
| 6.2 Application | `git apply --check --verbose` passed against the
checkout. I then applied the upstream diff to temporary copies of both
files taken from `HEAD`. Both applied cleanly. |
| 6.3 Equivalent fix | Direct inspection and the baseline checker run
establish that both diagnostics persist in this tree. The earlier
function-name correction did not resolve either one. |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **CORE** block layer. The affected material is the
developer documentation for request-buffer and DMA-mapping helpers. |
| 7.2 Activity | The latest 20 local `block/` commits include fixes to
request queues, DMA state, flushing, and accounting. The history of the
specific lines dates these documentation defects independently of that
recent activity. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Affected users are kernel builders who enable
documentation checks and developers reading these helper descriptions. |
| 8.2 Trigger | Checking either unpatched file produces its excess-
parameter warning. Passing `-Werror` to kernel-doc makes it fatal.
Kbuild supports passing that flag through `KDOCFLAGS`. The result was
reproducible without hardware or timing dependencies. |
| 8.3 Severity | **LOW** for an ordinary warning-enabled check, which
exits successfully. A strict documentation check fails on each file.
There is no runtime failure in the reported defect. |
| 8.4 Trade-off | The benefit is narrow and measured. Two misleading
parameter descriptions disappear, and both strict checks pass. Runtime
regression risk is negligible because every edit is inside a
documentation comment. |

## Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is a reproducible strict-
check failure, an exact match to the local signatures, a clean
application, and passing post-patch checks. The case against is limited
impact: ordinary checks already exit successfully, and the two spelling
changes alone would offer little benefit. The number of affected
builders is unverified. I tested the checker Kbuild invokes rather than
running a full kernel build.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Both signatures confirm the
removals. Both files pass the before-failing strict check after
application. |
| Fixes a real issue affecting users | PASS | Builders can reproduce the
diagnostics and strict-check failures on v7.3.6. |
| Important crash, security, corruption, or deadlock issue | FAIL |
Impact is confined to documentation and build checks. |
| Small and contained | PASS | Two additions and four deletions, all in
comments in two block-layer files. |
| No new feature or API | PASS | No declaration or executable statement
changes. |
| Applies to this tree | PASS | The upstream patch applied cleanly and
passed the local checker. |

**9.3 Record:** This qualifies under the requested documentation-fix
exception. The checked-out stable rules exclude trivial spelling fixes
without user benefit. Removing two verified diagnostics and restoring
strict-check success provides a concrete benefit beyond spelling. [Local
stable kernel rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:15)

**9.4 Record:** The measured build-check benefit and comment-only scope
justify backporting the complete commit to v7.3.6.

## Verification

- **Phase 1.** Located the upstream commit with a path-limited subject
  search on `origin/master` and read its full message and trailers. The
  initial search on local `master` returned no match.
- **Phase 2.** Used `git show --numstat`, inspected all four diff hunks,
  and compared them with the local function signatures. Totals were
  `+2/−4`.
- **Phase 3.** Used line-limited `git blame`, inspected the introducing
  and related commits with `git show`, and checked release boundaries
  and local ancestry with `git merge-base --is-ancestor`. Path-limited
  file, author, and subject histories established the earlier name
  correction and the scope of `91e1c1bcf0f2`.
- **Phase 4.** Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes and
  read both messages from the retrieved thread. Direct web fetches
  failed. `b4` recovered the thread, and `lei` completed the subject,
  author, function-name, and stable-archive searches.
- **Phase 5.** Semcode was unavailable. `git grep`, `rg`, and direct
  function-body inspection established the callers, callees, sibling
  signatures, and NVMe request-preparation path.
- **Phase 6.** Checked `git describe HEAD`, the Makefile version, both
  local files, recent file history, and `git apply --check`. Applied the
  diff only to temporary copies from `HEAD`.
- **Phase 7.** Read the block-layer `MAINTAINERS` entry and the last 20
  local commits under `block/`.
- **Phase 8.** Inspected Kbuild’s `W=1` checker invocation and
  `KDOCFLAGS` support. Ran `tools/docs/kernel-doc -none` on each file
  before and after, then repeated with `-Werror`. Ordinary mode went
  from warnings to silence. Strict mode went from exit 3 to exit 0 for
  each file.
- **Phase 9.** Compared those results with the checkout’s stable rules
  and the requested documentation exception. A full kernel build and the
  number of downstream users affected remain unverified.

**YES**

 block/blk-map.c    | 1 -
 block/blk-mq-dma.c | 5 ++---
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/block/blk-map.c b/block/blk-map.c
index 2685f6177ceb6..2145e1990dac3 100644
--- a/block/blk-map.c
+++ b/block/blk-map.c
@@ -357,7 +357,6 @@ static void bio_copy_kern_endio_read(struct bio *bio)
  *	@rq: request to fill
  *	@data: pointer to buffer to copy
  *	@len: length in bytes
- *	@op: bio/request operation
  *	@gfp_mask: allocation flags for bio and page allocation
  *
  *	copy the kernel address into a bio suitable for io to a block
diff --git a/block/blk-mq-dma.c b/block/blk-mq-dma.c
index e0e7a18790b5b..b89f4e6a17c35 100644
--- a/block/blk-mq-dma.c
+++ b/block/blk-mq-dma.c
@@ -215,7 +215,7 @@ static bool blk_dma_map_iter_start(struct request *req, struct device *dma_dev,
  * at unmap time, @iter is only needed at map time.
  *
  * Returns %false if there is no segment to map, including due to an error, or
- * %true ft it did map a segment.
+ * %true if it did map a segment.
  *
  * If a segment was mapped, the DMA address for it is returned in @iter.addr and
  * the length in @iter.len.  If no segment was mapped the status code is
@@ -245,7 +245,7 @@ EXPORT_SYMBOL_GPL(blk_rq_dma_map_iter_start);
  * arguments.
  *
  * Returns %false if there is no segment to map, including due to an error, or
- * %true ft it did map a segment.
+ * %true if it did map a segment.
  *
  * If a segment was mapped, the DMA address for it is returned in @iter.addr and
  * the length in @iter.len.  If no segment was mapped the status code is
@@ -363,7 +363,6 @@ EXPORT_SYMBOL_GPL(blk_rq_integrity_dma_map_iter_start);
  * 					 a request
  * @req:	request to map
  * @dma_dev:	device to map to
- * @state:	DMA IOVA state
  * @iter:	block layer DMA iterator
  *
  * Iterate to the next integrity mapping after a previous call to
-- 
2.53.0

