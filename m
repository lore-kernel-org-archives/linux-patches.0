Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874960;
	b=N9GrtXFuirqyxCmwhCOlAeHpMV9Rel2GE+4/t15vDSgh20TXOLtYzUINMyQX3+BW2U1e
	 NmYg1lsi2I40VISgq+YvXqW+qMe8mGwmYEEQ3TlZnYlQPW/4TERB7gwVqipqP/oJRKjRo
	 +XlKx5fPWZXrQhd+lO4E/9BiGmp7WVRgbjXej/rYgvxh66fEpe6qcMKOPg61yo8ZF2h62
	 KOIS9nhAzozl3ZkzMYdC6/qpjafEqcGCmXcSD0HEGFxEHuwp7m/S390/6+j7tyW/cRjpv
	 9M8MDkLlet7BB18U7j6eZneqe/Fi8p3WNTwAMG+IDaxiEhHQNsyh/nRoE1SFSHbtIjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874960;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=U4py85O3oFIFDV6gIlokst4cT9pDgFNzLSYhwLovwSA=;
	b=VTLzjlbbVlPYt6lb25kur0ebQojNBwoKMSBtHHtYRbZ85xXm2pgA+c0mr6NJwM6GsCD6
	 vHf16pAZeBHnsXMnWvJ17uRd8b9HwwROAHDghI37r7aVbU2kFd9yHVmo/ijsb7PVj2sMw
	 wt5znFx/ADiFWdNZkCKkvdw/hU3gNpfZOLtdhFxjhBG+3D9MVJQGjg/5R/BjRbcnL2npN
	 EpZd2b1myNil3rTepr/ubkScRxRp7BPgQ8LlXkynYthy3AFwDS4FpsdGUcVngnSYqR7Of
	 X5MIXkULeVpvh6ZQ1JUXgZPbrx2nmLosqW96w++UDC8pvejD/jCWP+NnvFPaZH/loEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kI3wVE11;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B856560C4A45;
	Mon, 21 Dec 2026 17:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kI3wVE11
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED82C1F000D9;
	Mon, 21 Dec 2026 17:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874960;
	bh=U4py85O3oFIFDV6gIlokst4cT9pDgFNzLSYhwLovwSA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kI3wVE11VLttH34Md5EoMGFnPlEpHybCT46DBI3v0x2mIKDLLD+mnnFgUPp/ZBdhU
	 kd/uIGiGaE3cXgXstP9G+gQHPoY43lpPT+LeF79Oboj8jcIn8M2Hv2OozFkKBbABjf
	 KcsxXf17YmN2MeC3d7cKofrAnLFgx1qd4MqB5hL7OKzQSi/a4D9lx5lMOpH+mk8ybm
	 yLYX5CrUVM4023dRQjKmaqmz1EkeYxsBhKPculQrxr5tj+fe9IsgbCRJOkYM5KDzhs
	 ius7jhVyfah3idfBTm/GDNWsCMtLy//yvAiK3v1LIHDeYQFQvnomvTIaKEiLVbBb/P
	 G9IRccaehPyrw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Eduard Zateev <hackerowskiy@gmail.com>,
	syzbot+d0a52209bddfa0948065@syzkaller.appspotmail.com,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	johannes@sipsolutions.net,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: cfg80211: validate WEXT station BSSID
Date: Mon, 21 Dec 2026 12:04:36 -0500
Message-ID: <20261221171316.1184659-961-sashal@kernel.org>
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

From: Eduard Zateev <hackerowskiy@gmail.com>

[ Upstream commit 2531f6539d2f844f24fdfad6eea1361af68b3359 ]

WEXT IBSS and managed mode store the BSSID in the same
wdev->wext.bssid buffer. cfg80211_ibss_wext_siwap() keeps a pointer to
that buffer in wext.ibss.bssid. After changing to station mode,
cfg80211_mgd_wext_siwap() accepts a multicast AP address and copies it
to the buffer. Switching back to IBSS then follows that pointer and
uses the multicast address as a fixed BSSID.

mac80211 can create a beacon with that address, but cfg80211_get_bss()
rejects it, causing WARN_ON(!bss) in cfg80211_ibss_joined() after the
join has been reported.

Reject invalid station BSSIDs before copying them. A mac80211_hwsim WEXT
ioctl test reproduces the reported BSSID and warning; the original
syzbot report has no reproducer.

