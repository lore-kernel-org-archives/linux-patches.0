Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874762;
	b=M39xL+XudLkypM6PnY/ADdrHemrbvzkw0EAH0P44zO9Vnnx8dLDeWk1hfioLxaaTHTYG
	 yQAbLA9b2x6BL+XMZwRFrzoOSe7ESEtaZ09qUWhNqHv+5ny21ekCRxT5z6JDKzGlASEJt
	 pnVcZwu5IIWC5hfwqZcn35qwjGNnZh5NephsXOoboU+CfyvYVdQ+uz+/bckpb81do7+3V
	 NCByNP07K5Hxz/uIMWdp+bP2eSy9hsV9TO7c0xR2caclm/XFhxmQB2u2GVywjU7oV5gXM
	 S7/esSEJoixcteUufbMQbs5qpEl8v8X5+lLg84mik14yHJRNab105GnL9kSPqMURtGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874762;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=iUUQuzub2hXbDrgNEHOAaCgXMVCdvkSAHzpb9BzhhnM=;
	b=OiHo7JvHE1fAQljExWlLv2Er2n0o5uh0ASI2AxfK34mdAZTpYjua5Kz7B6U9uFY4KbgC
	 MMDu9JYrsqoKKS8EZZ+31jsH7882nS/2bWpqzGie2OkuffFcBgHw/zF3WEb+fU1pNudDz
	 BGIfC2A32TmdxNJgAHSp2Cne2fVh6EoYr7vBFv73Pi1vCV+53vkWchhLGm3j7Iur07Ejp
	 WRPH+Qtiu4p0v4sUJV4yrBJEIhD/CHfBuQyslRjyUEUtvVAhWgJC792YtErofyFCiiBgO
	 5jLGiwbFnjeA2Xra9kaH0qqNleX2/1IHaDYImU4n2C+pL1EyIuxHEnnAeOoMc5XqMgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfNTA6ai;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55BB606CB4F;
	Mon, 21 Dec 2026 17:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfNTA6ai
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DD591F000DC;
	Mon, 21 Dec 2026 17:39:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874761;
	bh=iUUQuzub2hXbDrgNEHOAaCgXMVCdvkSAHzpb9BzhhnM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NfNTA6aimZdBKuukPY5i8Qr0HJkJo3J6Pvv5MlwyIuWd/95pZ3QN2t8SgIqgKnTS3
	 Bhxbelod+icWqUSNBiiGVDE99EwQuh/vMfDMRLcQtnCdXAnIclFtvqvpK6Y9HcPsPc
	 06IRhcSB9XjVGO5yKmWiiALWNvtUWXu3xfpvpkkvUtUDXLRsjy21OTO6roeoR+0Fh9
	 VY227Rkrlr7mJRz4iFXcXFK6ApBcTTdA9h2ORdzbgMjZ/92bXG4vif2oM/Jwc0Inl4
	 WA2EpgBxFOoHSp8IuleskHvgUmFAPGuF/WSl0sUxJmZLBpEjKk0TopXLfm+aM7vl7P
	 Hbvhk+IquoUpg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Tigran Mkrtchyan <tigran.mkrtchyan@desy.de>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>,
	trond.myklebust@hammerspace.com,
	anna@kernel.org,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] nfs/flexfile: fix doc of nfs4_ff_layout_prepare_ds function
Date: Mon, 21 Dec 2026 12:02:41 -0500
Message-ID: <20261221171316.1184659-846-sashal@kernel.org>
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

From: Tigran Mkrtchyan <tigran.mkrtchyan@desy.de>

[ Upstream commit 4fa21ed1511a9ad3c348ac9ed32dc22a803ed1b7 ]

