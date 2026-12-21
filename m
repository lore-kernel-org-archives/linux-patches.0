Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874640;
	b=k9FVoHrpx0KEkgoTLQpCn9cJpyRtaKCW2xziVJVwqC+INIwx77Spa+Q0YLR3dFURwoqp
	 eF/ghEcX6JTGb5J3qd7/O4Q/kpXhlu2ZDHsZ0i+GgQwM7h2sVEprhvOyMxr4areE+lBT6
	 +1WRQ/uNy8bfLyRz7u9kAUq58LHElBJUYPAAzCgH6VdQSGC7RB5JhMjpp69jXrRRpj+Y5
	 PjdiNFmweWKWBUEeCBhVxyuJlZgNrDrsBVpFKkhyVC/DCQr3vVSn8V4rUGLoByAKleO9g
	 ftlNTesivhic3jSouZTITp4+KbEoQhpji8DDz99zpsYcW8aDBwb4e8L/dfL0zGyGIyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874640;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=5NWZspkxCFGTWjhjkSoXxufTVQyOG77PNNlW5r0OxnU=;
	b=eyOMGnKxdMgxBM3DCpk0P0924HH90GC1dlgDyasNZvLNLTS6qxmDI0fxvuPzZi0vRJWK
	 eiU09iKiR1Giwp3v/a7kJpNuWLKioCyV9XnYVC6Mdn/TBM5XMtV72Be+OnURaj/3QgN8D
	 Vq2C9riRhzqWJCL/DaVJCii2nyBF5dxskeUoYg6YjAk1pNFlV6KRFhl4/XI3/1TCRIo8d
	 KhgV1E8vQxpf+fBtuqz5xPa/LuMD66rEZf9lOrJ5dHCvxvJ+bQoSF5dR2hUsdR0gPGxTf
	 YcHP3JvXMP+rQD45fF9VngnbDLzcSp+JGAzo3yehGAUlv7x1nbAVzvGQuYdZ0C82jSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMNnAixT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219376135D26;
	Mon, 21 Dec 2026 17:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMNnAixT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4FD71F000DB;
	Mon, 21 Dec 2026 17:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874639;
	bh=5NWZspkxCFGTWjhjkSoXxufTVQyOG77PNNlW5r0OxnU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IMNnAixTQaf/Vu+FcM+bAT+1NDt12sLDL4XCQdvy/zSaSG6Qj/JIfkkyjMrkCZhm7
	 zlY4Zl+98AxDEqJrGdcvmLan5BrfLD8qOOdhBeCjzrdXsjm+9Tb7StJRS7uWUH+0j3
	 N+aM9/ePK5SLPd3gITLRuODN439pKfOgOWE0iZ3U8Dr9FDPaJ2ziLcyyde3BnFDZ7f
	 PMPfQIU5qsHgq+Nt6JmoH1843TBuRFI6a5ncNIdzWIo0DVTIvLraSq9kmhUuWIW9Pa
	 dZKs/2c5Qfmc/TWupzN0koCWJsTulKMOSR6MV7zWmzZZc915eWGEZ03TqvRKXniyNh
	 xqmTLLtDNn3bQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Michael Margolin <mrgolin@amazon.com>,
	Firas Jahjah <firasj@amazon.com>,
	Yonatan Nachum <ynachum@amazon.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Sasha Levin <sashal@kernel.org>,
	galpress@amazon.com,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] RDMA/efa: Use __GFP_RETRY_MAYFAIL for ring allocations
Date: Mon, 21 Dec 2026 12:01:34 -0500
Message-ID: <20261221171316.1184659-779-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Michael Margolin <mrgolin@amazon.com>

[ Upstream commit 7e4d9504904f6e1ab9ea5bc2dfd1366c08483162 ]

RQ and CQ ring buffers require physically contiguous memory. On
systems under memory pressure, high-order allocations can fail
even when sufficient free memory exists because the allocator
gives up after a single reclaim and compaction attempt for
costly-order requests that lack __GFP_RETRY_MAYFAIL.

