Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874781;
	b=21e+bX2PIf0s7v2o/R5PMEyPSIaZ0Zn04XvDU5mde+anQp8aEpmTpITsEpJNfvnR/V/G
	 g82VYyOcdzYNSlrNFYQ0bh1cgQpZ9wyYwrsG9kWbHb/rviqmueP46wC8BxUUcozjLuLOB
	 dntit9EsSLK7EFBkJmbCl98ZB5l3gJBErjZ/QeKeNrfTunjxYxgTYhYmdVIqVLDnuIjGF
	 gxl9qVoX7ssElhaU/kWcVdaclT/+PsNdwWJxyfIDltgIk6iYiOuOMnnW2c8F8sbt1nxdi
	 IzQMxsZRBhqiZd7DdQyW6CfohzI2tJ/q2tduF8YVral70L3/kaGsoER0qfaPw1M1yWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874781;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=tb9eXoE8K+Zp1Eq1nnILSJJmuZOVJsWkybx6hvb9+lU=;
	b=JmA46m7rGEOz+FNhJzEwfxcwHcSB/81G0muxdiQB0AY5h2w64WzX5ioEiRKkCNSAJJKc
	 SbVs6KoU1nmlCnwtURzvBcYJOmsLDwPWGDheGDupRwNl008zcdkCoMWQgJWkRjQcnoWj1
	 LooI5osNzOOl2MSBuxIiC0CYpXW+evOpN+XRC3JmhPWETYn24uPzclinbIgJVDhK7obK8
	 mAb4vymM9aqoEzZ/f2XIbEB5gLL5ib/HF/J9GygsxLhUHRw/iue4Gq4zLBOr/F3ufUEiN
	 Li2CeZh7OI7fc+GDGon/zdyhX0OhLkpShsfkf+pOtCoWktSwKmAekHoDpg+VVkZ5JJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZuw4pZj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FE160BAE8F;
	Mon, 21 Dec 2026 17:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZuw4pZj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EACDA1F000DC;
	Mon, 21 Dec 2026 17:39:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874781;
	bh=tb9eXoE8K+Zp1Eq1nnILSJJmuZOVJsWkybx6hvb9+lU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FZuw4pZjtu3de8ZE9J+CU7dtVOdR5hqH1a2DO8DaVo9pDdX3FzxApAceQV4bQ5RVT
	 Pcw426epWtJICVT3w4zfKkXX9AiHrsaCyyLGUt8Hae4cFjf+LQ/irewC4KyzloJjbf
	 M3SI+LBWyZqyqghOy/PIunHG9PiMs0HKxyIdNF5U6yP1U6Qf7FqWspBuqJN7jHQxJa
	 vSls23L1XEwC/BEeSCIp5c8nunP7gJRXgL/qx99BIjV3/49dAcKtV9kLLHY6iVcSIa
	 0ZkKhVgcnhV1I0O+REq9NSZK074G8+aOJyydDwtYy5nhR89G+Pk/naVbtHUY8bWLG2
	 nFyhBVW6lgEaA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] page_pool: Fix page_pool_alloc_va() reference in kernel-doc
Date: Mon, 21 Dec 2026 12:02:53 -0500
Message-ID: <20261221171316.1184659-858-sashal@kernel.org>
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

From: Karl Mehltretter <kmehltretter@gmail.com>

[ Upstream commit 47dbcfdf942a35dbf842ea05bb2248fcda411da7 ]

The kernel-doc comment of page_pool_free_va() refers to
page_pool_allo_va, which does not exist. The name is page_pool_alloc_va.
Say page_pool_alloc_va.

