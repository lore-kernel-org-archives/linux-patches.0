Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873788;
	b=L9eUQnVDz22+B30E2BHDBvbszBCTSBNlGSvtkiLL2iqXUWSlslAFkmk5UtBwkn5kFTEb
	 dYlQlKnoTL7ESECyDxIGUf++MxRuJHO2SzGJ4GePuTugyOSfI0TRUIkW7ZIHybJ1P7CBv
	 LiVq7W6o3CrauNN8Big6Frmz7Y+aTZGMgGtyspM0vkdGqWCqbXFrkIVTcDXjwEx05Re+e
	 1AFlMfpwKMwnFnK8DH4XzucxOBRzBx1wSX32LURy7lY4KnvDeSdTyNu1bmE4B2y/NsUAk
	 dejpwmUdKBALWGlq0KeAVRbigHvTlFbm/DZhpvSDfwgetpX0ylSveqYgNqSdUAz8ObA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873788;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ydxdRP4X9VlS/DIAG9cNgf0y5E2dTexug9ZiqB7iMvc=;
	b=ZgPPK3zFK6c7di00zc0U4bS4abdSEGK7kK3u6knTtgmdpk+7p1fICx0UemxjADoGYOGg
	 s5uT76I88lgfzDkvm6YPANTh7Ty0DZEQs5fVs5BX/Db/7VR3x30TK3XEghcLQxWTQfNoN
	 AXSbc6oFHC1v8Sn+pLWsK9G+978YZqotcCN5E47dJfQ+lu6xqnm4nhncgj7+48Eaha/Yn
	 QtVaIqv8dCUo4sasFhudAWrWzhTmo5/JIjLAlnzoGvbBr03+N1Ldqz/jgIMf/FVdKP8jw
	 fwcMKKMvOvSU5zUp+HhqtDHP6zcxhMdfMoPhW/vxT36/V8Hcxh9hgvOOdQ2djxLEZnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZL3qVZse;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C106081BBD;
	Mon, 21 Dec 2026 17:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZL3qVZse
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 063A51F00AE8;
	Mon, 21 Dec 2026 17:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873787;
	bh=ydxdRP4X9VlS/DIAG9cNgf0y5E2dTexug9ZiqB7iMvc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZL3qVZseSxpOqSmAXPnXJxO3xjGNm9crY5KtfREfepqNPOv1v7gQG6VLRiUcNuW0S
	 k3svO/rGytXQCNWs4fwpKZk0A84UGq/ZBdpwhYCZM0DYi/gzQxmpGBOkPkSuBEkFGb
	 Wetgjr1A/aApxVepxHbNZOpS/z2WL53zgndIpkuo6mTt8yGkpFemIlt2DUQyKot8j2
	 HqUAQyL+QbG2mfaWGeBl6mTUDlwiCX9B/vOYAm2sZW3rrDEV4k8DQi2oDtdp7R+Nz7
	 5mwDqJZBwYWl/VcWZ93j+crpwC+w9739JkUSfrUNY3rzPngOztsDDqPchKGEK4LnFi
	 MOxH810cntQXg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	hawk@kernel.org,
	ilias.apalodimas@linaro.org,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	corbet@lwn.net,
	netdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] docs: networking: page_pool: Use page_pool_put_netmem_bulk() in the kernel-doc directive
Date: Mon, 21 Dec 2026 11:53:57 -0500
Message-ID: <20261221171316.1184659-322-sashal@kernel.org>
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

[ Upstream commit bcf03907c5ec714f7b4fa0662b01be81f2919a17 ]

