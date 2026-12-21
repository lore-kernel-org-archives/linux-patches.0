Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873325;
	b=mC+TEJ3EBbfjMWcCOlntL7DzL25R9yEk+Eykb4npc8bgKF+1a1WPB+XVQ2w2sAkpQY9k
	 fIyP7H2rcd52it2WgPkNd/p7ZlkaMmAxpDsoehgPxYrIj/vjxYK84kv0oRpI8LYzrXHZq
	 fMFzfSmftJkV//E0luQDvfWsPr+40S9aexzOg6mVC6l26oHUcGW7JV8AauZuKR3TgTmzM
	 L0ZfbY7jcHjecZB2fXCpkgHnyXBh3xbfL+HKN7U4kS8zjvBxiXzUVlJ5H7tNmZuctOjkM
	 fVtXKnrQ7CTrNcGof7IFszATfERUetbR5XbiP1zEBrj1y6UsMDDh/y+3Q4kJQmkk5Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873325;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=+dnY5ptXOAN1ErK+ab9Tbwo6JxuduioTn36meHKBJmg=;
	b=opXtxt9ioGOO+Li8Qr8kA+CfolwZj4BVyD+kgMhlwzjFYd40jcZqug0rsJZOr3U11vVD
	 2KSxUJ4FNF3IWpFBc6WNhgTk91UQ9iX7h2po4FQwy0z9iAfw84Lff9wi+O7RTSaprPTrp
	 w3+baKaDvqEh3xJ8m8TZzW+DS1E/LYPwF7vFOczZ1B2NX5PW5Sst9nG6+9sg9lNjdb6ew
	 u/C2h6JjgEu+ysIiVffZ733Afh2fDWO7jEzUOJI6QQr9tRyN697NqeOrrdaFupNDiBbqh
	 7KiKza6jXlHjliauFv0oKO4Op3hN+cTcXCz0Rni/zcJfRmxfy6NF30EYQQvLW880eYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iArChuK0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1233606EB33;
	Mon, 21 Dec 2026 17:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iArChuK0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 520A91F000DE;
	Mon, 21 Dec 2026 17:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873324;
	bh=+dnY5ptXOAN1ErK+ab9Tbwo6JxuduioTn36meHKBJmg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iArChuK0TRw2m3r1FeXSttrjJk4wMaIIGzphEfYKNxAR/4k9Oqp8Taz/+v6EqHG0O
	 OLA7NWamrZBxJFYxVok0HHPBFFiQbEA74/sutfMEmpUGDTZoBDiyfqN6jKVTcMTJRb
	 jhQGiwJC1xD9NaE5YlT+f5uVlBnLehGq0JU3cJLQfZUBdnuZzF6FIKgU7wg3E0AYfK
	 fmqZENG76tUkcWboa93HJOVCDQS714eZ7h1CQ1kZ4Je1N0IVwRAOq2SmU0z8mQWHaS
	 QSG7HQG2+1da9ob4XoYnfRWk7zblshFCGIKkHrEi/9Cu4U0KnRlr5l6sUmRfbrNeut
	 NH1k8cbJIOcIg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Ata=20=C4=B0lhan=20K=C3=B6kt=C3=BCrk?= <atailhan2006@gmail.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Sasha Levin <sashal@kernel.org>,
	tony0620emma@gmail.com,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: rtw88: disable ASPM for Lenovo IdeaPad S340-14IWL
Date: Mon, 21 Dec 2026 11:49:44 -0500
Message-ID: <20261221171316.1184659-69-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Ata İlhan Köktürk <atailhan2006@gmail.com>

[ Upstream commit 53eebd2b7f3e19bf5e94714023d326ab7b8b9c43 ]

The Lenovo IdeaPad S340-14IWL (DMI product name "81N4") experiences
severe connectivity issues with the Realtek 8822BE rtw88 PCIe
wireless card when ASPM is enabled. Reported symptoms include
frequent disconnections, cannot resume after sleep, kernel panics,
and the driver failing to load time to time.

The issue can be worked around by either adding pci=noaspm to the
kernel command line or by reloading the driver with disable_aspm=1
via modprobe. Add a DMI quirk to disable ASPM automatically for
this device.

