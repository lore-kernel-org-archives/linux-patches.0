Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873845;
	b=EwvWiYC/rYG8zVdZDnuuzLjoYlYlX0aXIUqGI6jJ3oxRfTmSw4p6GhnwIwbEgYrBElZc
	 QZqJ5RB07d1oIEDHXO9Bl8hWmWs6SDaMNdGgfmupnRBk9UWBlKmhhuD3a/9N7WCNG25Ae
	 X5LN/+mLcCCakyHAt8bFTu/qMDyP6p6606BQ6D9c61UqimWwZg9QftdGmOD05nnBjLR6L
	 GYD1EDRDMDnuZH8vK2kI751qCJZZ+TZmby4G65vzmux4bO45O5LMRudDsZIZU+R3iB1rZ
	 Z69ZvnV6WH0UVQnYrVyQfpOAwtOZYHuLWme9QHvYOITNocvQ9ysKTcdVA60EXi+SHJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873845;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=/+Um7TuujB529AnkZwDZBB87c+vqxGZrl+Fa0LfligU=;
	b=hxkt+HyABEaalhiM1hh/v2DSakwu0tiOjj0fAozhQZL9PTQBkNgH/hw4H6CMDjXz7UKi
	 P9lO18C84xp7f1CR3eeWqC26Wete6AOTHC1WQN7kL/Rnj3Ot/uIwKuVTOGE9haYIt7+fI
	 pirhFgQrd1aCyoj7Q3tsUy1RsX4Qtvqopq5fAXHx8RIFfJT9Mv3slz3DbxxQYngU9T9QM
	 aTbbnjheEac7T7c9mdrs5HOrHeK4lZFLWRjA8BJLo4QUDNi0VyJPqddF/RrwNj8w7rkkD
	 n7wCqd2Snvp3AXeHuHEiymDSB8NGXswQLlgxBC0u8aNPjywbC3WQITtdd6UsXPseCvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYeaw4ws;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB6E60C0472;
	Mon, 21 Dec 2026 17:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYeaw4ws
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1582C1F000E7;
	Mon, 21 Dec 2026 17:24:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873845;
	bh=/+Um7TuujB529AnkZwDZBB87c+vqxGZrl+Fa0LfligU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TYeaw4wsaiEnQh9SlelQE132UwU9NBkAB9Z2/6Rg/DC3u6jG45fTixD7wZwwvtT3A
	 KGov56mOn40oVs5JYlnT/4NCDEo/6tz7jnZ70Em7rpYUvMvIzi7HsOH0Dgt+MFwnhP
	 yGUFvyJiRJpJLkIzmTLkVqsEV3i56NcOrr0+yuN9vllp4PSva3nb/Gy61VadfMArMg
	 BUS/HmNKODOi444JCHQrXGyHsHdJmd+Z1PcESFellL6Ruw+YNmGAn1J6KEg4s5MrXM
	 7te+CKG9t/TtJHJm1ktJpD0cKV0RVAR52p7Vc7wEW3PZJm6cyzM7zshc2ATA//0rYl
	 WPf2iiebRd/FA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	johannes@sipsolutions.net,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] wifi: mac80211: mesh: fix path table generation counters
Date: Mon, 21 Dec 2026 11:54:29 -0500
Message-ID: <20261221171316.1184659-354-sashal@kernel.org>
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

From: Johannes Berg <johannes.berg@intel.com>

[ Upstream commit ede3a3e0dadbf20c85bba9dca168cbdea8d7e6e7 ]

The mesh and MPP path generation counters (for netlink)
are updated wrongly and sometimes unlocked. Fix those
issues.