The wrong name came in with commit 8ab32fa1c794 ("page_pool: update
document about fragment API").

Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://patch.msgid.link/20260912060019.39902-1-kmehltretter@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `47dbcfdf942a` to the checked-out **Linux v7.3.6** tree. Its
Page Pool API guide names a nonexistent allocator. I verified that the
upstream patch applies cleanly and that running `kernel-doc` before and
after changes exactly one thing in the generated entry:
`page_pool_allo_va()` becomes `page_pool_alloc_va()`. The benefit is
limited to documentation accuracy, and the patch qualifies under the
requested documentation-fix exception.

### Phase 1 · Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `page_pool`. Action `Fix`. The subject identifies the
allocator reference in kernel-doc. |
| 1.2 | The complete trailers are `Signed-off-by: Karl Mehltretter
<kmehltretter@gmail.com>`, `Link:
https://patch.msgid.link/20260912060019.39902-1-kmehltretter@gmail.com`,
and `Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. |
| 1.3 | The author identifies a missing `c` in the allocator name
documented for `page_pool_free_va()` and attributes it to
`8ab32fa1c794`. The message reports no runtime symptom or affected
version. |
| 1.4 | The stated purpose accounts for the entire diff. No hidden
runtime fix emerged. |

### Phase 2 · Diff

| Step | Record: |
|---|---|
| 2.1 | One file, one hunk, +1/−1 in `include/net/page_pool/helpers.h`.
The hunk edits the comment immediately above `page_pool_free_va()`. |
| 2.2 | Before the change, the comment directs readers to
`page_pool_allo_va()`. Afterward it names `page_pool_alloc_va()`,
defined in the same header. [Allocator definition](/home/sasha/linux-
cve/include/net/page_pool/helpers.h:191) |
| 2.3 | Documentation identifier error. The misspelled identifier occurs
only in this comment in the searched source tree. |
| 2.4 | The correction is exact and minimal. The declaration, function
body, and call sites receive no edits. |

### Phase 3 · Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes line 420 to Yunsheng Lin’s `8ab32fa1c794` of
October 20, 2023. Ancestry places its first mainline release in v6.7,
already present at v6.7-rc1. |
| 3.2 | There is no formal `Fixes:` trailer. The commit named in the
body adds the misspelled sentence verbatim and is an ancestor of local
`HEAD`. |
| 3.3 | The header has subsequent API and documentation changes. An
earlier typo cleanup, `fcb29877f7e18`, edited other sentences. Blame
still attributes this sentence to its original commit. |
| 3.4 | Karl Mehltretter also authored `bcf03907c5ec7`, a separate page-
pool kernel-doc correction. The local `MAINTAINERS` file lists Jesper
Dangaard Brouer and Ilias Apalodimas for Page Pool. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:20661) |
| 3.5 | The candidate requires no prerequisite backport. The local
header is byte-for-byte identical to the candidate’s parent version. |

### Phase 4 · Mailing-list record

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the submission by patch ID and found only v1.
The thread contains the submission and a Patchwork bot reply confirming
application to `net-next`. It contains no review objection, requested
revision, or stable nomination. [Original thread](https://lore.kernel.or
g/netdev/20260912060019.39902-1-kmehltretter@gmail.com/) |
| 4.2 | Recipients included both Page Pool maintainers, networking
maintainer Jakub Kicinski, `netdev`, and `linux-kernel`. Kicinski signed
off. The thread records no separate review or test endorsement. |
| 4.3 | The commit link leads to the patch submission. The archive
search found no separate bug report establishing how many readers
encountered the error. |
| 4.4 | This was a standalone `[PATCH net-next]`. The author’s earlier
kernel-doc directive correction was a separate submission. |
| 4.5 | Targeted stable-archive searches for the misspelled identifier
and the subject found no matching discussion. |

### Phase 5 · Code semantics

| Step | Record: |
|---|---|
| 5.1 | No executable function is modified. `page_pool_free_va()` is the
documented function. |
| 5.2 | Its runtime callers include skb and XDP core code and the
`mana`, `bnge`, and `bnxt` drivers. None consumes the edited text. |
| 5.3 | The free helper still passes `virt_to_head_page(va)` to
`page_pool_put_page()`. The correctly named allocator returns a virtual
address on successful allocation. [Free helper](/home/sasha/linux-
cve/include/net/page_pool/helpers.h:422) |
| 5.4 | The affected path runs from the Page Pool API guide’s `kernel-
doc` directive to the helper comment and then to the generated
description. Reading that entry exposes the error. There is no runtime
trigger. [Guide directive](/home/sasha/linux-
cve/Documentation/networking/page_pool.rst:78) |
| 5.5 | A repository search found one occurrence of `page_pool_allo_va`.
The nearby `page_pool_dev_alloc_va()` wrapper calls the correctly
spelled allocator. |

### Phase 6 · Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6` at `1a0388846138`. The
Makefile agrees, and the typo is present at line 420. [Local
comment](/home/sasha/linux-cve/include/net/page_pool/helpers.h:420) |
| 6.2 | `git apply --check --verbose` accepted the upstream diff. No
adjustment is required. |
| 6.3 | The local header and its generated kernel-doc entry both contain
the old spelling. No equivalent correction is present. |

### Phase 7 · Subsystem

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT** subsystem: networking page-pool infrastructure.
This particular change affects its developer documentation. |
| 7.2 | The 20-entry path-limited history shows active maintenance,
including allocation alignment, recycling fixes, and API documentation.
|

### Phase 8 · Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected population: developers consulting the page-pool header
or the generated Page Pool API guide. |
| 8.2 | The local extractor emits the wrong identifier every time it
processes this entry. Reading it requires no particular hardware,
configuration, privilege, or timing. |
| 8.3 | **LOW** severity. The reader gets an incorrect API name. Both
the original and corrected entries passed `kernel-doc -Werror` without
diagnostics. |
| 8.4 | **Modest benefit, negligible regression risk.** The corrected
entry identifies the allocator a reader can look up. The generated
descriptions differ by one character, and the patch changes no
executable code. |

### Phase 9 · Stable criteria and decision

**9.1 Record:** The concrete benefit is a verifiably correct API
reference in the local guide. The case against backporting is its low
severity. The number of affected readers and the result of a full Sphinx
HTML build are unverified. Neither is needed to establish the error in
the extracted entry.

**9.2 Record:**

| Criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — the name matches the
definition, and the before-and-after kernel-doc extraction verifies the
correction. |
| Fixes a real bug affecting users | **PASS** — the generated developer
guide gives readers a nonexistent function name. |
| Fixes an important operational issue | **FAIL** — the demonstrated
impact is documentation accuracy. |
| Small and contained | **PASS** — one character in one comment. |
| No new feature or API | **PASS** — no declaration or implementation
changes. |
| Applies to this tree | **PASS** — exact parent-header match and
successful dry-run application. |

**9.3 Record:** The requested documentation-fix exception applies. The
local stable rules exclude trivial spelling changes *without user
benefit*. Here the changed character identifies the actual API a reader
needs. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:30)