Signed-off-by: Ata İlhan Köktürk <atailhan2006@gmail.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260823094640.22585-1-atailhan2006@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This is a DMI quirk for the Lenovo IdeaPad S340-14IWL. It belongs in
this tree: v7.3.6 already has the rtw88 ASPM quirk table, the Lenovo
entry is absent, and the patch applies cleanly onto that table.

## PHASE 1: COMMIT MESSAGE FORENSICS

**Step 1.1: Subject**
Record: [wifi: rtw88] [disable] [PCIe ASPM on Lenovo IdeaPad S340-14IWL
(DMI product "81N4")]. The verb "disable" is a hardware workaround, not
a feature.

**Step 1.2: Tags**
Record: No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, or Cc:
stable. Acked-by: Ping-Ke Shih <pkshih@realtek.com> (rtw88 maintainer).
Signed-off-by: Ata İlhan Köktürk (author) and Ping-Ke Shih (committer).
Link:
https://patch.msgid.link/20260823094640.22585-1-atailhan2006@gmail.com.
Commit object in this repo: `53eebd2b7f3e19bf5e94714023d326ab7b8b9c43`
(author 2026-08-23, committed 2026-09-02 to rtw-next). Absence of a
Fixes: or Cc: stable tag is expected for this review.

**Step 1.3: Body**
Record: On the IdeaPad S340-14IWL with a Realtek 8822BE, ASPM causes
frequent disconnects, failure to resume after sleep, kernel panics, and
intermittent driver load failure. The author states that `pci=noaspm` or
`modprobe ... disable_aspm=1` avoids it. The patch adds a DMI quirk so
the driver sets that flag itself. No stack trace, kernel version list,
or separate bugzilla link is in the message.

**Step 1.4: Hidden bug fix?**
Record: This is an explicit hardware quirk, not a cleanup disguised as a
fix. It matches the existing `rtw_pci_quirks[]` pattern.

## PHASE 2: DIFF ANALYSIS

**Step 2.1: Inventory**
Record: One file, `drivers/net/wireless/realtek/rtw88/pci.c`, +9/−0. One
new entry in `rtw_pci_quirks[]`. No function bodies change. Scope:
single-file table addition.

**Step 2.2: Code flow**
Record: Before, probe runs `dmi_check_system(rtw_pci_quirks)` and only
the HP P3S95EA#ACB and ASUS FA506II entries can set
`rtw_pci_disable_aspm`. After, a LENOVO / product-name `81N4` match
calls the same callback with only `BIT(QUIRK_DIS_CAP_PCI_ASPM)`, so
`rtw_pci_disable_caps()` sets `rtw_pci_disable_aspm = true` before
`rtw_core_init()` and before `rtw_pci_phy_cfg()` → `rtw_pci_link_cfg()`.
`rtw_pci_clkreq_set()` and `rtw_pci_aspm_set()` then return without
programming CLKREQ or L1. This is the probe path, and it also covers
later link power-save calls.

**Step 2.3: Bug mechanism**
Record: [Hardware workaround] The driver enables PCIe ASPM when the
link-control register says the host supports it. On this laptop that
link behavior drops the device, breaks resume, and panics. The quirk
uses the module-parameter path added for this class of failure
(`rtw_pci_disable_aspm`). It does not set `QUIRK_DIS_CAP_LPS_DEEP`. The
author and the maintainer treated ASPM disable alone as the working
workaround.

**Step 2.4: Fix quality**
Record: The entry uses the existing callback, enum bit, and DMI helpers.
It is nine lines and device-specific. Regression risk is limited to
Lenovo systems whose DMI product string contains `81N4` (`DMI_MATCH` is
a substring match in `dmi_matches()`). Other machines keep the current
ASPM behavior. No new lock, API, or data structure.

## PHASE 3: GIT HISTORY