Assisted-by: LLM
Link: https://patch.msgid.link/20261005224950.373dd5c1e46a.I29b95bc3f62b846084700599a261a203a6e459b4@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `ede3a3e0dadb` to the checked-out **v7.3.6** tree. Its mesh
path dumps can give userspace the same generation number across a real
deletion, so an incomplete dump can appear consistent. A failed deletion
can also advance the generation and prompt an unnecessary retry. The
patch applies cleanly. Six counter checks failed against the local code
and passed with the patch.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **Subsystem** `wifi: mac80211: mesh`. **Action** `fix`. The
stated intent is to correct the mesh and mesh proxy path generation
counters exported through netlink. |
| 1.2 | The complete trailers are `Assisted-by: LLM`, `Signed-off-by:
Johannes Berg <johannes.berg@intel.com>`, and the [Link trailer to the
original submission](https://patch.msgid.link/20261005224950.373dd5c1e46
a.I29b95bc3f62b846084700599a261a203a6e459b4@changeid). There are no
`Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or `Cc`
trailers. |
| 1.3 | The author says the counters receive incorrect updates and some
updates occur without locking. The message gives no affected version,
reproducer, trace, or observed application failure. The specific user-
visible consequence follows from the code and the documented netlink
contract. |
| 1.4 | This is an explicit bug fix. Moving the increments changes which
operations userspace observes as table changes. |

## Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `net/mac80211/mesh_pathtbl.c`, with **12 insertions
and 11 deletions** across four functions. |
| 2.2 | **`mesh_path_add()`** previously incremented after unlocking,
including when the hash lookup returned an existing path. It now
increments under `walk_lock` only on insertion. **`mpp_path_add()`**
previously incremented after any hash insertion attempt, including
`-EEXIST` and other insertion errors. It now increments only on success,
under the proxy table’s lock. **`__mesh_path_del()`** previously removed
an entry without updating either generation. It now increments the
generation of the table it removed the entry from. **`mesh_path_del()`**
previously incremented the mesh generation even when `table_path_del()`
returned `-ENXIO`. It now returns that result directly. Proxy entries
flushed first are accounted for individually by the common deletion
helper. |
| 2.3 | There are two defects. First, the generation can change without
a membership change or stay constant across one. Second, plain integer
increments after unlocking allow concurrent writers to lose an
increment. The deterministic accounting errors alone establish the bug.
|
| 2.4 | The new insertion conditions match the documented return values
of both rhashtable helpers. All five callers of the common deletion
helper hold the corresponding table’s `walk_lock`. The patch adds no
lock acquisition or lock-order dependency. One limitation remains: the
netlink reporting functions still read the counters under RCU without
taking `walk_lock`. The verified improvement is correct, serialized
writer accounting. [Insertion helper contracts](/home/sasha/linux-
cve/include/linux/rhashtable.h:957) · [Deletion
callers](/home/sasha/linux-cve/net/mac80211/mesh_pathtbl.c:854) ·
[Reporting code](/home/sasha/linux-cve/net/mac80211/cfg.c:2991) |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | The defects have distinct origins. `f5ea9120be2e5` introduced
the mesh generation and incremented it on a failed deletion in
**v2.6.32**. `a2db2ed3fb7d3` introduced the proxy counter with a post-
unlock increment in **v3.19**. `2bdaf386f99c` moved the counters into
per-interface state. `60854fd94573` put the duplicate mesh insertion and
failed proxy insertion on paths that advance their counters, and routed
expiry through the uncounted common deletion helper, in **v4.7**. These
commits are ancestors of local `HEAD`. |
| 3.2 | There is no `Fixes` trailer to follow. The provenance above
comes from line blame, historical diffs, and release-tag ancestry
checks. |
| 3.3 | Recent local changes cover RCU list insertion (`b143cc08a3a3d`),
expiry (`97d85f1e43648`), and mesh path quotas (`a5f35d4b112af`,
`7325a44474f20`). The relevant RCU insertion change is present locally.
The candidate was submitted as patch 7 of 10. |
| 3.4 | `MAINTAINERS` lists author Johannes Berg as the mac80211
maintainer. His local subsystem history includes the RCU mesh insertion
change and other mac80211 fixes. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:15661) |
| 3.5 | No missing prerequisite was found. The entire local file has the
same Git blob ID as the candidate’s parent. No later change to this file
appeared between the candidate and the inspected `origin/master`. |

## Phase 4 — Mailing list and testing

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the patch by patch ID. `b4 dig -a` found v1
only. The retrieved thread contains the cover letter and ten patches,
with no review reply, objection, or stable nomination for patch 7.
[Original submission](https://patch.msgid.link/20261005224950.373dd5c1e4
6a.I29b95bc3f62b846084700599a261a203a6e459b4@changeid) |
| 4.2 | `b4 dig -w` identified `linux-wireless@vger.kernel.org` and
Johannes Berg’s submission and Intel addresses. The subsystem maintainer
authored the patch. The thread provides no independent reviewer
endorsement. |
| 4.3 | The cover letter attributes the series to private Sashiko
reports. The patch link leads to the submission. I found no public bug
report giving an affected-user count, field severity, or reproducer.
Separately, Syzbot CI records successful KASAN build, boot, and fuzz
tests of the patched series with `CONFIG_MAC80211_MESH=y`. It does not
identify a counter-specific test. [Cover letter](https://lore-
kernel.gnuweeb.org/linux-
wireless/20261005204950.2303430-12-johannes@sipsolutions.net/) · [CI res
ults](https://ci.syzbot.org/series/5dd721f7-a757-4f1b-b23d-c244d79a4ec7)
· [CI configuration](https://ci.syzbot.org/builds/d885a172-aeca-4183-
8b0d-c5d7869905cb/config) |
| 4.4 | Patch 2 of the series changed mesh list insertion to
`hlist_add_head_rcu()`. The local tree contains that change as
`b143cc08a3a3d`. Patch 7 can be taken independently here. |
| 4.5 | A stable-archive mirror search for the subject from October 1
through November 29, 2026 returned no results. A search for both counter
names found older discussions about embedding the tables. I found no
stable-specific technical objection or nomination for this fix. |

## Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | The four modified functions are `mesh_path_add`, `mpp_path_add`,
`__mesh_path_del`, and `mesh_path_del`. |
| 5.2 | `mesh_path_add()` has five call sites in four functions:
`ieee80211_add_mpath`, `hwmp_route_info_get` (twice),
`hwmp_rann_frame_process`, and `mesh_nexthop_resolve`. `mpp_path_add()`
is called by `ieee80211_rx_mesh_data`. `mesh_path_del()` is called by
`ieee80211_del_mpath` and `ieee80211_build_hdr`. The five direct callers
of `__mesh_path_del()` are `mesh_path_flush_by_nexthop`,
`mpp_flush_by_proxy`, `table_flush_by_iface`, `table_path_del`, and
`mesh_path_tbl_expire`. |
| 5.3 | The add functions allocate a path, attempt hash insertion, and
link a newly inserted entry into the list used for dumps. The common
deletion helper unlinks from the list and hash, marks the path deleted,
flushes the applicable fast-TX cache entry, and calls
`mesh_path_free_rcu()`. These are the points where table membership
actually changes. |
| 5.4 | There are independent management and traffic paths.
`NL80211_CMD_NEW_MPATH` reaches `ieee80211_add_mpath()` through
cfg80211, while unicast mesh TX can reach the same writer through
`mesh_nexthop_resolve()`. Mesh RX can learn proxy entries, and
housekeeping expires entries from both tables. For observation,
`GET_MPATH` and `GET_MPP` dumps look up entries by index and emit
`pinfo->generation` as `NL80211_ATTR_GENERATION`. Removing an earlier
entry between dump chunks can shift a later entry past the saved index.
Without a generation change, userspace can miss that omission. [Indexed
lookup](/home/sasha/linux-cve/net/mac80211/mesh_pathtbl.c:281) · [Dump
and netlink encoding](/home/sasha/linux-cve/net/wireless/nl80211.c:9776)
· [Userspace contract](/home/sasha/linux-
cve/include/uapi/linux/nl80211.h:2043) |
| 5.5 | A nearby example follows the same principle: cfg80211 BSS expiry
holds `bss_lock` and advances `bss_generation` only when an entry was
unlinked. [BSS expiry](/home/sasha/linux-cve/net/wireless/scan.c:470) |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, at `1a0388846138`. The
local file contains the post-unlock increments at lines 728 and 774, the
unconditional deletion increment at line 953, and the common deletion
helper with no generation update. [Local path-table
code](/home/sasha/linux-cve/net/mac80211/mesh_pathtbl.c:687) |
| 6.2 | **Clean apply.** The local file and upstream parent both resolve
to blob `0485a979b3c223d8bb10a21dc3d84d7cacb05ec4`. `git apply --check
--verbose` succeeded. I compiled both versions of the translation unit
with mesh enabled. |
| 6.3 | The local file history and counter-write search show no
equivalent repair. The checkout’s current `.config` disables mesh, so
this configuration does not exercise the bug. The source tree supports
mesh-enabled builds through `CONFIG_MAC80211_MESH`. [Build
rule](/home/sasha/linux-cve/net/mac80211/Makefile:47) |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT.** The change affects the mac80211 802.11s path
tables and their cfg80211 reporting callbacks. Its scope is interfaces
operating as mesh points. |
| 7.2 | The subsystem is actively maintained. The most recent 20 local
`net/mac80211` commits include mesh expiry, insertion, traffic handling,
and other wireless fixes. Blame establishes that the counter defects
predate this recent work. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is administrators and management
software querying path tables on mac80211 mesh interfaces in mesh-
enabled kernels. |
| 8.2 | A missing-destination delete or a duplicate mesh add can produce
a false generation change without any timing dependency. Expiry and
flushes can cause missed changes. The snapshot consequence arises when
membership changes during an indexed dump. Direct path-management and
query commands require `CAP_NET_ADMIN` in the relevant network
namespace. Normal mesh traffic and housekeeping can change the tables
independently of those commands. Field frequency is unknown. [nl80211
operation flags](/home/sasha/linux-cve/net/wireless/nl80211.c:19942) ·
[Capability enforcement](/home/sasha/linux-
cve/net/netlink/genetlink.c:1182) |
| 8.3 | **MEDIUM.** The verified failure is incorrect management data. A
consumer can accept an incomplete snapshot or retry a valid one. I found
no evidence of a crash, packet loss, privilege escalation, or
forwarding-table corruption caused by these counters. |
| 8.4 | **Moderate benefit for affected users, low backport risk.** The
fix restores a documented consistency signal during ordinary mesh
operations. The implementation adds an integer increment inside existing
writer critical sections and preserves the operation return values. |

## Phase 9 — Synthesis

**9.1 Record:** The strongest evidence for backporting is the
deterministic failure against the exact local source, the documented
userspace consequence, and the clean application of a single-file fix.
The limits are the mesh-specific scope, the lockless reader side, and
the absence of a live local radio test or measured field incidence.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Insertion return values and
deletion lock coverage match the new accounting. All nine focused checks
passed after the fix. The mesh-enabled translation unit compiled, and
upstream series CI passed. |
| Fixes a real user-visible bug | PASS | The local code miscounts failed
operations and misses actual removals. nl80211 exports that counter to
userspace. |
| Important issue | PASS | An incomplete path-table dump can pass the
documented consistency check. This is a medium-severity correctness
issue under the local stable rules. [Stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15) |
| Small and contained | PASS | One file, four functions, 12 additions
and 11 deletions. The ordinary three-context-line Git diff is 76 lines
including headers. |
| No new feature or API | PASS | The patch corrects the value of an
existing netlink attribute. |
| Applies to the local tree | PASS | Exact input blob match, successful
apply check, and successful mesh-enabled compilation. |

**9.3 Record:** No exception category applies. This qualifies as a
runtime correctness fix.

**9.4 Record:** Take the upstream change as written for v7.3.6. No
prerequisite or backport adjustment is needed.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the checkout with `git describe HEAD`, `git rev-parse
HEAD`, and the Makefile version fields. Matched the supplied subject
using a file-scoped upstream search and read the complete commit and
trailers with `git show`. The initial sandbox launch failed because
`/tmp` had exhausted its inodes. The checkout checks succeeded on retry.
|
| 2 | Inspected `git show --numstat`, the full diff, both hash insertion
helper contracts, and the lock scope at every deletion call site.
Confirmed the four functions and the before/after behavior recorded
above. |
| 3 | Ran line-range `git blame`, file-scoped history and counter
searches, historical `git show`, release-boundary and local `git merge-
base --is-ancestor` checks, and author-scoped subsystem history. Read
the mac80211 `MAINTAINERS` entry and checked subsequent upstream file
history. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`; read the matched mail
thread, cover letter, and archive search results. Direct lore web access
failed, and one mirror query returned a bot challenge. The retrieved
`b4` mailbox and alternate mirror queries supplied the thread and dated
stable search. Read the Syzbot CI result and confirmed mesh was enabled
in its patched configuration. |
| 5 | With no semcode tool available, searched local definitions and
callers and read the cfg80211 operations, traffic paths, housekeeping,
all five deletion contexts, indexed dump loop, UAPI documentation, and
BSS expiry comparison. |
| 6 | Compared Git blob IDs, ran `git apply --check --verbose`, searched
local file history for equivalent repairs, and compiled the base and
patched translation units in temporary storage with mesh enabled. The
target source file remained clean. |
| 7 | Checked the mac80211 build rule, mesh callback registration,
interface-type checks, maintainer entry, and latest 20 path-limited
subsystem commits. |
| 8 | Checked Generic Netlink permissions and ran a temporary userspace
harness using the actual add and delete function bodies with mocked
kernel helpers. The base passed **3/9**. It failed duplicate mesh add,
duplicate proxy add, proxy insertion error, missing mesh delete,
internal proxy delete, and internal mesh delete. The patched code passed
**9/9**. This tested accounting branches; it did not exercise concurrent
CPUs or live netlink traffic. |
| 9 | Compared the implementation, scope, tests, and applicability with
the local stable rules. Live mesh behavior, field incidence, and the
frequency of concurrent lost increments remain unverified. The
deterministic accounting failures and the documented dump contract
support the decision independently. |

