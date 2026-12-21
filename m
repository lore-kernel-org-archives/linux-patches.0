Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874404;
	b=kwOGA9U4Ilev7MPSmpxcU3fHcGHd0PuDwx3TfyoVayVIqMYBjq/7k4dQTLElGI8hSVyf
	 9uzG9BMzarCorYjLkSOKwo2EPdkIMAVn7cZAXhjpigN/pCedLcr16JclSmJ4WxTrwtZMN
	 k28Jod1fvQtxG8/HMA01b1OcKuQauNUusiM6tR72gLxYn2R7P9mr+5gmq6YBoBbkg4XS+
	 tt+xDiH2tZmmF9gMlni+QI5n7hSrZYDv3sXokYInT1ZAyXV//XDht39lWi+LBXBGlZhog
	 vMkShrKyptoC7N8m/YfgLT11Q/S71oqImUvl5KClpmRg6UbdEYf1ojqjli5uwZJDeUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874404;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=9hg0hjKDW+U2BQyihV7VUOPXO94KD91IWpOWkAWYOHM=;
	b=TRIwrBdsbKxXcMZuI7hilG4UXy1Ru62WAj4jFqflXSHe/Ls7nk5rQc438RBkQDX10A2O
	 oiP4Vq/Dk+zJFgrXD5Jvdpd1Yi7XxKkJyWdqfFDmlxGq82U1lYy0AZh2BZ5Dl8PiAv/ch
	 6LR90AsRRw3kM0b+mVeoxL6KKKBR0oRZeOAuZaELS45AFrjHDKUNnyrBi8ABaVj7cew0Y
	 nndUuVvT4GlpUTbblWg3RMcms+Fxolr+x8OYT0UiT5op5810oi2nav9aVBT4VSnTFO+5m
	 CwULPkBLjf7F6jVmAygPkO9buYnJFUYgsz3cs2b8ByHnutSGJrn+D+7jPivGZHCbwKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=er65yGHb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F00C3609F1B3;
	Mon, 21 Dec 2026 17:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=er65yGHb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C18E1F000DE;
	Mon, 21 Dec 2026 17:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874403;
	bh=9hg0hjKDW+U2BQyihV7VUOPXO94KD91IWpOWkAWYOHM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=er65yGHbjlaRG97UUrlLnl+TmGNqluKBAa1Jm7QcY3cs3/qI2MtsauRmPijTKOCsV
	 BraJhafgiVa5ijCI8pjn6PFKsU0hRk15w/cXvLqY+lEfnzAbeZ9YjKvT124C0/eJik
	 abHjUpL+6uFIjtt/sL+X02MpX+cPF++OEsMx/BU3OQRdRZg7vFLhdZkHS9PXzWUNHH
	 10oQzSTM1QjKECy2uzvGJWuW4p6aAyPjKlkOn8aKiSOWQ3yZlvWFvgwUPWApWB3NA2
	 6wL0Zw/0ZCL02Dk3vf3N2RJjMkLaJwv2Ql13oufgvGoUwbhQqcHA5OMp5i37GgBf2I
	 zEnwbTzIHsxgQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Devin Wittmayer <lucid_duck@justthetip.ca>,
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
Subject: [PATCH AUTOSEL 7.3-6.18] wifi: mac80211: fix monitor filter refcount leak
Date: Mon, 21 Dec 2026 11:59:17 -0500
Message-ID: <20261221171316.1184659-642-sashal@kernel.org>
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

From: Devin Wittmayer <lucid_duck@justthetip.ca>

[ Upstream commit feb3a036d1cd7b708969dfc58feed16c51a496dc ]

When bringing a monitor interface up and down again, the
refcount is leaked for active monitor interfaces, so the
hardware filter is never reset.

Move the decrement out so it mirrors the increment.

Signed-off-by: Devin Wittmayer <lucid_duck@justthetip.ca>
Link: https://patch.msgid.link/20260904202817.12564-1-lucid_duck@justthetip.ca
[rewrite commit message better]
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `feb3a036d1cd` to the checked-out **Linux v7.3.6** tree. Every
successful monitor open accounts for its requested filters, but two
monitor configurations skip the matching decrement on stop. That leaves
the driver accepting frame classes after the last requester has closed.
The patch restores the balance with one moved call and applies cleanly.
[Local open path](/home/sasha/linux-cve/net/mac80211/iface.c:1517) ·
[Local stop path](/home/sasha/linux-cve/net/mac80211/iface.c:623) ·
[Hardware test report](https://lore.kernel.org/linux-
wireless/20260904202817.12564-1-lucid_duck@justthetip.ca/)

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `wifi: mac80211`. The verb is `fix`.
  The stated intent is to release a monitor interface’s filter counts
  when it stops.