**9.4 Record:** The verified reader benefit and clean application
justify backporting this documentation correction to v7.3.6.

### Verification

- **Phase 1:** Located the commit by exact subject on a named branch and
  inspected its full Git message, author, and trailers.
- **Phase 2:** Checked `git show --numstat`, the complete hunk, and both
  helper definitions. The diff contains one comment-line replacement.
- **Phase 3:** Ran line-range blame, inspected the introducing diff,
  checked release and `HEAD` ancestry with `git merge-base --is-
  ancestor`, and examined path-limited file, subject, and author
  histories. Checked maintainer roles against local `MAINTAINERS`.
- **Phase 4:** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` variants.
  Direct web fetches were inaccessible and direct HTTP GET returned 403.
  The b4 thread retrieval succeeded. Unsaved `lei` queries verified the
  related submission and stable-search results after retrying with a
  usable temporary directory.
- **Phase 5:** Searched the source for both spellings and the free
  helper’s callers. Read the allocator, wrapper, free helper, and guide
  directive.
- **Phase 6:** Verified the tag, Makefile version, local line content,
  and clean patch dry run. Compared the local header with the
  candidate’s parent and the corrected header with the candidate’s
  resulting Git blob. Both comparisons matched.
- **Phase 7:** Checked the Page Pool and general networking maintainer
  entries and the 20 most recent non-merge commits in the page-pool
  paths.
- **Phase 8:** The extractor rejected `/dev/stdin` as an input file.
  Retested using temporary regular headers. Both runs exited zero with
  empty diagnostics, and the extracted text differed only in the
  allocator name.
- **Phase 9:** Read the checked-out stable rules, confirmed candidate
  ancestry in Torvalds’ `origin/master`, and verified that the reviewed
  local header had no edits after testing. Initial sandbox startup
  failed because `/tmp` had exhausted its inodes. The checkout checks
  completed on retry.

**YES**

 include/net/page_pool/helpers.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/net/page_pool/helpers.h b/include/net/page_pool/helpers.h
index e2730dd273b28..87a4e13886e15 100644
--- a/include/net/page_pool/helpers.h
+++ b/include/net/page_pool/helpers.h
@@ -417,7 +417,7 @@ static inline void page_pool_recycle_direct_netmem(struct page_pool *pool,
  * @va: va to be freed
  * @allow_direct: freed by the consumer, allow lockless caching
  *
- * Free a va allocated from page_pool_allo_va().
+ * Free a va allocated from page_pool_alloc_va().
  */
 static inline void page_pool_free_va(struct page_pool *pool, void *va,
 				     bool allow_direct)
-- 
2.53.0

