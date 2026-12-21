Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874428;
	b=DpxwMVlf+JredEvk4FUQIFs6/Iomjsfbsaov2rxqEWJAkWP/xD/VfohCvQRVg4SSmsiF
	 f+sr+nYonAd16+wkRnexrXZPdlaAJPkGGmkZTeEoeOe3tMap8GqyPGHeJ8JyZO+wKd0wv
	 C6RmOI0qxyoFhEF0oTMnM2a+DH6LwrL3AV29iNSVnCYH5oasP8X+C993byNSsh7gdwG0s
	 Ly9UdknVtFgdBKjV5P3F+zmOujmbniqH+lj3vfwAlCUPi1WO9Yo7ipil2xEBeDON8XXGz
	 qGYRhW0uISRd+aqPkMNAT5ioLyg5JWGdoM3gWdmQiuFR5PMjzSWGxQ1oogzQTL00LnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874428;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=uI98Zf6WUhzafeVTS5+XuAA8xlztXghKS8qb4qc4YGY=;
	b=cbMSajxFjp6gW2BzR7EtqdF4qjxNO0XFd+IporeX8Se+6IGX5x04FnLhb2zB5bBEk0Aq
	 kpHoqkYGoyeikEM8nnT0nMsUubCjzSb2Ff/rOstcz8Y+Ql8VLpk2CFBokDhQI3kEHYKOd
	 jphGfc6TM0QXFI01TnKb9fX0x8DYdY2GML9G+FKWToCf5y/m47lF0jfboWNUfmNkrRuMt
	 lV6ah3qYsBX1fffXVOZv84vDSG6FNZCC0BgLr4uVOQRA48VjQvcXpU9vdDdz54+qoVk/s
	 u7D+4vI2qluJE3soj2PAD1uWsaG9SmwKMbRZPS14/zGUePjoc/S0USJ12LS/erOjvOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcDtj6dP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0FD607D6F1;
	Mon, 21 Dec 2026 17:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcDtj6dP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C67E21F00AF6;
	Mon, 21 Dec 2026 17:33:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874428;
	bh=uI98Zf6WUhzafeVTS5+XuAA8xlztXghKS8qb4qc4YGY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KcDtj6dPfwfcfMq/CI3H/UQbbEXbrD9hbZPy3r+UqlHSc01+XFDYjBQ9sNnu/d5y3
	 qU+cZOZTD3jdJoqNoOZFZpRle0ctNnX5eviokEE3KO2rCwUMhtYBT0BVvIMeYKKsTZ
	 9jVDMva0GaozXdx7pap0zRM+QgIG+CYDZWnbS6uD8ceZoMZilM0VkBU0wvMFI1M0mV
	 qmeAHXq72H/SFi1CjZ5VxlAoh6TP78TjUtW7xmNBV1SMLVa+8W/TndhmAWiIo9i7lF
	 pL939ZqAe7eV0vMJfbXiK2KPvej0HYgA93jx1ksdBCfwrjgMseSSb7q/APUw4XFew0
	 lVl/hojNnGmRQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chin-Yen Lee <timlee@realtek.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: rtw89: pci: disable D3cold on ASUS ExpertBook B3/P3 series
Date: Mon, 21 Dec 2026 11:59:31 -0500
Message-ID: <20261221171316.1184659-656-sashal@kernel.org>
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

From: Chin-Yen Lee <timlee@realtek.com>

[ Upstream commit 8cf894e2c6935bf29d5fbaa4d8e22eeb6640c1f3 ]

ASUS ExpertBook models (B3406CMA, B3606CMA, P3406CMA, and P3606CMA) may
encounter PCIe link loss or recovery issues after entering the L2 low-power
state associated with D3cold.

Prevent these affected platforms from entering D3cold to avoid the
problematic PCIe L2 state transition.

Add a DMI quirk match table so that other non-affected platforms can
continue utilizing D3cold power saving.

