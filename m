Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874118;
	b=f/eZIQeDsmLlKVXP+uREBNLaxZRkLzUq5s1ZR2joIhuMQ+R5BVYGz8ipKOe7QCJ/5Mc1
	 CFbiEoZohTZ5RE9dr/rzDqqm0ENJsHt94OabFyXXLlTU4aCmqHtAYCRxL4hiGSCZRof55
	 3vFrmfYijCOeWxmk1gGFR8Ckzl+nrI8xY24n9FL0Ls65rS9ioPtWEl5FDcx5cLLpYvaXK
	 7CPPg0iFN9gTWDluVhIy/2qeIHF6rUrkxKuExRiTzClprYYcjQPbzRR54w270pIXnBDxn
	 StXQBUUvIBycmdtSM40Jc7GvSKO2RRsd7gbywmrYRyb5GLjAbx5n/bJDkh57hLhjiuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874118;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Ew12IZfDAezp3xfzDfYtr+aRV8A957aGHsdBkMHFScE=;
	b=mhY4iN7AeAweznJzlmHCm/sX4yUblSLViQMZ1wZqsnLHdf5ZlTjcU89S41RGyrsGS2uE
	 vRG3EpRUJCSnwFlK5JSuvFsNmktLSFyzFSf1N2DMpxDxAdLN12ntfDNviUuVlPK52SjA7
	 ud8v7ilcQsg3PFSuX573/E+gMgQzeuyLmBU8I1jZ9caAzE9rjbOPzsh/rAN2MaWuGVhMf
	 iANIW9wJ7le5TFnryTFXwtzW5kfvGXGyS1Kr5TEjCQ3f5uT0OK+KaQyILMHWeR6vh8Uiu
	 qFB6NL7HsOG8+S++RYmohg1+6XtJYWWebIvv5nfCs9Pa1vXaQVC0CiYl/zPsg6nwtrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jILyRMR/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870ED60929D7;
	Mon, 21 Dec 2026 17:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jILyRMR/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BA231F000DC;
	Mon, 21 Dec 2026 17:28:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874118;
	bh=Ew12IZfDAezp3xfzDfYtr+aRV8A957aGHsdBkMHFScE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jILyRMR/ewE2raUJkpwWCZ7V2iSO7LHElxQo/c0DQn3OG+wg4iz0F7eImHztOwVvk
	 flNkoAIRSKcndEE22UuCKvfuVs/B93L5x+JJHrWyQsrZkV6GccmteF4qo3yrp6ovdP
	 EfSwfZn8JbJXxksmoNMsL1B9tvwb440WB4W5/C/1gFMMN2gIhcFDzjREMT2dkdNAD9
	 g0DKrBV6LbIpPI5KmUnuJm4N1v/pnj4EI5yqbIV45TeFkv99JoBwp7/qCTAAPfcmf4
	 kt31MobmO5wt5HqSUxKvvmswUp7T6T2aTQGP9dNpiCgDLRU8GtC7E229x3vIqDV2kP
	 ek6laHhloXgFg==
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
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: cfg80211: document wiphy mutex for radar/CAC events
Date: Mon, 21 Dec 2026 11:56:45 -0500
Message-ID: <20261221171316.1184659-490-sashal@kernel.org>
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

[ Upstream commit d35dec0124b787a480d31f7afa41d5b81fc43b12 ]

The DFS state of channels and the CAC state of the wdev is
protected by the wiphy mutex, so the radar and CAC events
must be reported by drivers with the wiphy mutex held. In
mac80211 we do this, but some drivers don't yet:
 - mwifiex/nxpwifi have an event handling worker,
 - qtnfmac also does it from event processing, and
 - mt7915 and mt7996 don't acquire a mutex for background
   radar events.

Document the requirement.

