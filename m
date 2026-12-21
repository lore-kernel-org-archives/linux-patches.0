Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874050;
	b=V6qk8LHmtKQcDyq8Pa7yf+Bb2CRIueGkJ3W9TFD9ohb01SPMG48V+8vu1EPXOlYv0pGI
	 15ZeazJyT+ORDIxrvto15n4zQNDzjVwI+lQ+3l+sxmAiAnNeSqvwuczb9DTaUGeRj0pTZ
	 VCSAEXKrj/yNDTkuW0yi+UaB3NPB+ixzCR4dUTVE6EDCuJeqlEJ45z7G4UnGIo9ffa56M
	 Ue7iXjNu4jBbtzscLQA/+ZXr53yw7Tkki5PQ30IdPayMfAYJNum08AJxKIlpR2OUqlq8A
	 KHdsOzuu6U2xCctqKHks+tyH8AkDbv6ZOvhiPeHhSHWW0ues3DvtPuuQb0qsArTOdXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874050;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=H6o2rLxK93rXakew2jnsy6D8G0hQ7rvdpWb8gd+JdS8=;
	b=v9HOuAmtbTVgoHFgR0813IUMxbEj4bICeREa4mgpmEd50RonFY4g2lMyW5OO7hnk3qvd
	 GZ2Gc1sh4qhlskHXHiDBcpwIoIchUQJhXaNA9TcrykCMqzZMUe0wKr4/OQPnQ5mPKT1lj
	 0vpYE39h/qgYaInLSxncc+XYwXdZK7aOVh5DpkThLJZmkR0OOja55aI1CCNcm4WoHz4pj
	 FASUH1DQJ5yST53d3+L6tTaOjlie/cDGHHsOfKJGxjOgAD8GqJN+JPOPZibryrRiVIshC
	 IL0tSLkPP5fpbbv+fiTtOQQYnFGcpJN+MGS3XmSonsUY+RpjCjwL35n1SqrvirSKUBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3F4djPc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8DBB608EAB9;
	Mon, 21 Dec 2026 17:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3F4djPc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35FCD1F000E8;
	Mon, 21 Dec 2026 17:27:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874050;
	bh=H6o2rLxK93rXakew2jnsy6D8G0hQ7rvdpWb8gd+JdS8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B3F4djPcLZtP0YTiqPeQ2DUzT4ObJ4WwrQYULZAbyzCk63j8QNBgXXSTKbx/qwnjM
	 5wxjckAjkvSPwlH5Q8R5ddrNbWayUtHvY6OWdPZPXJQwSsqhuGT8WQcsR8Sfq5o0nV
	 2BDoE+3gEeGvPcIpHfb4OORMO34YWXdu4JSRuTh3kRVxkbaNUKHV4QLvxSoLtCadEW
	 aAzR2R4GYlNk8Y3t5HSLuuBtChtURWjjFR7B06erO1oLHVPS51mqcNIiclnJdKdia3
	 0EvaeEbHJYcsyeS2RTRzQ6yO8OLvGBCs7033aKr1ta8Xavio5OZBBwloE9FLDUZe01
	 c2QUzGtuIgETQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Po-Hao Huang <phhuang@realtek.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] Revert "wifi: rtw89: fix unable to receive probe responses under MLO connection"
Date: Mon, 21 Dec 2026 11:56:07 -0500
Message-ID: <20261221171316.1184659-452-sashal@kernel.org>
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

From: Po-Hao Huang <phhuang@realtek.com>

[ Upstream commit de9da54622bab66c73a012554467aa089adca4ad ]

This reverts commit 6f6d7a325fbde4f025ee1b1277f6f44727e21223.

We no longer require this change after commit 0b0ff976af94
("wifi: mac80211: accept probe response on link address as well")
Previously, the encryption and decryption of MLD connections are not
working properly during scan, this could lead to timeout on some
applications.

Signed-off-by: Po-Hao Huang <phhuang@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260909070004.35353-4-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `de9da54622ba` to the checked-out v7.3.6 tree.** This tree
still substitutes the multi-link device (MLD) address for the scanning
link’s address, including in the address update sent to firmware.
mac80211 already accepts probe responses sent to the link address, so
the driver can use it throughout the scan. The author reports that the
substitution disrupts encryption and decryption during connected scans
and can cause application timeouts. The three-line revert applies
cleanly, the patched object compiles, and all four address-selection
cases passed. Hardware confirmation of the timeout fix remains
unverified.

## Phase 1 — Commit message

- **1.1 Record:** `wifi: rtw89` is the subsystem. `Revert` is the
  action. The intent is to restore per-link addressing during hardware
  scans now that mac80211 accepts link-addressed probe responses.
