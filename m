Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875196;
	b=gxpfJEQ8IsH96X8HYnEc3bjBcM/0B2E/liiK2SpG+5G2eGknYohg3a6IxVYMln+DxQgt
	 3tCZJx4MFdPiuGNaVEgTXSKYMnz0T1BN9va/vNGNbboaXZ+8Yw7QRC1h4KtNxaiakxmt5
	 0nxu+rZWWFg8n8nVubeWHtz9qqOn1C5CMwRpKdO6jTsobNbtaJq6oWflEfA8AO/h80LLC
	 DvybXOm9I6riQ7Cx1Jtg1kN9V/fg7+qqkvvbTQfC97VmWptmu6qZumhRQaPCkFzmg0HW4
	 6u/XyzmfXZpntoL3CnNEgEwroIlT4Hprp7Oo1qlQYieGScZy0zAE1FOWrgsZ56FEP4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875196;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=yzMk4H+ut7OqKyQ+4aLNzrl8f9L65RkDu8LiziQE+as=;
	b=asdSdgRdP2Xk8lmjafDi8EzRBDggcT5FCiQgI59V3erHVCxsGXamNiB/vId7J/DFJ1TD
	 +iWpD7l52HdQRyrl8Jit1rqE7iypnsLhdplOKs2X8fQj6wX2fpApc2eUGuE/44mNp96Yf
	 U08WRvrsUfT3uBhGEDJ3KwvDEtczde2uZogPgHoiDT7u9ZX27jH1WOsynRJtWs4yk/L4X
	 1l0ndiy3YC7HWfiS7B2nUa4vaJKn0WHkAHa+euhQUphB0UKCqikVgOi5NKTKCbR/ENUlB
	 sKi1S0Q9wKvqurR4DijiCl42eKtIdLQSFR8f7ry6VGJbgA0DjMR+w2wpgWsr4ne8FnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsGjgHaH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE9F618B551;
	Mon, 21 Dec 2026 17:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsGjgHaH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9352D1F000D9;
	Mon, 21 Dec 2026 17:46:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875196;
	bh=yzMk4H+ut7OqKyQ+4aLNzrl8f9L65RkDu8LiziQE+as=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IsGjgHaHclt/GkALbyqif3d9j9MkvDiKvOMpjb8z/CKDrbhRHoMuvDP7ZOou7Y+U9
	 nM/Dtq+juaLDFNhBEDP4l0oA3JSKMHkTW0ckaO1t0cbHK9WPCm7ylSglQ4hH7iAm1s
	 k5t6t+OREjEoMQWmNtTZnDtCGrQ8q3bMHFa7Yh93Cm/FlGriF7CNb7XaThk1OD9Gcy
	 9ArLulQdaZWcCUJSJQPoVCiOcc3G/f+RRqdIJxL4C+ZcKyFHvRMnL+XtTo5u6LKXhH
	 4xRnaPIigUKdtxCVSOriDMoHmK1/ZJ0D9D/Rrbm0hkVC363lOKirVvybBQeo9W/i5G
	 a8XdNjADvL4Cg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Serhat Kumral <serhatkumral1@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-rdma@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] RDMA/srpt: Fix srp_sq_size documentation
Date: Mon, 21 Dec 2026 12:06:49 -0500
Message-ID: <20261221171316.1184659-1094-sashal@kernel.org>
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

From: Serhat Kumral <serhatkumral1@gmail.com>

[ Upstream commit 6334cdf33fc3c47a8e90af8ea492ad0f75c6d51d ]

Replace "Shared receive queue (SRQ)" with "Send queue".