- **1.2 Record:** The complete committed trailers are `Signed-off-by:
  Devin Wittmayer <lucid_duck@justthetip.ca>`, `Link: https://patch.msgi
  d.link/20260904202817.12564-1-lucid_duck@justthetip.ca`, and `Signed-
  off-by: Johannes Berg <johannes.berg@intel.com>`. Berg also recorded
  that he rewrote the message. The committed text has no `Fixes`,
  `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc`
  trailer.
- **1.3 Record:** The body describes an active monitor going up and down
  and leaving the hardware filter enabled. It identifies the asymmetric
  decrement as the cause. It gives no affected version, crash trace, or
  error message.
- **1.4 Record:** This is an explicit correctness fix. The diff also
  establishes a second affected case beyond the active monitors named in
  the body.

### Phase 2 — Diff and mechanism

- **2.1 Record:** One hunk changes `ieee80211_do_stop()` in
  `net/mac80211/iface.c`, with two insertions and one deletion. The only
  executable change moves `ieee80211_adjust_monitor_flags(sdata, -1)`.
- **2.2 Record:** Before the patch, stop subtracts the interface’s
  contribution only for a passive monitor on hardware that supports
  virtual monitors. Afterward, every monitor stop subtracts it once. The
  `virt_monitors` decrement and the `IEEE80211_CONF_MONITOR` transition
  stay inside their original conditional. [Stop path](/home/sasha/linux-
  cve/net/mac80211/iface.c:623)
- **2.3 Record:** These are per-radio usage counters. Depending on the
  interface flags, the helper adjusts `fif_fcsfail`, `fif_plcpfail`,
  `fif_control`, `fif_pspoll`, `fif_other_bss`, and `tx_mntrs`. A stale
  positive receive count keeps the corresponding filter bit in the
  driver request. A stale positive `tx_mntrs` keeps the TX-monitor
  status path active. [Counter helper](/home/sasha/linux-
  cve/net/mac80211/iface.c:1208) · [Filter
  calculation](/home/sasha/linux-cve/net/mac80211/main.c:37) · [TX
  status](/home/sasha/linux-cve/net/mac80211/status.c:1138)
- **2.4 Record:** The fix is surgical. Both successful monitor-open
  branches reach the same increment. Driver or virtual-monitor creation
  failures return before that increment. Moving the decrement gives each
  successful open a matching stop and preserves contributions from other
  interfaces. [Open path](/home/sasha/linux-
  cve/net/mac80211/iface.c:1517)

### Phase 3 — Git history

- **3.1 Record:** Blame and the introducing diff identify `286e69677065`
  (`wifi: mac80211: Drop cooked monitor support`). It moved the
  decrement under the virtual-monitor condition while leaving the
  increment outside. Tag ancestry places its first mainline release in
  **v6.15**. It is an ancestor of the local `HEAD`.
- **3.2 Record:** The committed message has no `Fixes` tag. Both mailed
  revisions identify `286e69677065`, independently confirming the
  history. The intervening `129860044c61` repaired the total monitor
  count for packet mirroring but left the per-filter decrement under the
  same condition. Both commits are in this checkout. [Original
  submission](https://lore.kernel.org/linux-
  wireless/20260825043754.66918-1-lucid_duck@justthetip.ca/)
- **3.3 Record:** File history also shows later changes to virtual-
  monitor creation and AP-VLAN teardown. The local monitor open and stop
  paths retain the mismatch. The candidate is a standalone patch.
- **3.4 Record:** Wittmayer also authored `2b04d6556964`, which checks
  whether an active monitor has a TX queue in `cfg.c`. That addresses a
  separate failure. The listed mac80211 maintainer is Johannes Berg, who
  signed and committed this fix. [MAINTAINERS](/home/sasha/linux-
  cve/MAINTAINERS:15661)
- **3.5 Record:** No prerequisite is missing. The helper, both monitor
  conditions, and the unconditional increment exist locally. The exact
  candidate passes the application check in Phase 6.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the committed diff to v2 by patch ID.
  It found v1 on August 24 and v2 on September 4, 2026. Berg’s v1 reply
  requested a clearer commit message. V2 supplied hardware measurements
  and retained the same executable change. V2 was the latest revision
  found. The retrieved threads contained no technical NAK or reviewer
  request for stable. [V1 review](https://lore.kernel.org/linux-wireless
  /8019b79321a8c846f5a4232c2f7fed778c0a1cc7.camel@sipsolutions.net/) ·
  [V2](https://lore.kernel.org/linux-
  wireless/20260904202817.12564-1-lucid_duck@justthetip.ca/)
- **4.2 Record:** `b4 dig -w` identified Wittmayer, Berg, Alexander
  Wetzel, Felix Fietkau, `linux-wireless`, `linux-kernel`, and `stable`.
  Berg’s reply documents his participation. The recipient list alone
  establishes no review by the other recipients.