Link: https://patch.msgid.link/20261006120655.6fba1ce72650.I57002ac3e57d2ac4613eb0cb0e6d17bedccf0cbd@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `d35dec0124b7` to the checked-out **Linux v7.3.6** tree. Its
driver documentation omits a locking requirement that already matters
here. `nl80211_start_radar_detection()` holds the wiphy mutex while
checking channel DFS state and recording that CAC has started. The two
event helpers access the same state without acquiring that mutex
themselves. Both documentation hunks apply unchanged and pass kernel-doc
validation. [CAC start path](/home/sasha/linux-
cve/net/wireless/nl80211.c:12057) · [Event handlers](/home/sasha/linux-
cve/net/wireless/mlme.c:1155)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `wifi: cfg80211:` is the subsystem prefix. The action is
**document**. Drivers must hold the wiphy mutex when reporting radar
detection or a channel availability check (CAC) event. |
| 1.2 Tags | The complete trailers are `Link:` to the [original submissi
on](https://patch.msgid.link/20261006120655.6fba1ce72650.I57002ac3e57d2a
c4613eb0cb0e6d17bedccf0cbd@changeid) and `Signed-off-by: Johannes Berg
<johannes.berg@intel.com>`. |
| 1.3 Body | Berg identifies asynchronous reporting paths in mwifiex,
nxpwifi and qtnfmac, and background radar reporting in mt7915 and
mt7996. The stated problem is unsynchronized access to channel DFS and
wireless-device CAC state. The message gives no affected version, crash,
reproducer or observed user symptom. |
| 1.4 Hidden fix | The omission is a driver API documentation bug. The
commit makes the caller’s obligation explicit. Existing drivers execute
the same code after it is applied. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `include/net/cfg80211.h`, with **2
insertions and 1 deletion**. Both hunks edit kernel-doc. No function
body or declaration changes. |
| 2.2 Before and after | The radar comment described when to report
detection. It now also specifies the required mutex. The CAC comment
already instructed full-MAC drivers to report completion or abort. It
now specifies the same mutex. [Radar entry](/home/sasha/linux-
cve/include/net/cfg80211.h:9772) · [CAC entry](/home/sasha/linux-
cve/include/net/cfg80211.h:9815) |
| 2.3 Mechanism | This is a synchronization-contract correction. The
event handlers write shared state directly. The patch tells callers
which lock to hold across the call. |
| 2.4 Quality | Both statements agree with the local CAC start path and
with mac80211’s explicit lock assertions. The diff introduces no lock
acquisition, lock-order change or runtime regression path. [CAC
start](/home/sasha/linux-cve/net/wireless/nl80211.c:12083) · [mac80211
radar worker](/home/sasha/linux-cve/net/mac80211/util.c:3728) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | `04f39047af2a6` introduced radar/CAC reporting
and the original comments in v3.9. `5b97f49d653d3` later moved the
comments. The present-day mutex contract evolved afterward. In
particular, `5435af6e6ac0` added the mac80211 radar worker’s wiphy
assertion in v6.7. The precise first commit requiring this mutex for
both helpers is unverified. |
| 3.2 `Fixes:` target | No `Fixes:` trailer exists. The history above
comes from blame, the introducing diffs and release ancestry. |
| 3.3 Related history | Upstream series patch 8, `18b54e7928b47`,
changed DFS expiry and propagation locking. Patch 9, `666a90322677f`,
acquired the mutex in an hwsim caller. The candidate is patch 10.
Neither functional change is present in local `HEAD`. |
| 3.4 Author | `MAINTAINERS` names Johannes Berg as maintainer for
cfg80211/nl80211. The author-filtered history also shows his local
regulatory and RTNL locking work, including `f4e72e3758072`. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:112) |
| 3.5 Prerequisites | The comment needs neither patch 8 nor patch 9. A
v7.3.6 driver already needs to serialize with the wiphy-locked nl80211
path. Patch 8 extends that protection to other DFS writers. Patch 9
makes one caller comply. Neither establishes the caller’s obligation for
the first time. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the commit by patch ID.
The documentation diff was identical in v1 and v2, both 9/18, and v3,
10/19. In v2, Brian Norris identified an unlocked mwifiex caller and
asked about a lockdep assertion. Berg described the race as longstanding
and deliberately deferred the assertion. Norris supported documenting
the contract first and raised a possible worker-teardown lock inversion
if drivers simply added a mutex. [Norris’s
review](https://lore.kernel.org/linux-
wireless/asPiiI6-JpMd3vKr@google.com/) · [Berg’s
reply](https://lore.kernel.org/linux-wireless/c5990e315e83eb6014d6ab02f9
846a9d10a901f8.camel@sipsolutions.net/) · [Norris’s follow-
up](https://lore.kernel.org/linux-wireless/asPuIvquaejUkaLE@google.com/)
|
| 4.2 Recipients | `b4 dig -w` identified `linux-
wireless@vger.kernel.org` and Berg’s submission and Intel addresses.
Norris’s feedback appears in the v2 discussion. The commit carries no
formal review trailer. |
| 4.3 Bug report | The linked message is a patch submission. Norris
identified the mwifiex issue by inspection. The series cover letter
mentions syzbot RTNL hangs in the broader wireless stack. It supplies no
radar/CAC incident attributable to this documentation change. [Series
cover letter](https://lore.kernel.org/linux-
wireless/20261006100655.2687533-21-johannes@sipsolutions.net/) |
| 4.4 Series | The v3 cover reports that the series passed internal CI.
The archived series distinguishes the functional DFS and hwsim changes
from the documentation patch. [DFS locking patch](https://patch.msgid.li
nk/20261006120655.e90b467f7739.I9074ec4427736f66fd5d9d47a53ccd94a1f260bf
@changeid) · [hwsim patch](https://patch.msgid.link/20261006120655.34c6c
d54cb9d.I4a45533cc3a020c472f7d90f33e854d7a89b2d3a@changeid) |
| 4.5 Stable discussion | Stable-archive searches for the documentation
subject, the DFS locking subject and radar/wiphy-mutex subject terms
returned no matches. The retrieved patch discussion contained no stable
nomination or objection to backporting. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The documented functions are
`__cfg80211_radar_event()` and `cfg80211_cac_event()`. The ordinary and
background radar wrappers call the former with `offchan` set to `false`
and `true`, respectively. [Wrappers](/home/sasha/linux-
cve/include/net/cfg80211.h:9784) |
| 5.2 Callers | **Radar:** mac80211 radar work and IBSS/mesh channel-
switch handling, mwifiex and nxpwifi radar handling, nxpwifi debugfs,
and qtnfmac event processing. **Background radar:** mt7915, mt7996 and
hwsim. **CAC:** mac80211 timer, cancellation and AP/interface/link stop
paths, mwifiex and nxpwifi CAC work and event handling, nxpwifi debugfs,
and qtnfmac event processing. |
| 5.3 Callees and state | Radar detection calls
`cfg80211_set_dfs_state()` to mark radar channels unavailable, schedules
DFS work and sends an nl80211 notification. CAC completion marks
channels available. CAC start, finish and abort update per-link
`cac_started` and channel CAC state. Neither event helper acquires the
wiphy mutex. [Event implementations](/home/sasha/linux-
cve/net/wireless/mlme.c:1155) · [Channel state
writes](/home/sasha/linux-cve/net/wireless/chan.c:867) |
| 5.4 Reachability | An administrator can initiate CAC through
`NL80211_CMD_RADAR_DETECT`. The handler takes the wiphy mutex, checks
DFS usability, calls the driver and records CAC state. The mwifiex start
callback queues delayed work whose completion handler calls
`cfg80211_cac_event()` without taking the mutex. This is a concrete
driver path using the documented API. [nl80211
handler](/home/sasha/linux-cve/net/wireless/nl80211.c:12057) · [mwifiex
scheduling](/home/sasha/linux-
cve/drivers/net/wireless/marvell/mwifiex/cfg80211.c:4238) · [mwifiex
completion](/home/sasha/linux-
cve/drivers/net/wireless/marvell/mwifiex/11h.c:111) |
| 5.5 Similar patterns | The mac80211 radar worker and CAC completion
worker explicitly assert the wiphy mutex. cfg80211’s internal background
CAC event helper asserts it too. The qtnfmac event dispatcher instead
takes RTNL around event parsing. [mac80211 CAC
worker](/home/sasha/linux-cve/net/mac80211/mlme.c:3978) · [Background
CAC helper](/home/sasha/linux-cve/net/wireless/mlme.c:1231) · [qtnfmac
dispatcher](/home/sasha/linux-
cve/drivers/net/wireless/quantenna/qtnfmac/event.c:779) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` reports `v7.3.6`, commit
`1a0388846138e`. The Makefile agrees. Both APIs, the missing
documentation, the wiphy-locked CAC start path and the unlocked mwifiex
completion path exist in this checkout. |
| 6.2 Backport difficulty | `git apply --check --verbose` accepted both
upstream hunks with a −32-line offset. No edits were needed. A temporary
patched copy rendered both mutex requirements with `scripts/kernel-doc
-Werror`. |
| 6.3 Other fixes | The local DFS expiry worker and regulatory
propagation still update DFS state under RTNL. Holding the wiphy mutex
in a driver therefore does not serialize **every** DFS writer in v7.3.6.
It does serialize that driver with CAC start and other wiphy-locked
users. The earlier local mwifiex fix `0d7c2194f17c` covers association
and management-frame processing; the CAC worker still lacks the lock.
[DFS expiry](/home/sasha/linux-cve/net/wireless/mlme.c:1073) ·
[Regulatory propagation](/home/sasha/linux-cve/net/wireless/reg.c:4290)
|

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **Important.** cfg80211 provides the shared
interface used by the wireless drivers above. This contract concerns DFS
radar and CAC reporting on supported devices. |
| 7.2 Activity | The latest 20 local `net/wireless` commits include
regulatory, namespace and validation fixes. The radar/CAC APIs and the
mwifiex completion path substantially predate this recent work. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | The direct beneficiaries are driver authors and
maintainers working against the v7.3.6 cfg80211 API. The relevant
runtime population uses DFS-capable wireless configurations. |
| 8.2 Trigger | Drivers report radar detection or a CAC state
transition. The traced nl80211 start command requires `CAP_NET_ADMIN` in
the network namespace’s owning user namespace. Event frequency and a
trigger available to an ordinary unprivileged user were not established.
[Operation flags](/home/sasha/linux-cve/net/wireless/nl80211.c:20426) ·
[Permission check](/home/sasha/linux-cve/net/netlink/genetlink.c:1186) |
| 8.3 Severity | **Low for the documentation omission.** The unlocked
shared-state access is concrete. No crash, deadlock, corruption,
security impact or affected-user count was established for these calls.
|
| 8.4 Balance | **Modest benefit, negligible runtime risk.** The patch
gives stable driver maintainers the correct precondition for two
existing calls. Repairing the identified drivers requires separate
changes and lock-order review. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** an existing local caller obligation, an actual
unlocked driver path, maintainer confirmation, clean application and
successful documentation validation. **Against:** the patch alone gives
deployed drivers no runtime relief, and local DFS locking is incomplete.
**Unresolved:** incident frequency, user-visible severity and the exact
historical onset of the full locking contract. |
| 9.2 Stable criteria | **1. Correct and tested — PASS.** Local code
supports the wording, both entries passed kernel-doc, and upstream
reported series CI. **2. Real bug — PASS** for the omitted driver
precondition. **3. Important runtime issue fixed — FAIL.** This change
repairs documentation. **4. Small and contained — PASS**, one header,
+2/−1. **5. No new feature or API — PASS. 6. Applies locally — PASS**,
both hunks checked. |
| 9.3 Exception | **Documentation correction**, under the review
criteria supplied. It conveys a synchronization requirement with a
demonstrated local use case. |
| 9.4 Decision basis | The caller requirement is accurate on v7.3.6
independently of the rest of the RTNL series. Its value is giving driver
maintainers that information at the API declaration. |

### Verification

- **Phase 1:** Located the upstream commit by a path-limited subject
  search. Read the full commit object, message and trailers. Checked the
  repository root and project-memory location; the matching project had
  no memory directory.
- **Phase 2:** Inspected both hunks, `--numstat`, the local
  declarations, function bodies and whitespace check. Confirmed one
  header changed and only comments differed.
- **Phase 3:** Ran line-limited blame on the header, event
  implementations, nl80211, mac80211 and mwifiex. Inspected the
  introducing and neighboring commits, path-limited file and author
  histories, `MAINTAINERS`, and release ancestry.
- **Phase 4:** Ran `b4 dig` in match, revision, recipient and mbox
  modes. Compared patch IDs across all three submissions, read the v3
  cover and all four patch-specific v2 replies, and queried the stable
  archive. Direct web access failed; b4 and its lore client recovered
  the messages. Stable searches returned the archive’s no-match
  response.
- **Phase 5:** With no semcode tool available, searched the local
  callers and read the wrappers, event bodies, state setters, work
  registration, driver callbacks, netlink operation and capability
  check.
- **Phase 6:** Verified the tag, Makefile version and tracked wireless
  sources against `HEAD`. Checked relevant commit ancestry, inspected
  equivalent local code, and dry-ran the upstream diff. Kernel-doc
  rejected `/dev/stdin` as an input file, then passed on a temporary
  patched header. Temporary sandbox inode exhaustion interrupted some
  read-only commands; the checks completed on retry.
- **Phases 7–9:** Read the subsystem ownership, Kconfig, recent
  subsystem history and [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8). Assessed
  severity against the code and review discussion. No hardware run,
  crash reproduction or patch-specific runtime outcome was verified or
  used to justify the decision.

**YES**

 include/net/cfg80211.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index f72595af35ad2..9ce70fe4bc3cd 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -9778,6 +9778,7 @@ void cfg80211_cqm_beacon_loss_notify(struct net_device *dev, gfp_t gfp);
  * @gfp: context flags
  *
  * This function is called when a radar is detected on the current chanenl.
+ * Must be called with the wiphy mutex held.
  */
 void __cfg80211_radar_event(struct wiphy *wiphy,
 			    struct cfg80211_chan_def *chandef,
@@ -9823,7 +9824,7 @@ void cfg80211_sta_opmode_change_notify(struct net_device *dev, const u8 *mac,
  *
  * This function is called when a Channel availability check (CAC) is finished
  * or aborted. This must be called to notify the completion of a CAC process,
- * also by full-MAC drivers.
+ * also by full-MAC drivers. Must be called with the wiphy mutex held.
  */
 void cfg80211_cac_event(struct net_device *netdev,
 			const struct cfg80211_chan_def *chandef,
-- 
2.53.0

