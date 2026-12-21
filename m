Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874534;
	b=2C6Exjo1XOibfZowncnA1CsQ/qUpK/XWTT0aATpaWGgwLcWF1BKayQ9E3shRvAOApD8S
	 v0+kJ89r+DSx70xc8IBntHlGb4Rj/R6uk+yBUECrMpdtErVa3tZ+Vk/iv6fb5tfoon48G
	 67HjDm1FKkOypYbfkP6NQqpgqaHnOEiAW3O6LoDkarGZsmArXWWi0Ycf8KSCBvR+DXKcl
	 zT/lRJgTEajfk+jyAiOR0hyOkFZwd8LvAAgN0i2B5r75WHQL2+KQqOcWTta9DbuPRsxS0
	 ka7hHLIPGp99cSiTqiLSfL4IC7USwNQqDi8dR4vfLiv9QMlLVPbDWF6qf2MHAilV67Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874534;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=7oKNcX3KaxE44bvfyjsAIzcofkM0SdVmlT2TmxTwwXY=;
	b=uOClnnteKRZGucvSo+HuIL1XICXTmWCfMeaTHjInJ1z7maP22yDnc6PWJXXXzFFV63iR
	 CHYW4+NNe0chXWiMkj6Y/C6g+eWsU3uK6J8L5I9kUeBnMAblxngqBwHU0ObGCUb1hNEMt
	 hXM5J5VmrfRaMBIItaPIiNwXogu6rapbxSG2SUqizWM6gPlQNqzlQ3HWio3T+1MMqaq/Q
	 9N81sAGDojU1A561bRNQKrox2uTjZm5lhySfYmAYDr7npF+SlEjQlHs0+BY8owthrgjbJ
	 7FDU5m2gfriho+90+FK6XB/XfFT2qSTZK6xc7GY1+o0r5m5s7gRcBeDy4eqK4CLOMbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cieZ7Q2H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF4F6126316;
	Mon, 21 Dec 2026 17:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cieZ7Q2H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 461551F008B4;
	Mon, 21 Dec 2026 17:35:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874534;
	bh=7oKNcX3KaxE44bvfyjsAIzcofkM0SdVmlT2TmxTwwXY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cieZ7Q2HhSUT0fcj8uppw/X0r7Xa7A0VDVWq7Q0wq9bhSD3kUHgTrAi3Kn5Tdd6h9
	 K3XcqMFoSX2mi8HWITFq7Au+5EH9agQmDMNLtjvB3ol+jEq5oKu4VERM8bNgqXxP98
	 MKwOw9KfJdohwxSv1+GiUd55AGH1HLZjJ8/DnoefZXdzqRFWFapQWtlZEO/uPQjG+E
	 Z/wwhWhPTu7agZ+ZG2XPhSv4HCRBPMNFwwzI+FwEDQabyniIFAni3RAv5Clx7xzE6J
	 oBO1QehB2EZM368sXv//gklJIKIonT8SuMDsGcLWLTLaZlGhwAfSvrda0TZVwry1EC
	 2cdqQD8x/vJ3w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Li RongQing <lirongqing@baidu.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] RDMA/multicast: Fix rb-tree corruption on MGID reassignment in join_handler
Date: Mon, 21 Dec 2026 12:00:37 -0500
Message-ID: <20261221171316.1184659-722-sashal@kernel.org>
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

From: Li RongQing <lirongqing@baidu.com>

[ Upstream commit d1fa82ef992bc18850d27bc0bdc7a5cd0821d7b3 ]

When the SA assigns a wildcard (mgid0) join a concrete MGID that already
has a group in the port table, join_handler() erases the group from the
tree and calls mcast_insert() with allow_duplicates=false.  mcast_insert()
then finds the existing group and returns it without re-inserting, but
join_handler() discards the return value, leaving the group erased yet
still alive.

When the orphaned group's refcount later drops to zero, release_group()
calls rb_erase() on the node that is no longer in the tree, corrupting
the rb-tree (a stale parent pointer causes a valid subtree link to be
overwritten with NULL).

Clear the node with RB_CLEAR_NODE() after the erase in join_handler() so
release_group() can detect via RB_EMPTY_NODE() that it is already out of
the tree and skip the second erase.  A successful re-insert by
mcast_insert() restores the in-tree state via rb_link_node().

