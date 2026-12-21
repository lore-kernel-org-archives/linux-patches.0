Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875211;
	b=gQtJ5KcohFWi4hO8tFGiL0Z88VRO4ycTo6cSEJZpnae1xOO2z2+YxCD4q029AGxMF2dT
	 3XjXVgjgzzdumjXZ3sPjI4psMiPlJfp9zUdH1UucLz3ih2zXCfeKocMa6LBLI7ohDiVFL
	 IAjBb/WFMoDiDxe+A/ecACxC/vw856gdvOAxs34BfUVmOJ85TAL2qOmc65yofQWra7a1s
	 hBfd1QKkrSXO+WdA/3b05GthPsuo4UvnxzRZ1SWnQ9hvt2SOyc9UDeJ9WnwMWA4Nmi/yG
	 mKY8mDGk4XyJJn9NFH/BS1DTP2kkAuM31clE3CmuD2QqngUVXXdJrBsPkKrX9dxg8NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875211;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=gj3AcgGw6/ouxE4ISfZQGpiE16ZbF2dFNB+0DD+mPoU=;
	b=uZ44VTYkW0iEoapohVBy6Ohyj8All5T97f96FvJYs9aL5OG97ixiTFsfjpP3edsNgsqq
	 MCkuy88UW0D6YjzbE8eKR97888OPFvrKM74N1KsOnF2lR+mqhhEQYod5FlykKQ12gapRo
	 1p+1ANmdNLEPIncgSMYuJ5vYVqBudpQmFK5cu1UsDUYS9WT6o8yzQYadOSpsZWct0tYeR
	 UEonVwkMK4tjm8oIX4OuIkosmrJ5deDePhq2eJsh10huowQU6+DT6LdO/I/FSskOrs79W
	 dFvL/VEPD8RlmBY/QoBoXmmNUs+OJtgwhoeirM8u8Ni5+JxBYwCMMH8HcIWE+BFM0fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMxPCUsW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 523BB606AB2D;
	Mon, 21 Dec 2026 17:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMxPCUsW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC4991F000DA;
	Mon, 21 Dec 2026 17:46:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875211;
	bh=gj3AcgGw6/ouxE4ISfZQGpiE16ZbF2dFNB+0DD+mPoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OMxPCUsWjeyZLSx06rPeUmOuagMIL6gY1KAE0DLSPqtqPR1ANYBW+DChKk7yPNQ0X
	 cx2QF4lqh6tjX0Y/KS3zveUM8XfkIS615oOmC+1BhuCmjfayfXxV0Y5jDcJMXClaAV
	 zymhBd/KcxmSpZPKgyn/PmKctIgoT4KiKwmoQxN7HX44cx7P3B9Q9/5PENsb1HZd2r
	 ZEHR0uuF6T8zyfq27rlWW05YXTjagWH36JewVEQ54YbaH8yIsqvlpYD9TBkKVvfMen
	 2el30icNHkSxyXBdnrO4LL5hIbYGKbNcgp4qpVAmpzBpKSY6c4hjaVhuCRw5Eq5IRz
	 gOYGDDl87NF9w==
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
Subject: [PATCH AUTOSEL 7.3-6.18] wifi: cfg80211: update channel DFS data under wiphy mutex
Date: Mon, 21 Dec 2026 12:06:55 -0500
Message-ID: <20261221171316.1184659-1100-sashal@kernel.org>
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

[ Upstream commit 18b54e7928b47945f78a96f8d1cc134869f27445 ]

We check the DFS data for a channel under wiphy mutex, but
the code sometimes writes it under RTNL only. Fix that to
avoid data races and to prepare things for later removal
of the RTNL here.

cfg80211_dfs_channels_update_work() must change a bit more
to do this, since it locks other wiphys and nesting locks
is, while possible, too difficult: track the changes in an
array and update everything afterwards.

