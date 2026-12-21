Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874476;
	b=vr9gYJC2s5RJg6SBz7eGa2Vp5r+yhc83LCXmFkKPlHrBqXnQ/NgvQSnABki0ZiEJUggs
	 6lChmtr4t4WYK0cA/QxkAhpD7jSvTHz/Z1psDeDbP6zDAoknkwQskQb++sv3CEOMqPoMY
	 HKJAkv/VzQe+kphe/e2PpHudxpLtn/13+m4rvst9gPIA2P6MRLT7Dp/pnCYZ3Mdh8INkr
	 c7pyNy880S+ThXXuvhWoachKT4HdMLSadXdDKmUU+JJW/7hHi04kISVIzkg8/x6GTuhxU
	 Pd3W4aLcn7Cm/OZUi/xAp4EMyN8YdQ2vb4LoIvgSHWJSQrBuBzVI7Mvlrg7JmHQvnVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874476;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=SRXBS8AGOPdC2soJvYpME7MhryK8Hz+HFo8r/b3VHUg=;
	b=rqQjRHBI1UKu9F/De+NJScyJUpwAqfDdm9/K7HNWj5fssesnXBvY2lsW9wWw9HPMY0as
	 mUqIdoKAaByE2E/AUgM5XTncHm2OGcTkJPPvNYIOzmmtafso+D7vFa5n7bgyIX8wFtM/y
	 FiJhzkxU3WlLQs2GU4YJ4NsU+6yfJjxN2TWHCpO+5cewxqbjC1y+97yZyuiDG2Os1gNGl
	 Mg/jJ2dVQA6K03tVs4iGbXWulg6zonFNam1zimHeU6gk3nn9NWO2V8/XC3HuvrjgkJ/Fv
	 rBh3r9iabMSDY9Xl8T+bnVXRXBKpunuXlGrCGLANTpGNN+IHYfyides+exSSOn/oH8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYEOKAy3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F10611D7C8;
	Mon, 21 Dec 2026 17:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYEOKAy3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2BD81F000D9;
	Mon, 21 Dec 2026 17:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874476;
	bh=SRXBS8AGOPdC2soJvYpME7MhryK8Hz+HFo8r/b3VHUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KYEOKAy3NYgNbV7Z9CYiSKrl5vrxmxZBMB1IMtb2u4HwA90Ey/Zv6s8JQprsOZKsT
	 lEr004fh7So6w1TmRvXJFY3OI4tCYL0dA6iIzmMIelFnpVwRgBiaPeov3U9kJWkldX
	 Wao3jHWDblED7cvyeBqw0+XxjXMYLKVqujAJnePhpwl5fpI5aZq/PpTWYS653eWuWw
	 MCV7HzNTV3IpMHMw7wUzvDGzn8vlqDJKUtI0diGXH/UTyIg+eDwBFAp32yZ8tUva7D
	 CXroEnYuklPRCLyQNNKdQwtz/iyB2vHuBehOj0byUYTpG67ILk8SMxGj7ux1PhS9Mw
	 QbxKsm0AoI8cg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Andrei-Alexandru Bleortu <me@andrei-z.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: mac80211: keep the BSS color while a color change is pending
Date: Mon, 21 Dec 2026 12:00:02 -0500
Message-ID: <20261221171316.1184659-687-sashal@kernel.org>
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

From: Andrei-Alexandru Bleortu <me@andrei-z.com>

[ Upstream commit cd9c0566b5b3ccff979b47dbb4abc9e4ad1ada30 ]

When a BSS color change starts, mac80211 tells the driver that the BSS
color is disabled, as the Beacon frames say during the countdown, but it
also sets the color to 0. While the BSS Color Disabled subfield is 1, an
HE STA shall keep using its nonzero color, the one it used before, in the
BSS_COLOR of the HE PPDUs it transmits (IEEE Std 802.11-2024, 26.11.4),
and a driver can only do so if it still knows the color.

Keep the current color and only clear enabled.