Signed-off-by: Li RongQing <lirongqing@baidu.com>
Link: https://patch.msgid.link/20260917052012.2181-1-lirongqing@baidu.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `d1fa82ef992b` to the checked-out v7.3.6 tree.** The local
code can erase the same multicast group twice, damaging the per-port
tree used to look up live groups. The candidate applies cleanly, the
patched object builds, and focused tests passed for both linked and
detached groups. The remaining uncertainty is how often a real subnet
administrator returns a colliding multicast group ID (MGID).

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `RDMA/multicast`. The verb is `Fix`. The stated intent
is to prevent rbtree corruption when `join_handler()` processes a
reassigned MGID. |
| 1.2 Tags | `Signed-off-by: Li RongQing <lirongqing@baidu.com>`, `Link:
https://patch.msgid.link/20260917052012.2181-1-lirongqing@baidu.com`,
`Signed-off-by: Leon Romanovsky <leon@kernel.org>`. These are the
complete trailers. There is no reporter, tester, reviewer,
acknowledgment, `Fixes`, or stable trailer. |
| 1.3 Body | The subnet administrator (SA) returns a concrete MGID
already present in the port table. Reinsertion leaves the reassigned
group detached but alive. Its last reference later drops, and teardown
erases the detached node. The author describes a lost subtree link and
supplies no affected version, crash trace, or field report. |
| 1.4 Hidden fix | The commit explicitly identifies the damaged
structure, the two erase sites, and the intervening insertion outcome. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/infiniband/core/multicast.c`, with
6 insertions and 1 deletion across `release_group()` and
`join_handler()`. |
| 2.2 Hunk behavior | In `release_group()`, the last reference
previously caused an unconditional erase. The patch checks
`RB_EMPTY_NODE()` first and still frees the group and drops the port
reference. In the successful MGID-change path of `join_handler()`, the
patch calls `RB_CLEAR_NODE()` immediately after erasing the old entry
and before attempting reinsertion. |
| 2.3 Mechanism | This is a tree-membership bookkeeping bug. On a
duplicate concrete key, `mcast_insert()` returns the existing group
before it reaches `rb_link_node()`. On successful insertion,
`rb_link_node()` overwrites the empty marker with the actual parent. The
marker therefore distinguishes the two outcomes at final release. |
| 2.4 Quality and risk | Both the membership change and the final check
run under the existing port lock. The patch adds no lock, allocation, or
error return. `acquire_group()` also handles an initial insertion
collision by freeing the unused allocation directly, so that allocation
never reaches `release_group()`. Regression risk is low. |

The local rbtree implementation explains why a second erase matters.
`rb_erase()` uses the node’s stored links and does not mark it empty. An
erase using stale links can overwrite a valid child link. A live group
in the lost subtree can then disappear from lookups, and
`ib_sa_get_mcmember_rec()` returns `-EADDRNOTAVAIL` on a miss.
[Multicast lookup](/home/sasha/linux-
cve/drivers/infiniband/core/multicast.c:693) · [Child-link
replacement](/home/sasha/linux-cve/include/linux/rbtree_augmented.h:216)
· [Node markers](/home/sasha/linux-cve/include/linux/rbtree.h:33)

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | `faec2f7b96b5` introduced the insertion
helper and unconditional final erase in 2007. The collision bug became
possible with `514f3ddffe7c`, which changed reassignment from allowing
duplicates to rejecting duplicate concrete MGIDs. That commit is absent
from v3.18, present in v3.19-rc1 and v3.19, and an ancestor of local
`HEAD`. |
| 3.2 `Fixes` target | No `Fixes` trailer. Inspection of the actual diff
for `514f3ddffe7c` independently identified the behavioral change. |
| 3.3 File history | Later changes include the member and port refcount
conversions `cd74db6cbb1e` and `58d33b4fa9d7`, and the separate
`send_leave()` fix `68c6bcdd8bd0`. The duplicate-return and
unconditional final erase remain together in v7.3.6. |
| 3.4 Author | Li RongQing has multiple other RDMA fixes in the local
history, including `0800efffa173` and `6061bdc4f5c7`. The local
`MAINTAINERS` entry names Jason Gunthorpe and Leon Romanovsky as the
subsystem maintainers. |
| 3.5 Dependencies | No prerequisite patch was identified. Both rbtree
macros and the insertion helper already have the required semantics in
this checkout. The candidate changes no interface. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Original discussion | `b4 dig` matched the upstream diff by patch
ID and found one revision. Sashiko reported no issues in its automated
review. Leon Romanovsky questioned whether the change made a practical
difference, considered it harmless, and subsequently applied it
upstream. The four-message thread contains no NAK, requested revision,
stable nomination, or runtime test result. [Submission](https://patch.ms
gid.link/20260917052012.2181-1-lirongqing@baidu.com) · [Maintainer’s
assessment](https://lore.kernel.org/linux-
rdma/20260923104002.GO563127@unreal/) |
| 4.2 Recipients | `b4 dig -w` identified Li RongQing, Jason Gunthorpe,
Leon Romanovsky, Kees Cook, and `linux-rdma@vger.kernel.org`. Both
listed subsystem maintainers were included. Leon supplied the human
response. |
| 4.3 Bug report | The `Link` points to the patch submission. The thread
and subject searches yielded no independent incident report, sanitizer
finding, affected-user count, or hardware reproduction. |
| 4.4 Series | `b4 dig -a` found only v1. The maintainer’s
acknowledgment identifies it as patch 1/1. No companion patch was
identified. [Acknowledgment](https://lore.kernel.org/linux-
rdma/179016000721.3399728.5791117560056824769.b4-ty@kernel.org/) |
| 4.5 Stable discussion | Stable-list queries for the subject phrase,
MGID corruption, and commit ID yielded no matching discussion. A control
query retrieved the v7.3.6 release correspondence. These searches
establish no stable-specific endorsement or objection. |

### Phase 5 — Call paths and reachability

| Step | Record: |
|---|---|
| 5.1 Modified functions | `join_handler()` and `release_group()`.
`mcast_insert()` supplies the existing insertion behavior on which the
fix relies. |
| 5.2 Callers | `send_join()` registers `join_handler()` as the SA
member-record callback. `mcast_work_handler()` and
`ib_sa_free_multicast()` are the two direct callers of
`release_group()`. The successful SA response arrives through the MAD
completion path, whose completion queue uses workqueue polling. |
| 5.3 Callees | On success, `join_handler()` looks up the P_Key, updates
the record under the port lock, rekeys the group when needed, and
resumes multicast work. On error it calls `process_join_error()`. Final
release decrements the group reference, handles tree removal, frees the
group, and calls `deref_port()`. |
| 5.4 Reachability | The userspace RDMA CM multicast join reaches
`rdma_join_multicast()`, the InfiniBand-specific join, and
`ib_sa_join_multicast()`. That queues work which issues the SA query.
The CM code supports a wildcard MGID. IPoIB also calls the kernel join
API. Userspace can initiate a join on a suitably configured device.
Whether the reply collides depends on the SA response and local table
state. [CM join path](/home/sasha/linux-
cve/drivers/infiniband/core/cma.c:4955) · [SA
callback](/home/sasha/linux-cve/drivers/infiniband/core/sa_query.c:1862)
|
| 5.5 Similar patterns | The two modified locations are the only group-
node erase sites in `multicast.c`. The neighboring InfiniBand CM
implementation already uses the same empty-check, erase, and clear
convention for its SIDR tree. [CM precedent](/home/sasha/linux-
cve/drivers/infiniband/core/cm.c:3682) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The Makefile independently reports 7.3.6. The
unconditional final erase and the unchecked reinsertion are both
present. [Final release](/home/sasha/linux-
cve/drivers/infiniband/core/multicast.c:185) · [MGID
change](/home/sasha/linux-cve/drivers/infiniband/core/multicast.c:531) |
| 6.2 Backport difficulty | Clean application. The entire local file has
the same blob ID as the candidate’s upstream parent, `bea7df3dd8f32…`.
`git apply --check` succeeded, and an isolated build produced the
patched x86-64 `multicast.o`. No adjustment was needed. |
| 6.3 Equivalent fix | Inspection of both local erase sites and the
path-limited MGID history found no equivalent membership guard. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** This is shared InfiniBand multicast
core code. The affected table belongs to an individual multicast-capable
port. |
| 7.2 Activity | The local RDMA core history shows active maintenance,
including fixes to LAG selection, port statistics, and address handles.
Blame establishes that the specific multicast collision behavior
predates that recent activity. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Kernels built with `CONFIG_INFINIBAND` that use SA-
backed multicast on a capable port. The workspace’s current `.config`
disables InfiniBand, so the object build explicitly compiled the
candidate. The source-tree decision covers supported configurations that
enable it. |
| 8.2 Trigger | A wildcard join receives a concrete MGID already
represented in that port’s table, followed by final release of the
detached group. No locking race is required. The userspace CM device
defaults to mode `0666`, but the evidence establishes neither field
frequency nor an unprivileged user’s ability to force the SA response. |
| 8.3 Severity | **CRITICAL under the stated data-corruption
criterion.** The demonstrated consequence in source is corruption of
kernel multicast bookkeeping, with potential loss of lookup access to
live groups. A whole-system crash, persistent data loss, and privilege
escalation are unverified. |
| 8.4 Benefit and risk | High benefit for an affected port, low
regression risk. The guard prevents an invalid tree mutation while
preserving ordinary removal and reference cleanup. Focused tests passed
for nonfinal release, detached final release, linked final release, and
final release after relinking. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The strongest evidence for backporting is the exact
upstream preimage in v7.3.6, a verifiable path from rejected reinsertion
to invalid removal, clean application, and passing focused tests. The
evidence weighing against urgency is the absence of a field report and
the maintainer’s uncertainty about practical impact. Collision frequency
and end-to-end hardware behavior remain unverified.

**9.2 Record:**

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The marker matches the local
rbtree contract. The patched object built, and four isolated release-
state checks passed. |
| Fixes a real bug affecting users | PASS | A detached group reaches an
unconditional erase in a table used for multicast lookups. |
| Important issue | PASS | A second erase can disconnect live kernel
multicast records. |
| Small and contained | PASS | One implementation file, two functions,
+6/−1 lines. |
| No new feature or API | PASS | Both changes concern internal node
membership. |
| Applies to this local tree | PASS | Identical preimage and successful
`git apply --check`. |

**9.3 Record:** No exception category is needed. The ordinary
corruption-fix criterion applies.

**9.4 Record:** Include the candidate in v7.3.6 on the technical merits
of the fix.

### Verification

- **Phase 1.** Read the upstream Git object, full message, authorship,
  and trailers. The message matches the supplied candidate.
- **Phase 2.** Checked `git show --numstat --patch`, the complete local
  insertion and release paths, `RB_CLEAR_NODE()`, `RB_EMPTY_NODE()`,
  `rb_link_node()`, `rb_erase()`, and the child-link update. These
  establish the membership transition and the corruption mechanism.
- **Phase 3.** Ran targeted blame, inspected the original and 2014
  diffs, checked ancestry against v3.18, v3.19-rc1, v3.19, and `HEAD`,
  and reviewed path-limited function, file, and author histories.
- **Phase 4.** Ran `b4 dig`, then `-a`, `-w`, and `-m` separately after
  the tool rejected a combined invocation. Read all four archived
  messages. Direct web fetches failed, including an HTTP 403 on the raw
  message. `b4` recovered the thread. The archive search worked after
  initializing its configuration. Stable-specific searches returned HTTP
  404 for the candidate terms and results for the control query.
- **Phase 5.** With no semcode tool available, used `git grep` and
  direct source inspection across multicast, SA query, MAD, CM,
  userspace CM, IPoIB, and the sibling CM tree code. Verified callers,
  callback registration, workqueue context, and the lookup error path.
- **Phase 6.** Checked the release tag, Makefile, commit and blob IDs,
  clean applicability, and absence of changes to the checkout’s
  multicast source. Built the patched object in a temporary directory
  and confirmed both modified functions in its symbol table.
- **Phase 7.** Read the InfiniBand `MAINTAINERS` entry and the 20 most
  recent local RDMA core commits.
- **Phase 8.** Inspected Kbuild, `.config`, multicast capability checks,
  CM device permissions, and lookup behavior. Ran the candidate’s
  `release_group()` body in an isolated test using the tree’s userspace
  rbtree implementation with locking and lifetime operations stubbed.
  All four cases passed. No InfiniBand device was exposed for a hardware
  test.
- **Phase 9.** Compared the evidence with the local [stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9). Field incidence, independent hardware testing, and
  consequences beyond multicast-table corruption did not drive the
  decision.

**YES**

 drivers/infiniband/core/multicast.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/core/multicast.c b/drivers/infiniband/core/multicast.c
index bea7df3dd8f32..f549fd928c1c6 100644
--- a/drivers/infiniband/core/multicast.c
+++ b/drivers/infiniband/core/multicast.c
@@ -189,7 +189,10 @@ static void release_group(struct mcast_group *group)
 
 	spin_lock_irqsave(&port->lock, flags);
 	if (atomic_dec_and_test(&group->refcount)) {
-		rb_erase(&group->node, &port->table);
+
+		if (!RB_EMPTY_NODE(&group->node))
+			rb_erase(&group->node, &port->table);
+
 		spin_unlock_irqrestore(&port->lock, flags);
 		kfree(group);
 		deref_port(port);
@@ -533,6 +536,8 @@ static void join_handler(int status, struct ib_sa_mcmember_rec *rec,
 		group->rec = *rec;
 		if (mgids_changed) {
 			rb_erase(&group->node, &group->port->table);
+
+			RB_CLEAR_NODE(&group->node);
 			is_mgid0 = !memcmp(&mgid0, &group->rec.mgid,
 					   sizeof(mgid0));
 			mcast_insert(group->port, group, is_mgid0);
-- 
2.53.0