Link: https://patch.msgid.link/20261006120655.e90b467f7739.I9074ec4427736f66fd5d9d47a53ccd94a1f260bf@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `18b54e7928b4` to the checked-out v7.3.6 tree.** Its DFS
expiry worker can mark a channel usable after a concurrent radar report
has renewed that channel’s non-occupancy period. The two paths use
different locks in this checkout. The candidate makes them use the same
wiphy mutex and rechecks both the channel state and its timestamp before
declaring expiry. The diff applies without edits, both patched files
compile, and eight isolated expiry checks passed. [Local expiry
worker](/home/sasha/linux-cve/net/wireless/mlme.c:1073) · [mac80211
radar worker](/home/sasha/linux-cve/net/mac80211/util.c:3720) · [DFS
state setter](/home/sasha/linux-cve/net/wireless/chan.c:867)

### Phase 1 · Commit message

- **1.1 Record:** Subsystem `wifi: cfg80211`. The verb is `update`. The
  stated intent is to protect channel DFS updates with the per-radio
  wiphy mutex.
- **1.2 Record:** The complete trailers are `Signed-off-by: Johannes
  Berg <johannes.berg@intel.com>` and the `Link:` to the original
  submission. There are no reporter, tester, reviewer, acknowledgment,
  `Fixes`, or stable trailers. [Original submission](https://patch.msgid
  .link/20261006120655.e90b467f7739.I9074ec4427736f66fd5d9d47a53ccd94a1f
  260bf@changeid)
- **1.3 Record:** The author identifies a lock mismatch between DFS
  readers and writers. He explains that the expiry worker must release
  its own wiphy before calling helpers that acquire wiphy locks. The
  message also identifies future RTNL removal as a motivation. It gives
  no affected release, crash trace, reproducer, or field incident.
- **1.4 Record:** This is an explicit race fix with independent value.
  The conflicting paths already exist in v7.3.6, where regulatory
  processing still uses RTNL.

### Phase 2 · Diff analysis

- **2.1 Record:** `net/wireless/mlme.c` changes by +74/−16 and
  `net/wireless/reg.c` by +5/−1. Total +79/−17 across two files in one
  subsystem. Four existing functions change and one private helper is
  added.
- **2.2 Record:** The expiry worker previously checked the deadline,
  wrote the state, notified userspace, and propagated the result under
  RTNL. It now counts channels, allocates a snapshot array, and scans
  under RTNL and the local wiphy mutex. Allocation failure queues a
  retry after `HZ`. The scan records expired channels and their state,
  entry timestamp, and event. After dropping the wiphy mutex, it checks
  operating-channel use for expired pre-CAC entries. The new helper
  reacquires the local mutex, rejects a changed state or timestamp,
  marks a matching entry usable, and notifies with `GFP_KERNEL`.
  Propagation follows after that mutex is released. The worker frees the
  array and retains the deadline-based rescheduling for pending
  channels.
- **2.3 Record:** The regulatory hunks protect two destination writes.
  `wiphy_all_share_dfs_chan_state()` locks the receiving wiphy during
  copying. `regulatory_propagate_dfs_state()` locks each eligible peer
  before updating it and handling CAC. Its callee,
  `cfg80211_check_and_end_cac()`, replaces its own acquisition with a
  lock assertion. [Sharing path](/home/sasha/linux-
  cve/net/wireless/reg.c:3045) · [Propagation path](/home/sasha/linux-
  cve/net/wireless/reg.c:4290)
- **2.4 Record:** Comparing the timestamp matters because a second radar
  report can renew the restriction while leaving the state
  `UNAVAILABLE`. Checking only the enum would miss that renewal. The
  lock placement also accommodates `cfg80211_any_wiphy_oper_chan()`,
  which can lock the originating radio during its walk. The added
  allocation, retry, and change in when operating channels are checked
  are the main regression risks. [Operating-channel
  walk](/home/sasha/linux-cve/net/wireless/chan.c:1242)

### Phase 3 · Git history

- **3.1 Record:** Blame attributes the expiry state write to
  `04f39047af2a` in v3.9, and cross-radio DFS sharing and propagation to
  `8976672736d6` in v4.12. Those dates establish the age of the writers.
  The reader-side lock mismatch is independently traceable to
  `a05829a7222e` in v5.12, where nl80211 radar detection checked DFS
  usability under the wiphy mutex after releasing RTNL. All three
  commits are ancestors of local `HEAD`.