**YES**

 net/mac80211/mesh_pathtbl.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/net/mac80211/mesh_pathtbl.c b/net/mac80211/mesh_pathtbl.c
index 0485a979b3c22..dcb0a58e0fa9c 100644
--- a/net/mac80211/mesh_pathtbl.c
+++ b/net/mac80211/mesh_pathtbl.c
@@ -711,8 +711,10 @@ struct mesh_path *mesh_path_add(struct ieee80211_sub_if_data *sdata,
 	mpath = rhashtable_lookup_get_insert_fast(&tbl->rhead,
 						  &new_mpath->rhash,
 						  mesh_rht_params);
-	if (!mpath)
+	if (!mpath) {
 		hlist_add_head_rcu(&new_mpath->walk_list, &tbl->walk_head);
+		sdata->u.mesh.mesh_paths_generation++;
+	}
 	spin_unlock_bh(&tbl->walk_lock);
 
 	if (mpath) {
@@ -725,7 +727,6 @@ struct mesh_path *mesh_path_add(struct ieee80211_sub_if_data *sdata,
 		new_mpath = mpath;
 	}
 
-	sdata->u.mesh.mesh_paths_generation++;
 	return new_mpath;
 }
 
@@ -760,8 +761,10 @@ int mpp_path_add(struct ieee80211_sub_if_data *sdata,
 	ret = rhashtable_lookup_insert_fast(&tbl->rhead,
 					    &new_mpath->rhash,
 					    mesh_rht_params);
-	if (!ret)
+	if (!ret) {
 		hlist_add_head_rcu(&new_mpath->walk_list, &tbl->walk_head);
+		sdata->u.mesh.mpp_paths_generation++;
+	}
 	spin_unlock_bh(&tbl->walk_lock);
 
 	if (ret) {
@@ -771,7 +774,6 @@ int mpp_path_add(struct ieee80211_sub_if_data *sdata,
 		mesh_fast_tx_flush_addr(sdata, dst);
 	}
 
-	sdata->u.mesh.mpp_paths_generation++;
 	return ret;
 }
 
@@ -833,10 +835,13 @@ static void __mesh_path_del(struct mesh_table *tbl, struct mesh_path *mpath)
 	spin_lock_bh(&mpath->state_lock);
 	WRITE_ONCE(mpath->flags, mpath->flags | MESH_PATH_DELETED);
 	spin_unlock_bh(&mpath->state_lock);
-	if (tbl == &mpath->sdata->u.mesh.mpp_paths)
+	if (tbl == &mpath->sdata->u.mesh.mpp_paths) {
+		mpath->sdata->u.mesh.mpp_paths_generation++;
 		mesh_fast_tx_flush_addr(mpath->sdata, mpath->dst);
-	else
+	} else {
+		mpath->sdata->u.mesh.mesh_paths_generation++;
 		mesh_fast_tx_flush_mpath(mpath);
+	}
 	mesh_path_free_rcu(tbl, mpath);
 }
 
@@ -944,14 +949,10 @@ static int table_path_del(struct mesh_table *tbl,
  */
 int mesh_path_del(struct ieee80211_sub_if_data *sdata, const u8 *addr)
 {
-	int err;
-
 	/* flush relevant mpp entries first */
 	mpp_flush_by_proxy(sdata, addr);
 
-	err = table_path_del(&sdata->u.mesh.mesh_paths, sdata, addr);
-	sdata->u.mesh.mesh_paths_generation++;
-	return err;
+	return table_path_del(&sdata->u.mesh.mesh_paths, sdata, addr);
 }
 
 /**
-- 
2.53.0