- **1.2 Record:** The complete trailers are `Signed-off-by: Po-Hao Huang
  <phhuang@realtek.com>`, `Signed-off-by: Ping-Ke Shih
  <pkshih@realtek.com>`, and `Link:` to the original submission. There
  are no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`,
  or `Cc` trailers. [Original submission](https://patch.msgid.link/20260
  909070004.35353-4-pkshih@realtek.com)
- **1.3 Record:** The body names the workaround being reverted,
  `6f6d7a325fbd`, and the mac80211 change that supersedes it,
  `0b0ff976af94`. The author describes incorrect encryption and
  decryption during MLD scans, with possible application timeouts. The
  message gives no affected release, named application, trace, or
  reproduction procedure.
- **1.4 Record:** The subject alone understates the user impact. The
  body identifies a connectivity regression on an established
  connection, and the code shows that the selected scan address also
  reaches the firmware address table.

## Phase 2 — Diff

- **2.1 Record:** One file, `drivers/net/wireless/realtek/rtw89/fw.c`,
  changes by **0 additions and 3 deletions**. Both upstream hunks are in
  `rtw89_hw_scan_start()`. [Local scan function](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/fw.c:10399)
- **2.2 Record:** The first hunk removes the `vif` local used by the MLD
  special case. The second removes the branch that copies `vif->addr`. A
  non-randomized MLD hardware scan consequently takes
  `rtwvif_link->mac_addr`. Randomized scans still call
  `get_random_mask_addr()`, and ordinary non-MLD scans already use the
  link-address branch. Both hunks affect normal scan setup.
- **2.3 Record:** This is an address-selection bug. Probe-request
  preparation consumes the selected address. `rtw89_core_scan_start()`
  also copies it into the driver’s link state and passes it to
  `rtw89_fw_h2c_cam()`. Scan completion restores the address from
  `bss_conf->addr`. That establishes where and for how long the
  substitution occurs. [Scan start and completion](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/core.c:7063) · [Firmware
  address update](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/fw.c:2322)
- **2.4 Record:** The main regression risk is losing the probe responses
  that motivated the workaround. The local receive filter explicitly
  accepts a destination matching a configured link address. The revert
  changes no locking, error handling, firmware command format, or public
  API. [Probe-response filter](/home/sasha/linux-
  cve/net/mac80211/scan.c:243)

## Phase 3 — Git history

- **3.1 Record:** Local blame attributes both lines of the MLD branch to
  `6f6d7a325fbd`. Release-tag ancestry places its first mainline release
  at **v7.0**. It is absent from v6.19 and present by v7.0-rc1.
- **3.2 Record:** There is no `Fixes:` trailer. I followed the explicit
  revert target instead. Its diff added the same three lines to avoid
  rejection of link-addressed probe responses. Both that commit and
  `0b0ff976af94` are ancestors of local `HEAD`.
- **3.3 Record:** Recent `fw.c` history includes scan-offload version
  fixes `58c0d447c53b` and `d946a4e03116`. Neither removes the address
  substitution. The candidate was submitted in a series, but its
  address-selection change stands alone on this checkout.
- **3.4 Record:** Po-Hao Huang authored the original workaround and both
  of those scan-offload changes. The listed rtw89 maintainer, Ping-Ke
  Shih, signed off and committed the revert. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:23044)
- **3.5 Record:** The semantic prerequisite is `0b0ff976af94`. Its link-
  address comparison is present in the local receive path. The revert
  introduces no helper or data structure that would require another
  patch.

## Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the commit by patch ID to **`[PATCH
  rtw-next 03/15]`**. Its revision search found v1 only. The retrieved
  thread contains a maintainer message recording application of the
  series to `rtw-next`. It contains no patch-specific objection,
  requested revision, hardware test result, or stable nomination. [Patch
  ](https://patch.msgid.link/20260909070004.35353-4-pkshih@realtek.com)
  · [Maintainer reply](https://lore.kernel.org/linux-wireless/b64ed34d-
  b2d1-41a3-94c0-9144b0790308@RTKEXHMBS06.realtek.com.tw/)
- **4.2 Record:** `b4 dig -w` listed Ping-Ke Shih, `linux-
  wireless@vger.kernel.org`, and the Realtek recipients
  `dian_syuan0116`, `echuang`, `phhuang`, and `kevin_yang` at
  `realtek.com`. Maintainer participation is documented by the sign-off
  and reply. No independent review trailer was recorded.
- **4.3 Record:** The `Link:` leads to the patch submission. The author
  supplies the symptom there. The thread and a separate archive query
  yielded no independent incident report, affected-user count, or
  measured timeout rate.
- **4.4 Record:** The cover letter groups patches 2–4 as MLO
  corrections. Patch 2 updates the link ID in the firmware join command
  for power saving. Patch 4 changes 6 GHz probe cancellation. Inspection
  of both diffs found that neither supplies code used by patch 3.
  [Series cover letter](https://lore.kernel.org/linux-
  wireless/20260909070004.35353-1-pkshih@realtek.com/)
- **4.5 Record:** A bounded stable-list subject search for `rtw89`,
  `probe`, and `MLO` returned no matches. Direct archive requests were
  denied, so archive-wide absence of stable discussion is unverified.
  This did not affect the decision.

## Phase 5 — Code semantics

- **5.1 Record:** `rtw89_hw_scan_start()` is the only modified function.
- **5.2 Record:** Its sole direct caller in the driver is
  `rtw89_ops_hw_scan()`, the registered mac80211 `.hw_scan` callback.
  The callback checks firmware scan-offload support and selects the
  designated link before calling it. [Driver
  callback](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/mac80211.c:1279)
- **5.3 Record:** `rtw89_hw_scan_prehandle()` passes the address into
  probe-request preparation. `rtw89_core_scan_start()` passes it to the
  firmware address update, whose CAM builder selects the supplied scan
  address as its source MAC. This explains why the choice matters beyond
  receiving scan results. [Probe preparation](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/fw.c:10242) · [CAM source
  address](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/cam.c:826)
- **5.4 Record:** The userspace path runs from
  `NL80211_CMD_TRIGGER_SCAN` through `cfg80211_scan()` and mac80211’s
  `ieee80211_scan()` / `ieee80211_request_scan()` to `drv_hw_scan()` and
  the rtw89 callback. The netlink command requires `CAP_NET_ADMIN` in
  the applicable user namespace. An application experiencing a timeout
  need not have requested the scan. [Command
  registration](/home/sasha/linux-cve/net/wireless/nl80211.c:20028) ·
  [Capability check](/home/sasha/linux-cve/net/netlink/genetlink.c:1186)
  · [Hardware-scan dispatch](/home/sasha/linux-
  cve/net/mac80211/scan.c:879)
- **5.5 Record:** The sibling software-scan callback passes its caller-
  supplied address directly to the core helper. Link initialization and
  scan completion both copy `bss_conf->addr` into
  `rtwvif_link->mac_addr`, corroborating what the driver normally stores
  there. [Link initialization](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/mac80211.c:138) · [Software-
  scan callback](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/mac80211.c:1231)

## Phase 6 — Local applicability

- **6.1 Record:** `HEAD` is exactly **v7.3.6**, `1a0388846138`. The MLD
  special case is present at local `fw.c:10440`, and mac80211 accepts a
  matching link address at `scan.c:270`. [Driver
  branch](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/fw.c:10440) · [Receive-side
  match](/home/sasha/linux-cve/net/mac80211/scan.c:270)
- **6.2 Record:** `git apply --check --verbose` accepted both upstream
  hunks, each with a 41-line offset. No backport adjustment was needed.
  A patched copy of `fw.c` compiled to `fw.o` against this checkout’s
  prepared x86-64 kernel headers.
- **6.3 Record:** A path-limited history search found no intervening
  equivalent fix. Direct source inspection confirms the substitution
  remains live. The mac80211 change supplies the prerequisite but does
  not change the address rtw89 sends to firmware.

## Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT, driver-specific.** The change is confined
  to the Realtek rtw89 wireless driver. The shared mac80211 code
  establishes applicability and receives no changes.
- **7.2 Record:** The last 20 local rtw89 commits show active
  maintenance, including scan-offload, receive-filter, USB, and firmware
  fixes. Blame identifies the specific address-selection change
  independently of that surrounding activity.

## Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of rtw89 hardware and
  firmware performing offloaded scans on an MLO connection. The scan
  address actually changes when the MLD and designated link addresses
  differ. The checkout’s saved `.config` disables rtw89, so the build
  check explicitly targeted the patched object. The tree supports
  driver-enabled configurations. [Driver Kconfig](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/Kconfig:2)
- **8.2 Record:** The trigger is a hardware scan without
  `NL80211_SCAN_FLAG_RANDOM_ADDR` during an affected connection. The
  address choice is deterministic. The frequency of scans and
  application timeouts in deployed systems is unverified.
- **8.3 Record:** **MEDIUM severity.** The author reports disruption of
  encrypted traffic during the scan, sufficient for some applications to
  time out. The submission provides no evidence of a kernel crash,
  persistent data loss, or confidentiality breach. [Author’s report](htt
  ps://patch.msgid.link/20260909070004.35353-4-pkshih@realtek.com)
- **8.4 Record:** **Meaningful benefit for affected users, low
  regression risk.** The revert removes the firmware-facing address
  substitution, and the receive filter already handles link-addressed
  responses. A focused test of the original and patched selection blocks
  covered MLD and non-MLD scans, each with and without randomization.
  Only the intended case changed.

## Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the live workaround, the
verified receive-side prerequisite, the author-reported application
impact, clean application, and the focused build and behavior checks.
The main limitation is validation on hardware. The specific
applications, incidence, and on-device recovery after the revert remain
unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Local receive filter checked,
patched object compiled, four address-selection cases passed. Hardware
behavior was not tested locally. |
| Fixes a real user-visible bug | PASS | The author reports
encryption/decryption disruption and application timeouts. The local
driver sends the substituted address to firmware. |
| Important issue | PASS | An established wireless connection can stop
carrying application traffic correctly during a scan. |
| Small and contained | PASS | Three deletions in one driver function. |
| No new feature or API | PASS | Removes one address-selection special
case. |
| Applies to this tree | PASS | Both upstream hunks apply verbatim to
v7.3.6. |

**9.3 Record:** No exception category is needed. This qualifies as a
driver correctness fix under the local stable rules. [Stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:12)

**9.4 Record:** The verified mac80211 behavior resolves the original
reason for using the MLD address. Restoring the link address is a small,
independently applicable fix for the reported connectivity regression on
this tree.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the Makefile, exact `HEAD` tag, upstream commit body, and
trailers. Local `master` predates the candidate. A path-limited search
of tagged mainline history found `de9da54622ba`. The exact project-
memory directory had no memory index. |
| 2 | Read `git show --numstat --patch` and the complete local scan
function. Confirmed two hunks, three deletions, one function, and both
consumers of the address. |
| 3 | Ran line-limited blame, inspected both named commits, and tested
ancestry against `HEAD` and release tags. Checked recent file history,
author history, function-name history, and `MAINTAINERS`. Confirmed the
origin, prerequisite, and maintainer. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the cover letter,
submission, and reply. Inspected the neighboring commit diffs. Direct
web requests failed, and `/tmp` inode exhaustion interrupted initial
archive queries. A workspace-temporary retry returned no separate
incident report or stable-list subject match. |
| 5 | Semcode was unavailable. Used Git and source searches to trace
callback registration, direct callers, address initialization, probe
construction, firmware CAM programming, completion, receive filtering,
and netlink permissions. |
| 6 | Read the exact tag and local file history, checked for an
equivalent fix, and ran `git apply --check --verbose`. Both hunks
applied. Confirmed tracked `fw.c` matches `HEAD`. |
| 7 | Read driver ownership, Kconfig, build wiring, and the last 20
subsystem commits. Confirmed driver scope and active maintenance. |
| 8 | Checked the offload guard, MLD predicate, randomization branch,
and saved kernel configuration. After redirecting temporary files from
the exhausted `/tmp`, compiled a disposable patched `fw.o` and executed
four before/after selection cases with test inputs. All passed. |
| 9 | Read the checkout’s stable rules and verified upstream mainline
ancestry. **Unverified:** hardware recovery, timeout frequency,
affected-user count, and independent end-to-end testing. |

**YES**

 drivers/net/wireless/realtek/rtw89/fw.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/fw.c b/drivers/net/wireless/realtek/rtw89/fw.c
index b2991bc93f852..7d134f4e7f980 100644
--- a/drivers/net/wireless/realtek/rtw89/fw.c
+++ b/drivers/net/wireless/realtek/rtw89/fw.c
@@ -10404,7 +10404,6 @@ int rtw89_hw_scan_start(struct rtw89_dev *rtwdev,
 	struct cfg80211_scan_request *req = &scan_req->req;
 	const struct rtw89_chan *chan = rtw89_chan_get(rtwdev,
 						       rtwvif_link->chanctx_idx);
-	struct ieee80211_vif *vif = rtwvif_link_to_vif(rtwvif_link);
 	struct rtw89_vif *rtwvif = rtwvif_link->rtwvif;
 	struct rtw89_chanctx_pause_parm pause_parm = {
 		.rsn = RTW89_CHANCTX_PAUSE_REASON_HW_SCAN,
@@ -10437,8 +10436,6 @@ int rtw89_hw_scan_start(struct rtw89_dev *rtwdev,
 	if (req->flags & NL80211_SCAN_FLAG_RANDOM_ADDR)
 		get_random_mask_addr(mac_addr, req->mac_addr,
 				     req->mac_addr_mask);
-	else if (ieee80211_vif_is_mld(vif))
-		ether_addr_copy(mac_addr, vif->addr);
 	else
 		ether_addr_copy(mac_addr, rtwvif_link->mac_addr);
 
-- 
2.53.0