- **3.2 Record:** There is no `Fixes:` target. The introducing history
  above comes from line blame, inspection of the historical command
  handler, and release-tag ancestry.
- **3.3 Record:** Local commit `2c5dee15239f` added the lock inside
  `cfg80211_check_and_end_cac()`. It protects that check, but the peer
  DFS write still precedes it. Upstream, this candidate sits between
  neighboring regulatory-locking work and the later RTNL removal in
  `8ccf97e5f67b`.
- **3.4 Record:** `MAINTAINERS` names Johannes Berg as the
  cfg80211/nl80211 maintainer. His path-limited history includes
  regulatory enforcement locking and the neighboring wiphy-mutex
  changes. [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:113)
- **3.5 Record:** I found no missing prerequisite for the candidate’s
  locking change. The local tree already has the wiphy guard, the peer-
  locking operating-channel walk, the DFS setters, and the delayed work.
  Applying and compiling the two files confirmed source compatibility.

### Phase 4 · Mailing-list research

- **4.1 Record:** `b4 dig` matched the upstream commit by patch ID to v3
  patch 8/19. The DFS patch was 7/18 in v1 and v2. All three revisions
  have the same patch ID. The v3 cover letter says the series passed the
  author’s internal CI. The retrieved threads contain no objection,
  independent test report, or stable nomination for this patch itself.
  [v1](https://lore.kernel.org/linux-wireless/20261004210122.dc7a8dfbc5f
  9.I9074ec4427736f66fd5d9d47a53ccd94a1f260bf@changeid/) ·
  [v2](https://lore.kernel.org/linux-wireless/20261005120526.60281c5298f
  d.I9074ec4427736f66fd5d9d47a53ccd94a1f260bf@changeid/) · [v3 cover
  letter](https://lore.kernel.org/linux-
  wireless/20261006100655.2687533-21-johannes@sipsolutions.net/)
- **4.2 Record:** `b4 dig -w` identified `linux-
  wireless@vger.kernel.org` and Johannes Berg’s `sipsolutions.net` and
  Intel addresses. The maintainer authored the change. The recipient
  list establishes no independent review.
- **4.3 Record:** The commit link resolves to the patch submission. I
  found no separate bug report, affected-user count, or sanitizer report
  for this race. The cover letter mentions syzbot RTNL hangs as
  motivation for the wider series.
- **4.4 Record:** The earlier regulatory-channel patch `e44b2bf77d7c`
  covers other writers. A later documentation patch, `d35dec0124b7`,
  discusses driver radar/CAC callbacks that still lack locking. Brian
  Norris identified a `mwifiex` callback in that discussion. That limits
  the coverage one can claim for this candidate. The mac80211 path
  verified below already holds the mutex. [Related
  discussion](https://lore.kernel.org/linux-
  wireless/asPiiI6-JpMd3vKr@google.com/)
- **4.5 Record:** Searches of the stable archive by exact subject and by
  function plus lock terminology found no matching discussion. A control
  search returned the local release announcement. No stable-specific
  endorsement or objection figured in the verdict.

### Phase 5 · Code semantics and reachability

- **5.1 Record:** The five functions are
  `cfg80211_dfs_channels_update_work()`, the new
  `cfg80211_dfs_chan_expire()`, `wiphy_all_share_dfs_chan_state()`,
  `regulatory_propagate_dfs_state()`, and
  `cfg80211_check_and_end_cac()`.
- **5.2 Record:** The expiry function is a delayed-work callback and is
  the sole caller of the new helper. Regulatory registration and strict
  regulatory-hint processing call the sharing function. The expiry
  worker and the radar-detected and CAC-completed propagation workers
  call the propagation function. Propagation is the sole caller of the
  CAC-ending helper. [Work registration](/home/sasha/linux-
  cve/net/wireless/core.c:693) · [Propagation
  workers](/home/sasha/linux-cve/net/wireless/core.c:544) · [Regulatory
  registration](/home/sasha/linux-cve/net/wireless/reg.c:4128)