Reported-by: syzbot+d0a52209bddfa0948065@syzkaller.appspotmail.com
Link: https://syzkaller.appspot.com/bug?extid=d0a52209bddfa0948065
Signed-off-by: Eduard Zateev <hackerowskiy@gmail.com>
Link: https://patch.msgid.link/20261007142855.1472524-1-hackerowskiy@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `2531f6539d2f` to the checked-out v7.3.6 tree.** The local
code accepts an invalid station BSSID into storage shared with ad-hoc
mode. mac80211 can then mark an ad-hoc network joined and turn carrier
on, while cfg80211 warns and drops the join notification. The three-line
guard prevents the invalid write, preserves automatic address selection,
and applies cleanly. [Station setter](/home/sasha/linux-
cve/net/wireless/wext-sme.c:228) · [mac80211 join](/home/sasha/linux-
cve/net/mac80211/ibss.c:365) · [cfg80211 warning](/home/sasha/linux-
cve/net/wireless/ibss.c:70)

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `wifi: cfg80211`. The action is
  “validate.” The patch checks a fixed BSSID supplied through the WEXT
  station interface.
- **1.2 Record:** The complete recorded trailers are below. The commit
  has one reporter and no `Fixes`, `Tested-by`, `Reviewed-by`, `Acked-
  by`, or stable `Cc` trailer.

  | Trailer | Value |
  |---|---|
  | `Reported-by` |
  `syzbot+d0a52209bddfa0948065@syzkaller.appspotmail.com` |
  | `Link` | [syzbot
  report](https://syzkaller.appspot.com/bug?extid=d0a52209bddfa0948065)
  |
  | `Signed-off-by` | `Eduard Zateev <hackerowskiy@gmail.com>` |
  | `Link` | [Original patch submission](https://patch.msgid.link/202610
  07142855.1472524-1-hackerowskiy@gmail.com) |
  | `Signed-off-by` | `Johannes Berg <johannes.berg@intel.com>` |

- **1.3 Record:** The author identifies a shared buffer as the root
  cause. The station setter can overwrite an address previously
  validated by the IBSS setter. The body reports a `mac80211_hwsim` test
  that reproduced the BSSID and warning. It names no affected release.
  [Author’s submission](https://lists.openwall.net/linux-
  kernel/2026/10/07/1264)
- **1.4 Record:** This is an explicit correctness fix. The message
  identifies both the invalid state and the resulting `WARN_ON(!bss)`.

### Phase 2 — Diff analysis

- **2.1 Record:** One file, `net/wireless/wext-sme.c`, one function,
  `cfg80211_mgd_wext_siwap()`, and one hunk. The diff adds three lines,
  including a blank line, and removes zero.
- **2.2 Record:** Before the patch, a non-broadcast multicast address
  could pass the automatic-mode check, reach disconnect handling, and be
  copied. The new guard returns `-EINVAL` before those side effects.
  All-zero and broadcast requests have already become `NULL` at that
  point. Valid unicast addresses continue through the existing path.
  [Setter](/home/sasha/linux-cve/net/wireless/wext-sme.c:244) · [Address
  predicate](/home/sasha/linux-cve/include/linux/etherdevice.h:233)
- **2.3 Record:** The bug is missing input validation on one writer of
  shared state. `wext.ibss.bssid` can still point to `wext.bssid` when
  the station setter changes its contents. [IBSS
  assignment](/home/sasha/linux-cve/net/wireless/ibss.c:469) · [Shared
  storage](/home/sasha/linux-cve/include/net/cfg80211.h:7296)
- **2.4 Record:** Regression risk is low. The guard uses the same
  predicate, sentinel handling, and error code as the existing IBSS
  setter. An isolated test of the patched station setter passed all
  1,536 address and connection-state combinations. [Existing IBSS
  guard](/home/sasha/linux-cve/net/wireless/ibss.c:446)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the unchecked station write to
  `f21293549f60` (“cfg80211: managed mode wext compatibility”). The
  earlier `cbe8fa9c5e88` established the IBSS pointer to the shared
  buffer. Ancestry checks place the station write’s first mainline
  release at v2.6.32 and confirm it is in local `HEAD`. That dates the
  write. The current warning location comes from the later
  `708f9d43d6a2`.
- **3.2 Record:** There is no `Fixes` trailer to follow. Inspection of
  `f21293549f60` independently confirmed that it added both sentinel
  handling and the unchecked copy.
- **3.3 Record:** Local file history includes `a2f5286ca4f3`, which
  validates information elements in another WEXT setter, and
  `f42d22d3f796`, which changes locking syntax. The candidate changes
  neither mechanism. The matching submission is a standalone patch.
- **3.4 Record:** The path-limited author search found this candidate as
  Eduard Zateev’s only `net/wireless` result through the upstream
  commit, and found none in local `HEAD`. `MAINTAINERS` lists Johannes
  Berg, the committer and second signatory, as cfg80211 maintainer.
  [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:112)
- **3.5 Record:** No prerequisite was identified. The local file already
  includes the Ethernet helper header, uses the required data
  structures, and is byte-identical to the candidate’s parent version.

### Phase 4 — Mailing list and bug report

- **4.1 Record:** `b4 dig` matched the submission by patch ID. `b4 dig
  -a` found one revision, v1, dated October 7, 2026. The archived thread
  contained only the submission, with no reviewer objection, revision
  request, or stable nomination. [Patch thread](https://lore.kernel.org/
  all/20261007142855.1472524-1-hackerowskiy@gmail.com/)
- **4.2 Record:** `b4 dig -w` confirmed Johannes Berg, linux-wireless,
  linux-kernel, the author, and syzbot were included. Berg signed and
  committed the patch. The record establishes maintainer involvement
  without a separate review or test attestation.
- **4.3 Record:** Syzbot recorded one occurrence on commit
  `7b12c538697f`. The trace shows IBSS creation with a multicast BSSID
  followed by the warning at `net/wireless/ibss.c:72`. The original
  report explicitly says it had no reproducer. The author separately
  reports reproducing the symptom with hwsim. The number of affected
  production users is unknown. [Syzbot report and
  trace](https://syzkaller.appspot.com/bug?extid=d0a52209bddfa0948065) ·
  [Author’s test account](https://lists.openwall.net/linux-
  kernel/2026/10/07/1264)
- **4.4 Record:** The revision lookup and author/subject archive search
  found one unnumbered patch. Neither the posting nor the diff
  identifies a companion patch.
- **4.5 Record:** Stable-list searches by subject, syzbot ID, and
  warning title found no specific discussion. A broader search returned
  12 release announcements or replies without a match for the candidate
  subject, reporter ID, or station setter. No stable-specific objection
  or nomination was found in those results.

### Phase 5 — Code semantics

- **5.1 Record:** `cfg80211_mgd_wext_siwap()` is the sole modified
  function.
- **5.2 Record:** Its direct caller is the station branch of
  `cfg80211_wext_siwap()`, registered for `SIOCSIWAP`. It runs in the
  userspace ioctl path under RTNL and the wiphy lock.
  [Dispatch](/home/sasha/linux-cve/net/wireless/wext-core.c:999) ·
  [Caller](/home/sasha/linux-cve/net/wireless/wext-compat.c:1360)
- **5.3 Record:** The setter checks the address, can call
  `cfg80211_disconnect()`, updates the cached BSSID, and calls
  `cfg80211_mgd_wext_connect()`. The added return precedes all three
  side effects. [Setter body](/home/sasha/linux-cve/net/wireless/wext-
  sme.c:248)
- **5.4 Record:** The mode-change path preserves the separate WEXT BSSID
  storage. WEXT IBSS join passes its saved parameters to the driver.
  mac80211 uses the fixed address, builds its beacon, marks the
  interface joined, and calls `cfg80211_ibss_joined()`. The BSS lookup
  skips entries with an invalid address. The resulting early return
  precedes allocation and queuing of `EVENT_IBSS_JOINED`, which explains
  the lost notification. [Mode change](/home/sasha/linux-
  cve/net/wireless/util.c:1275) · [IBSS join
  parameters](/home/sasha/linux-cve/net/wireless/ibss.c:283) · [Lookup
  filter](/home/sasha/linux-cve/net/wireless/scan.c:1667) · [Event
  handling](/home/sasha/linux-cve/net/wireless/ibss.c:70)
- **5.5 Record:** Both the sibling WEXT IBSS setter and the nl80211 IBSS
  join path validate fixed BSSIDs with `is_valid_ether_addr()`. They
  provide local precedent for the station check.
  [WEXT](/home/sasha/linux-cve/net/wireless/ibss.c:450) ·
  [nl80211](/home/sasha/linux-cve/net/wireless/nl80211.c:13594)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The Makefile confirms 7.3.6. The unchecked station
  write, shared IBSS pointer, lookup filter, and warning are all
  present.
- **6.2 Record:** The target file and upstream parent both have blob ID
  `b5914f3658db46c9f96875ed798e281a7b74f043`. `git apply --check
  --verbose` succeeded against the checkout. No backport adjustment is
  needed.
- **6.3 Record:** `74f8274103b7` added the sibling IBSS setter’s guard.
  `708f9d43d6a2` moved the BSS lookup and warning into the join-
  reporting function. Both are local ancestors, and inspection confirms
  the station setter still permits the invalid write.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT**, with config-specific exposure. This is
  cfg80211’s compatibility interface for Wireless Extensions.
  `CONFIG_CFG80211_WEXT` controls compilation of `wext-sme.o`.
  [Kconfig](/home/sasha/linux-cve/net/wireless/Kconfig:187) ·
  [Makefile](/home/sasha/linux-cve/net/wireless/Makefile:14)
- **7.2 Record:** The last 20 local `net/wireless` commits show active
  maintenance, including BSS ownership and input-validation fixes. File
  history and blame establish that this particular station write is
  longstanding.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of cfg80211 WEXT on
  interfaces supporting station and ad-hoc operation. The WEXT
  dispatcher also excludes wiphys advertising MLO support. [Handler
  selection](/home/sasha/linux-cve/net/wireless/wext-core.c:696)
- **8.2 Record:** The failure requires an invalid fixed address and
  reuse of cached state across modes. The WEXT set operation requires
  `CAP_NET_ADMIN` in the initial user namespace. The evidence
  establishes privileged local reachability. Field frequency is unknown.
  [Permission check](/home/sasha/linux-cve/net/wireless/wext-core.c:988)
  · [Capability implementation](/home/sasha/linux-
  cve/kernel/capability.c:413)
- **8.3 Record:** **MEDIUM.** The observed failure is a kernel warning.
  The verified functional consequence is that cfg80211 drops join
  completion after mac80211 has marked the interface joined. The report
  establishes neither memory corruption nor a system-wide hang.
- **8.4 Record:** **Moderate benefit, low risk.** The patch fixes a
  demonstrable failure in a limited path. Its only new rejection is a
  non-broadcast multicast address supplied as a fixed station BSSID. It
  also rejects that input before disturbing an existing connection.

### Phase 9 — Stable decision

- **9.1 Record:** The case for backporting rests on the observed
  warning, lost join event, matching validation in sibling code, passing
  setter tests, and exact local source match. The limiting factors are
  the privileged legacy interface and unknown field incidence. A full
  patched-kernel hwsim run and independent end-to-end test attestation
  remain unverified.
- **9.2 Record:** Assessment against the [local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9):

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Existing IBSS validation
  matches. The isolated patched setter passed all 1,536 cases. |
  | Fixes a real bug | PASS | Syzbot captured the warning and the author
  reproduced the symptom. |
  | Important issue | PASS | The warning accompanies a lost join event
  and inconsistent join state. |
  | Small and contained | PASS | Three added lines in one function. |
  | No new feature or API | PASS | The existing setter returns its
  existing invalid-input error for an invalid fixed address. |
  | Applies to this tree | PASS | Identical parent blob and successful
  `git apply --check`. |

- **9.3 Record:** No exception category is needed. This qualifies as an
  ordinary bug fix.
- **9.4 Record:** The verified functional benefit and low regression
  risk support taking the patch unchanged on v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited upstream history. `git
show` confirmed the author, committer, body, and all five trailers. |
| 2 | `git show --numstat`, the unified diff, and `git show --check`
confirmed the single three-line hunk. Read the Ethernet predicate and
sibling setter. Compiled the patched setter with the checkout’s address
helpers and stubbed connection calls. All 1,536 combinations passed
checks of return value, buffer contents, pointer state, and connection-
call counts. |
| 3 | Ran line-limited blame on both writers, inspected the originating
and related commits, checked release and `HEAD` ancestry, and searched
path-limited file, function, and author history. Checked the author and
committer against `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. Read the patch and reporter
threads from lore’s compressed mailboxes and checked the syzbot
dashboard. Direct lore HTML requests returned HTTP 403, so I used the
mailbox and public-inbox search interfaces for the thread and stable-
list checks. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and direct source
inspection to trace ioctl dispatch, mode cleanup, both BSSID writers,
the driver join, lookup, and event delivery. Compared the sibling WEXT
and nl80211 guards. |
| 6 | Checked the tag, Makefile, `HEAD`, worktree file, blob IDs,
ancestry, related-fix history, and patch applicability. The initial
sandbox launcher failed because `/tmp` had exhausted its inodes. The
checkout checks completed on retry. |
| 7 | Read the cfg80211 maintainer entry, Kconfig, object selection, and
last 20 subsystem commits. |
| 8 | Checked WEXT device eligibility, set-command permissions, the
namespace used by `capable()`, and the order of driver state changes and
cfg80211 event queuing against the reported stack. |
| 9 | Read the local stable rules and checked each criterion against the
preceding evidence. Full-system post-fix testing and production
incidence remain unverified. |

**YES**

 net/wireless/wext-sme.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/wireless/wext-sme.c b/net/wireless/wext-sme.c
index b5914f3658db4..3db73a0765c9b 100644
--- a/net/wireless/wext-sme.c
+++ b/net/wireless/wext-sme.c
@@ -245,6 +245,9 @@ int cfg80211_mgd_wext_siwap(struct net_device *dev,
 	if (is_zero_ether_addr(bssid) || is_broadcast_ether_addr(bssid))
 		bssid = NULL;
 
+	if (bssid && !is_valid_ether_addr(bssid))
+		return -EINVAL;
+
 	if (wdev->conn) {
 		/* both automatic */
 		if (!bssid && !wdev->wext.connect.bssid)
-- 
2.53.0