Signed-off-by: Chin-Yen Lee <timlee@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260911065358.34375-1-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `8cf894e2c6935` to the checked-out v7.3.6 tree.** Realtek
reports that four ASUS ExpertBook boards can lose the Wi-Fi adapter’s
PCIe link or fail to recover it after a D3cold-associated L2 transition.
The local driver permits that transition. The patch uses an existing PCI
power-management control, applies without adjustment, and compiled
against the local kernel headers. All 11 synthetic matching and policy
tests passed. Physical suspend/resume on the four laptops remains
unverified. [Original submission](https://lore.kernel.org/linux-
wireless/20260911065358.34375-1-pkshih@realtek.com/) · [Upstream commit]
(https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/comm
it/?id=8cf894e2c6935bf29d5fbaa4d8e22eeb6640c1f3)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `wifi: rtw89: pci`. Action `disable`. The
intent is to disable D3cold for the affected ExpertBook boards. |
| 1.2 Tags | `Signed-off-by: Chin-Yen Lee <timlee@realtek.com>` and
`Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>`. The sole `Link:`
points to the [original submission](https://patch.msgid.link/20260911065
358.34375-1-pkshih@realtek.com). No `Fixes`, `Reported-by`, `Tested-by`,
`Reviewed-by`, `Acked-by`, or stable `Cc` trailer appears. |
| 1.3 Body | The author identifies B3406CMA, B3606CMA, P3406CMA, and
P3606CMA. The reported failure is PCIe link loss or difficulty
recovering the link after entering L2 in connection with D3cold. The
message gives no affected kernel version, failure rate, trace, or test
procedure. |
| 1.4 Hidden fix | The hardware failure and workaround are explicit. The
DMI table limits where the driver changes power policy. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/net/wireless/realtek/rtw89/pci.c`,
with 44 additions and zero deletions. The patch adds
`rtw89_pci_d3cold_quirks()` and one call in `rtw89_pci_probe()`. |
| 2.2 Hunk behavior | The first hunk adds four vendor-and-board entries
and a terminator. The helper returns on a miss. On a match it logs the
board identity and calls `pci_d3cold_disable(pdev)`. The second hunk
invokes the helper on the normal probe path, after hardware allocation
and before the two existing quirk checks and core initialization. |
| 2.3 Mechanism | This is a hardware power-management workaround. The
PCI helper sets the endpoint’s `no_d3cold` flag and updates upstream
bridge power policy. The local ACPI state chooser then caps the deepest
permitted state at D3hot. [PCI helper](/home/sasha/linux-
cve/drivers/pci/pci.c:3200) · [ACPI state selection](/home/sasha/linux-
cve/drivers/pci/pci-acpi.c:914) |
| 2.4 Quality | Both DMI fields must match. `DMI_MATCH` uses case-
sensitive substrings, so a board-name suffix can also match. The change
adds no allocation, locking, or packet-path work. The intended cost is
surrendering D3cold power savings on matching systems. [DMI
matching](/home/sasha/linux-cve/drivers/firmware/dmi_scan.c:847) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `e3ec7017f6a20` introduced the PCI driver in the v5.16
development cycle. The adjacent DMI and PCI subsystem-ID checks trace to
`5b919d726b613` and `9ef90a49b0db7`. Blame establishes the probe’s age.
The first kernel or firmware version to exhibit the ASUS failure is
unknown. |
| 3.2 Fixes target | No `Fixes:` target was supplied. The message
describes a board incompatibility and identifies no regressing kernel
commit. |
| 3.3 File history | The 20-entry histories for the local file and the
candidate show the same preceding changes, including the shutdown
callback and an unrelated DMA quirk. The candidate is a standalone
submission. |
| 3.4 Author | Chin-Yen Lee is a recurring rtw89 contributor. The
author-filtered history includes multiple WoWLAN fixes. Ping-Ke Shih,
the second signatory and committer, is the listed rtw89 maintainer.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:23044) |
| 3.5 Prerequisites | The local tree supplies the DMI declarations,
matching function, debug facility, and exported PCI helper. The
candidate’s parent and local `HEAD` have the same `pci.c` blob. No
prerequisite backport is needed. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Original discussion | `b4 dig` matched the patch by exact patch
ID. Its revision search returned one v1. The complete thread contained
the submission and Shih’s acknowledgment of application to `rtw-next`.
It contained no objection, requested change, hardware test result, or
stable nomination. [Thread](https://lore.kernel.org/linux-
wireless/20260911065358.34375-1-pkshih@realtek.com/) |
| 4.2 Review | `b4 dig -w` and the message headers identify Shih as
sender, `linux-wireless@vger.kernel.org` as recipient, and
`timlee@realtek.com` on copy. Maintainer involvement is documented. The
thread records no independent reviewer. |
| 4.3 Bug report | The linked message is Realtek’s description of the
failure. The all-list search for `B3406CMA` and `D3cold` returned only
the submission and its reply. The number of affected users and an
independent ASUS reproduction remain unknown. |
| 4.4 Related work | A later submission proposed adding a Lenovo board
to the ASUS quirk table. It depends on this table. The ASUS fix is
complete on its own. The Lenovo report supplies no ASUS hardware test.
[Lenovo submission](https://lore.kernel.org/linux-
wireless/20261107235819.19758-1-freddiewatkins6@gmail.com/) |
| 4.5 Stable discussion | The broad stable-list search returned
unrelated material. Searches narrowed to the ASUS board plus D3cold and
to the patch subject returned no matches. I found no stable-specific
technical objection or nomination. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `rtw89_pci_probe()` is the modified entry point.
`rtw89_pci_d3cold_quirks()` is the new private helper. |
| 5.2 Callers | Seven local PCI drivers register the common probe for
8851BE, 8852AE, 8852BE, 8852BTE, 8852CE, 8922AE, and 8922DE. The common
probe is the helper’s sole caller. |
| 5.3 Callees | The new helper calls `dmi_first_match()`,
`rtw89_debug()`, and `pci_d3cold_disable()`. The existing allocator
initializes `rtwdev->dev` before the new debug call. Without DMI
support, `dmi_first_match()` returns `NULL`.
[Allocator](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/core.c:7637) · [DMI
stub](/home/sasha/linux-cve/include/linux/dmi.h:170) |
| 5.4 Reachability | PCI device binding reaches the driver through
`pci_call_probe()` and `local_pci_probe()`. During a system suspend, the
PCI core can call `pci_prepare_to_sleep()`, which chooses the target
state and requests it. This establishes an ordinary suspend path to the
affected policy. [PCI probe dispatch](/home/sasha/linux-
cve/drivers/pci/pci-driver.c:336) · [Suspend path](/home/sasha/linux-
cve/drivers/pci/pci-driver.c:949) |
| 5.5 Similar patterns | rtw89 already uses `dmi_first_match()` for
platform quirks. The local xHCI driver likewise calls
`pci_d3cold_disable()` for hardware power-state problems. [rtw89 DMI
handling](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/core.c:6640) · [xHCI
precedent](/home/sasha/linux-cve/drivers/usb/host/xhci-pci.c:821) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected code | `HEAD` is `1a0388846138`, tagged exactly `v7.3.6`.
The driver contains the common probe and both existing quirk checks,
with no ExpertBook D3cold restriction. PCI power-management
initialization allows D3cold by default for PM-capable devices. [Local
probe](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/pci.c:4769) · [PCI
initialization](/home/sasha/linux-cve/drivers/pci/pci.c:3247) |
| 6.2 Backport difficulty | Clean apply. The local file and upstream
preimage both hash to `8c3f4eb52cc5f`. `git apply --check` passed, and
the patched translation unit compiled against the prepared v7.3.6
headers. |
| 6.3 Equivalent fixes | File-limited history and current-source
searches found no equivalent restriction in local rtw89 and no matching
board quirk in the inspected PCI or ACPI code. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** for connectivity on the affected
laptops. The change is confined to the Realtek rtw89 PCI wireless
driver. |
| 7.2 Activity | The 20 most recent local rtw89 history entries include
November fixes for LED configuration, coexistence, USB, WoWLAN, and
firmware parsing. The subsystem is actively maintained. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of a matching ASUS board with an
rtw89-supported PCI adapter and driver. DMI matching is required for the
workaround to activate. |
| 8.2 Trigger | The reported failure requires the D3cold-associated L2
transition. System suspend is a verified route when platform policy
permits that state. Direct writes to `/sys/power/state` are owner-only
by default. Frequency and any separate unprivileged trigger are
unverified. [Suspend control](/home/sasha/linux-
cve/kernel/power/main.c:799) · [Attribute
permissions](/home/sasha/linux-cve/kernel/power/power.h:89) |
| 8.3 Severity | **HIGH for the affected adapter.** Loss of its PCIe
link can prevent Wi-Fi recovery after a power transition. The report
establishes a device-availability failure and makes no claim of system
crash or data corruption. |
| 8.4 Balance | High benefit for an affected machine and low regression
risk. The power trade-off is confined to DMI matches, and the PCI core
already implements the required endpoint and bridge policy. Actual
battery impact was not measured. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For backporting:** a vendor-described link failure,
four identified boards, a verified local power-management path, a clean
preimage match, successful compilation, and passing policy tests.
**Against:** matching systems lose a power-saving state, and substring
matching includes board-name variants. **Unresolved:** physical ASUS
results, deployed firmware strings, failure frequency, first affected
release, and power cost. |
| 9.2 Stable rules | The six criteria are assessed below against the
[local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:7). |
| 9.3 Exception | Hardware-specific power-management workaround. The
local stable rules explicitly recognize hardware quirks. |
| 9.4 Decision | Backport the candidate unchanged to v7.3.6. |

| Stable criterion | Assessment |
|---|---|
| 1. Obviously correct and tested | **PASS** for the software mechanism.
The patched object compiled and all 11 synthetic cases passed. Hardware
recovery remains unverified. |
| 2. Fixes a real user-facing bug | **PASS** — Realtek identifies the
boards, transition, and PCIe link failure. |
| 3. Important issue | **PASS** — the affected wireless adapter can lose
its link or fail to recover. |
| 4. Small and contained | **PASS** — 44 added lines in one file,
primarily the DMI table, with one probe call. |
| 5. No new feature or API | **PASS** — a private helper invokes
existing DMI and PCI APIs. |
| 6. Applies to this tree | **PASS** — identical preimage, successful
apply check, and successful object build. |

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked repository root, `HEAD`, Makefile version, and exact tag.
Read the full commit with `git show`. The initial sandbox launcher
failed because `/tmp` had exhausted its inodes. The subsequent checks
succeeded outside that launcher. The matching project directory had no
memory index. |
| 2 | Inspected the ordinary and function-context diffs and `--numstat`.
Verified both hunks, all four entries, the empty terminator, the early
return, and the placement of the probe call. |
| 3 | Ran line-limited blame, path-limited file and author history,
commit lookups, ancestry checks, and a `MAINTAINERS` lookup. Confirmed
the original driver was present by v5.16-rc1 and the candidate is in the
Torvalds `origin/master` history. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. The web reader and initial
archive searches failed. Direct lore mbox retrieval succeeded for both
threads, and mbox searches returned the results recorded above. The two
narrow stable searches returned lore’s no-match response. |
| 5 | Semcode was unavailable. Traced registrations, callers, callees,
DMI matching, bridge policy, ACPI state selection, system suspend, and
the xHCI precedent directly in source. |
| 6 | Compared Git blobs and working source, searched for equivalent
fixes, and ran `git apply --check`. Built the patched `pci.o` as a
temporary Kbuild target because the checkout’s `.config` disables rtw89.
`nm` confirmed references to both `dmi_first_match` and
`pci_d3cold_disable`. The driver source remained clean. |
| 7 | Checked rtw89 Kconfig, its maintainer entry, and 20 local
subsystem history entries for scope and activity. |
| 8 | Ran a temporary harness using the candidate’s helper and the local
DMI matcher and PCI flag-setting code, with bridge updates stubbed. All
11 cases passed, covering four board matches, substring matching, wrong
or missing fields, and previously disabled D3cold. Checked the suspend
control’s permissions. Physical link recovery, failure rate, and power
consumption remain unverified. |
| 9 | Compared those findings with the checked-out stable rules. The
recommendation rests on the vendor’s hardware report, verified local
applicability, and tested policy behavior. |

**YES**

 drivers/net/wireless/realtek/rtw89/pci.c | 44 ++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/pci.c b/drivers/net/wireless/realtek/rtw89/pci.c
index 8c3f4eb52cc5f..941fb5ca15b65 100644
--- a/drivers/net/wireless/realtek/rtw89/pci.c
+++ b/drivers/net/wireless/realtek/rtw89/pci.c
@@ -4766,6 +4766,49 @@ static const struct rtw89_hci_ops rtw89_pci_ops = {
 	.rst_bdram	= rtw89_pci_reset_bdram,
 };
 
+static void rtw89_pci_d3cold_quirks(struct rtw89_dev *rtwdev, struct pci_dev *pdev)
+{
+	static const struct dmi_system_id d3cold_quirks[] = {
+		{
+			.ident = "ASUS EXPERTBOOK B3406CMA",
+			.matches = {
+				DMI_MATCH(DMI_BOARD_VENDOR, "ASUS"),
+				DMI_MATCH(DMI_BOARD_NAME, "B3406CMA"),
+			},
+		},
+		{
+			.ident = "ASUS EXPERTBOOK B3606CMA",
+			.matches = {
+				DMI_MATCH(DMI_BOARD_VENDOR, "ASUS"),
+				DMI_MATCH(DMI_BOARD_NAME, "B3606CMA"),
+			},
+		},
+		{
+			.ident = "ASUS EXPERTBOOK P3406CMA",
+			.matches = {
+				DMI_MATCH(DMI_BOARD_VENDOR, "ASUS"),
+				DMI_MATCH(DMI_BOARD_NAME, "P3406CMA"),
+			},
+		},
+		{
+			.ident = "ASUS EXPERTBOOK P3606CMA",
+			.matches = {
+				DMI_MATCH(DMI_BOARD_VENDOR, "ASUS"),
+				DMI_MATCH(DMI_BOARD_NAME, "P3606CMA"),
+			},
+		},
+		{},
+	};
+	const struct dmi_system_id *match;
+
+	match = dmi_first_match(d3cold_quirks);
+	if (!match)
+		return;
+
+	rtw89_debug(rtwdev, RTW89_DBG_STATE, "Disable D3Cold on %s\n", match->ident);
+	pci_d3cold_disable(pdev);
+}
+
 int rtw89_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 {
 	struct rtw89_dev *rtwdev;
@@ -4791,6 +4834,7 @@ int rtw89_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	rtwdev->hci.rpwm_addr = pci_info->rpwm_addr;
 	rtwdev->hci.cpwm_addr = pci_info->cpwm_addr;
 
+	rtw89_pci_d3cold_quirks(rtwdev, pdev);
 	rtw89_check_quirks(rtwdev, info->quirks);
 	rtw89_check_pci_ssid_quirks(rtwdev, pdev, pci_info->ssid_quirks);
 
-- 
2.53.0