Signed-off-by: Serhat Kumral <serhatkumral1@gmail.com>
Link: https://patch.msgid.link/20260914130536.19769-1-serhatkumral1@gmail.com
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `6334cdf33fc3c` to the checked-out v7.3.6 tree.** Its
InfiniBand driver guide tells readers that `srp_sq_size` controls the
shared receive queue. The driver uses it to size the send queue, and
takes the shared receive queue depth from a separate parameter,
`srpt_srq_size`. I verified that the patch applies cleanly and that
kernel-doc renders exactly the corrected sentence. [Local driver
guide](/home/sasha/linux-cve/Documentation/driver-api/infiniband.rst:98)
· [Send queue sizing](/home/sasha/linux-
cve/drivers/infiniband/ulp/srpt/ib_srpt.c:1860) · [Shared receive queue
sizing](/home/sasha/linux-
cve/drivers/infiniband/ulp/srpt/ib_srpt.c:3235)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `RDMA/srpt`, action `Fix`. The stated intent
is to correct the documentation for `srp_sq_size`. |
| 1.2 Tags | `Signed-off-by: Serhat Kumral <serhatkumral1@gmail.com>` ·
`Link:` [original submission](https://patch.msgid.link/20260914130536.19
769-1-serhatkumral1@gmail.com) · `Reviewed-by: Bart Van Assche
<bvanassche@acm.org>` · `Signed-off-by: Leon Romanovsky
<leon@kernel.org>`. These are all four trailers. |
| 1.3 Body | The author identifies the wrong queue name and supplies its
replacement. The message gives no affected version, runtime symptom, or
user report. |
| 1.4 Hidden fix | The documentation error is explicit. The diff
contains no executable change. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/infiniband/ulp/srpt/ib_srpt.h`,
with one line added and one removed. The edit is in the kernel-doc for
`struct srpt_port_attrib`. No function or declaration changes. |
| 2.2 Before and after | The sole hunk changes the description of
`@srp_sq_size` from “Shared receive queue (SRQ) size.” to “Send queue
size.” This changes the text generated for the driver guide. |
| 2.3 Mechanism | `srpt_create_ch_ib()` divides the configured send
queue size between send work requests and RDMA contexts.
`srpt_alloc_srq()` obtains the shared receive queue limit from
`sdev->srq_size`. The old comment identified the wrong resource. |
| 2.4 Quality | The replacement agrees with both allocation paths. I
rendered the structure documentation before and after with warnings
treated as errors. Both runs passed, and the queue description was the
only output difference. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Origin | Blame traces the comment to `a42d985bd5b2`, the initial
SRP target merge. Its implementation already assigned `srp_sq_size` to
`max_send_wr`. Ancestry checks place it in v3.3-rc1 and v3.3, after
v3.2, and in the local HEAD. |
| 3.2 `Fixes:` | No `Fixes:` trailer. The introducing commit and its
original implementation were verified independently. |
| 3.3 File history | Earlier changes included kernel-doc markup repairs
and an unrelated use-after-free fix. The candidate’s parent and local
HEAD have identical `ib_srpt.h` blobs. |
| 3.4 Author | Serhat Kumral also authored RDMA/ucma change
`8049741ac93a`. `MAINTAINERS` lists reviewer Bart Van Assche as the SRP
target maintainer and committer Leon Romanovsky as an InfiniBand
maintainer. |
| 3.5 Prerequisites | Field-specific history includes a queue-pair
allocation retry and a local-variable rename. Neither is a prerequisite
for replacing this sentence. The exact candidate diff passes the local
apply check. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the submission by patch ID. `-a`
found one v1. The four-message thread contains the submission, an
automated review, Bart Van Assche’s `Reviewed-by`, and Leon Romanovsky’s
upstream acknowledgment. No objection, revision request, or stable
nomination appears in that thread. [Original
thread](https://lore.kernel.org/linux-
rdma/20260914130536.19769-1-serhatkumral1@gmail.com/T/) |
| 4.2 Recipients | `b4 dig -w` listed Bart Van Assche, Jason Gunthorpe,
Leon Romanovsky, and the `linux-rdma`, `target-devel`, and `linux-
kernel` lists, alongside the author. Bart supplied the human review.
[Maintainer’s reply](https://lore.kernel.org/all/fd5c74c9-815a-4be8-
a310-446a84e0b31f@acm.org/) |
| 4.3 Bug report | The `Link:` leads to the patch submission. The thread
contains no report of a user incident attributable to the wording. The
number of readers affected is unknown. |
| 4.4 Related patches | The author separately proposed validating
`srp_sq_size` against completion queue capacity. That patch changes
`ib_srpt.c` and has its own revision history. The documentation
correction is a standalone submission. [Separate validation patch](https
://lore.kernel.org/all/20260925213629.8039-1-serhatkumral1@gmail.com/) |
| 4.5 Stable discussion | Targeted stable-archive searches for the exact
subject and original Message-ID both returned “No results found.” No
separate stable discussion was verified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | No function is modified or added. The documented
member is `srpt_port_attrib.srp_sq_size`. |
| 5.2 Readers and writers | Device setup initializes the field. The
target portal group’s configfs show/store callbacks expose it for
configuration. `srpt_create_ch_ib()` reads it during channel setup. |
| 5.3 Callees | Channel setup uses the size when requesting completion
queue capacity from `ib_cq_pool_get()` and preparing attributes for
`rdma_create_qp()` or `ib_create_qp()`. Shared receive queue allocation
separately passes `sdev->srq_size` to `ib_create_srq()`. |
| 5.4 Reachability | Both IB and RDMA connection-request handlers reach
`srpt_cm_req_recv()`, which calls `srpt_create_ch_ib()`. For this patch,
the relevant path is documentation generation: the driver guide includes
the header with `:internal:`, and kernel-doc emits the incorrect
sentence from local HEAD. |
| 5.5 Similar wording | The module parameter `srpt_srq_size` also says
“Shared receive queue (SRQ) size.” That description is accurate for that
parameter, as confirmed by the SRQ allocation path. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Present locally | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`; the Makefile independently reports 7.3.6. The incorrect
comment is present at [ib_srpt.h:353](/home/sasha/linux-
cve/drivers/infiniband/ulp/srpt/ib_srpt.h:353). |
| 6.2 Backport difficulty | Clean apply. `git apply --check` passed on
the exact candidate diff. No adjustment is needed. |
| 6.3 Equivalent fix | The local source and generated documentation both
retain the incorrect wording. The path-limited history search found no
equivalent correction. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, driver-specific.
`CONFIG_INFINIBAND_SRPT` provides the SCSI RDMA Protocol target. The
impact of this edit is limited to its documentation. |
| 7.2 Activity | The local driver history includes July 2026 fixes for
allocation unwind counters and task attributes. The header history dates
the incorrect sentence to the original driver merge. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Readers of the SRP target source or InfiniBand driver
guide, including people consulting it to understand the configfs
setting. |
| 8.2 Trigger | Reading the field description exposes the error. No
hardware, timing condition, or privileged operation is needed to see it.
The frequency of consequential confusion is unverified. |
| 8.3 Severity | **LOW.** The verified failure is incorrect
documentation. No crash, corruption, security impact, or observed
misconfiguration was established for this commit. |
| 8.4 Trade-off | The benefit is modest and concrete: the stable driver
guide identifies the correct queue. Regression risk is negligible
because only a comment changes and the rendered output was checked. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the demonstrably false
description in the stable guide, confirmation from both queue allocation
paths, maintainer review, and a clean one-line correction. The limiting
factor is low severity. Whether anyone misconfigured a target as a
result is unverified and carries no weight in the decision.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Implementation checked and
corrected kernel-doc output verified. |
| Fixes a real problem affecting users | PASS | The local driver guide
gives readers the wrong meaning for an exposed setting. |
| Important runtime issue | FAIL | The demonstrated defect is
documentation-only and low severity. |
| Small and contained | PASS | One comment line in one header. |
| No new feature or API | PASS | The declaration, configfs interface,
and executable code are identical. |
| Applies to the local tree | PASS | Identical preimage and successful
`git apply --check`. |

