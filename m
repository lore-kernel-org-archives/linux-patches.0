Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874849;
	b=r5Rse8ccnN+xfflsWAtIUSMafFxeTzihjJrDD/hKrXXHu2SSdp/SI3wp1UwTl1StI3SI
	 zyqqe4MR+PpykOQ2ETU7Z/LmPLOA8gJGcm8ygTms2DXCvcfQyp7DKx0XkI0DRHw5dLXbX
	 hP5vK3MRSN8kHrtUlhFUlSfDHUijQb58ja/mDqQNtsNtccmv9z4avVlWRdscakwqRQebk
	 kHduRVTTYL99BkQI7RUrw3yfFXaaspppVxcPoy4Ps99grR4pDE+DRcr45naNk4N1HB7yp
	 00K0y01MLpbezAfV8Vo2j5H77+ttfsb6581ejl5ppU8zUVP1MnHzpUEAeSGe6S77O+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874849;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=VEjpl4GrNUypgJxUtnvp2azZD5fsg6nSOI4rDUKg0EA=;
	b=jufdlRD4FxGa8N3RuQ8ttS3broLIrRoe6rZ+4XIQxKByLDHytjRjQQvvZP6Z69Zum3tO
	 cc4Yj2nfI+qQy5v9faqspkPgO4qvPoVoJqiNjjKtWTbZeYk83bMSknTggTuN52GqyPSfb
	 pcCXYUsF/NMy+RzBrUylDLJ64CBx9K8WpyoMpJe3xG7g5ug4Ee15AeVEBBOwL2b2pU5Z6
	 1WTkgSSjoZ9X1TEt7tAaS0GjHI8zSrozCAcZ2w7y3NI4hap6ZSJVcjyBYApwcmP2PbJP/
	 nB6vPVwP4bx6uJ2XfnlkNOWbmfGwJSTYv5fqkVDaI0jOfXRGm+lRrrWcJ8SG18xgjNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gE7Fwntn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F86C615466F;
	Mon, 21 Dec 2026 17:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gE7Fwntn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A4C41F000E7;
	Mon, 21 Dec 2026 17:40:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874849;
	bh=VEjpl4GrNUypgJxUtnvp2azZD5fsg6nSOI4rDUKg0EA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gE7Fwntna7QY51V57AG43xAgeGWvY95QCb/mYqDRyodLPXGEGJGD23rDr9k6OLLXc
	 ckqxKs81hgX7wY77+LxZqs0LdbNeQrYYxYl+fh8lJ7N/DMWuSj/RK5fVrKKUY2tqsK
	 AZ0kYKmxmJMAlWjPgAYKftdDf5P2dj2tYprYKTSaZwamrwUzSC5yPcKlXt2s2DaQg9
	 H5yV042EMNLsXvvunD4NbZCi43Xs4R1SoPXxJmCjItCW9KSqFf/I1XHrWewBp3Flv1
	 DaNTwicSsDkavcB09wrNgM1ko0ZTLQLUMkVHDTLmRta7UU4IeDShls+Mw2W03f5rGg
	 a74TFjnHANyQA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Sasha Levin <sashal@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] docs: dma-buf-heaps: fix CMA heap name typo
Date: Mon, 21 Dec 2026 12:03:31 -0500
Message-ID: <20261221171316.1184659-896-sashal@kernel.org>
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

From: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>

[ Upstream commit a3d89b0eaae5ec25981776e3e4a90efc059b3c48 ]