- **5.3 Record:** `cfg80211_set_dfs_state()` writes the state and
  `dfs_state_entered` for each applicable radar subchannel.
  `cfg80211_chandef_dfs_usable()` reads that state when deciding CAC
  eligibility. `nl80211_radar_notify()` multicasts the resulting event
  to userspace. [Setter](/home/sasha/linux-cve/net/wireless/chan.c:867)
  · [Eligibility check](/home/sasha/linux-cve/net/wireless/chan.c:1058)
  · [Notification](/home/sasha/linux-cve/net/wireless/nl80211.c:22820)
- **5.4 Record:** `ieee80211_radar_detected()` queues wiphy work on
  `system_dfl_wq`. That worker holds the wiphy mutex and calls
  `cfg80211_radar_event()`, which records `UNAVAILABLE` and a fresh
  timestamp. The expiry worker runs on the separate cfg80211 workqueue
  under RTNL. Those paths can overlap on the same channel. Userspace
  also reaches a wiphy-locked reader through `NL80211_CMD_RADAR_DETECT`;
  its handler flushes pending expiry work **before** acquiring the mutex
  and checking usability. [Radar event](/home/sasha/linux-
  cve/net/mac80211/util.c:3764) · [Wiphy work
  dispatch](/home/sasha/linux-cve/net/wireless/core.c:576) · [Userspace
  handler](/home/sasha/linux-cve/net/wireless/nl80211.c:12070)
- **5.5 Record:** The background-CAC completion worker is a sibling path
  that already takes the wiphy mutex before updating DFS state. One
  residual limitation is visible in the candidate itself: the sharing
  hunk locks the destination, while `reg_copy_dfs_chan_state()` also
  reads the source radio’s state and timestamp. [Background
  CAC](/home/sasha/linux-cve/net/wireless/mlme.c:1269) · [State
  copy](/home/sasha/linux-cve/net/wireless/reg.c:3001)

### Phase 6 · Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The Makefile agrees. The RTNL-only expiry write and
  the peer write preceding the CAC helper’s lock are both present.
  [Kernel version](/home/sasha/linux-cve/Makefile:2) · [Expiry
  write](/home/sasha/linux-cve/net/wireless/mlme.c:1123) · [Peer
  write](/home/sasha/linux-cve/net/wireless/reg.c:4313)
- **6.2 Record:** `git apply --check --verbose` succeeded. Local
  `mlme.c` is byte-identical to the candidate’s parent. The `reg.c`
  hunks applied at offsets of 12 or 17 lines with zero fuzz. Both
  patched translation units compiled against this checkout’s configured
  v7.3.6 headers.
- **6.3 Record:** Path-limited history and direct inspection found no
  equivalent local fix. The earlier CAC-helper lock leaves the peer
  write outside its scope, and the expiry worker still commits its
  decision without holding the wiphy mutex.

### Phase 7 · Subsystem context

- **7.1 Record:** **IMPORTANT** — cfg80211 wireless regulatory and
  channel management. Both files build into cfg80211. The affected
  operations concern DFS-capable radios and radar-regulated channels.
  [Kconfig](/home/sasha/linux-cve/net/wireless/Kconfig:17) · [Build
  rules](/home/sasha/linux-cve/net/wireless/Makefile:9)
- **7.2 Record:** The last 20 local `net/wireless` commits show active
  maintenance, including regulatory enforcement, regdb synchronization,
  and nl80211 fixes. The blame results establish that the relevant DFS
  machinery predates that recent activity.

### Phase 8 · Impact and risk

- **8.1 Record:** A single radio can encounter the local expiry race.
  The propagation path additionally requires another radio in the same
  DFS domain that supports the frequency. [Peer eligibility
  checks](/home/sasha/linux-cve/net/wireless/reg.c:4302)
- **8.2 Record:** The trigger is timing-dependent. A stale expiry
  decision must overlap a DFS update, or a reader must overlap an
  unprotected write. The hardware event path does not require a
  userspace request. The radar-detection command requires
  `CAP_NET_ADMIN` in the relevant network namespace. Field frequency and
  an unprivileged trigger were not verified. [Command
  permissions](/home/sasha/linux-cve/net/wireless/nl80211.c:20426) ·
  [Generic Netlink permission check](/home/sasha/linux-
  cve/net/netlink/genetlink.c:1186)