Add __GFP_RETRY_MAYFAIL to the GFP flags in efa_zalloc_mapped()
to allow retries with escalating compaction priority and release
of highatomic reserves before giving up.

Link: https://patch.msgid.link/r/20260917105101.9365-1-mrgolin@amazon.com
Reviewed-by: Firas Jahjah <firasj@amazon.com>
Reviewed-by: Yonatan Nachum <ynachum@amazon.com>
Signed-off-by: Michael Margolin <mrgolin@amazon.com>
Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# RDMA/efa: Use __GFP_RETRY_MAYFAIL for ring allocations: backport
review for v7.3.6

The tree is v7.3.6. The patch is upstream as 7e4d9504904f6, first in
next-20261009, and applies cleanly here. It is a one-line change to the
GFP flags in a function unchanged since 2019. Amazon customers hit the
failure it addresses in production. My recommendation is a weak YES.
This is the most borderline type of candidate: a failed allocation
returns -ENOMEM and nothing crashes, and Jason Gunthorpe doubted the
flag would help much before he applied it.

## Phase 1: Commit message

- **1.1 Subject:** `RDMA/efa:` uses the verb "use". It makes ring-buffer
  allocations retry harder instead of failing early under memory
  fragmentation.
- **1.2 Tags:**
  - Link: patch.msgid.link/r/20260917105101.9365-1-mrgolin@amazon.com
  - Reviewed-by: Firas Jahjah and Yonatan Nachum, both at Amazon
  - Signed-off-by: Michael Margolin, the author and the EFA maintainer
    per MAINTAINERS
  - Signed-off-by: Jason Gunthorpe, RDMA maintainer
  - There is no Fixes:, Reported-by:, Tested-by: or Cc: stable.
- **1.3 Body:** RQ and CQ rings must be physically contiguous. Costly-
  order requests without `__GFP_RETRY_MAYFAIL` get one
  reclaim/compaction pass. Under fragmentation they can therefore fail
  while plenty of memory is free. Adding the flag lets the allocator
  escalate compaction priority and release highatomic reserves before
  failing. No kernel versions are named.
- **1.4 Hidden fix?** Yes, partly. It is worded as a tuning change, but
  it addresses a user-visible failure: QP/CQ creation returns -ENOMEM.

## Phase 2: Diff

- **2.1 Inventory:** one file, +1/-1. Only `efa_zalloc_mapped()` in
  `drivers/infiniband/hw/efa/efa_verbs.c` changes. It is a surgical,
  single-file change.
- **2.2 Flow:** before, `alloc_pages_exact(size,
  GFP_KERNEL|__GFP_ZERO)`. After, the same call with
  `__GFP_RETRY_MAYFAIL` added. The success and error paths are otherwise
  identical, and callers already handle NULL with -ENOMEM.
- **2.3 Category:** an allocation-reliability fix for spurious high-
  order allocation failures. There is no memory-safety, locking or
  refcount aspect.
- **2.4 Quality:** obviously correct. Per
  `include/linux/gfp_types.h:218` the flag never invokes the OOM killer
  and may still fail, and both callers already handle failure. The only
  behaviour change is extra reclaim/compaction latency inside
  create_qp/create_cq under memory pressure, which is better than
  failing.

## Phase 3: Git history

- **3.1 Blame:** the whole function, including line 193, comes from
  40909f664d2797 (Gal Pressman, 2019-05, the original EFA verbs code,
  v5.2). The code has been in every tree since.
- **3.2 Fixes: tag:** none, so there was nothing to follow.
- **3.3 File history:** neighbouring upstream EFA commits (admin-queue
  rework, completion counters, relaxed ordering, the admin timeout race
  fix) do not touch this function. The patch was posted as a standalone
  `[PATCH for-next]`, not part of a series.
- **3.4 Author:** Michael Margolin is the listed maintainer (`M:`) of
  the AMAZON RDMA EFA DRIVER.