Line 39 used default-cma-region with hyphens; the registered heap name
is default_cma_region, already named correctly at line 26.

Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Signed-off-by: Jonathan Corbet <corbet@lwn.net>
Message-ID: <20260831143125.151360-5-ivanrwcm25@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `a3d89b0eaae5` to the checked-out **Linux v7.3.6** tree. Line
39 of the userspace guide gives the wrong name for a real device. The
local driver registers `default_cma_region`, which yields
`/dev/dma_heap/default_cma_region`. The one-line correction applies
cleanly, and both references in the corrected document match the driver.
[Local guide](/home/sasha/linux-cve/Documentation/userspace-api/dma-buf-
heaps.rst:39) · [Driver constant](/home/sasha/linux-cve/drivers/dma-
buf/heaps/cma_heap.c:30)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `docs: dma-buf-heaps`. Action `fix`. The
author intends to correct the spelling of the default CMA heap name. |
| 1.2 Tags | `Signed-off-by: Iván Ezequiel Rodriguez
<ivanrwcm25@gmail.com>`; `Signed-off-by: Jonathan Corbet
<corbet@lwn.net>`; `Message-ID:
<20260831143125.151360-5-ivanrwcm25@gmail.com>`. The commit has no other
trailers. |
| 1.3 Body | The author identifies the contradiction precisely. Line 39
uses hyphens, while line 26 gives the registered name with underscores.
The body identifies no affected version, observed application failure,
or crash. |
| 1.4 Hidden fix | The subject accurately describes the edit. Its
practical significance is that the misspelled text is a literal
userspace identifier. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `Documentation/userspace-api/dma-buf-
heaps.rst`, with one line removed and one added. No function changes. |
| 2.2 Hunk | The paragraph about reusable device-tree pools compares
their buffer semantics with `default-cma-region`. The patch changes that
reference to `default_cma_region`. It preserves the explanation of how
each pool gets its own name. |
| 2.3 Mechanism | Incorrect documentation of a device name. The default
heap’s registration and allocation behavior are unaffected. |
| 2.4 Quality | The replacement matches the driver constant exactly. The
corrected RST parses successfully, with the correct name appearing twice
as an inline literal. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `4f5f8baf73411` introduced the paragraph and its
hyphenated spelling. The commit is absent from `v6.18`, present in
`v6.19-rc1`, and an ancestor of local `HEAD`. The document at
`v6.19-rc1` contains the typo. |
| 3.2 Introducing change | There is no `Fixes:` trailer. Inspection of
the blamed commit confirms that it added per-region CMA heaps and the
corresponding documentation. The earlier `854acbe75ff40` established the
fixed default heap name. |
| 3.3 File history | The later `15818b2cd42df` documented
`system_cc_shared`. The erroneous CMA reference survived that edit. The
candidate stands alone within its submission series. |
| 3.4 Author | Rodriguez also contributed userspace documentation
corrections for futex2 and ntsync. `MAINTAINERS` lists Jonathan Corbet
for documentation and Sumit Semwal for DMA-BUF heaps. |
| 3.5 Prerequisites | The paragraph and the fixed driver name both exist
locally. The candidate uses no function or structure introduced by
another patch in its series. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID to
patch **4/7**. Its revision search found v1 only. In the 12-message
thread, Corbet accepted the documentation patches and raised a wording
concern about patch 5. There was no objection or stable nomination for
patch 4 in that thread. [Original patch](https://lore.kernel.org/all/202
60831143125.151360-5-ivanrwcm25@gmail.com/) · [Corbet’s
reply](https://lore.kernel.org/all/87mrti70vy.fsf@trenco.lwn.net/) |
| 4.2 Recipients | `b4 dig -w` identified Corbet, Semwal, `linux-doc`,
and `linux-kernel` among the recipients. Corbet signed off. The thread
contains no patch-specific review from Semwal. |
| 4.3 Bug report | The cover letter says the author found the
discrepancy by comparing documentation with the implementation on
`v7.3-rc1`. No affected-user count or application incident was reported.
[Cover letter](https://lore.kernel.org/all/20260831143125.151360-1-
ivanrwcm25@gmail.com/) |
| 4.4 Series context | The other six patches concern futex2, Landlock,
GPIO, VDUSE, or the ioctl registry. None supplies a prerequisite for
this edit. |
| 4.5 Stable discussion | **Unverified outside the original thread.**
Direct stable-archive queries returned HTTP 403, and list-filtered
queries through b4 returned HTTP 404. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The patch modifies no functions. The relevant
implementation is the local CMA heap registration path. |
| 5.2 Callers | `module_init(add_cma_heaps)` registers the
initialization function. When a default CMA area exists,
`add_cma_heaps()` calls `__add_cma_heap(default_cma, DEFAULT_CMA_NAME)`.
[CMA initialization](/home/sasha/linux-cve/drivers/dma-
buf/heaps/cma_heap.c:397) |
| 5.3 Callees | `__add_cma_heap()` passes the name to `dma_heap_add()`.
That function uses it in `device_create()`, and `dma_heap_devnode()`
formats the node as `dma_heap/%s`. [Heap
registration](/home/sasha/linux-cve/drivers/dma-
buf/heaps/cma_heap.c:372) · [Device creation](/home/sasha/linux-
cve/drivers/dma-buf/dma-heap.c:277) · [Node naming](/home/sasha/linux-
cve/drivers/dma-buf/dma-heap.c:318) |
| 5.4 Userspace relevance | The in-tree selftest constructs
`/dev/dma_heap/<name>` and passes it to `open()`. This verifies why the
exact spelling matters. An application failure attributable to this typo
remains unverified. [Selftest](/home/sasha/linux-
cve/tools/testing/selftests/dmabuf-heaps/dmabuf-heap.c:90) |
| 5.5 Similar patterns | A search of userspace documentation, DMA-BUF
sources, and DMA-BUF heap selftests found one hyphenated occurrence, at
line 39. The driver and line 26 both use underscores. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local defect | `HEAD` is `1a0388846138e`, tagged exactly `v7.3.6`.
Its Makefile agrees. The typo is present at line 39. |
| 6.2 Backport difficulty | **Clean apply.** The local document blob is
`f56b743cdb365`, the candidate’s exact preimage. `git apply --check
--verbose` passed without adjustment. |
| 6.3 Equivalent fix | The checked-out document still has the
contradictory spellings. The path-limited history and subject search
found no local correction. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** subsystem, DMA-BUF heaps. The affected
material is its userspace guide. |
| 7.2 Activity | The latest 20 path-limited DMA-BUF history entries
include fixes to heap file-descriptor publication, scatter-gather
handling, and DMA fences. Blame establishes the age of this typo
independently of that activity. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Readers identifying the default CMA heap are affected
by the misleading reference. The device itself requires
`CONFIG_DMABUF_HEAPS_CMA` and a default CMA area.
[Kconfig](/home/sasha/linux-cve/drivers/dma-buf/heaps/Kconfig) |
| 8.2 Trigger | A reader can copy the hyphenated spelling when
identifying the device. Reading the guide requires no kernel privilege
or timing condition. The frequency of this mistake is unknown. |
| 8.3 Severity | **LOW.** The verified defect is an incorrect device
identifier in the guide. No crash, corruption, security impact, or
actual failed lookup was reported. |
| 8.4 Balance | Modest, concrete benefit for readers using the device
name. Regression risk is very low: the entire edit replaces two hyphens
inside one RST literal. |

### Phase 9 — Decision

**9.1 Record:** The case for backporting rests on the local driver, the
contradictory local documentation, the exact preimage match, and the
successful content test. The limiting factor is low severity. User
incident frequency and separate stable-list discussion remain
unverified. Neither is needed to establish the documentation error.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| 1. Obviously correct and tested | **PASS** — parsed the corrected RST
and checked both literals against the local driver constant. |
| 2. Fixes a real user-facing bug | **PASS** — the guide gives an
incorrect spelling for the registered device name. |
| 3. Important runtime issue | **FAIL** — low-severity documentation
defect. |
| 4. Small and contained | **PASS** — one replacement line in one
document. |
| 5. No new features or APIs | **PASS** — only RST text changes. |
| 6. Applies to this tree | **PASS** — exact preimage and successful
apply check. |

**9.3 Record:** The documentation-fix exception applies. The local
stable rules exclude spelling cleanups *without user benefit*. Here the
two characters distinguish the actual device name from the one printed
in the guide. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:14)