- **8.3 Record:** **HIGH for DFS correctness.** An old expiry decision
  can overwrite a renewed radar restriction with `USABLE` and emit
  `NOP_FINISHED`. The configured minimum non-occupancy period is 30
  minutes. `USABLE` permits beginning CAC; it does not certify that CAC
  has completed. The verified consequence is an incorrect channel
  decision and notification. No crash, actual transmission, or field
  incident was established. [Non-occupancy period](/home/sasha/linux-
  cve/include/net/cfg80211.h:166) · [DFS state
  definitions](/home/sasha/linux-cve/include/uapi/linux/nl80211.h:7439)
- **8.4 Record:** **High benefit for affected users, medium regression
  risk.** The benefit is preserving a renewed radar restriction. The
  risk comes from changing worker scheduling and lock scope and
  allocating one entry per supported channel. The clean build, series
  CI, and isolated expiry checks support the backport.

### Phase 9 · Stable decision

**9.1 Record:** The evidence for backporting is the verified local lock
mismatch, a concrete incorrect DFS transition, a state-and-timestamp
recheck that addresses it, and clean application and compilation. The
evidence against is the patch size, the two-pass worker, and incomplete
coverage of other writers. Hardware behavior under contention, the
internal CI’s DFS coverage, and field incidence remain unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Lock ownership and stale-
snapshot rejection verified in code. Series CI, both object builds, and
eight isolated expiry checks passed. |
| Fixes a real user-affecting bug | PASS | Local radar and expiry paths
can disagree about whether a new non-occupancy period is still in force.
CAC eligibility and nl80211 notifications consume that decision. |
| Important issue | PASS | A premature end-of-non-occupancy decision
affects DFS regulatory correctness. |
| Small and contained | FAIL on literal size | Functionally confined to
cfg80211, but 96 changed lines become 157 with standard diff context.
The local rules specify 100 including context. [Stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) |
| No new feature or API | PASS | The structure and helper are private.
The patch uses existing DFS states and events. |
| Applies to this tree | PASS | Zero-fuzz application and successful
compilation against v7.3.6. |

- **9.3 Record:** No device-ID, quirk, device-tree, build, or
  documentation exception applies.
- **9.4 Record:** I recommend accepting the size exception on technical
  merit. The extra code allows expiry to release the radio mutex for the
  cross-radio check and still reject a stale decision afterward. That
  addresses a reachable failure in this checkout without importing the
  wider RTNL-removal series.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Verified the repository root, tag, Makefile version and commit ID.
Read the full upstream commit and trailers. The matching project
directory had no memory index. Initial sandbox reads failed from
temporary inode exhaustion and succeeded on retry. |
| 2 | Inspected the full diff, `--numstat`, all eight hunks, and the
standard-context line count. Compared each altered lock scope,
allocation path, notification, and scheduling decision with local
source. |
| 3 | Ran targeted blame, commit inspection, release-boundary ancestry
checks, local file history, author history, and function-name searches.
Verified the writer origins, reader lock change, earlier CAC fix, and
neighboring series commits. |
| 4 | Ran `b4 dig` by commit, then `-a`, `-w`, and `-m` separately. The
combined `-a -w` form was rejected. Direct web requests failed, but
archive retrieval recovered all three revision threads. Compared their
patch IDs, read the v3 cover and related review replies, and ran stable-
list searches with a positive control. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and direct reads
to trace callbacks, workqueues, mutex ownership, setters, readers, peer
selection, and notifications. Checked the registration caller releases
its wiphy lock before regulatory registration. |
| 6 | Compared local source with the candidate parent, checked ancestry
and file history, and ran a verbose applicability check. Applied to
temporary copies with zero fuzz and compiled both objects. Verified the
tracked target files still matched `HEAD`. |
| 7 | Checked `MAINTAINERS`, cfg80211 Kconfig and Makefile entries, and
the latest 20 subsystem commits. |
| 8 | Checked the DFS timeout constants, UAPI state meanings, command
permission flags, and Netlink capability enforcement. Exercised the
candidate’s actual expiry worker and helper in an isolated harness with
mocked kernel services. All eight cases passed: NOP expiry, pre-CAC
expiry, operating-channel skip, pre-CAC-permitted skip, future deadline,
allocation retry, changed state, and changed timestamp. |
| 9 | Compared the findings with the checked-out stable rules, including
the context-inclusive size limit. No hardware, KCSAN, or lockdep run was
performed. |