- **3.5 Dependencies:** none. `git apply --check` against v7.3.6
  succeeds.

## Phase 4: Mailing list

- **4.1 Discussion:** `b4 dig` found a single revision (v1, 2026-09-17)
  with six messages in the thread:
  - The sashiko bot reported no issues.
  - Leon Romanovsky asked: "What sizes did you see fail, and in which
    flow?"
  - Jason Gunthorpe added: "many other drivers has spent alot of effort
    not having high order allocations like this because they just don't
    work."
  - Margolin answered that "in customer/production environment" they had
    seen order-7 (512KB) allocations fail for 32K-entry RQs. He said
    non-contiguous queues cannot be supported on some devices, and that
    support will be added where possible.
  - Jason applied it to for-next on 2026-09-28.
- **4.2 Recipients:** jgg, leon and linux-rdma were all on the posting,
  so both RDMA maintainers saw it.
- **4.3 Bug report:** no public report. The real-world evidence is the
  author's statement about production failures.
- **4.4 Series:** standalone.
- **4.5 Stable list:** my `lei` searches of lore for the subject
  returned nothing. That check is unverified.
- No NAKs. Nobody nominated it for stable, and it went in through for-
  next rather than -rc.

## Phase 5: Code semantics

- **5.1 Functions changed:** only `efa_zalloc_mapped()`.
- **5.2 Callers:**
  - `efa_create_qp()` at line 769 allocates the RQ ring. It is wired as
    `.create_qp` in `efa_main.c:380`.
  - `efa_create_user_cq()` at line 1210 allocates the CQ ring when no
    user umem is supplied. It is wired as `.create_user_cq` in
    `efa_main.c:378`.
- **5.3 Callees:** the page allocator and `dma_map_single`.
- **5.4 Reachability:** userspace reaches both through uverbs, for
  example ibv_create_qp/ibv_create_cq via libfabric/NCCL/MPI. The ring
  size comes from the user command (`cmd.rq_ring_size`), so an order-7
  request is normal for deep queues.
- **5.5 Similar patterns:** there are no other `RETRY_MAYFAIL` users
  under `drivers/infiniband/` in this tree.

## Phase 6: This tree (v7.3.6)

- **6.1 Code present?** Yes, the code is identical to the pre-image at
  line 193.
- **6.2 Backport difficulty:** applies cleanly. The only EFA change
  since v7.3 is de7e6e39e305c (the admin race fix), which is unrelated.
- **6.3 Related fixes already here?** None.

## Phase 7: Subsystem

- **7.1 Subsystem:** an RDMA hardware driver, criticality
  PERIPHERAL/IMPORTANT. EFA is the standard fabric for AWS HPC and ML
  instances, so its user base is large.
- **7.2 Activity:** the subsystem is actively developed. This function
  itself has been untouched since 2019.

## Phase 8: Impact and risk

- **8.1 Who is affected:** EFA users, meaning AWS instances running EFA
  workloads.
- **8.2 Trigger:** creating a deep RQ/CQ while memory is fragmented. Any
  user with access to the RDMA device can trigger it, and it is reported
  to happen in customer environments.
- **8.3 Severity:** MEDIUM. QP/CQ creation fails with -ENOMEM even
  though plenty of memory is free, which typically aborts the HPC/ML job
  at startup. There is no crash, corruption or security impact.
- **8.4 Benefit vs. risk:** the benefit is moderate (fewer spurious job
  failures in production). The risk is very low: one flag, no OOM-killer
  interaction, failure handling unchanged, and the worst case is extra
  latency in a slow path.

## Phase 9: Synthesis

**Evidence for:**
- Production failures reported by the driver maintainer.
- A one-line change with no realistic regression path.
- The code has been in every tree since v5.2.
- It applies cleanly to this tree.
- It is reachable from userspace on a widely deployed cloud driver.