**9.4 Record:** The correction merits inclusion in v7.3.6 on its own,
without the other series patches.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Verified repository root, Makefile version, `HEAD`, and exact tag.
The matching project directory had no `memory/` index. Initial sandbox
reads failed because `/tmp` was full, then read-only checks succeeded
outside it. Path-limited subject searches on `master` and `HEAD`
returned no match. The `docs-next` search located the commit, and `git
show` verified its author, message, and trailers. |
| 2 | `git show --numstat`, the one-hunk diff, and `git show --check`
confirmed the scope and clean formatting. |
| 3 | Used line-limited blame, `git show` on the introducing and naming
commits, release ancestry checks, tagged-file searches, path-limited
file and author logs, and `MAINTAINERS` to verify provenance, release
boundary, related changes, and roles. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. The initial temporary-cache
attempt failed for lack of space, then the normal cache worked. Browser
fetches failed, but a direct fetch of lore’s thread mbox succeeded and
all 12 messages were inspected. The stable archive returned 403. After
correcting a b4 initialization error, list-filtered searches returned
404 and the unrestricted subject search returned the original thread. |
| 5 | Semcode was unavailable. Inspected local Kconfig, both
registration functions, the device-node callback, the selftest’s
`open()` path, and scoped spelling-search results. |
| 6 | Compared the `HEAD` blob with the patch preimage, ran the apply
check, searched local file history, and confirmed the inspected working-
tree files matched `HEAD`. |
| 7 | Checked the DMA-BUF heaps and documentation maintainer entries and
the latest 20 path-limited subsystem history entries. |
| 8 | Parsed the original and corrected RST with Docutils. The original
produced one literal of each spelling. The correction produced two
matching driver-name literals and zero hyphenated literals. No runtime
incident or user count was verified. |
| 9 | Read the checkout’s stable rules and verified that the candidate
is an ancestor of the upstream `v7.4-rc4` tag. The verdict concerns only
the checked-out v7.3.6 tree. |

**YES**

 Documentation/userspace-api/dma-buf-heaps.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/userspace-api/dma-buf-heaps.rst b/Documentation/userspace-api/dma-buf-heaps.rst
index f56b743cdb365..92099188893e5 100644
--- a/Documentation/userspace-api/dma-buf-heaps.rst
+++ b/Documentation/userspace-api/dma-buf-heaps.rst
@@ -36,7 +36,7 @@ following heaps:
  - A heap will be created for each reusable region in the device tree
    with the ``shared-dma-pool`` compatible, using the full device tree
    node name as its name. The buffer semantics are identical to
-   ``default-cma-region``.
+   ``default_cma_region``.
 
 Naming Convention
 =================
-- 
2.53.0