fix mismatch between function doc description and actual code
introduced in commit f06bedfa62d5 ("pNFS/flexfiles: don't attempt
pnfs on fatal DS errors")

Signed-off-by: Tigran Mkrtchyan <tigran.mkrtchyan@desy.de>
Signed-off-by: Anna Schumaker <anna.schumaker@hammerspace.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checked-out tree is **Linux v7.3.6**, HEAD `1a0388846138`. Its
documentation says `nfs4_ff_layout_prepare_ds()` returns `NULL` on
failure. The implementation returns `ERR_PTR(status)`, and all five
direct callers check `IS_ERR(ds)`. The original mailing-list patch
applies cleanly and produces the exact upstream correction. This
qualifies under the requested documentation-fix exception. [Local
comment](/home/sasha/linux-
cve/fs/nfs/flexfilelayout/flexfilelayoutdev.c:361) · [Local error
return](/home/sasha/linux-
cve/fs/nfs/flexfilelayout/flexfilelayoutdev.c:418)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `nfs/flexfile`, verb `fix`. Commit
`4fa21ed1511a` corrects the documented failure return of the flexfiles
data-server connection helper. |
| 1.2 Tags | `Signed-off-by: Tigran Mkrtchyan
<tigran.mkrtchyan@desy.de>` and `Signed-off-by: Anna Schumaker
<anna.schumaker@hammerspace.com>`. These are the only trailers. The body
names the originating commit directly. |
| 1.3 Body | The author attributes the mismatch to `f06bedfa62d5`, which
changed the failure return. The candidate reports no crash, reproduction
steps, affected version, or user incident. |
| 1.4 Hidden fix | The subject describes the full change. The diff edits
one sentence of kernel-doc. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `fs/nfs/flexfilelayout/flexfilelayoutdev.c`,
with one insertion and one deletion. The hunk edits the comment
immediately above `nfs4_ff_layout_prepare_ds()`. |
| 2.2 Before and after | The success description remains a connected
data-server pointer. The failure description changes from `NULL` to an
`ERR_PTR` value. The hunk contains no changed C statements. |
| 2.3 Mechanism | This is a return-contract documentation error. Local
mirror initialization failure uses the initial `-EAGAIN`. A failed
connection supplies its status. Both reach `ds = ERR_PTR(status)` and
then `return ds`. |
| 2.4 Quality | The replacement describes both failure paths accurately.
I rendered the documentation before and after the edit with `kernel-doc
-Werror`. Both runs passed, and the corrected output describes the error
pointer. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `95e2b7e95d43` introduced the `NULL` wording in 2016.
`f06bedfa62d5` changed the failure assignment from `NULL` to
`ERR_PTR(status)` in 2025. The mismatch first appeared in the v6.17
mainline cycle. Ancestry checks place the change after v6.16 and in
v6.17-rc1. |
| 3.2 Originating commit | There is no `Fixes:` trailer. I followed the
SHA in the body. `f06bedfa62d5` propagated connection errors so callers
could recognize fatal failures and avoid a retry loop. It is an ancestor
of local HEAD. |
| 3.3 Related history | `5a46d2339a5a`, also in local HEAD, corrected
remaining pointer checks in read-selection helpers. Later stripe and
device-node changes altered the surrounding source. The documentation
correction stands alone. |
| 3.4 Author | Tigran Mkrtchyan authored both the error-propagation
change and the read-selection follow-up. Local `MAINTAINERS` lists Anna
Schumaker and Trond Myklebust for the NFS client. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:19335) |
| 3.5 Dependencies | The semantic prerequisite is the error-pointer
return already present here. The newer `mirror_ds` and `opnum` arguments
visible in the upstream context are unnecessary for this edit. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` recovered the October 2, 2026
submission by author and subject after its patch-ID query returned a
server error. `-a` found only v1. The downloaded thread contained one
message, with no reviewer reply, objection, or stable nomination.
[Original submission](https://lore.kernel.org/linux-
nfs/20261002083748.2615982-1-tigran.mkrtchyan@desy.de/) |
| 4.2 Recipients | `b4 dig -w` and the message headers identify both NFS
client maintainers as recipients and `linux-nfs` on Cc. Anna Schumaker
committed and signed the patch. The record contains no separate
`Reviewed-by` or `Tested-by` endorsement. |
| 4.3 Bug report | The candidate has no `Link:` or `Reported-by:`
trailer. The submission describes the stale sentence. An affected end-
user count is unverified. |
| 4.4 Series | The submission is a single, unnumbered `[PATCH]`. It
contains the same one-line replacement as the commit, with context
matching the local `fail_return` version of the helper. |
| 4.5 Stable discussion | Targeted stable-archive searches found no
discussion of this documentation patch. An earlier thread records an
error-path concern about the original **executable** change. The related
read-selection fix is present locally. [Earlier stable
discussion](https://lore.kernel.org/stable/2025082830-repulsive-written-
dc45@gregkh/) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Function | `nfs4_ff_layout_prepare_ds()` is the sole documented
function. |
| 5.2 Callers | The five direct callers are
`ff_layout_choose_ds_for_read()`, `ff_layout_pg_init_write()`,
`ff_layout_read_pagelist()`, `ff_layout_write_pagelist()`, and
`ff_layout_initiate_commit()`. Each checks `IS_ERR(ds)`. The read and
write pagelist paths also extract `PTR_ERR(ds)` to classify fatal
errors. [Read selection](/home/sasha/linux-
cve/fs/nfs/flexfilelayout/flexfilelayout.c:899) · [Read
I/O](/home/sasha/linux-cve/fs/nfs/flexfilelayout/flexfilelayout.c:2258)
· [Write I/O](/home/sasha/linux-
cve/fs/nfs/flexfilelayout/flexfilelayout.c:2349) |
| 5.3 Callees | The helper uses `ff_layout_init_mirror_ds()` and
`nfs4_pnfs_ds_connect()` to prepare the connection. On failure it
records a data-server error, sends a layout error, conditionally marks
the layout for return, and encodes the status in the returned pointer. |
| 5.4 Reachability | An NFS direct read can reach page I/O, pNFS read
dispatch, `ff_layout_read_pagelist()`, and this helper. The
documentation defect is visible separately by reading the source or its
rendered kernel-doc. [pNFS read dispatch](/home/sasha/linux-
cve/fs/nfs/pnfs.c:3210) |
| 5.5 Similar patterns | The sibling file-layout helper
`nfs4_fl_prepare_ds()` genuinely returns `NULL` on failure. Its comment
matches its implementation. The proposed correction is specific to
flexfiles. [Sibling helper](/home/sasha/linux-
cve/fs/nfs/filelayout/filelayoutdev.c:247) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Defect present | `git describe HEAD` returned `v7.3.6`, consistent
with the Makefile. The stale sentence is at line 361 and the error-
pointer assignment at line 418 of the same local file. |
| 6.2 Backport difficulty | Plain `git apply --check` on the committed
diff fails because its surrounding `opnum` prose differs. The original
posted patch passes `git apply --check` and applies cleanly to a copy of
the local file. A three-way file merge of the upstream commit also
succeeds. Both produce byte-identical output. |
| 6.3 Related fixes | The local tree contains the return-value
conversion and the read-selection follow-up. Inspection of HEAD and its
rendered kernel-doc confirms the obsolete sentence persists. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, scoped to the NFS client’s pNFS
flexfiles layout driver. Its build is controlled by
`CONFIG_PNFS_FLEXFILE_LAYOUT`, which depends on `NFS_V4`.
[Kconfig](/home/sasha/linux-cve/fs/nfs/Kconfig:129) |
| 7.2 Activity | The latest 20 local `fs/nfs` commits include flexfiles
retry, fallback, and striping fixes. The return convention is
established in the local implementation and callers. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected population | The direct beneficiaries are developers
reading or maintaining the stable flexfiles client. The documentation
currently gives them the wrong failure test. |
| 8.2 Trigger | Reading the source or rendering the function
documentation exposes the defect. Ordinary file I/O can reach the
helper. No runtime failure attributable to the stale sentence was
identified. |
| 8.3 Severity | **LOW**. The verified failure is inaccurate developer-
facing documentation. All five current callers already recognize error
pointers. |
| 8.4 Risk and benefit | The benefit is modest and concrete: a reader
can choose the correct failure test. Runtime regression risk is
negligible because the verified backport changes only comment text. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The case for backporting is the demonstrably false
return contract, a one-line correction, and a tested application to this
checkout. The limitations are low severity, no demonstrated runtime
impact, and the context mismatch in the committed diff. Independent
runtime testing and the number of readers affected are unverified.
Neither drives the decision.

**9.2 Record:**

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Both failure paths agree with
the edit. The corrected kernel-doc rendered successfully. |
| Fixes a real defect affecting users | PASS | The source and rendered
documentation give readers an incorrect failure value. |
| Fixes an important runtime issue | FAIL | Documentation severity is
low. The executable retry and pointer-check fixes are separate commits.
|
| Small and contained | PASS | One comment line in one file. |
| No new feature or API | PASS | The diff changes neither declaration
nor implementation. |
| Applies to the local tree | PASS | The posted equivalent applies
cleanly. A three-way merge independently produced the same result. |

**9.3 Record:** The requested **documentation-fix exception** applies.
The local stable rules exclude trivial changes without user benefit.
Here the changed word determines how a caller must test the result.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:15)

**9.4 Record:** Backport the one-line correction to v7.3.6. The original
submission supplies the matching local context.

### Verification

- **Phase 1.** Path-limited subject lookup and `git show
  --format=fuller` identified `4fa21ed1511a`, its body, author,
  committer, and two trailers.
- **Phase 2.** `git show --numstat --patch` confirmed `+1/−1`.
  Inspection of both function bodies verified the return paths. Before-
  and-after `tools/docs/kernel-doc -Werror` runs verified the rendered
  text.
- **Phase 3.** Line-limited `git blame`, `git show` on both functional
  commits, release and HEAD ancestry checks, path-limited file and
  author histories, and `MAINTAINERS` established provenance, release
  timing, related fixes, and maintainer roles.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes.
  Direct web opens failed, but the downloaded mbox supplied the message,
  recipients, and posted diff. Lore archive queries checked revisions,
  the candidate subject, and the earlier stable discussion.
- **Phase 5.** Semcode was unavailable. `git grep`, `rg`, and source
  inspection located the five callers, their error tests, pNFS dispatch,
  connection handling, and the sibling helper.
- **Phase 6.** Checked HEAD, the Makefile, local file history, and the
  source itself. Tested plain patch application and a three-way file
  merge. A byte comparison verified that the temporary backport differed
  from HEAD by exactly the upstream sentence replacement.
- **Phase 7.** Inspected the NFS Kconfig, Makefiles, maintainer entry,
  and latest 20 local NFS commits.
- **Phase 8.** Compared the complete candidate diff with the five caller
  checks and the generated documentation. No kernel runtime test was
  performed.
- **Phase 9.** Compared those results with the local stable rules and
  the documentation exception specified for this review.

**YES**

 fs/nfs/flexfilelayout/flexfilelayoutdev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/nfs/flexfilelayout/flexfilelayoutdev.c b/fs/nfs/flexfilelayout/flexfilelayoutdev.c
index b10c6de2f6d59..f24f5873e51c2 100644
--- a/fs/nfs/flexfilelayout/flexfilelayoutdev.c
+++ b/fs/nfs/flexfilelayout/flexfilelayoutdev.c
@@ -391,7 +391,7 @@ ff_layout_get_mirror_ds(struct pnfs_layout_hdr *lo,
  * device error so that the server can tell which class of I/O the client
  * was unable to send to the mirror.
  *
- * Returns a pointer to a connected DS object on success or NULL on failure.
+ * Returns a pointer to a connected DS object on success or an ERR_PTR value on failure.
  */
 struct nfs4_pnfs_ds *
 nfs4_ff_layout_prepare_ds(struct pnfs_layout_segment *lseg,
-- 
2.53.0