- **4.3 Record:** Wittmayer reported reproducing the imbalance with
  `mac80211_hwsim` in v1. In v2 he reported that counts accumulated
  across cycles on a 7921 USB device before the patch and returned to
  the same baseline afterward. This is one author’s report across
  simulation and hardware. An independent reporter or affected-user
  count was not established. [Simulation
  report](https://lore.kernel.org/linux-
  wireless/20260825043754.66918-1-lucid_duck@justthetip.ca/) · [Hardware
  measurements](https://lore.kernel.org/linux-
  wireless/20260904202817.12564-1-lucid_duck@justthetip.ca/)
- **4.4 Record:** V1 and v2 are revisions of one patch. Neither requires
  a companion change.
- **4.5 Record:** The author explicitly copied stable on the mailed
  submissions. A stable-list search returned v2. I found no separate
  stable-maintainer objection or nomination in the retrieved results.

### Phase 5 — Call paths and reachability

- **5.1 Record:** `ieee80211_do_stop()` is the only modified function.
  It calls the existing accounting helper at a different scope.
- **5.2 Record:** Its three direct callers are `ieee80211_stop()`,
  `ieee80211_runtime_change_iftype()`, and `ieee80211_sdata_stop()`. The
  monitor netdevice uses `ieee80211_stop()` under the wiphy lock.
  Runtime type change rejects an existing monitor, and the checked
  `sdata_stop` callers handle P2P-device or NAN operations. [Monitor
  netdevice operations](/home/sasha/linux-cve/net/mac80211/iface.c:1008)
  · [Stop callback](/home/sasha/linux-cve/net/mac80211/iface.c:847) ·
  [Type-change restrictions](/home/sasha/linux-
  cve/net/mac80211/iface.c:2020)
- **5.3 Record:** When another interface remains open on a running
  radio, normal teardown calls `ieee80211_configure_filter()`, which
  translates the counters into flags and invokes the driver. When the
  last interface closes, teardown stops the device and returns before
  reprogramming it. The accounting decrement belongs before either
  outcome. [Teardown](/home/sasha/linux-cve/net/mac80211/iface.c:775) ·
  [Driver callback](/home/sasha/linux-cve/net/mac80211/driver-ops.h:200)
- **5.4 Record:** A userspace link-state request reaches
  `netif_change_flags()`, then the netdevice open or close path, then
  the mac80211 monitor callbacks. The rtnetlink operation requires
  `CAP_NET_ADMIN` in the applicable namespace. [Link
  flags](/home/sasha/linux-cve/net/core/rtnetlink.c:3275) · [Capability
  check](/home/sasha/linux-cve/net/core/rtnetlink.c:7068) · [Open/close
  dispatch](/home/sasha/linux-cve/net/core/dev.c:9891)
- **5.5 Record:** The other filter-update path,
  `ieee80211_set_mon_options()`, already subtracts the old flags and
  adds the new ones when a running monitor changes options. The call-
  site search isolates the imbalance to open and stop. [Live flag
  changes](/home/sasha/linux-cve/net/mac80211/cfg.c:145)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The local increment is unconditional at line 1542, and
  the decrement is conditional at line 635.
  [Increment](/home/sasha/linux-cve/net/mac80211/iface.c:1542) ·
  [Decrement](/home/sasha/linux-cve/net/mac80211/iface.c:635)
- **6.2 Record:** `git apply --check --verbose` accepted the exact
  upstream diff at line 632 with a two-line offset. The offset comes
  from adjacent AP-VLAN teardown code. No backport edit is needed.
- **6.3 Record:** The file history, helper call sites, and current
  function bodies show no equivalent correction. The earlier total-
  monitor fix leaves the individual filter counts exposed.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT.** This is the shared mac80211 wireless
  stack. `CONFIG_MAC80211` builds `iface.o`, so the affected population
  is users of mac80211 monitor interfaces on qualifying hardware.
  [Kconfig](/home/sasha/linux-cve/net/mac80211/Kconfig:2) · [Build
  rules](/home/sasha/linux-cve/net/mac80211/Makefile:2)
- **7.2 Record:** The subsystem is active. The last 20 local
  `net/mac80211` history entries include beacon, encryption, radiotap,
  mesh, and teardown fixes. Blame dates this particular regression to
  the cooked-monitor change.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected configurations are active monitors and
  any monitor on a driver advertising `NO_VIRTUAL_MONITOR`. The latter
  is a real hardware configuration, including ath12k. [Driver
  flag](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath12k/mac.c:14912)
- **8.2 Record:** One successful open and stop leaves one unmatched
  contribution for each counter that monitor incremented. Repetition
  accumulates it. The trigger is deterministic and administrator-
  reachable. The earlier `mac80211_hwsim` report and the 7921 USB
  measurements corroborate it.