page_pool.rst asks net/core/page_pool.c for page_pool_put_page_bulk().
Commit 024bfd2e9d80 ("page_pool: make page_pool_put_page_bulk() handle
array of netmems") renamed the function to page_pool_put_netmem_bulk().
Since then the directive finds nothing and the bulk release helper is
missing from the rendered page.

Use the current name.

Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Acked-by: Randy Dunlap <rdunlap@infradead.org>
Link: https://patch.msgid.link/20260905084711.40105-1-kmehltretter@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `bcf03907c5ec` to the checked-out **Linux v7.3.6** tree
(`1a0388846138`). I rendered its Page Pool API page before and after the
one-line change. The current page omits the bulk-release helper. The
corrected page includes its signature, both parameters, and the warning
that the function overwrites the caller’s input array. The patch applies
cleanly.

### Phase 1 · Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `docs: networking: page_pool`, action verb `Use`. The
patch updates a kernel-doc directive to use the helper’s current name. |
| 1.2 Tags | In commit order: `Signed-off-by: Karl Mehltretter
<kmehltretter@gmail.com>`, `Acked-by: Randy Dunlap
<rdunlap@infradead.org>`, `Link:
https://patch.msgid.link/20260905084711.40105-1-kmehltretter@gmail.com`,
`Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. The commit has no
`Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, or stable `Cc`
trailer. |
| 1.3 Body | The author identifies `024bfd2e9d80` as the rename that
left the directive pointing at `page_pool_put_page_bulk()`. The reported
symptom is a missing entry in the rendered page. The message gives no
affected version or crash report. |
| 1.4 Hidden fix | The documentation defect is explicit. The diff
changes only the identifier used to extract the entry. |

### Phase 2 · Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, one hunk, `+1/−1`. The only changed line is
the identifier in [page_pool.rst](/home/sasha/linux-
cve/Documentation/networking/page_pool.rst:86). No function is modified.
|
| 2.2 Before and after | With `net/core/page_pool.c` as input, the old
identifier produces zero bytes of kernel-doc output.
`page_pool_put_netmem_bulk` produces the documented function and its
parameters. |
| 2.3 Mechanism | A stale symbol name causes the documentation extractor
to silently omit an entry. The extractor exits successfully in both
cases. |
| 2.4 Quality | The replacement matches both the kernel-doc comment and
the function definition. The one-line change restores the entry in HTML
and has no runtime regression surface. [Helper documentation and
definition](/home/sasha/linux-cve/net/core/page_pool.c:969) |

### Phase 3 · Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | `82e896d992fa` introduced the directive
in 2023, when the old name was correct. `024bfd2e9d80` renamed the
helper and its kernel-doc comment in December 2024, leaving the RST
reference stale. The mismatch first shipped in **v6.14**, as confirmed
by ancestry against `v6.13`, `v6.14-rc1`, and `v6.14`. |
| 3.2 Introducing commit | The commit body names `024bfd2e9d80`, and the
original email carries it as a `Fixes` trailer. Its diff confirms the
rename. It is an ancestor of local `HEAD`. The three subsequent changes
to this RST file before `HEAD` left the obsolete name in place. |
| 3.3 File history | Blame attributes today’s line to `ac0056e4f14b`
because that commit removed the adjacent `page_pool_get_stats`
identifier. It retained the stale bulk-helper name. The candidate is
standalone. |
| 3.4 Author | Karl Mehltretter also authored networking documentation
corrections for MCTP and a separate page-pool kernel-doc correction,
`47dbcfdf942a`. The local `MAINTAINERS` file lists Jesper Dangaard
Brouer and Ilias Apalodimas as page-pool maintainers. |
| 3.5 Prerequisites | The renamed, documented helper exists locally. The
directive selects it by name and extracts its local signature, so no
implementation or signature change needs backporting. |

### Phase 4 · Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID. It
found one revision, a standalone `[PATCH net-next]` dated September 5,
2026. The three-message thread contains the submission, Randy Dunlap’s
acknowledgment, and a patchwork notification. It contains no objection,
requested revision, or stable nomination. The posted patch also carried
`Fixes: 024bfd2e9d80` and `Assisted-by: LLM`. [Original submission](http
s://patch.msgid.link/20260905084711.40105-1-kmehltretter@gmail.com) |
| 4.2 Recipients | Both page-pool maintainers, networking maintainers
including Jakub Kicinski, documentation maintainer Jonathan Corbet, and
the `netdev` and `linux-doc` lists received the patch. Randy Dunlap, a
listed documentation reviewer, explicitly acknowledged it. [Reviewer rep
ly](https://lore.kernel.org/netdev/a9eb3030-3f51-45ef-a675-
94c1b2389555@infradead.org/) |
| 4.3 Bug report | The commit link leads to the author’s report of the
omission. A search for the symptom returned the same thread. A separate
affected-user count is unverified. |
| 4.4 Related patches | The author’s later `page_pool_alloc_va()`
documentation correction concerns a different identifier. The submission
and revision history show no companion patch required here. |
| 4.5 Stable discussion | Stable-archive searches for the helper in the
subject and for the reported symptom returned no matches. A positive-
control lookup confirmed the stable archive answered queries. |

### Phase 5 · Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | No function is added or modified.
`page_pool_put_netmem_bulk()` is the documentation target. |
| 5.2 Callers | The relevant consumer is Sphinx’s `kernel-doc`
directive. A runtime caller, `xdp_flush_frame_bulk()`, already uses the
current name. [XDP call site](/home/sasha/linux-
cve/include/net/xdp.h:461) |
| 5.3 Callees | The directive passes the requested identifier into
`KernelFiles.msg()` after parsing the C file. The helper itself writes
into `data[]`, confirming the practical value of restoring its caller
warning. [Sphinx directive](/home/sasha/linux-
cve/Documentation/sphinx/kerneldoc.py:154) · [Helper
implementation](/home/sasha/linux-cve/net/core/page_pool.c:983) |
| 5.4 Reachability | Building the Page Pool API page processes the stale
directive and reproduces the omission. No syscall, device, privilege, or
timing condition is needed. |
| 5.5 Similar patterns | The obsolete name appears once under
`Documentation/networking`. The neighboring `page_pool_create` directive
selects from the same C file and produced one HTML entry in both builds.
|

### Phase 6 · Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6`. This checkout
has the old identifier at RST line 86 and the renamed helper at C line
983. |
| 6.2 Backport difficulty | Clean application. The local RST file and
the upstream patch’s preimage have identical Git blob IDs. `git apply
--check` passed without adjustment. |
| 6.3 Equivalent fix | The local file history and the before-build both
confirm that the entry is still missing. |

### Phase 7 · Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** subsystem: networking page-pool API
documentation, maintained under `PAGE POOL`. The affected artifact is
the developer reference. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:20661) |
| 7.2 Activity | Path-limited history shows ongoing networking
documentation changes. Recent edits to this page covered statistics,
NAPI consumer requirements, and a removed flag. |

### Phase 8 · Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Readers of the v7.3.6 Page Pool API reference,
including driver developers consulting the bulk-release contract. |
| 8.2 Trigger | Rendering this page deterministically omits the entry.
The build succeeds, so checking only its exit status misses the defect.
|
| 8.3 Severity | **LOW.** Readers lose the signature, parameter
descriptions, and input-array warning. The verified failure is confined
to documentation. |
| 8.4 Trade-off | Modest, demonstrated benefit at very low risk. One RST
substitution restores the existing API contract with no change to
compiled code. |

### Phase 9 · Synthesis

**9.1 Record:** The reproduced omission, restored caller warning, exact
preimage match, and documentation reviewer’s acknowledgment favor
backporting. The limited severity weighs against prioritizing it. The
number of affected readers is unknown and does not drive the decision.

**9.2 Record:** The six requested stable criteria give the following
results. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Before-and-after extraction and
HTML rendering verified the change. |
| Fixes a real user-visible bug | PASS | The existing helper’s entire
API entry is missing from the local page. |
| Important crash, security, corruption, or deadlock issue | FAIL |
Severity is low and confined to documentation. |
| Small and contained | PASS | One identifier replaced in one RST file.
|
| No new feature or API | PASS | The helper and its documented contract
already exist locally. |
| Applies to the local tree | PASS | Identical preimage and successful
apply check. |

**9.3 Record:** The requested documentation-fix exception applies.
Restoring a missing API entry provides a concrete benefit to readers.

**9.4 Record:** Backport the one-line change as written to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked repository root, `HEAD`, `git describe`, and the Makefile
version. Located the upstream commit by path-limited subject search and
read its complete message and trailers. The matching project directory
had no `memory/` index. |
| 2 | Inspected `git show`, `--numstat`, the C comment and definition,
and the directive implementation. Ran `scripts/kernel-doc` for both
names: zero bytes for the old name, 761 bytes for the new one. |
| 3 | Ran line-limited blame on the RST and C files, inspected the
introducing and intervening diffs, tested release and `HEAD` ancestry,
and searched path-limited file, author, and helper history. These checks
distinguish the 2024 rename from the later edit that owns the RST line
in blame. |
| 4 | Ran `b4 dig` in default, revision, recipient, and mbox modes. Read
all three messages. Direct archive HTML requests returned HTTP 403, so I
used the archive’s mbox interface for the author, symptom, and stable-
list searches. The original-thread search and stable positive control
succeeded. |
| 5 | Inspected the Sphinx parser, XDP caller, helper body, networking
index, and neighboring directives. Searched networking documentation for
the old name. The neighboring `page_pool_create` entry served as a
rendering control. |
| 6 | Compared the local and upstream-parent RST blobs, checked local
file history, and ran `git apply --check`. The tracked RST and C files
were clean after verification. |
| 7 | Read the `PAGE POOL`, `DOCUMENTATION`, and `NETWORKING [GENERAL]`
maintainer entries and inspected the latest 20 path-limited networking
documentation commits. |
| 8 | Built the single page twice with Sphinx and the checkout’s kernel-
doc extension. Both builds succeeded and emitted the same two unrelated
`page_pool_params` warnings. The helper’s HTML anchor count went from
zero to one, and its parameter descriptions and overwrite warning
appeared. [Before build](/tmp/page-pool-doc-
review.XMi3h5/before/html/page_pool.html) · [After build](/tmp/page-
pool-doc-review.XMi3h5/after/html/page_pool.html) |
| 9 | Compared the observed rendering failure, diff scope, test results,
and applicability against the local stable rules and the requested
documentation exception. The test covered the affected page only. |

**YES**

 Documentation/networking/page_pool.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/networking/page_pool.rst b/Documentation/networking/page_pool.rst
index 817f8b78d2460..d0be2b800a060 100644
--- a/Documentation/networking/page_pool.rst
+++ b/Documentation/networking/page_pool.rst
@@ -83,7 +83,7 @@ that NAPI context, the page pool may safely access consumer-side resources
 		 page_pool_get_dma_addr page_pool_get_dma_dir
 
 .. kernel-doc:: net/core/page_pool.c
-   :identifiers: page_pool_put_page_bulk
+   :identifiers: page_pool_put_netmem_bulk
 
 DMA sync
 --------
-- 
2.53.0

