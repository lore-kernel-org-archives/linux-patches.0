Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873746;
	b=Nt3SJjbE5t3CShS3mqAPCDfygg/mXHTAMOLW9y/S+Ue3R0CEKoPVo3p79gEyzZT7UmkD
	 ZSGDSVa5UewmrumiTisb+C1E1XjaHMNsg5vpsn1MnFZlkrMyM19dH2BFM3Rho0f/I+y17
	 N/VeAFzur952hBkcJ0zug+ux9xNg/7egtxRzs0iRUnW0/r+UMAP4xLC2pQsu1Zv/qdNiG
	 NqqwlhktfHsKdSJnBtdwPIWO40smCx+w7FSBoiZQ35QYw3kK32FdWev102Zgr6f21eAMb
	 /I8A5cDQKmhaPgAEet8oHriwn3u2bPTcEUJ4tBecZM4vDCsG8oNXF65dfYRL6FMx+bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873746;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=GF/CtQ2gi8EZF/VNZtQbwae4tq4dk8Le9Awhjn0bKHk=;
	b=jFxTPk2mVRfJObN1COkwgc5Zjf4DZV4j8phlBrC/5YrJQGXfi6giBonFUOKGJ2oKVbp1
	 rHzcv2uVxU0ZrZHQ5JVst4r2y0UpTOVRg6s+jERcJOqGiiBe64gfMvDKfeCE/zJKumcVi
	 P/pFhmrPfM2XIzbNbVSiPFOurFmEDnBFpWFDpF6zTJYG/q2dw88Cw7ATM3ToqIGAURXRb
	 51sgzp/uOXaSDeTgCT7Wc50hH9U+y6oU3g+bcUIXwg3FEKPJoYHI4Krf9WlR3WiW4fmCl
	 bw7n3uQXk4NyfJ7suHyYCcIE5g+fbcbbMbUaeI3CfGZ+NvFrWjdnWHJRDjtVPwTt9nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MA8Sbzss;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36CB860A2609;
	Mon, 21 Dec 2026 17:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MA8Sbzss
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4691E1F000DD;
	Mon, 21 Dec 2026 17:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873745;
	bh=GF/CtQ2gi8EZF/VNZtQbwae4tq4dk8Le9Awhjn0bKHk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MA8SbzsssmN8OmqfVJ0ugmUbDweawYfZcpQFIAU0lzajZ08h3PH2hJM0UOp3B/ErK
	 Dhi2DRT7e1Xn+tv4frceIa2KgjNiM7BILBamtbiIw+kiWrlRCgj7ABtti5dYKHmwN6
	 3Y8PeC1VcCUVfLbwaOk5QVxfdwja0aY0bD6pGxdPHwL+Vw49IKJgFzujyZPEMHelCU
	 tXC4+Pf+3XLw/uV6u5CNsMhm/jPDY3k906HZpkc2OlQxFA2Var0JEv5Eyn2/sXAypx
	 UaIAaB7DV4cr3LqZq8X9JlJzcYtGHdNF9zBZqldIp4RtWfLwS5fdItA806yTeKx8jc
	 wCin3cPtK3Lig==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zong-Zhe Yang <kevin_yang@realtek.com>,
	Aiden Calloway <securelevelone@gmail.com>,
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
Subject: [PATCH AUTOSEL 7.3] wifi: rtw89: use one single BA CAM entry per MLD instead of per link
Date: Mon, 21 Dec 2026 11:53:34 -0500
Message-ID: <20261221171316.1184659-299-sashal@kernel.org>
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

From: Zong-Zhe Yang <kevin_yang@realtek.com>

[ Upstream commit 3b68565ba7674be06a21a7384d5f00e1174712fc ]

Previously each link took one BA CAM entry, and then when a MLD (MLSR)
switches the target link, the relation between old link and old BA CAM
entry got missing and could not correctly release the old BA CAM entry.
Besides, it would cause list_del corruption problems once BA CAM entry
replacing process was activated after all BA CAM entries were leaked.

Since HW supports to use single BA CAM entry per MLD, no need to maintain
multiple BA CAM entries across different links. So, set MLD_EN bit when a
MLD acquire a BA CAM entry and tweak the flow correspondingly.

Reported-by: Aiden Calloway <securelevelone@gmail.com>
Closes: https://lore.kernel.org/linux-wireless/CAH-fA9oS2N-D05BSd0DDp_hGtBEH==cLuxr1XCUiL_UC3CN+bg@mail.gmail.com/
Signed-off-by: Zong-Zhe Yang <kevin_yang@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260916073831.65809-1-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `3b68565ba767` to the checked-out Linux v7.3.6 tree
(`1a0388846138`), with the G7-only changes omitted.** This tree can lose
track of a receive Block Ack entry when a multi-link station switches
links. The reporter’s crash log shows a kernel `BUG` in the same
allocation path that v7.3.6 uses on the RTL8922AE. Realtek independently
reproduced the failure. I verified that the adapted patch applies,
compiled the affected code, and tested allocation and release across a
simulated link switch. [Crash report and maintainer
replies](https://lore-kernel.gnuweeb.org/linux-
wireless/6b2ba863e0ec4251bcf6216f289e8bcf%40realtek.com/T/) · [Adapted
patch](/tmp/rtw89-review.ogRAmEDP/local.patch)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `wifi: rtw89`. Action `use`. The driver
  should allocate one static Block Ack CAM entry per station **and
  traffic identifier (TID)** across its links. A station can still own
  entries for several TIDs.
