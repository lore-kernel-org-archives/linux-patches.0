Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873833;
	b=0yzqtYvUzkalXAzGbI8D/39Nx0Jsze0lDY2HH/hF7JdrEbv2fw6oWpcOGXJYdUaFdqGB
	 /iH7HkcJ6Srn2rLi1KoAcJXmjcik9LIEyiCxPBo6bIhxxSgepQFkjVJ8n7wsJO9N0Si68
	 h/pf4MsMn1i1pLLWE+zgW+0h0/Th3jLUtqK6wYkHvWAlGs6XiTTUzXPCGn12hoYrgDRNI
	 RCzCE9FTxAZIqG320Sszybn142zaIWsA/5//3KkuhdaC9CGBWT0mHqb2iYNtvlkWXHQCJ
	 F5WZT4hClsyDtq2AvfYCFcvTBwDPL80unb1GWNlLGR6WHYCAXKoEvLntLrKknNKhfWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873833;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=3rn0EyDCFtKJixs3zelZiLTwR/i3C7AXTTOSVqfOEaA=;
	b=oIvzTPZo3l4x61/oP5Qxo+5IBrJaBfa8W9wh/wi0cRbjtiYN+0uTE0jnYykIWkuhdMIy
	 BIJiMRsO1RVly8HGU0zP3lqbScHQHRoznC2o84fJfK5uiaPOtsHKD4YiigXdypM32ZMWj
	 FSw9bXFwGDp2kc7ZnRWveyYAzR+QwbfTH3sFekaGPXzZyflp4yJE4RK79OCo9fnheBm5q
	 neKvPtOQu0gwUTbNWARDgr4nu1T5Q67G9iHU5eEh9RPBYuuBdU5rNCbTYbqDGDNz7xAKF
	 XJEjlZnwcQKLYyQTPuHNolO73JwWwSVHY62c4uc9Fdj6gmvw/II5an748LPJu4B35Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dg11bfYu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DAF6081BBC;
	Mon, 21 Dec 2026 17:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dg11bfYu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B72F71F000E7;
	Mon, 21 Dec 2026 17:23:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873833;
	bh=3rn0EyDCFtKJixs3zelZiLTwR/i3C7AXTTOSVqfOEaA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dg11bfYuR2adELWpT9GhXxzgEoDPEnGfdC3qjLj7mQSHikGqwP6Akjo/DaM0SXaTq
	 OJ1SAwV3fRgkZkie3wMkHnq4ZwAbg+cVTuORlBENZJQUBSWN94eBXYNCntupsEejMX
	 AT23Xv1B5MsIJu1vnEHcqprNNbhs2d7sgxYxhwAJI9sOtvU+rIAGQYZKR7Ntth1ppK
	 Phyv9i9JK8IL4Kezm96oP5KoIL98J3o+gdiflG3pNJvOHiyqqsALR6/lcaSgZhNwxg
	 jU50RSTuM7RbMTvNpBMXHiOnV07JtTMGJjLQeSoYhijLYnAu+r0i09SJ8WLLXX/5+X
	 /FaMQU26oEaxg==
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
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: cfg80211: reg: update channels under wiphy mutex
Date: Mon, 21 Dec 2026 11:54:21 -0500
Message-ID: <20261221171316.1184659-346-sashal@kernel.org>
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

[ Upstream commit e44b2bf77d7c409a9903e085d4c7867e9e574feb ]

Regulatory code updates channels holding only RTNL. Since
I removed RTNL everywhere, most reading code doesn't take
it, so it races with the updates.

Update the relevant regulatory data under wiphy mutex to
avoid (most of?) those races.

Some drivers acquire the wiphy mutex, so don't cover the
calls to the regulatory notifiers.

For beacon hints the order of operation changes, and the
driver notifier will be called only once later, but that
seems acceptable (even better) to drivers as I see it.