**Evidence against:**
- The failure is graceful (-ENOMEM), not a crash or corruption.
- Jason doubted that high-order allocations "just work" even with the
  flag, so the improvement may be partial.
- It was merged through for-next with no stable nomination.

**Unresolved:**
- How much the flag actually lowers the failure rate. No numbers were
  posted.
- Whether anyone discussed it on the stable list (the lore search
  returned nothing).

**Stable rules checklist:**

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct and tested | PASS: trivially correct, two Amazon
reviewers, about two months in mainline/next |
| 2 | Fixes a real bug | PASS: production QP-creation failures reported
in the review thread |
| 3 | Important issue | Borderline PASS: workload-breaking allocation
failure, not a crash |
| 4 | Small and contained | PASS: 1 line, 1 function |
| 5 | No new features or APIs | PASS |
| 6 | Applies to this tree | PASS: clean apply on v7.3.6 |

**Exception category:** none strictly, though it behaves like a
reliability quirk.

**Decision:** a one-line, essentially risk-free change that cuts down
real production QP/CQ creation failures in a widely used driver. The bug
is present in this tree. The benefit is modest but real and the
regression risk is close to zero, so it is a reasonable stable
candidate.

## Verification

- [Phase 1] Read the upstream commit 7e4d9504904f6 in origin/master;
  tags as listed above. No Fixes:, Reported-by: or Cc: stable.
- [Phase 2] Diff: a single GFP flag added in `efa_zalloc_mapped()`. Read
  the `__GFP_RETRY_MAYFAIL` documentation at
  `include/linux/gfp_types.h:218`: no OOM killer, may still fail.
- [Phase 3] `git blame -L 188,206`: all lines from 40909f664d2797
  (2019-05). `git describe --contains 7e4d9504904f6` gives
  next-20261009~114^2~15.
- [Phase 3] `git log origin/master -- drivers/infiniband/hw/efa/`: no
  prerequisite touches this function. MAINTAINERS lists Margolin as `M:`
  for EFA.
- [Phase 4] `b4 dig -a`: one revision only (v1 2026-09-17). `b4 dig -m`:
  read all six messages, with Leon's question, Jason's skepticism,
  Margolin's order-7 production report and Jason's "Applied to for-
  next".
- [Phase 4] The `lei q` searches of lore/all for the subject returned no
  results, so stable-list discussion is UNVERIFIED.
- [Phase 5] Callers: `efa_create_qp()` (line 769) and
  `efa_create_user_cq()` (line 1210), wired as `.create_qp` and
  `.create_user_cq` in `efa_main.c`. The RQ size comes from the user
  command.
- [Phase 6] `git describe HEAD` = v7.3.6. Line 193 matches the pre-
  image, and `git apply --check` of the upstream patch succeeds.
- [Phase 6] `git log v7.3..HEAD -- drivers/infiniband/hw/efa/`: only
  de7e6e39e305c, unrelated.
- UNVERIFIED: the actual improvement in allocation success rate; no data
  was posted.
- UNVERIFIED: no compile test was run. A clean apply plus an existing
  GFP flag makes a build issue very unlikely.

**YES**

 drivers/infiniband/hw/efa/efa_verbs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/efa/efa_verbs.c b/drivers/infiniband/hw/efa/efa_verbs.c
index 2d28d68efe776..0b0396e190f22 100644
--- a/drivers/infiniband/hw/efa/efa_verbs.c
+++ b/drivers/infiniband/hw/efa/efa_verbs.c
@@ -190,7 +190,7 @@ static void *efa_zalloc_mapped(struct efa_dev *dev, dma_addr_t *dma_addr,
 {
 	void *addr;
 
-	addr = alloc_pages_exact(size, GFP_KERNEL | __GFP_ZERO);
+	addr = alloc_pages_exact(size, GFP_KERNEL | __GFP_ZERO | __GFP_RETRY_MAYFAIL);
 	if (!addr)
 		return NULL;
 
-- 
2.53.0