- **1.2 Record:** The complete trailers are `Reported-by: Aiden Calloway
  <securelevelone@gmail.com>`, `Closes:` the linked crash report,
  `Signed-off-by: Zong-Zhe Yang <kevin_yang@realtek.com>`, `Signed-off-
  by: Ping-Ke Shih <pkshih@realtek.com>`, and `Link:` the patch
  submission. There is one named reporter. The commit carries no
  `Fixes`, `Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc`
  trailer. [Closes](https://lore.kernel.org/linux-wireless/CAH-
  fA9oS2N-D05BSd0DDp_hGtBEH==cLuxr1XCUiL_UC3CN+bg@mail.gmail.com/) · [Li
  nk](https://patch.msgid.link/20260916073831.65809-1-
  pkshih@realtek.com)
- **1.3 Record:** The author describes an MLSR link switch that leaves a
  hardware entry allocated after the driver loses its link-local
  ownership record. When the static table fills, replacement can
  encounter a corrupted list. The commit body specifies neither a kernel
  version nor a crash trace. The linked report supplies both.
- **1.4 Record:** The subject reads like resource consolidation, but the
  body identifies two concrete failures: leaked static entries and
  `list_del` corruption.

### Phase 2 — Diff

| Step | Record |
|---|---|
| 2.1 | Seven files in `rtw89`, **+64/−56** upstream. `core.c` +4/−5,
`core.h` +5/−6, `debug.c` +4/−3, `fw.c` +43/−18, `fw.h` +4/−22,
`mac80211.c` +2/−0, `ser.c` +2/−2. All changes concern BA CAM ownership,
programming, inspection, or reset. |
| 2.2 | `core.c` moves allocation and release to the station list and
removes list initialization from link creation. `core.h` moves the list
member and updates helper and chip-operation signatures. `mac80211.c`
initializes the list at station creation. `fw.h` replaces the per-link
loop with one chip call. `fw.c` takes addressing information from the
designated link and sets `MLD_EN` in V1 and G7 commands for an MLD.
`debug.c` prints entries once per station. `ser.c` resets the station
list during recovery. |
| 2.3 | This is a resource-lifetime bug. Release searches the current
owner’s list by TID and clears the allocation bit only on a match. A
link can disappear and its list head can be reinitialized while the
global bitmap still marks the entry occupied. Giving the list the
station’s lifetime preserves the lookup across a switch. [Local
allocation and release](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/core.c:5601) |
| 2.4 | The software change matches mac80211’s station-and-TID receive-
session state. It preserves the allocator’s locking and replacement
policy. The principal regression surface is firmware programming: the
handlers now dereference the designated link and issue one command.
Successful station setup installs that link. Firmware behavior and
failed-link-transition cases were not hardware-tested here. |

### Phase 3 — Git history

- **3.1 Record:** Blame identifies `08aa80777be9` as the global
  bitmap/list replacement implementation. `9ee282193440` renamed the
  station object to a link object, and `aad0394e7a02` introduced
  iteration over active links. The latter two first appear in the v6.13
  development cycle. The practical MLSR trigger came later:
  `e264a4d1c75f` added switch decisions and `52d2f6857c33` enabled MLO
  advertisement. Both entered the v6.16 development cycle and are
  ancestors of this checkout. This dates the mechanism; the reporter did
  not bisect the first failing kernel.
- **3.2 Record:** There is no `Fixes` target. I checked the commits
  identified by blame and the MLO enablement history directly.
- **3.3 Record:** Recent local history includes scan, coexistence, and
  firmware-parsing changes. The older `08aa80777be9` allocation fix
  predates the link-lifetime mismatch. The candidate was submitted as
  one patch.
- **3.4 Record:** Zong-Zhe Yang is a recurring rtw89 contributor who
  authored the link architecture change and other MLO fixes. Local
  `MAINTAINERS` lists Ping-Ke Shih, the second signatory and patch
  sender, as the rtw89 maintainer. [Maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:23044)
- **3.5 Record:** The local tree contains the designated-link helper,
  station-link operations, and V1 `MLD_EN` field. It lacks
  `31f222ebee23`, which introduced the G7 command for RTL8922D. G7 is
  unnecessary for the reported RTL8922AE path, which uses V1. Omitting
  the absent handler and prototype leaves a self-contained backport for
  the local interfaces.

### Phase 4 — Mailing lists and bug report

- **4.1 Record:** `b4 dig` matched the submission by exact patch ID.
  `-a` found only v1. The submission thread contains the patch and Ping-
  Ke Shih’s rtw-next application notice. Neither message contains an
  objection, revision request, or stable nomination. [Patch
  thread](https://lore.kernel.org/linux-
  wireless/20260916073831.65809-1-pkshih@realtek.com/)
- **4.2 Record:** `b4 dig -w` identified Ping-Ke Shih, linux-wireless,
  Zong-Zhe Yang, and the reporter. Maintainer involvement is verified.
  There is no independent review or test trailer.