Link: https://patch.msgid.link/20261006120655.8c614b6d2f40.Id85777e278fbcf05b1ae1c42d2424acf6ed75fd6@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `e44b2bf77d7c4` to the checked-out Linux v7.3.6 tree.** A
regulatory update can change a channel’s flags and power while an
unprivileged `GET_WIPHY` request reads those fields under a different
lock. The same mismatch affects scan channel selection. The patch makes
the writer take the mutex those readers already hold. All seven hunks
apply cleanly, and the patched `reg.c` compiled against this checkout.
[Regulatory writer](/home/sasha/linux-cve/net/wireless/reg.c:2531) ·
[Netlink locking](/home/sasha/linux-cve/net/wireless/nl80211.c:19548) ·
[Channel reporting](/home/sasha/linux-cve/net/wireless/nl80211.c:1380)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `wifi: cfg80211: reg:` · **update** · Protect regulatory
channel updates with the per-radio wiphy mutex. |
| 1.2 Tags | `Signed-off-by: Johannes Berg <johannes.berg@intel.com>`
and `Link:` to the original submission. These are the only trailers.
[Patch submission](https://patch.msgid.link/20261006120655.8c614b6d2f40.
Id85777e278fbcf05b1ae1c42d2424acf6ed75fd6@changeid) |
| 1.3 Body | Berg identifies RTNL-only writers racing with readers that
have dropped RTNL. He limits the claim to the covered races and
explicitly calls out the change in beacon-notifier timing. The message
gives no affected version, crash trace, or field report. |
| 1.4 Hidden fix | The neutral verb “update” describes a synchronization
fix. The body identifies the conflicting accesses, and both paths exist
locally. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `net/wireless/reg.c`, **34 additions and 21
deletions**, across five static functions. |
| 2.2 Hunks 1–2 | `handle_reg_beacon()` now asserts the wiphy mutex and
returns whether it cleared `IEEE80211_CHAN_NO_IR`. It still sends the
per-channel netlink event. The driver callback moves to the caller. |
| 2.2 Hunk 3 | `wiphy_update_new_beacon()` holds the mutex for the
channel walk, collects changes across the entire walk, then calls an
opted-in driver once after unlocking if a channel changed. |
| 2.2 Hunk 4 | `wiphy_update_regulatory()` holds one mutex across band
updates, saved-beacon replay, and HT flag calculation. Its existing
final callback runs after unlock, so replay no longer produces
intermediate driver callbacks. |
| 2.2 Hunks 5–6 | `reg_process_pending_beacon_hints()` detaches the
pending list under `spin_lock_bh()` and releases that lock before
processing devices. This permits the worker to acquire the sleepable
wiphy mutex. |
| 2.2 Hunk 7 | `restore_regulatory_settings()` takes the mutex while
restoring a custom-regulatory device’s original flags, antenna gain,
power, and beacon state. |
| 2.3 Mechanism | The old writer and reader can access the same
`ieee80211_channel` concurrently. For example,
`handle_channel_single_rule()` assigns flags and power separately, while
`nl80211_msg_put_channel()` reads both into one reply. The mutex makes
those operations mutually exclusive for the covered paths.
[Writer](/home/sasha/linux-cve/net/wireless/reg.c:1792) ·
[Reader](/home/sasha/linux-cve/net/wireless/nl80211.c:1380) |
| 2.4 Quality | The lock boundaries address two concrete hazards. Beacon
processing releases its spinlock before taking the mutex, and driver
callbacks run outside the new critical sections. The local rtw89
notifier takes that same mutex itself. Callback timing is the principal
behavior change. [rtw89 notifier](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/regd.c:899) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `e38f8a7a8bebb` introduced the beacon-hint machinery in
the v2.6.30 development cycle. The relevant reader-side locking
transition came later: `a05829a7222e9` released RTNL for ordinary
nl80211 commands while retaining the wiphy mutex. Ancestry places that
transition between v5.11 and v5.12-rc1 and confirms it is in this
checkout. |
| 3.2 Introducing commit | There is no `Fixes:` target. Inspection of
`a05829a7222e9` independently establishes the locking change for the
scan path. |
| 3.3 File history | Local commit `f4e72e3758072` also moved ordinary
regulatory enforcement to wiphy work. `9863f60feffbc` protects the
regulatory database pointer with RCU. Neither serializes the channel-
field writes examined here. |
| 3.4 Author | `MAINTAINERS` lists Johannes Berg for cfg80211/nl80211.
The path-limited author history includes both local changes above.
[Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:112) |
| 3.5 Prerequisites | The local tree contains the wiphy guard from
`f42d22d3f7963`. The candidate compiles independently. Later series
patches cover intersected regulatory domains, DFS state, and removal of
regulatory RTNL usage. None is required for the verified reader/writer
pair. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched v3 **06/19** by patch
ID. The candidate was **05/18** in v1 and v2. All three posted diffs
have the same stable patch ID. The v3 cover letter reports that the
series passed internal CI. The retrieved replies concern other patches.
[Candidate](https://patch.msgid.link/20261006120655.8c614b6d2f40.Id85777
e278fbcf05b1ae1c42d2424acf6ed75fd6@changeid) · [CI report and revision
notes](https://lore.kernel.org/linux-
wireless/20261006100655.2687533-21-johannes@sipsolutions.net/) |
| 4.2 Review | `b4 dig -w` identified Berg’s submission and author
addresses and `linux-wireless@vger.kernel.org`. The retrieved threads
contained no independent review, objection, or stable nomination
specific to this patch. |
| 4.3 Bug report | The `Link:` resolves to the patch submission. I found
no candidate-specific crash report, sanitizer result, or affected-user
count. The cover letter’s RTNL hang reports concern the wider series. |
| 4.4 Series | Earlier patches change nl80211 lookup and dispatch. The
local handler already releases RTNL before reading channels, which gives
this patch standalone value even with the local dispatch code. |
| 4.5 Stable discussion | The exact-subject archive results contained
the three wireless submissions. Stable-scoped candidate queries returned
HTTP 404, while a control search found stable-list messages. I could
verify neither a separate stable request nor a reason for exclusion. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `handle_reg_beacon()`, `wiphy_update_new_beacon()`,
`wiphy_update_regulatory()`, `reg_process_pending_beacon_hints()`, and
`restore_regulatory_settings()`. |
| 5.2 Callers | `handle_reg_beacon()` serves both new hints and saved-
hint replay. The pending-hint worker calls `wiphy_update_new_beacon()`
from `reg_todo()`. `wiphy_update_regulatory()` serves all-device
updates, strict-device hint processing, and registration. Restore
callers cover disconnect, firmware-database recovery, CRDA timeout, and
`set_regdom()` error recovery. |
| 5.3 Callees and lock ownership | `handle_band()` calls
`handle_channel()` for each channel. Saved-beacon and HT processing also
operate on those channel objects. The registration caller explicitly
unlocks the wiphy before calling `wiphy_regulatory_register()`, so the
new guard can acquire it there. [Band walk](/home/sasha/linux-
cve/net/wireless/reg.c:2027) · [Registration](/home/sasha/linux-
cve/net/wireless/core.c:1247) |
| 5.4 Reachability | The writer path includes `reg_regdb_apply()` →
`set_regdom()` → `update_all_wiphy_regulatory()` →
`wiphy_update_regulatory()`. On the read side, `nl80211_pre_doit()`
takes the wiphy mutex and drops RTNL for single-device `GET_WIPHY`; the
handler then serializes channel flags and maximum power. `TRIGGER_SCAN`
likewise tests `IEEE80211_CHAN_DISABLED` after dropping RTNL.
[Regulatory worker](/home/sasha/linux-cve/net/wireless/reg.c:474) ·
[Unprivileged query](/home/sasha/linux-cve/net/wireless/nl80211.c:19801)
· [Scan filter](/home/sasha/linux-cve/net/wireless/nl80211.c:11374) |
| 5.5 Similar patterns | The self-managed regulatory worker already
takes the wiphy mutex for channel updates. Conversely, the beacon
producer reads `beacon_found` before its pending-list spinlock. The
candidate does not change that read, which limits the scope of the fix.
[Self-managed path](/home/sasha/linux-cve/net/wireless/reg.c:3193) ·
[Beacon producer](/home/sasha/linux-cve/net/wireless/reg.c:3697) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected tree | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138e`. The Makefile agrees. The checkout contains both the
unguarded writers and the wiphy-locked readers. |
| 6.2 Backport difficulty | `git apply --check --verbose` accepted all
seven hunks with line offsets only. I applied the patch to a temporary
copy of the local source and compiled it into an x86-64 `reg.o` with the
checkout’s generated configuration and kernel compiler flags. |
| 6.3 Equivalent fix | Local source and path-limited history show no
equivalent guard on these paths. The nearby RCU and enforcement fixes
protect different operations. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** cfg80211 supplies shared wireless
configuration and regulatory handling. `reg.o` is part of cfg80211, and
this checkout has `CONFIG_CFG80211=y`. [Kconfig](/home/sasha/linux-
cve/net/wireless/Kconfig:17) · [Build rules](/home/sasha/linux-
cve/net/wireless/Makefile:9) |
| 7.2 Activity | The latest 20 local `net/wireless/` commits include
regulatory, nl80211, scan, and interface-lifecycle fixes. The history
shows active maintenance of the affected subsystem. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of cfg80211 radios whose channel data is
updated by the affected paths. Self-managed devices bypass the ordinary
`wiphy_update_regulatory()` band update. |
| 8.2 Trigger | A channel query, scan, or enforcement check must overlap
a regulatory update on the same radio. An unprivileged user can issue
the query. The scan command has `GENL_UNS_ADMIN_PERM`. Field frequency
is unverified. |
| 8.3 Severity | **MEDIUM** on the evidence available. A query can
report flags and power from different stages of an update, and scan
construction can evaluate a partially updated channel list. Channel
validity also feeds interface enforcement. I found no verified crash,
incorrect transmission, or field disconnect attributable to this race. |
| 8.4 Trade-off | The benefit is coherent channel reporting and
decisions during updates. Regression risk is moderate because the mutex
spans a band walk and driver notification timing changes. Existing lock
order, the bounded callback scope, and the series CI result favor
backporting. |

### Phase 9 — Synthesis

**9.1 Record:** The strongest evidence for backporting is a demonstrable
local race on user-visible fields, a matching mutex already held by
readers, and a clean application and compile. The evidence against is
the broader critical section, changed callback timing, and the default
diff’s size with context. Runtime behavior on v7.3.6 hardware and field
incidence remain unverified.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| 1. Correct and tested | **PASS.** Verified lock pairing and callback
placement, author-reported v3 series CI, and successful local
compilation. Testing evidence is series-level for runtime behavior. |
| 2. Real user-affecting bug | **PASS.** The local writer and
unprivileged channel-query handler access the same flags and power
fields without a shared lock. |
| 3. Important issue | **PASS.** Channel availability and transmit-power
reporting are operating data, and the disabled flag governs scan
selection. Severity is medium. |
| 4. Small and contained | **PASS on technical scope.** Five static
functions in one file, 55 changed lines. The local rules specify 100
lines including context. The default three-context rendering exceeds
that at 129 hunk lines. The same edit has 87 with one context line and
also passes the applicability check. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) |
| 5. No new feature or API | **PASS.** The changed return type belongs
to a static helper. The existing events, commands, and driver callback
interface remain in use. |
| 6. Applies to this tree | **PASS.** All hunks apply without source
edits, and the patched translation unit compiles. |

**9.3 Record:** No device-ID, quirk, device-tree, build, or
documentation exception applies.

**9.4 Record:** Backport the standalone channel-locking change. The
v7.3.6 reader paths establish its value independently of the wider RTNL
series.

### Verification

- **Phase 1.** Matched the supplied subject and blob IDs to
  `e44b2bf77d7c409a9903e085d4c7867e9e574feb`. Read the complete Git
  message and trailers.
- **Phase 2.** Inspected `git show`, `--numstat`, all seven unified-diff
  hunks, the local notifier implementation, and the pending-list
  operations. Counted additions, deletions, and context separately.
- **Phase 3.** Ran line-limited blame, path-limited file and author
  histories, and `git merge-base --is-ancestor` checks. Inspected the
  RTNL transition, wiphy guard, enforcement change, and maintainer
  entry.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read all three
  revision mailboxes and compared patch IDs. Direct web reads failed or
  returned HTTP 403. b4 retrieved the threads. Its archive backend
  supplied the subject results and stable-list control, with the
  candidate-specific search limitations recorded above.
- **Phase 5.** Semcode was unavailable. Traced callers, callees, command
  permissions, mutex acquisition and release, channel serialization,
  scan filtering, registration, notifier re-entry, and enforcement work
  directly in the checkout.
- **Phase 6.** Verified the release through Git and the Makefile,
  compared the local file with the candidate parent, and checked patch
  application. The first temporary-copy attempt used an absolute path
  rejected by Git. The repository-relative retry applied and compiled
  successfully. The reviewed source file was unchanged afterward.
- **Phases 7–8.** Checked the local Kconfig, build rules, active
  configuration, subsystem history, self-managed-device exclusion,
  netlink command flags, and channel validity consumers. Severity and
  risk are judgments based on those paths.
- **Phase 9.** Compared the result with the checkout’s stable rules and
  verified both diff-context counts and applicability. **Unverified:**
  hardware runtime results on v7.3.6, race frequency, and any field
  failure or stable discussion outside the retrieved records. The
  initial sandbox mount failed, so the checkout checks used escalated
  command execution. All commands finished.

**YES**

 net/wireless/reg.c | 55 ++++++++++++++++++++++++++++------------------
 1 file changed, 34 insertions(+), 21 deletions(-)

diff --git a/net/wireless/reg.c b/net/wireless/reg.c
index 96d63898af798..439d7a5cd5419 100644
--- a/net/wireless/reg.c
+++ b/net/wireless/reg.c
@@ -2154,31 +2154,32 @@ static void reg_call_notifier(struct wiphy *wiphy,
 		wiphy->reg_notifier(wiphy, request);
 }
 
-static void handle_reg_beacon(struct wiphy *wiphy, unsigned int chan_idx,
+static bool handle_reg_beacon(struct wiphy *wiphy, unsigned int chan_idx,
 			      struct reg_beacon *reg_beacon)
 {
 	struct ieee80211_supported_band *sband;
 	struct ieee80211_channel *chan;
 	bool channel_changed = false;
 	struct ieee80211_channel chan_before;
-	struct regulatory_request *lr = get_last_request();
+
+	lockdep_assert_wiphy(wiphy);
 
 	sband = wiphy->bands[reg_beacon->chan.band];
 	chan = &sband->channels[chan_idx];
 
 	if (likely(!ieee80211_channel_equal(chan, &reg_beacon->chan)))
-		return;
+		return false;
 
 	if (chan->beacon_found)
-		return;
+		return false;
 
 	chan->beacon_found = true;
 
 	if (!reg_is_world_roaming(wiphy))
-		return;
+		return false;
 
 	if (wiphy->regulatory_flags & REGULATORY_DISABLE_BEACON_HINTS)
-		return;
+		return false;
 
 	chan_before = *chan;
 
@@ -2187,11 +2188,10 @@ static void handle_reg_beacon(struct wiphy *wiphy, unsigned int chan_idx,
 		channel_changed = true;
 	}
 
-	if (channel_changed) {
+	if (channel_changed)
 		nl80211_send_beacon_hint_event(wiphy, &chan_before, chan);
-		if (wiphy->flags & WIPHY_FLAG_CHANNEL_CHANGE_ON_BEACON)
-			reg_call_notifier(wiphy, lr);
-	}
+
+	return channel_changed;
 }
 
 /*
@@ -2203,14 +2203,20 @@ static void wiphy_update_new_beacon(struct wiphy *wiphy,
 {
 	unsigned int i;
 	struct ieee80211_supported_band *sband;
+	bool changed = false;
 
 	if (!wiphy->bands[reg_beacon->chan.band])
 		return;
 
 	sband = wiphy->bands[reg_beacon->chan.band];
 
-	for (i = 0; i < sband->n_channels; i++)
-		handle_reg_beacon(wiphy, i, reg_beacon);
+	scoped_guard(wiphy, wiphy) {
+		for (i = 0; i < sband->n_channels; i++)
+			changed |= handle_reg_beacon(wiphy, i, reg_beacon);
+	}
+
+	if (changed && wiphy->flags & WIPHY_FLAG_CHANNEL_CHANGE_ON_BEACON)
+		reg_call_notifier(wiphy, get_last_request());
 }
 
 /*
@@ -2555,11 +2561,15 @@ static void wiphy_update_regulatory(struct wiphy *wiphy,
 
 	lr->dfs_region = get_cfg80211_regdom()->dfs_region;
 
-	for (band = 0; band < NUM_NL80211_BANDS; band++)
-		handle_band(wiphy, initiator, wiphy->bands[band]);
+	/* the notifier is called below, so ignore beacon hint changes */
+	scoped_guard(wiphy, wiphy) {
+		for (band = 0; band < NUM_NL80211_BANDS; band++)
+			handle_band(wiphy, initiator, wiphy->bands[band]);
+
+		reg_process_beacons(wiphy);
+		reg_process_ht_flags(wiphy);
+	}
 
-	reg_process_beacons(wiphy);
-	reg_process_ht_flags(wiphy);
 	reg_call_notifier(wiphy, lr);
 }
 
@@ -3175,12 +3185,14 @@ static void reg_process_pending_beacon_hints(void)
 {
 	struct cfg80211_registered_device *rdev;
 	struct reg_beacon *pending_beacon, *tmp;
+	LIST_HEAD(pending);
 
 	/* This goes through the _pending_ beacon list */
 	spin_lock_bh(&reg_pending_beacons_lock);
+	list_splice_tail_init(&reg_pending_beacons, &pending);
+	spin_unlock_bh(&reg_pending_beacons_lock);
 
-	list_for_each_entry_safe(pending_beacon, tmp,
-				 &reg_pending_beacons, list) {
+	list_for_each_entry_safe(pending_beacon, tmp, &pending, list) {
 		list_del_init(&pending_beacon->list);
 
 		/* Applies the beacon hint to current wiphys */
@@ -3190,8 +3202,6 @@ static void reg_process_pending_beacon_hints(void)
 		/* Remembers the beacon hint for new wiphys or reg changes */
 		list_add_tail(&pending_beacon->list, &reg_beacon_list);
 	}
-
-	spin_unlock_bh(&reg_pending_beacons_lock);
 }
 
 static void reg_process_self_managed_hint(struct wiphy *wiphy)
@@ -3580,8 +3590,11 @@ static void restore_regulatory_settings(bool reset_user, bool cached)
 	for_each_rdev(rdev) {
 		if (rdev->wiphy.regulatory_flags & REGULATORY_WIPHY_SELF_MANAGED)
 			continue;
-		if (rdev->wiphy.regulatory_flags & REGULATORY_CUSTOM_REG)
+		if (rdev->wiphy.regulatory_flags & REGULATORY_CUSTOM_REG) {
+			guard(wiphy)(&rdev->wiphy);
+
 			restore_custom_reg_settings(&rdev->wiphy);
+		}
 	}
 
 	if (cached && (!is_an_alpha2(alpha2) ||
-- 
2.53.0