- **8.3 Record:** **MEDIUM severity.** Receive filtering stays broader
  than requested. For example, the local MT7921 driver maps failed-FCS,
  control, and other-BSS requests into its firmware receive-filter
  command. The verified impact is persistent incorrect filtering and
  unnecessary TX-monitor processing where `tx_mntrs` was incremented. I
  found no evidence of a crash, corruption, or privilege escalation from
  this defect. [MT7921 filter programming](/home/sasha/linux-
  cve/drivers/net/wireless/mediatek/mt76/mt7921/main.c:666)
- **8.4 Record:** **Clear benefit, very low regression risk.** The patch
  restores the prior filter baseline after ordinary interface use. It
  moves one accounting call within teardown, uses the existing lock
  context, and preserves virtual-monitor-specific transitions.

### Phase 9 — Stable decision

- **9.1 Record:** Backport evidence includes a verified local
  regression, a driver-visible effect, before-and-after hardware
  measurements, and a clean application. The limiting factors are the
  monitor-specific exposure and moderate severity. I did not boot a
  patched v7.3.6 kernel or independently measure traffic volume on
  hardware.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Matching open/stop accounting,
  author hardware test, and isolated local counter check |
  | Fixes a real user-affecting bug | PASS | Filter requests outlive the
  interface that made them |
  | Important issue | PASS | Repeatable, persistent hardware-filter
  misconfiguration |
  | Small and contained | PASS | One function, +2/−1, one executable
  call moved |
  | No new features or APIs | PASS | Existing helper and interface
  semantics |
  | Applies to this checkout | PASS | Exact patch passed `git apply
  --check` |

- **9.3 Record:** No exception category is needed. This is an ordinary
  regression fix.
- **9.4 Record:** The local tree contains the faulty accounting, and the
  candidate corrects it without a prerequisite or adaptation.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, Makefile, `HEAD`, and release tag.
The matching project directory had no memory index. Path-limited subject
searches found the upstream object on `origin/master`. `git show`
verified its author, body, trailers, and diff. |
| 2 | Compared the preimage and postimage blobs, checked `--numstat`,
and read both local lifecycle branches, the counter helper, and filter
consumers. Confirmed one moved call and the two affected monitor
configurations. |
| 3 | Blamed the open and stop lines, inspected `286e69677065` and
`129860044c61`, and tested ancestry against `HEAD` and release tags. The
introducing commit is absent from v6.14 and present by v6.15-rc1. Scoped
file, author, and helper-name history searches and `MAINTAINERS`
established the related changes and maintainer. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, fetched the v1 mailbox, and
read both revisions and Berg’s reply. Direct web access to lore failed,
including HTTP 403 on archive searches. A configured b4 archive search
succeeded and returned the two submissions and the v1 reply. The stable-
list query returned v2. |
| 5 | Semcode was unavailable. `git grep`, `rg`, and direct source reads
verified all three stop callers, the monitor callbacks, the privilege
check, the live flag-change path, the driver callback, and the TX-status
consumer. |
| 6 | Compared the upstream parent with local `HEAD`, checked path-
limited history for equivalent fixes, and dry-ran the exact diff. The
hunk applied with a two-line offset. `git diff --exit-code HEAD --
net/mac80211/iface.c` confirmed the checkout file matched `HEAD`. |
| 7 | Checked mac80211 Kconfig, Kbuild, `MAINTAINERS`, and the last 20
subsystem history entries. |
| 8 | Checked the ath12k capability flag and MT7921 firmware filter
programming. Compiled an isolated userspace check using the local helper
and open/stop accounting code with successful driver calls stubbed.
Across two cycles and 128 flag/capability combinations, **93** left
counters above baseline before the patch and **0** did afterward. This
tested accounting only. |
| 9 | Read the checkout’s stable rules and evaluated all six criteria.
Full-kernel runtime behavior on this exact checkout, deployment
prevalence, and independent hardware measurements remain unverified. |

**YES**

 net/mac80211/iface.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/iface.c b/net/mac80211/iface.c
index 824d570403240..537e6d8ae967d 100644
--- a/net/mac80211/iface.c
+++ b/net/mac80211/iface.c
@@ -664,8 +664,9 @@ static void ieee80211_do_stop(struct ieee80211_sub_if_data *sdata, bool going_do
 				hw_reconf_flags |= IEEE80211_CONF_CHANGE_MONITOR;
 			}
 
-			ieee80211_adjust_monitor_flags(sdata, -1);
 		}
+
+		ieee80211_adjust_monitor_flags(sdata, -1);
 		break;
 	case NL80211_IFTYPE_NAN:
 		/* Check if any open NAN_DATA interfaces */
-- 
2.53.0