**9.3 Record:** The documentation-fix exception in the requested rubric
applies. The local stable rules exclude trivial edits without user
benefit. Correctly identifying which queue a configuration field
controls gives this edit a concrete benefit. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:15)

**9.4 Record:** The correction merits backporting to v7.3.6 on
documentation accuracy and clean applicability alone.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit with a path-limited upstream subject search.
`git show` confirmed its hash, subject, body, author, committer, and
four trailers. |
| 2 | `git show --numstat --patch` confirmed the single `+1/−1` hunk.
`scripts/kernel-doc -Werror` succeeded on both headers. Comparing the
output confirmed exactly one sentence changed. |
| 3 | Used line-range `git blame`, inspected the introducing commit’s
source, and ran `git merge-base --is-ancestor` against release tags and
HEAD. Path-limited header, author, and field-history searches
established the history. `MAINTAINERS` confirmed the reviewer’s and
committer’s roles. |
| 4 | Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes and read all
four messages. Direct web views were inaccessible. Public-inbox queries
recovered the related submission and returned explicit empty results for
both exact stable searches. |
| 5 | Semcode was unavailable. Source searches and function-body
inspection traced field initialization, configfs access, connection
handling, and both queue allocation paths. Checked the guide’s inclusion
directive and reproduced the incorrect text with kernel-doc’s internal-
symbol mode. |
| 6 | Checked HEAD, release description, Makefile version, worktree
header, recent history, and candidate-parent blob identity. `git apply
--check` passed without modifying the checkout. |
| 7 | Read the SRPT Kconfig and maintainer entries and inspected the
latest 20 path-limited driver history entries. |
| 8 | Compared the complete diff with the code paths and review thread.
These establish a reader-visible documentation error. Runtime harm and
the number of affected readers remain unverified. |
| 9 | Compared the evidence with the local stable rules and the
requested documentation exception. Temporary sandbox-space failures
interrupted some lookups; the source, archive, apply, and rendering
checks reported above completed on retry or through the indicated
fallback. |

**YES**

 drivers/infiniband/ulp/srpt/ib_srpt.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/infiniband/ulp/srpt/ib_srpt.h b/drivers/infiniband/ulp/srpt/ib_srpt.h
index 1dce9bcb490f0..d9061aa65c1a8 100644
--- a/drivers/infiniband/ulp/srpt/ib_srpt.h
+++ b/drivers/infiniband/ulp/srpt/ib_srpt.h
@@ -350,7 +350,7 @@ struct srpt_nexus {
  * struct srpt_port_attrib - attributes for SRPT port
  * @srp_max_rdma_size: Maximum size of SRP RDMA transfers for new connections.
  * @srp_max_rsp_size: Maximum size of SRP response messages in bytes.
- * @srp_sq_size: Shared receive queue (SRQ) size.
+ * @srp_sq_size: Send queue size.
  * @use_srq: Whether or not to use SRQ.
  */
 struct srpt_port_attrib {
-- 
2.53.0