Assisted-by: LLM
Signed-off-by: Andrei-Alexandru Bleortu <me@andrei-z.com>
Link: https://patch.msgid.link/e696e399eee2f42c2907c45c85aa894705bee1bf.1791111135.git.me@andrei-z.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `cd9c0566b5b3` to the checked-out Linux `v7.3.6` tree.**
During a BSS color-change countdown, this tree overwrites the access
point’s current color with zero before notifying the driver. The patch
preserves the current color while clearing the enabled flag. That
changes a real firmware input on supported MediaTek access points. The
upstream patch applies cleanly, and the patched `cfg.c` compiled against
the local kernel configuration. [Faulty call](/home/sasha/linux-
cve/net/mac80211/cfg.c:5801) · [MT7915 firmware
command](/home/sasha/linux-
cve/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c:4079) · [MT7996
firmware command](/home/sasha/linux-
cve/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c:5065)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `wifi: mac80211`. Action verb `keep`. Preserve
the current BSS color while a change is pending. |
| 1.2 Tags | `Assisted-by: LLM` · `Signed-off-by: Andrei-Alexandru
Bleortu <me@andrei-z.com>` · `Link:` to the [original submission](https:
//patch.msgid.link/e696e399eee2f42c2907c45c85aa894705bee1bf.1791111135.g
it.me@andrei-z.com) · `Signed-off-by: Johannes Berg
<johannes.berg@intel.com>`. These are all four trailers. |
| 1.3 Body | The author cites IEEE 802.11-2024 §26.11.4: the AP
continues transmitting its previous nonzero color in HE PPDUs during the
disabled interval. mac80211 discards the value the driver needs to do
that. The message gives no affected kernel version, crash trace, or
observed client outage. [Submitted
patch](https://lists.openwall.net/linux-kernel/2026/10/04/400) |
| 1.4 Hidden fix | The subject uses “keep,” but the body identifies a
specific state-transition bug. The diff corrects the value delivered to
drivers during that transition. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `net/mac80211/cfg.c`, one hunk in
`ieee80211_color_change()`, three lines added and one removed. One call
argument changes. |
| 2.2 Before and after | On the `if (changed)` branch, the helper
previously received `(color = 0, enabled = 0)`. It now receives `(color
= link_conf->he_bss_color.color, enabled = 0)`. The requested
replacement color is already stored separately in `color_change_color`.
Successful finalization publishes that value with `enabled = 1`.
[Start](/home/sasha/linux-cve/net/mac80211/cfg.c:5795) ·
[Finalization](/home/sasha/linux-cve/net/mac80211/cfg.c:5645) |
| 2.3 Mechanism | A logic error conflates the color value with its
enable flag. The notification helper writes both arguments into the link
configuration, sets `BSS_CHANGED_HE_BSS_COLOR`, and also propagates the
values to matching nontransmitting BSS profiles. [Notification
helper](/home/sasha/linux-cve/net/mac80211/cfg.c:5598) |
| 2.4 Quality | The replacement reads the same link configuration the
helper updates, under the existing wiphy lock. The change is confined to
the pending notification. Regression risk is low and concentrated in how
drivers consume a nonzero color together with a cleared enable flag. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | Blame attributes the current call to
`414e736c3db0`, which converted color changes to per-link handling. The
original implementation, `5f9404abdf2a` (“mac80211: add support for BSS
color change”), already passed `(0, 0)`. Ancestry checks place its first
mainline release at **v5.15** and confirm it is in local `HEAD`. |
| 3.2 `Fixes:` target | No `Fixes:` trailer. The introducing diff
independently establishes the origin. |
| 3.3 Related history | `eb87d3e08992` added notification of
nontransmitting BSS profiles. `414e736c3db0` added per-link handling.
`f600832794c9` reworked transmitting-profile lookup. The zero argument
survived these changes. The submitted candidate was patch 2/2. |
| 3.4 Author | The path-limited author search found this candidate
through its upstream commit and no earlier mac80211 commit by Andrei-
Alexandru Bleortu in that history. The listed mac80211 maintainer,
Johannes Berg, committed and signed it. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:15661) |
| 3.5 Prerequisites | The local tree has the helper, the per-link
configuration, and both color fields. The candidate references no symbol
introduced by patch 1. Its standalone application and compilation were
verified. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` found the October 4 submission by
author and subject after its patch-ID query returned a server error. `b4
dig -a` identified one revision of this color patch. The posted version
included a three-line explanatory comment omitted from the commit. The
functional edit matches. The retrieved thread contained no objection,
requested revision, or stable nomination for patch 2. [Original submissi
on](https://patch.msgid.link/e696e399eee2f42c2907c45c85aa894705bee1bf.17
91111135.git.me@andrei-z.com) |
| 4.2 Recipients | `b4 dig -w` identified Johannes Berg, Felix Fietkau,
`linux-wireless`, `linux-kernel`, and the author. Berg’s maintainer
sign-off is recorded. The commit carries no formal `Reviewed-by` or
`Tested-by` trailer. |
| 4.3 Report and testing | The link is a patch submission. The cover
letter reports that the series ran with the companion ath11k changes on
the QCN9074 and IPQ5018 radios of two U6 Enterprise APs. The companion
color patch specifically records testing on QCN9074. I found no
independent user report or over-the-air capture establishing client
impact. [Author’s hardware report](https://lore-
kernel.gnuweeb.org/linux-
wireless/cover.1791111135.1.git.me%40andrei-z.com/) · [ath11k test
record](https://lore-kernel.gnuweeb.org/ath11k/c180e6f0f96e4d27d96130aae
f7d7d363b67e549.1791111136.git.me%40andrei-z.com/) |
| 4.4 Series context | Patch 1 adds a station airtime-weight operation.
The later discussion of its rejection concerns that operation. The
separate ath11k color patch fixes a second place that discards the color
when building `WMI_VDEV_PARAM_BSS_COLOR`. Local ath11k needs that driver
change for the transmit parameter to retain the color. Local MT7915 and
MT7996 already encode color and enable separately. [ath11k
submission](https://lkml.iu.edu/2610.0/06818.html) · [Local ath11k
code](/home/sasha/linux-cve/drivers/net/wireless/ath/ath11k/mac.c:3815)
|
| 4.5 Stable discussion | The stable archive’s mbox search returned “No
results found” for both the exact subject and a query pairing “BSS Color
Disabled” with “countdown.” I found no stable-specific nomination or
objection in those searches. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function | `ieee80211_color_change()` is the sole
modified function. |
| 5.2 Callers | mac80211 registers it as the cfg80211 `.color_change`
callback. `nl80211_color_change()` reaches it through
`rdev_color_change()` from the `NL80211_CMD_COLOR_CHANGE_REQUEST`
Generic Netlink handler. [Registration](/home/sasha/linux-
cve/net/mac80211/cfg.c:6125) · [Dispatch](/home/sasha/linux-
cve/net/wireless/rdev-ops.h:1474) |
| 5.3 Callees | The function prepares the probe response and beacon,
records the target color, and reports that the change started. A pending
update reaches `ieee80211_color_change_bss_config_notify()` and then the
driver’s `link_info_changed` or `bss_info_changed` callback. The
immediate-completion branch calls `ieee80211_color_change_finalize()`.
[Color-change path](/home/sasha/linux-cve/net/mac80211/cfg.c:5752) ·
[Driver dispatch](/home/sasha/linux-cve/net/mac80211/driver-ops.c:493) |
| 5.4 Reachability | Userspace can request the change on an up AP with
an active beacon and `NL80211_EXT_FEATURE_BSS_COLOR`. The command
requires `CAP_NET_ADMIN` in the relevant user namespace. A successful
request with a beacon countdown greater than one exercises the pending
path. [Request checks](/home/sasha/linux-
cve/net/wireless/nl80211.c:18985) · [Command
permissions](/home/sasha/linux-cve/net/wireless/nl80211.c:20611) ·
[Capability enforcement](/home/sasha/linux-
cve/net/netlink/genetlink.c:1186) |
| 5.5 Similar patterns | The ordinary AP beacon-update path already
changes the color-enable flag independently. For supported AP hardware
BSS slots, MT7915 and MT7996 copy the numeric color into a firmware
command even when disabled. This establishes a concrete standalone
effect in this checkout. [Beacon update](/home/sasha/linux-
cve/net/mac80211/cfg.c:2016) · [MT7915](/home/sasha/linux-
cve/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c:4079) ·
[MT7996](/home/sasha/linux-
cve/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c:5065) |

### Phase 6 — Local-tree cross-check

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The Makefile independently reports `7.3.6`. The zeroing
call is present at [cfg.c line 5801](/home/sasha/linux-
cve/net/mac80211/cfg.c:5801). |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` accepted the exact upstream hunk with a 32-line offset. I
applied it to a temporary copy of the `HEAD` file and built `cfg.o` with
Kbuild against this checkout’s configuration. Compilation succeeded. |
| 6.3 Equivalent fix | The local file history includes related beacon
and multi-BSSID changes. Direct inspection confirms the live call still
overwrites the color, and the driver notification helper stores the zero
it receives. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** mac80211 provides shared wireless
behavior across drivers. This defect concerns access points using BSS
color changes. |
| 7.2 Activity | The 20 most recent local `net/mac80211` commits include
beacon, encryption, queue, and mesh fixes. The subsystem is active,
while ancestry traces this particular behavior to the original color-
change implementation. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Operators of color-change-capable mac80211 HE
access points. MT7915 and MT7996 provide concrete local examples where
the corrected value reaches the firmware command. |
| 8.2 Trigger | An authorized AP color change enters its pending-
notification branch while the current color is nonzero. The incorrect
assignment is deterministic whenever those conditions hold. Deployment
frequency is unverified. |
| 8.3 Severity | **MEDIUM.** mac80211 gives supported drivers the wrong
transmit-color configuration during the countdown. The evidence
establishes the incorrect firmware input. Packet loss, disassociation,
and throughput degradation attributable to it were unverified. |
| 8.4 Risk versus benefit | **Moderate, targeted benefit and low
regression risk.** One argument restores information that existing
drivers consume. The verified limitation is ath11k’s separate handling
of its transmit parameter. |