**YES**

 net/wireless/mlme.c | 90 +++++++++++++++++++++++++++++++++++++--------
 net/wireless/reg.c  |  6 ++-
 2 files changed, 79 insertions(+), 17 deletions(-)

diff --git a/net/wireless/mlme.c b/net/wireless/mlme.c
index a0d1cde26f0c9..131039b675fee 100644
--- a/net/wireless/mlme.c
+++ b/net/wireless/mlme.c
@@ -1070,18 +1070,49 @@ void cfg80211_sched_dfs_chan_update(struct cfg80211_registered_device *rdev)
 	queue_delayed_work(cfg80211_wq, &rdev->dfs_update_channels_wk, 0);
 }
 
+struct cfg80211_dfs_chan_expiry {
+	struct ieee80211_channel *chan;
+	unsigned long entered;
+	enum nl80211_dfs_state state;
+	enum nl80211_radar_event event;
+};
+
+static bool cfg80211_dfs_chan_expire(struct cfg80211_registered_device *rdev,
+				     struct cfg80211_dfs_chan_expiry *exp,
+				     struct cfg80211_chan_def *chandef)
+{
+	struct ieee80211_channel *c = exp->chan;
+
+	guard(wiphy)(&rdev->wiphy);
+
+	/* the state may have changed while the wiphy wasn't locked */
+	if (c->dfs_state != exp->state || c->dfs_state_entered != exp->entered)
+		return false;
+
+	c->dfs_state = NL80211_DFS_USABLE;
+	c->dfs_state_entered = jiffies;
+
+	cfg80211_chandef_create(chandef, c, NL80211_CHAN_NO_HT);
+
+	nl80211_radar_notify(rdev, chandef, exp->event, NULL, GFP_KERNEL);
+
+	return true;
+}
+
 void cfg80211_dfs_channels_update_work(struct work_struct *work)
 {
 	struct delayed_work *delayed_work = to_delayed_work(work);
+	struct cfg80211_dfs_chan_expiry *expired;
 	struct cfg80211_registered_device *rdev;
 	struct cfg80211_chan_def chandef;
 	struct ieee80211_supported_band *sband;
 	struct ieee80211_channel *c;
 	struct wiphy *wiphy;
-	bool check_again = false;
+	bool check_again = false, pre_cac_allowed;
 	unsigned long timeout, next_time = 0;
 	unsigned long time_dfs_update;
 	enum nl80211_radar_event radar_event;
+	unsigned int n_chans = 0, n_expired = 0;
 	int bandid, i;
 
 	rdev = container_of(delayed_work, struct cfg80211_registered_device,
@@ -1089,6 +1120,25 @@ void cfg80211_dfs_channels_update_work(struct work_struct *work)
 	wiphy = &rdev->wiphy;
 
 	rtnl_lock();
+	wiphy_lock(wiphy);
+	for (bandid = 0; bandid < NUM_NL80211_BANDS; bandid++) {
+		if (wiphy->bands[bandid])
+			n_chans += wiphy->bands[bandid]->n_channels;
+	}
+
+	expired = kvcalloc(n_chans, sizeof(*expired), GFP_KERNEL);
+	if (!expired) {
+		/* hmm - retry later */
+		queue_delayed_work(cfg80211_wq,
+				   &rdev->dfs_update_channels_wk,
+				   HZ);
+		wiphy_unlock(wiphy);
+		rtnl_unlock();
+		return;
+	}
+
+	pre_cac_allowed = regulatory_pre_cac_allowed(wiphy);
+
 	for (bandid = 0; bandid < NUM_NL80211_BANDS; bandid++) {
 		sband = wiphy->bands[bandid];
 		if (!sband)
@@ -1108,8 +1158,7 @@ void cfg80211_dfs_channels_update_work(struct work_struct *work)
 				time_dfs_update = IEEE80211_DFS_MIN_NOP_TIME_MS;
 				radar_event = NL80211_RADAR_NOP_FINISHED;
 			} else {
-				if (regulatory_pre_cac_allowed(wiphy) ||
-				    cfg80211_any_wiphy_oper_chan(wiphy, c))
+				if (pre_cac_allowed)
 					continue;
 
 				time_dfs_update = REG_PRE_CAC_EXPIRY_GRACE_MS;
@@ -1120,19 +1169,11 @@ void cfg80211_dfs_channels_update_work(struct work_struct *work)
 				  msecs_to_jiffies(time_dfs_update);
 
 			if (time_after_eq(jiffies, timeout)) {
-				c->dfs_state = NL80211_DFS_USABLE;
-				c->dfs_state_entered = jiffies;
-
-				cfg80211_chandef_create(&chandef, c,
-							NL80211_CHAN_NO_HT);
-
-				nl80211_radar_notify(rdev, &chandef,
-						     radar_event, NULL,
-						     GFP_ATOMIC);
-
-				regulatory_propagate_dfs_state(wiphy, &chandef,
-							       c->dfs_state,
-							       radar_event);
+				expired[n_expired].chan = c;
+				expired[n_expired].state = c->dfs_state;
+				expired[n_expired].entered = c->dfs_state_entered;
+				expired[n_expired].event = radar_event;
+				n_expired++;
 				continue;
 			}
 
@@ -1143,8 +1184,25 @@ void cfg80211_dfs_channels_update_work(struct work_struct *work)
 			check_again = true;
 		}
 	}
+	wiphy_unlock(wiphy);
+
+	/* these lock the wiphys, so must be done without holding ours */
+	for (i = 0; i < n_expired; i++) {
+		if (expired[i].event == NL80211_RADAR_PRE_CAC_EXPIRED &&
+		    cfg80211_any_wiphy_oper_chan(wiphy, expired[i].chan))
+			continue;
+
+		if (!cfg80211_dfs_chan_expire(rdev, &expired[i], &chandef))
+			continue;
+
+		regulatory_propagate_dfs_state(wiphy, &chandef,
+					       NL80211_DFS_USABLE,
+					       expired[i].event);
+	}
 	rtnl_unlock();
 
+	kvfree(expired);
+
 	/* reschedule if there are other channels waiting to be cleared again */
 	if (check_again)
 		queue_delayed_work(cfg80211_wq, &rdev->dfs_update_channels_wk,
diff --git a/net/wireless/reg.c b/net/wireless/reg.c
index 439d7a5cd5419..ddceb008eb930 100644
--- a/net/wireless/reg.c
+++ b/net/wireless/reg.c
@@ -3063,6 +3063,8 @@ static void wiphy_all_share_dfs_chan_state(struct wiphy *wiphy)
 
 	ASSERT_RTNL();
 
+	guard(wiphy)(wiphy);
+
 	for_each_rdev(rdev) {
 		if (wiphy == &rdev->wiphy)
 			continue;
@@ -4277,7 +4279,7 @@ static void cfg80211_check_and_end_cac(struct cfg80211_registered_device *rdev)
 	struct wireless_dev *wdev;
 	unsigned int link_id;
 
-	guard(wiphy)(&rdev->wiphy);
+	lockdep_assert_wiphy(&rdev->wiphy);
 
 	/* If we finished CAC or received radar, we should end any
 	 * CAC running on the same channels.
@@ -4328,6 +4330,8 @@ void regulatory_propagate_dfs_state(struct wiphy *wiphy,
 					   chandef->chan->center_freq))
 			continue;
 
+		guard(wiphy)(&rdev->wiphy);
+
 		cfg80211_set_dfs_state(&rdev->wiphy, chandef, dfs_state);
 
 		if (event == NL80211_RADAR_DETECTED ||
-- 
2.53.0