**Step 3.1: Blame**
Record: `rtw_pci_disable_caps()` and `rtw_pci_quirks[]` came from
`b2bf9d61e14af` (Ping-Ke Shih, 2026-03-16), which is in this tree. The
flag itself came from `68aa716b7dd36` (2020-06-05, "disable aspm for
platform inter-op with module parameter"), also in this tree, citing
bugzilla 206411. `rtw_pci_probe()` has called
`dmi_check_system(rtw_pci_quirks)` since `b2bf9d61e14af`. The 8822BE PCI
driver (`rtw8822be.c`, PCI ID `10ec:b822`) calls `rtw_pci_probe`.

**Step 3.2: Fixes: tag**
Record: No Fixes: tag. The underlying ASPM interop problem is the 2020
module parameter and the 2021/2026 DMI quirk mechanism, not a single
recent regression. Those prerequisites are in v7.3.6.

**Step 3.3: File history**
Record: Recent quirk commits on this file in HEAD: HP (`b2bf9d61e14af`)
and ASUS FA506II (`b0034a2e41560`, 2026-07-18). The Lenovo commit's
parents, Dell Vostro `ab468ac0156f0` and ASUS FA506IH `c5a8c4936dc5d`,
are not ancestors of HEAD. They only add other table rows. This patch
does not depend on them. Standalone.

**Step 3.4: Author**
Record: Ata İlhan Köktürk has no other rtw88 commits in this tree. Ping-
Ke Shih, the Realtek maintainer, acked and committed it. Same maintainer
has been landing the sibling ASPM quirks.

**Step 3.5: Dependencies**
Record: Needs `rtw_pci_disable_caps`, `QUIRK_DIS_CAP_PCI_ASPM`, and
`rtw_pci_disable_aspm`. All three are in this tree. `git apply --check`
of `53eebd2b7f3e` succeeded at line 1789 (offset −20) and inserted the
entry after the FA506II row and before the `{}` sentinel. `git merge-
base --is-ancestor 53eebd2b7f3e HEAD` is false, so the fix is not
already present.

## PHASE 4: MAILING LIST

**Step 4.1: Discussion**
Record: b4 dig matched `53eebd2b7f3e` to
https://patch.msgid.link/20260823094640.22585-1-atailhan2006@gmail.com.
Series: v1 (2026-08-20) and v2 (2026-08-23). v2 is what was committed.
v1 review: Ping-Ke Shih asked to drop redundant parentheses around
`BIT(...)`; Bitterblue Smith asked which chip it was. v2 dropped the
parentheses, named the 8822BE, and spelled out `disable_aspm=1` plus the
resume failure. Maintainer Acked-by on 2026-08-24 and applied it to rtw-
next on 2026-09-02 (`53eebd2b7f3e`). No NAKs. No reviewer asked for Cc:
stable.

**Step 4.2: Recipients**
Record: To: pkshih@realtek.com. Cc: linux-wireless, linux-kernel. The
subsystem maintainer reviewed and applied it.

**Step 4.3: Bug report**
Record: The report is the author's own message. There is no separate
Reported-by, syzbot report, or bugzilla link in this thread. The symptom
class matches earlier rtw88 ASPM quirks already in this file (hard
lockups, device loss, failed resume).

**Step 4.4: Series**
Record: Single patch, not part of a multi-patch fix series. v2 is the
applied revision.

**Step 4.5: Stable list**
Record: A direct lore.kernel.org/stable search returned HTTP 403, so a
stable-list thread was not retrieved. b4's lore match for this patch-id
only returned the linux-wireless thread above. No stable nomination
showed up there.

## PHASE 5: CODE SEMANTIC ANALYSIS

**Step 5.1: Functions**
Record: No function added or edited. The new data is consumed by
`rtw_pci_disable_caps()` from `dmi_check_system()` inside
`rtw_pci_probe()`.

**Step 5.2: Callers**
Record: `rtw8822be.c` sets `.probe = rtw_pci_probe`.
`rtw_pci_disable_aspm` is read in `rtw_pci_clkreq_set()` and
`rtw_pci_aspm_set()`. `rtw_pci_aspm_set()` is called from
`rtw_pci_link_ps()`, which is `rtw_pci_ops.link_ps`. `rtw_hci_link_ps()`
in `hci.h` calls that op. Callers of the power-save path:
`rtw_enter_ips()` / `rtw_leave_ips()` from mac80211 idle transitions
(`rtw_ops_config`) and `rtw_ips_work()`; `rtw_enter_lps()` from the
watchdog in `main.c` when PS is enabled and traffic is idle;
`rtw_leave_lps()` from the watchdog, mac80211, firmware, and coexistence
paths. Also from NAPI poll when `rx_no_aspm` is set (8821CE-only, not
this chip).

**Step 5.3: Callees**
Record: The quirk callback only writes two static bools. With the ASPM
bit set, `rtw_pci_aspm_set()` and `rtw_pci_clkreq_set()` skip DBI reads
and writes of `RTK_PCIE_LINK_CFG`.

**Step 5.4: Reachability**
Record: Reachable on every probe of an rtw88 PCI device, and on ordinary
Wi-Fi idle/powersave and suspend/resume. On this laptop the bad path is
the default ASPM-on configuration. An unprivileged user hits it by using
the laptop, not by a special syscall.

**Step 5.5: Similar patterns**
Record: The same table already disables ASPM for an HP notebook and the
ASUS TUF FA506II. This entry is the same shape, with only the ASPM bit.

## PHASE 6: THIS TREE

**Step 6.1: Buggy code present?**
Record: `git describe HEAD` is `v7.3.6` (Makefile `VERSION=7
PATCHLEVEL=3 SUBLEVEL=6`). `rtw_pci_quirks[]`, `QUIRK_DIS_CAP_PCI_ASPM`,
and the `disable_aspm` flag are present. There is no `81N4` or IdeaPad
S340 entry. The 8822BE driver is present. The bug exists here because
ASPM is still enabled on this machine.

**Step 6.2: Backport difficulty**
Record: Clean apply. `git apply --check` of the commit succeeded with a
−20 line offset. A copy of `pci.c` with the patch applied places the new
entry immediately before the sentinel, after the FA506II quirk. The
missing Dell and FA506IH rows are not required.

**Step 6.3: Already fixed here?**
Record: `git log --grep='IdeaPad S340' --
drivers/net/wireless/realtek/rtw88/` is empty. `53eebd2b7f3e` is not an
ancestor of HEAD.

## PHASE 7: SUBSYSTEM

**Step 7.1: Criticality**
Record: [drivers/net/wireless/realtek/rtw88] [IMPORTANT for users of
this laptop Wi-Fi; the quirk itself is platform-specific]. A panic in
the wireless driver takes down the machine, not just the interface.

**Step 7.2: Activity**
Record: `pci.c` is still receiving quirk and bugfix commits through
mid-2026 (HP in March, ASUS FA506II in July, both in this tree). The
quirk mechanism is current, not a stale interface.

## PHASE 8: IMPACT AND RISK

**Step 8.1: Who**
Record: Platform-specific. Lenovo systems whose DMI vendor is `LENOVO`
and whose product name contains `81N4`, using the in-tree RTL8822BE
(`10ec:b822`) under `CONFIG_RTW88` PCI. Everyone else is unchanged.

**Step 8.2: Trigger**
Record: Default behavior whenever that card probes and later enters link
power save or the machine suspends. Common for an owner of this laptop.
Not a crafted-userspace security bug.

**Step 8.3: Failure mode**
Record: Disconnects, driver failing to load, resume failure, and kernel
panics, as reported by the author and accepted by the maintainer.
Severity CRITICAL on the affected machines. No independent oops trace
was attached to the thread; the mechanism matches prior rtw88 ASPM
quirks that were taken for hard lockups and devices falling off the bus.

**Step 8.4: Risk vs benefit**
Record: Benefit is high for those laptops (stops panics and failed
resume without a kernel command line). Risk is very low: nine lines,
existing callback, DMI-scoped, maintainer-acked, and verified to apply
in the right place. Power cost is ASPM left off on that one model, which
is the intended workaround.

## PHASE 9: SYNTHESIS

**Step 9.1: Evidence**
For: Real device failure including panics and failed resume; same fix
pattern as quirks already in v7.3.6; sets the flag the reporter already
verified via `disable_aspm=1`; nine lines; maintainer Acked-by and
applied; prerequisites are in this tree; patch applies cleanly; not
already present.
Against: Affects one laptop family; no separate bug tracker or panic log
in the thread; stable-list search could not be fetched (HTTP 403). Those
do not outweigh a maintainer-acked hardware quirk for a panic.
Unresolved: No public stack trace beyond the author's description.
Stable mailing-list history was not readable.

**Step 9.2: Stable rules**
1. Obviously correct and tested? PASS. It reuses the existing quirk
   callback. The author tested the equivalent module parameter.
   Maintainer acked v2.
2. Fixes a real bug that affects users? PASS. Connectivity loss, failed
   resume, failed probe, and panics on this laptop.
3. Important issue? PASS. Kernel panic and suspend/resume failure,
   severity CRITICAL for affected users.
4. Small and contained? PASS. +9 lines in one table.
5. No new features or APIs? PASS. No new ABI; it automates an existing
   module parameter for one DMI match.
6. Applies to this tree? PASS. `git apply --check` succeeded; result
   lands in `rtw_pci_quirks[]`.

**Step 9.3: Exception category**
Record: Hardware quirk / workaround. This category is accepted in stable
when the driver already exists, which it does.

**Step 9.4: Decision**
Backport it to v7.3.6. Owners of the IdeaPad S340-14IWL hit a panic and
a dead Wi-Fi device with the code that is already in this tree, and the
fix is a DMI row on the quirk path this tree already uses.

Verification:
- [Phase 1] Commit `53eebd2b7f3e`: subject, body, Acked-by Ping-Ke Shih,
  Link msgid `20260823094640.22585-1-atailhan2006@gmail.com`. No Fixes,
  Reported-by, or Cc: stable.
- [Phase 2] `git show 53eebd2b7f3e`: +9 lines, one `rtw_pci_quirks[]`
  entry, `driver_data = (void *)BIT(QUIRK_DIS_CAP_PCI_ASPM)`.
- [Phase 2] Local `pci.c`: `rtw_pci_disable_aspm` is honored in
  `rtw_pci_clkreq_set()` (line 1325) and `rtw_pci_aspm_set()` (line
  1366). Probe calls `dmi_check_system()` at line 1822 before
  `rtw_pci_phy_cfg()`.
- [Phase 3] `git blame` on the quirk table: infrastructure
  `b2bf9d61e14af` (2026-03-16), FA506II `b0034a2e41560`. Both `merge-
  base --is-ancestor` of HEAD: yes. Dell `ab468ac0156f0` and FA506IH
  `c5a8c4936dc5d`: not ancestors.
- [Phase 3] `git log -S rtw_pci_disable_aspm -- pci.c` includes
  `68aa716b7dd36` (2020), ancestor of HEAD.
- [Phase 3] `git merge-base --is-ancestor 53eebd2b7f3e HEAD` exit 1.
  `git log --grep='IdeaPad S340' -- rtw88/` empty.
- [Phase 4] `b4 dig -c 53eebd2b7f3e` found the v2 thread. `b4 dig -a`
  showed v1 (2026-08-20) and v2 (2026-08-23). `b4 dig -w`: To pkshih, Cc
  linux-wireless and linux-kernel.
- [Phase 4] v1 mbox: maintainer asked to drop extra parentheses;
  Bitterblue Smith asked for the chip name. v2 mbox: both addressed;
  Acked-by; applied to rtw-next as `53eebd2b7f3e`.
- [Phase 5] `rtw8822be.c` PCI ID `0xB822`, `.probe = rtw_pci_probe`.
  `rtw_hci_link_ps()` calls `hci.ops->link_ps`. Power-save callers in
  `mac80211.c`, `main.c` watchdog/`rtw_ips_work`, `ps.c`.
- [Phase 5] `dmi_matches()` in `drivers/firmware/dmi_scan.c` uses
  `strstr` for non-exact `DMI_MATCH`.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Makefile `7.3.6`. Lenovo
  strings absent from `rtw88/`.
- [Phase 6] `git apply --check` of the commit: hunk succeeded at 1789.
  Applied copy shows the new entry between FA506II and `{}`.
- [Phase 8] Failure mode is taken from the committed message and the
  maintainer's ack. No separate oops log was in the thread.
- UNVERIFIED: lore.kernel.org/stable search returned HTTP 403, so a
  stable-list discussion was not read. No follow-up that changes this
  DMI match was found via b4 patch-id search.

**YES**

 drivers/net/wireless/realtek/rtw88/pci.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
index 04d751cef46a3..66d2e5f514447 100644
--- a/drivers/net/wireless/realtek/rtw88/pci.c
+++ b/drivers/net/wireless/realtek/rtw88/pci.c
@@ -1809,6 +1809,15 @@ static const struct dmi_system_id rtw_pci_quirks[] = {
 		.driver_data = (void *)(BIT(QUIRK_DIS_CAP_PCI_ASPM) |
 					BIT(QUIRK_DIS_CAP_LPS_DEEP)),
 	},
+	{
+		.callback = rtw_pci_disable_caps,
+		.ident = "Lenovo IdeaPad S340-14IWL",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "81N4"),
+		},
+		.driver_data = (void *)BIT(QUIRK_DIS_CAP_PCI_ASPM),
+	},
 	{}
 };
 
-- 
2.53.0