### Phase 9 — Stable decision

**9.1 Record:** The case for backporting rests on the long-standing
local bug, a reachable AP operation, two concrete firmware consumers,
reported hardware testing, clean application, and successful
compilation. The limiting evidence is that the hardware report covers
combined patches and the client-visible effect was not measured
independently.

**9.2 Record:**

| Stable criterion | Assessment |
|---|---|
| Obviously correct and tested | **PASS.** The field has the required
current value, the author reports combined hardware testing, and the
local patched object compiles. |
| Fixes a real bug affecting users | **PASS.** A supported AP operation
sends zero in an existing firmware configuration field. |
| Important issue | **PASS.** A deployed wireless protocol operation
supplies incorrect transmit configuration. The local stable rules allow
concrete functional defects of this kind. Severity is medium. [Stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8) |
| Small and contained | **PASS.** One argument, one hunk, one file,
`+3/−1`. |
| No new feature or API | **PASS.** The fix uses the existing callback
and configuration field. |
| Applies to the local tree | **PASS.** The exact hunk applies without
modification and the patched object builds. |

**9.3 Record:** No exception category applies. This qualifies as a
functional bug fix.

**9.4 Record:** Backport the mac80211 commit on its own merits to
`v7.3.6`. The verified correction to the MediaTek firmware commands is
sufficient to justify it independently of the ath11k follow-up.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, `HEAD`, Makefile, and project-memory
location. The matching project directory had no memory index. A path-
limited upstream subject search found
`cd9c0566b5b3ccff979b47dbb4abc9e4ad1ada30`. `git show` confirmed the
subject, body, author, committer, and four trailers. |
| 2 | Compared the supplied preimage and postimage Git blobs, obtained
`+3/−1` with `--numstat`, and read the local start, notification, and
finalization functions. The sole functional difference is the color
argument. |
| 3 | Used line-limited blame, inspected the introducing diff, and
checked ancestry against `v5.14`, `v5.15-rc1`, `v5.15`, and `HEAD`.
Path-limited recent-history, author, and message searches identified the
per-link conversion and related changes. `MAINTAINERS` confirmed Berg’s
role. |
| 4 | Ran `b4 dig` in its default, revisions, recipients, and saved-
thread modes. Read the four-message mac80211 thread and the three-
message ath11k thread. Direct lore web and Atom fetches failed, but the
mbox retrieval and archive searches succeeded. The stable queries had
zero matches. The author’s attribution to the 2024 IEEE clause was
verified in the submission. Independent inspection of the full 2024
clause was unavailable. |
| 5 | Semcode was unavailable. `git grep`, `rg`, and direct source reads
traced the nl80211 handler, permission check, cfg80211 callback,
mac80211 notification, and driver firmware encoders. Checked the feature
advertisements and AP hardware-slot guards for both MediaTek examples. |
| 6 | Confirmed `v7.3.6` with `git describe`, the Makefile, and the
configured kernel release. Checked local file history and the current
implementation. The exact patch passed `git apply --check`, and Kbuild
produced an x86-64 `cfg.o` from the patched temporary copy. The
checkout’s `cfg.c` matched `HEAD` afterward. |
| 7 | Inspected the mac80211 maintainer entry, Kconfig, and the latest
20 path-limited subsystem commits. |
| 8 | Checked the request gates, beacon countdown branch, independent
color and enable fields, and ath11k’s disabled-value encoding. Local
radio behavior, packet captures, deployment frequency, and client
symptoms remain unverified. |
| 9 | Compared the verified results with the checkout’s stable rules.
The decision relies on incorrect driver and firmware configuration
demonstrated in this tree. |

**YES**

 net/mac80211/cfg.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index 070c421a41974..30d783e34e472 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -5832,7 +5832,9 @@ ieee80211_color_change(struct wiphy *wiphy, struct net_device *dev,
 	cfg80211_color_change_started_notify(sdata->dev, params->count, link_id);
 
 	if (changed)
-		ieee80211_color_change_bss_config_notify(link, 0, 0, changed);
+		ieee80211_color_change_bss_config_notify(link,
+							 link_conf->he_bss_color.color,
+							 0, changed);
 	else
 		/* if the beacon didn't change, we can finalize immediately */
 		ieee80211_color_change_finalize(link);
-- 
2.53.0