- **4.3 Record:** One Fedora user reported loss of connectivity and a
  reboot that hung until hard shutdown on RTL8922AE. The wireless-list
  report names `7.1.6-201.fc44.x86_64`. Its attachment records a list
  consistency failure, a `BUG` in `lib/list_debug.c`, and an oops in the
  BA allocation call chain. Ping-Ke Shih confirmed Realtek reproduced it
  and identified a non-MLO connection as a workaround. That confirms
  reproduction of the **bug**. Neither thread documents a hardware
  retest of the final patch. [Reporter and maintainer
  exchange](https://lore-kernel.gnuweeb.org/linux-
  wireless/6b2ba863e0ec4251bcf6216f289e8bcf%40realtek.com/T/) · [Red Hat
  Bugzilla 2497973](https://bugzilla.redhat.com/show_bug.cgi?id=2497973)
- **4.4 Record:** The patch is standalone. The diagnostic patch attached
  to the bug thread was for collecting logs. The maintainer withdrew
  that request after reproducing the problem.
- **4.5 Record:** Archive-wide subject searches returned the two
  wireless patch messages and three wireless bug-thread messages. Direct
  stable-archive queries returned HTTP 403/404, so a separate stable
  discussion remains unverified.

### Phase 5 — Code semantics

- **5.1 Record:** Modified functions are
  `rtw89_core_acquire_sta_ba_entry`, `rtw89_core_release_sta_ba_entry`,
  `rtw89_core_sta_link_add`, `__rtw89_ops_sta_add`,
  `rtw89_chip_h2c_ba_cam`, `rtw89_fw_h2c_ba_cam` and its `_v1` and `_g7`
  variants, `rtw89_dump_ba_cam`, `rtw89_sta_link_ids_get`,
  `rtw89_sta_ids_get_iter`, and `ser_sta_deinit_cam_iter`. Only `_g7` is
  absent locally.
- **5.2 Record:** `rtw89_ops_ampdu_action` calls the chip wrapper on RX
  aggregation start and stop. Local chip tables select the legacy or V1
  firmware handler, which calls the allocation or release helper.
  Station-state and link-change callbacks handle initialization. The
  debugfs station iterator reads the list, and recovery reaches the
  reset iterator through `ser_deinit_cam`. [RX
  callbacks](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/mac80211.c:1062)
- **5.3 Record:** Allocation reserves a bitmap slot or replaces an
  eligible entry. Release finds the TID, unlinks its entry, and clears
  the bit. The firmware handler uses the returned index to construct and
  transmit the hardware command. Both resource helpers assert the wiphy
  lock.
- **5.4 Record:** The reporter’s stack traces an ordinary received ADDBA
  request through mac80211 RX-session setup, `drv_ampdu_action`, the
  rtw89 callback, the V1 firmware handler, and the allocator. It ran in
  `cfg80211_wiphy_work`. The local link-switch path calls
  `ieee80211_set_active_links`, which invokes the station-link change
  callback. Ordinary wireless use reaches this code. A direct
  unprivileged trigger was not established. [mac80211 RX
  setup](/home/sasha/linux-cve/net/mac80211/agg-rx.c:472) · [Driver link
  switch](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/core.c:7212)
- **5.5 Record:** Nearby per-TID aggregation state and RX statistics
  already belong to `rtw89_sta`. A driver-wide search found one BA CAM
  ownership list. The adapted source consistently uses that station list
  in allocation, release, debugfs, and recovery.

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, confirmed by
  the Makefile. This checkout still attaches entries to
  `rtwsta_link->ba_cam_list`, reinitializes that list on link addition,
  and iterates current links when stopping a session. [Per-link
  initialization](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/core.c:5747) · [Per-link
  dispatch](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/fw.h:5790)
- **6.2 Record:** The upstream diff fails `git apply --check` in `fw.c`
  and `fw.h` at the G7 implementation and prototype. Removing only that
  variant’s changes produced a **+50/−50** adaptation that passed the
  apply check. In an isolated copy of `HEAD`, all five changed C files
  and the RTL8852A, RTL8922A, and RTL8922D chip objects compiled,
  including the changed debugfs code. [Verified
  adaptation](/tmp/rtw89-review.ogRAmEDP/local.patch)
- **6.3 Record:** Path-limited history and inspection of the live
  allocation, teardown, and replacement paths found no equivalent local
  fix. The local RTL8922D table also selects V1, whereas upstream
  `31f222ebee23` changes that chip to G7. RTL8922D firmware
  compatibility remains a distinct hardware uncertainty.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT, driver-specific.** This is the Realtek
  rtw89 wireless driver. The demonstrated failure affects an RTL8922AE
  system and can impair the whole machine.
- **7.2 Record:** The latest 20 driver commits show active maintenance
  across firmware handling, coexistence, USB, scanning, and chip
  support. The relevant allocation and MLO history is identifiable
  independently of that churn.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is rtw89 users with MLO-
  capable hardware and firmware on a multi-link connection. RTL8922AE is
  directly confirmed.
- **8.2 Record:** The failure requires BA ownership to outlive a link
  change and stale entries to reach the replacement path. The reporter
  encountered it during routine Wi-Fi use, within minutes to roughly 40
  minutes on that system. A population-wide failure rate is unknown.
- **8.3 Record:** **CRITICAL on the reported system.** The attached log
  verifies a kernel `BUG` and oops. The user observed loss of networking
  and a hung reboot. There is no evidence here of privilege escalation
  or persistent data corruption.
- **8.4 Record:** **High benefit, moderate regression risk.** The fix
  prevents a reproduced crash and corrects a demonstrable ownership
  error. The residual risk lies in changing firmware-command dispatch
  across chip families. The build and software tests cover command
  construction and bookkeeping; physical firmware execution remains
  unverified.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the crash stack,
  independent maintainer reproduction, the exact faulty path in v7.3.6,
  and successful tests of the adaptation. Evidence weighing against it
  includes patch size, the G7 divergence, and the absence of a
  documented post-fix hardware run. The RTL8922AE rationale stands on
  its own.
- **9.2 Record:** The six requested criteria yield the following
  results. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Station ownership matches the RX
BA lifetime. A focused software test verified that release after a
designated-link change uses the original CAM index. |
| Fixes a real user bug | PASS | Reporter’s crash log and Realtek’s
independent reproduction. |
| Important issue | PASS | Kernel `BUG`, connectivity loss, and hung
reboot. |
| Small and contained | FAIL | Contained within one driver, but both the
upstream and adapted diffs exceed the documented 100-line limit **with
context**. |
| No new feature or userspace API | PASS | Corrects management of
existing RX aggregation sessions using an existing firmware field. |
| Can apply to this tree | PASS | The G7-adjusted diff applies and the
affected code compiles against v7.3.6. |

- **9.3 Record:** No device-ID, hardware-quirk, DT, build, or
  documentation exception applies. This is a runtime crash fix.
- **9.4 Record:** The observed failure and verified local ownership
  defect outweigh the size concern. The applicable backport is the
  adaptation for v7.3.6’s existing firmware handlers.

### Verification

| Phase | Verification actions and results |
|---|---|
| 1 | Located the upstream object with a path-limited subject search.
`git show` verified the author, subject, body, and complete trailers. |
| 2 | Read the full diff and checked `--numstat`, whitespace, list
operations, firmware fields, callback signatures, initialization,
debugfs, and recovery. |
| 3 | Blamed relevant lines in all seven files. Read the allocation,
MLO, link-switch, and G7 commits. Used `git merge-base --is-ancestor` to
check their release boundaries and local presence. Checked recent file
history, author history, and `MAINTAINERS`. |
| 4 | Ran `b4 dig` in exact-match, revision, recipient, and mbox modes.
Read the submission, maintainer reply, three-message bug thread,
attached crash log, and Bugzilla comments. Direct web retrieval failed
for some URLs; b4 and the Bugzilla REST endpoint supplied the records.
The direct stable-list search remains inconclusive. |
| 5 | Semcode was unavailable. Searched driver and mac80211 sources for
callers, callees, chip-operation assignments, lock assertions,
station/link lifetimes, and sibling state. Matched the source call chain
to the crash attachment. |
| 6 | Confirmed the tag, Makefile version, and absence of driver
worktree changes. Checked the original and adapted diffs separately.
Built eight objects and verified the debugfs iterator was present in
`debug.o`. |
| 7 | Checked the rtw89 maintainer entry, chip tables, MLO capability
gates, and 20 most recent subsystem commits. |
| 8 | Ran the adapted allocator, release helper, chip wrapper, and V1
encoder in a userspace harness with mocked firmware transport. It
checked MLD and single-link operation, one command per operation, the
`MLD_EN` bit, same-index release after a designated-link change, full-
table replacement, and bitmap cleanup. The final harness passed with
`-Werror` and again with AddressSanitizer and UBSan. An initial harness
build needed the tools atomic header. [Test
source](/tmp/rtw89-review.ogRAmEDP/v1_test.c) |
| 9 | Compared the evidence with the local stable rules and counted diff
lines with context. **Unverified:** physical post-fix behavior, RTL8922D
firmware acceptance, exact first failing kernel by bisection, and any
independent stable-list discussion. |

**YES**

 drivers/net/wireless/realtek/rtw89/core.c     |  9 ++-
 drivers/net/wireless/realtek/rtw89/core.h     | 11 ++--
 drivers/net/wireless/realtek/rtw89/debug.c    |  7 ++-
 drivers/net/wireless/realtek/rtw89/fw.c       | 61 +++++++++++++------
 drivers/net/wireless/realtek/rtw89/fw.h       | 26 ++------
 drivers/net/wireless/realtek/rtw89/mac80211.c |  2 +
 drivers/net/wireless/realtek/rtw89/ser.c      |  4 +-
 7 files changed, 64 insertions(+), 56 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/core.c b/drivers/net/wireless/realtek/rtw89/core.c
index 4ec628920228a..235a5a95afb4e 100644
--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -5587,7 +5587,7 @@ void rtw89_core_release_all_bits_map(unsigned long *addr, unsigned int nbits)
 }
 
 int rtw89_core_acquire_sta_ba_entry(struct rtw89_dev *rtwdev,
-				    struct rtw89_sta_link *rtwsta_link, u8 tid,
+				    struct rtw89_sta *rtwsta, u8 tid,
 				    u8 *cam_idx)
 {
 	const struct rtw89_chip_info *chip = rtwdev->chip;
@@ -5625,7 +5625,7 @@ int rtw89_core_acquire_sta_ba_entry(struct rtw89_dev *rtwdev,
 	}
 
 	entry->tid = tid;
-	list_add_tail(&entry->list, &rtwsta_link->ba_cam_list);
+	list_add_tail(&entry->list, &rtwsta->ba_cam_list);
 
 	*cam_idx = idx;
 
@@ -5633,7 +5633,7 @@ int rtw89_core_acquire_sta_ba_entry(struct rtw89_dev *rtwdev,
 }
 
 int rtw89_core_release_sta_ba_entry(struct rtw89_dev *rtwdev,
-				    struct rtw89_sta_link *rtwsta_link, u8 tid,
+				    struct rtw89_sta *rtwsta, u8 tid,
 				    u8 *cam_idx)
 {
 	struct rtw89_cam_info *cam_info = &rtwdev->cam_info;
@@ -5642,7 +5642,7 @@ int rtw89_core_release_sta_ba_entry(struct rtw89_dev *rtwdev,
 
 	lockdep_assert_wiphy(rtwdev->hw->wiphy);
 
-	list_for_each_entry_safe(entry, tmp, &rtwsta_link->ba_cam_list, list) {
+	list_for_each_entry_safe(entry, tmp, &rtwsta->ba_cam_list, list) {
 		if (entry->tid != tid)
 			continue;
 
@@ -5732,7 +5732,6 @@ int rtw89_core_sta_link_add(struct rtw89_dev *rtwdev,
 	int ret;
 
 	rtwsta_link->prev_rssi = 0;
-	INIT_LIST_HEAD(&rtwsta_link->ba_cam_list);
 	ewma_rssi_init(&rtwsta_link->avg_rssi);
 	ewma_snr_init(&rtwsta_link->avg_snr);
 	ewma_evm_init(&rtwsta_link->evm_1ss);
diff --git a/drivers/net/wireless/realtek/rtw89/core.h b/drivers/net/wireless/realtek/rtw89/core.h
index 0670639caaa24..b6e699f735eb5 100644
--- a/drivers/net/wireless/realtek/rtw89/core.h
+++ b/drivers/net/wireless/realtek/rtw89/core.h
@@ -4635,7 +4635,6 @@ struct rtw89_sta_link {
 	__le32 htc_template;
 	struct rtw89_addr_cam_entry addr_cam; /* AP mode or TDLS peer only */
 	struct rtw89_bssid_cam_entry bssid_cam; /* TDLS peer only */
-	struct list_head ba_cam_list;
 
 	bool use_cfg_mask;
 	struct cfg80211_bitrate_mask mask;
@@ -4986,9 +4985,7 @@ struct rtw89_chip_ops {
 				    struct rtw89_sta_link *rtwsta_link);
 	int (*h2c_update_beacon)(struct rtw89_dev *rtwdev,
 				 struct rtw89_vif_link *rtwvif_link);
-	int (*h2c_ba_cam)(struct rtw89_dev *rtwdev,
-			  struct rtw89_vif_link *rtwvif_link,
-			  struct rtw89_sta_link *rtwsta_link,
+	int (*h2c_ba_cam)(struct rtw89_dev *rtwdev, struct rtw89_sta *rtwsta,
 			  bool valid, struct ieee80211_ampdu_params *params);
 	int (*h2c_wow_cam_update)(struct rtw89_dev *rtwdev,
 				  struct rtw89_wow_cam_info *cam_info);
@@ -7772,6 +7769,8 @@ struct rtw89_sta {
 	struct rtw89_tid_stats tid_rx_stats[IEEE80211_NUM_TIDS];
 	DECLARE_BITMAP(ampdu_map, IEEE80211_NUM_TIDS);
 
+	struct list_head ba_cam_list;
+
 	DECLARE_BITMAP(pairwise_sec_cam_map, RTW89_MAX_SEC_CAM_NUM);
 
 	struct list_head dlink_pool;
@@ -9333,10 +9332,10 @@ u8 rtw89_core_acquire_bit_map(unsigned long *addr, unsigned long size);
 void rtw89_core_release_bit_map(unsigned long *addr, u8 bit);
 void rtw89_core_release_all_bits_map(unsigned long *addr, unsigned int nbits);
 int rtw89_core_acquire_sta_ba_entry(struct rtw89_dev *rtwdev,
-				    struct rtw89_sta_link *rtwsta_link, u8 tid,
+				    struct rtw89_sta *rtwsta, u8 tid,
 				    u8 *cam_idx);
 int rtw89_core_release_sta_ba_entry(struct rtw89_dev *rtwdev,
-				    struct rtw89_sta_link *rtwsta_link, u8 tid,
+				    struct rtw89_sta *rtwsta, u8 tid,
 				    u8 *cam_idx);
 void rtw89_core_free_sta_pending_ba(struct rtw89_dev *rtwdev,
 				    struct ieee80211_sta *sta);
diff --git a/drivers/net/wireless/realtek/rtw89/debug.c b/drivers/net/wireless/realtek/rtw89/debug.c
index 7e640c7166e4d..82c226b133a30 100644
--- a/drivers/net/wireless/realtek/rtw89/debug.c
+++ b/drivers/net/wireless/realtek/rtw89/debug.c
@@ -4642,13 +4642,13 @@ void rtw89_vif_ids_get_iter(void *data, u8 *mac, struct ieee80211_vif *vif)
 
 static int rtw89_dump_ba_cam(struct rtw89_dev *rtwdev,
 			     char *buf, size_t bufsz,
-			     struct rtw89_sta_link *rtwsta_link)
+			     struct rtw89_sta *rtwsta)
 {
 	struct rtw89_ba_cam_entry *entry;
 	char *p = buf, *end = buf + bufsz;
 	bool first = true;
 
-	list_for_each_entry(entry, &rtwsta_link->ba_cam_list, list) {
+	list_for_each_entry(entry, &rtwsta->ba_cam_list, list) {
 		if (first) {
 			p += scnprintf(p, end - p, "\tba_cam ");
 			first = false;
@@ -4683,7 +4683,6 @@ static int rtw89_sta_link_ids_get(struct rtw89_dev *rtwdev,
 	p += scnprintf(p, end - p, "\tlink_id=%u%s\n", rtwsta_link->link_id,
 		       designated ? " (*)" : "");
 	p += rtw89_dump_addr_cam(rtwdev, p, end - p, &rtwsta_link->addr_cam);
-	p += rtw89_dump_ba_cam(rtwdev, p, end - p, rtwsta_link);
 
 	return p - buf;
 }
@@ -4705,6 +4704,8 @@ static void rtw89_sta_ids_get_iter(void *data, struct ieee80211_sta *sta)
 
 	p += scnprintf(p, end - p, "STA %pM %s\n", sta->addr,
 		       sta->tdls ? "(TDLS)" : "");
+	p += rtw89_dump_ba_cam(rtwdev, p, end - p, rtwsta);
+
 	rtw89_sta_for_each_link(rtwsta, rtwsta_link, link_id)
 		p += rtw89_sta_link_ids_get(rtwdev, p, end - p, rtwsta_link,
 					    rtwsta_link == designated_link);
diff --git a/drivers/net/wireless/realtek/rtw89/fw.c b/drivers/net/wireless/realtek/rtw89/fw.c
index 2a312bd35ffcb..41d43746c61d5 100644
--- a/drivers/net/wireless/realtek/rtw89/fw.c
+++ b/drivers/net/wireless/realtek/rtw89/fw.c
@@ -2603,23 +2603,28 @@ int rtw89_fw_h2c_default_dmac_tbl_v3(struct rtw89_dev *rtwdev,
 }
 EXPORT_SYMBOL(rtw89_fw_h2c_default_dmac_tbl_v3);
 
-int rtw89_fw_h2c_ba_cam(struct rtw89_dev *rtwdev,
-			struct rtw89_vif_link *rtwvif_link,
-			struct rtw89_sta_link *rtwsta_link,
+int rtw89_fw_h2c_ba_cam(struct rtw89_dev *rtwdev, struct rtw89_sta *rtwsta,
 			bool valid, struct ieee80211_ampdu_params *params)
 {
 	const struct rtw89_chip_info *chip = rtwdev->chip;
+	struct rtw89_vif_link *rtwvif_link;
+	struct rtw89_sta_link *rtwsta_link;
 	struct rtw89_h2c_ba_cam *h2c;
-	u8 macid = rtwsta_link->mac_id;
 	u32 len = sizeof(*h2c);
 	struct sk_buff *skb;
 	u8 entry_idx;
+	u8 macid;
 	int ret;
 
+	rtwsta_link = rtw89_get_designated_link(rtwsta);
+	rtwvif_link = rtwsta_link->rtwvif_link;
+
+	macid = rtwsta_link->mac_id;
+
 	ret = valid ?
-	      rtw89_core_acquire_sta_ba_entry(rtwdev, rtwsta_link, params->tid,
+	      rtw89_core_acquire_sta_ba_entry(rtwdev, rtwsta, params->tid,
 					      &entry_idx) :
-	      rtw89_core_release_sta_ba_entry(rtwdev, rtwsta_link, params->tid,
+	      rtw89_core_release_sta_ba_entry(rtwdev, rtwsta, params->tid,
 					      &entry_idx);
 	if (ret) {
 		/* it still works even if we don't have static BA CAM, because
@@ -2738,24 +2743,33 @@ void rtw89_fw_h2c_init_dynamic_ba_cam_v0_ext(struct rtw89_dev *rtwdev)
 	}
 }
 
-int rtw89_fw_h2c_ba_cam_v1(struct rtw89_dev *rtwdev,
-			   struct rtw89_vif_link *rtwvif_link,
-			   struct rtw89_sta_link *rtwsta_link,
+int rtw89_fw_h2c_ba_cam_v1(struct rtw89_dev *rtwdev, struct rtw89_sta *rtwsta,
 			   bool valid, struct ieee80211_ampdu_params *params)
 {
 	const struct rtw89_chip_info *chip = rtwdev->chip;
+	struct rtw89_vif_link *rtwvif_link;
+	struct rtw89_sta_link *rtwsta_link;
 	struct rtw89_h2c_ba_cam_v1 *h2c;
-	u8 macid = rtwsta_link->mac_id;
+	struct ieee80211_vif *vif;
 	u32 len = sizeof(*h2c);
 	struct sk_buff *skb;
 	u8 entry_idx;
 	u8 bmap_size;
+	bool is_mld;
+	u8 macid;
 	int ret;
 
+	rtwsta_link = rtw89_get_designated_link(rtwsta);
+	rtwvif_link = rtwsta_link->rtwvif_link;
+	vif = rtwvif_link_to_vif(rtwvif_link);
+
+	macid = rtwsta_link->mac_id;
+	is_mld = ieee80211_vif_is_mld(vif);
+
 	ret = valid ?
-	      rtw89_core_acquire_sta_ba_entry(rtwdev, rtwsta_link, params->tid,
+	      rtw89_core_acquire_sta_ba_entry(rtwdev, rtwsta, params->tid,
 					      &entry_idx) :
-	      rtw89_core_release_sta_ba_entry(rtwdev, rtwsta_link, params->tid,
+	      rtw89_core_release_sta_ba_entry(rtwdev, rtwsta, params->tid,
 					      &entry_idx);
 	if (ret) {
 		/* it still works even if we don't have static BA CAM, because
@@ -2794,6 +2808,7 @@ int rtw89_fw_h2c_ba_cam_v1(struct rtw89_dev *rtwdev,
 	entry_idx += chip->bacam_dynamic_num; /* std entry right after dynamic ones */
 	h2c->w1 = le32_encode_bits(entry_idx, RTW89_H2C_BA_CAM_V1_W1_ENTRY_IDX_MASK) |
 		  le32_encode_bits(1, RTW89_H2C_BA_CAM_V1_W1_STD_ENTRY_EN) |
+		  le32_encode_bits(is_mld, RTW89_H2C_BA_CAM_V1_W1_MLD_EN) |
 		  le32_encode_bits(!!rtwvif_link->mac_idx,
 				   RTW89_H2C_BA_CAM_V1_W1_BAND_SEL);
 
@@ -2817,24 +2832,33 @@ int rtw89_fw_h2c_ba_cam_v1(struct rtw89_dev *rtwdev,
 }
 EXPORT_SYMBOL(rtw89_fw_h2c_ba_cam_v1);
 
-int rtw89_fw_h2c_ba_cam_g7(struct rtw89_dev *rtwdev,
-			   struct rtw89_vif_link *rtwvif_link,
-			   struct rtw89_sta_link *rtwsta_link,
+int rtw89_fw_h2c_ba_cam_g7(struct rtw89_dev *rtwdev, struct rtw89_sta *rtwsta,
 			   bool valid, struct ieee80211_ampdu_params *params)
 {
 	const struct rtw89_chip_info *chip = rtwdev->chip;
+	struct rtw89_vif_link *rtwvif_link;
+	struct rtw89_sta_link *rtwsta_link;
 	struct rtw89_h2c_ba_cam_g7 *h2c;
-	u16 macid = rtwsta_link->mac_id;
+	struct ieee80211_vif *vif;
 	u32 len = sizeof(*h2c);
 	struct sk_buff *skb;
 	u8 entry_idx;
 	u8 bmap_size;
+	bool is_mld;
+	u16 macid;
 	int ret;
 
+	rtwsta_link = rtw89_get_designated_link(rtwsta);
+	rtwvif_link = rtwsta_link->rtwvif_link;
+	vif = rtwvif_link_to_vif(rtwvif_link);
+
+	macid = rtwsta_link->mac_id;
+	is_mld = ieee80211_vif_is_mld(vif);
+
 	ret = valid ?
-	      rtw89_core_acquire_sta_ba_entry(rtwdev, rtwsta_link, params->tid,
+	      rtw89_core_acquire_sta_ba_entry(rtwdev, rtwsta, params->tid,
 					      &entry_idx) :
-	      rtw89_core_release_sta_ba_entry(rtwdev, rtwsta_link, params->tid,
+	      rtw89_core_release_sta_ba_entry(rtwdev, rtwsta, params->tid,
 					      &entry_idx);
 	if (ret) {
 		/*
@@ -2868,6 +2892,7 @@ int rtw89_fw_h2c_ba_cam_g7(struct rtw89_dev *rtwdev,
 		  le32_encode_bits(1, RTW89_H2C_BA_CAM_G7_W0_INIT_REQ) |
 		  le32_encode_bits(params->tid, RTW89_H2C_BA_CAM_G7_W0_TID_MASK) |
 		  le32_encode_bits(1, RTW89_H2C_BA_CAM_G7_W0_STD_ENTRY_EN) |
+		  le32_encode_bits(is_mld, RTW89_H2C_BA_CAM_G7_W0_MLD_EN) |
 		  le32_encode_bits(!!rtwvif_link->mac_idx,
 				   RTW89_H2C_BA_CAM_G7_W0_BAND_SEL) |
 		  le32_encode_bits(bmap_size, RTW89_H2C_BA_CAM_G7_W0_BMAP_SIZE_MASK) |
diff --git a/drivers/net/wireless/realtek/rtw89/fw.h b/drivers/net/wireless/realtek/rtw89/fw.h
index db201b4273e63..d99cd5563b6f5 100644
--- a/drivers/net/wireless/realtek/rtw89/fw.h
+++ b/drivers/net/wireless/realtek/rtw89/fw.h
@@ -5566,17 +5566,11 @@ void rtw89_fw_release_general_pkt_list_vif(struct rtw89_dev *rtwdev,
 					   struct rtw89_vif_link *rtwvif_link,
 					   bool notify_fw);
 void rtw89_fw_release_general_pkt_list(struct rtw89_dev *rtwdev, bool notify_fw);
-int rtw89_fw_h2c_ba_cam(struct rtw89_dev *rtwdev,
-			struct rtw89_vif_link *rtwvif_link,
-			struct rtw89_sta_link *rtwsta_link,
+int rtw89_fw_h2c_ba_cam(struct rtw89_dev *rtwdev, struct rtw89_sta *rtwsta,
 			bool valid, struct ieee80211_ampdu_params *params);
-int rtw89_fw_h2c_ba_cam_v1(struct rtw89_dev *rtwdev,
-			   struct rtw89_vif_link *rtwvif_link,
-			   struct rtw89_sta_link *rtwsta_link,
+int rtw89_fw_h2c_ba_cam_v1(struct rtw89_dev *rtwdev, struct rtw89_sta *rtwsta,
 			   bool valid, struct ieee80211_ampdu_params *params);
-int rtw89_fw_h2c_ba_cam_g7(struct rtw89_dev *rtwdev,
-			   struct rtw89_vif_link *rtwvif_link,
-			   struct rtw89_sta_link *rtwsta_link,
+int rtw89_fw_h2c_ba_cam_g7(struct rtw89_dev *rtwdev, struct rtw89_sta *rtwsta,
 			   bool valid, struct ieee80211_ampdu_params *params);
 void rtw89_fw_h2c_init_dynamic_ba_cam_v0_ext(struct rtw89_dev *rtwdev);
 int rtw89_fw_h2c_init_ba_cam_users(struct rtw89_dev *rtwdev, u8 users,
@@ -5817,20 +5811,8 @@ int rtw89_chip_h2c_ba_cam(struct rtw89_dev *rtwdev, struct rtw89_sta *rtwsta,
 			  bool valid, struct ieee80211_ampdu_params *params)
 {
 	const struct rtw89_chip_info *chip = rtwdev->chip;
-	struct rtw89_vif_link *rtwvif_link;
-	struct rtw89_sta_link *rtwsta_link;
-	unsigned int link_id;
-	int ret;
-
-	rtw89_sta_for_each_link(rtwsta, rtwsta_link, link_id) {
-		rtwvif_link = rtwsta_link->rtwvif_link;
-		ret = chip->ops->h2c_ba_cam(rtwdev, rtwvif_link, rtwsta_link,
-					    valid, params);
-		if (ret)
-			return ret;
-	}
 
-	return 0;
+	return chip->ops->h2c_ba_cam(rtwdev, rtwsta, valid, params);
 }
 
 static inline
diff --git a/drivers/net/wireless/realtek/rtw89/mac80211.c b/drivers/net/wireless/realtek/rtw89/mac80211.c
index c1be69a3c1926..3b68e1c547d6e 100644
--- a/drivers/net/wireless/realtek/rtw89/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw89/mac80211.c
@@ -519,6 +519,8 @@ static int __rtw89_ops_sta_add(struct rtw89_dev *rtwdev,
 	INIT_LIST_HEAD(&rtwsta->dlink_pool);
 
 	skb_queue_head_init(&rtwsta->roc_queue);
+
+	INIT_LIST_HEAD(&rtwsta->ba_cam_list);
 	bitmap_zero(rtwsta->pairwise_sec_cam_map, RTW89_MAX_SEC_CAM_NUM);
 
 	rtwsta_link = rtw89_sta_set_link(rtwsta, sta->deflink.link_id);
diff --git a/drivers/net/wireless/realtek/rtw89/ser.c b/drivers/net/wireless/realtek/rtw89/ser.c
index a507ce1fcd630..701440bd7be1f 100644
--- a/drivers/net/wireless/realtek/rtw89/ser.c
+++ b/drivers/net/wireless/realtek/rtw89/ser.c
@@ -327,6 +327,8 @@ static void ser_sta_deinit_cam_iter(void *data, struct ieee80211_sta *sta)
 	if (rtwvif != target_rtwvif)
 		return;
 
+	INIT_LIST_HEAD(&rtwsta->ba_cam_list);
+
 	rtw89_sta_for_each_link(rtwsta, rtwsta_link, link_id) {
 		rtwvif_link = rtwsta_link->rtwvif_link;
 
@@ -334,8 +336,6 @@ static void ser_sta_deinit_cam_iter(void *data, struct ieee80211_sta *sta)
 			rtw89_cam_deinit_addr_cam(rtwdev, &rtwsta_link->addr_cam);
 		if (sta->tdls)
 			rtw89_cam_deinit_bssid_cam(rtwdev, &rtwsta_link->bssid_cam);
-
-		INIT_LIST_HEAD(&rtwsta_link->ba_cam_list);
 	}
 }
 
-- 
2.53.0

