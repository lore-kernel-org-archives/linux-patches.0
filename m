Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875386;
	b=ysdHilPgepT254rJubgwjZXQmcbUOcj0bLooGGRMuC223PZIlioeKhs1ivkVhgeNF2+n
	 R42tlucKsrAxnFopc8RCyO1cWJbv0SOSN2He3LfW3JLVFk/yglA+M0curLKBSZ/+2zG7A
	 eMVdrWBzIfFH90WhFiK0RxVANrr1fR58qoCqnnUWp8yLdrCOwlVC5FZLudwrJF+Tqm5R1
	 6AQkZ1+8bSkaxOB6X2Nds6NjAf5gxB9om5t5NW0AZ0ELmWxpyDldYI9kU8twm0WhqDDH2
	 lp+OLYk4fMpP1zCOZ+5C4WYP3QLE91gwJbHuK406zYAsi3D5x5z2TNH+5IGvzRB0sIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875386;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=kJJg2B/S1jK8uw62/HyOrNYXzCnlyMBX78PO45VANtQ=;
	b=Hm15oD8NzePwEefuJrV+3c7sTGD9I+K3O4aGaySNleHrPJhZ5DisqZtezSWvwHRr3+oS
	 ym5oCLNAw1N/64bkM+Yj4pxvONpYhdea9qvEeSW6EZ95pO9nfVHMswgu42zNozqPsCpBk
	 WkvaG3o2Bh0e3XEvMHGuwRttA5mP3V+dC73GuOebD4v1ShXq2HAZho2KT9Z6nS+wugsQQ
	 owFdWo0bGbppMZErMD1DvIRYS3FfTrIlKN3x2fucwUa+KfVeS6XfiVV7mEhjE9xXSlJyv
	 b8R9gZYm6msnFHMga7x8cRLwgBZKeJnBs8MPeplSEB32EE8Jt4oGkJB/lMmdW57nwAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8RK5UKe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E76C6075AE6;
	Mon, 21 Dec 2026 17:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8RK5UKe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E0BD1F000D9;
	Mon, 21 Dec 2026 17:49:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875386;
	bh=kJJg2B/S1jK8uw62/HyOrNYXzCnlyMBX78PO45VANtQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b8RK5UKehWqKneznFKrTF/3TQKIOUOfCVVVm3CD2rLTr3X3e68b3HdhncybrtvGdT
	 YVc/7e002Ey8LZ/3EyAr62PVGVo727Hr0OhuVALkEWviG9OEB+iAvNyB17sIBPWAgJ
	 l4OVB3WfvdB0FHwUHcyJqvkLmX7JiFGjF/f9ZxOKIkmKHNCqLuva+Yw0qWdPP2UWex
	 PQmI2Sa3myF/jQw1mLzXZQRr9tE9Fizb+ve1ehBm5te+wHSaWPwQ6llCR+E1UnxpnI
	 pXszMtQXAzRR2DOmuHA+2Q9aUfeUvhSGyoZw9PXbOnLyXT+e2dZsSxYPd4snk/k/pt
	 MsDFsAQBYV7jg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Kiran Kumar K <kirankumark@marvell.com>,
	kmahammadraf <kmahammadraf@marvell.com>,
	Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>,
	Sasha Levin <sashal@kernel.org>,
	sgoutham@marvell.com,
	lcherian@marvell.com,
	gakula@marvell.com,
	jerinj@marvell.com,
	hkelam@marvell.com,
	sbhatta@marvell.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] octeontx2-af: fix inner LC ltype match for RSS flowkey
Date: Mon, 21 Dec 2026 12:08:26 -0500
Message-ID: <20261221171316.1184659-1191-sashal@kernel.org>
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

From: Kiran Kumar K <kirankumark@marvell.com>

[ Upstream commit 22dd6bb2bafdf8b9740773a1e05cdb4df7a09ca2 ]

Inner LC ltypes differ from outer LC ltypes, but RSS flowkey programming
was using outer LC IP/IP6 ltype masks for inner IP keys.

For inner IPv4/IPv6, match only the base IP ltype and do not include
extension-header matches. Keep existing outer LC masks unchanged.

This fixes inner-tunnel RSS key calculation and prevents mismatches in
inner IP flow classification.

Signed-off-by: kmahammadraf <kmahammadraf@marvell.com>
Signed-off-by: Kiran Kumar K <kirankumark@marvell.com>
Signed-off-by: Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `22dd6bb2bafd` to the checked-out Linux v7.3.6 tree.** The
current driver programs an inner IPv6 RSS field that also matches
tunneled ARP. The patch restores exact matching for inner IPv4 and IPv6
while preserving the outer IPv4-options and IPv6-extension matches. It
applies cleanly, and all 16 configurations in a local test of the field-
generation code passed. Packet steering on physical hardware remains
unverified.

### Phase 1 — Commit message forensics

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `octeontx2-af`, action `fix`. The intent is to
correct the layer-type match used to build an inner-tunnel receive-side
scaling (RSS) key. |
| 1.2 Tags | `Signed-off-by: kmahammadraf
<kmahammadraf@marvell.com>`<br>`Signed-off-by: Kiran Kumar K
<kirankumark@marvell.com>`<br>`Signed-off-by: Dave Miller <davem@davem-
thinkpadp1gen8.ibmlond.csb>`<br>These are the only trailers. Git
identifies Kiran Kumar K as the author. There is no separate reporter,
tester, reviewer, acknowledgment, link, `Fixes`, or stable trailer. |
| 1.3 Body | The author describes incorrect inner-tunnel RSS key
calculation caused by reuse of the outer IP masks. The message gives no
affected version, packet trace, reproducer, or test result. The
subject’s “inner LC” is imprecise. The actual inner parser layer is
**LG**. |
| 1.4 Hidden fix | This is an explicit correctness fix. The diff changes
which packet types qualify for address extraction into the RSS key. |

### Phase 2 — Diff and mechanism

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c`, **6 insertions
and 2 deletions**. Only `set_flowkey_fields()` changes. |
| 2.2 Hunks | The first hunk assigns the outer IPv4 mask before the
inner branch and sets the inner mask to `0xF`. The second removes the
trailing IPv4 assignment that would overwrite it and makes the
corresponding IPv6 change. The third removes the trailing IPv6
assignment. This is the normal RSS configuration path. |
| 2.3 Mechanism | The NIX register compares the masked parser type with
the masked programmed type. Both outer masks evaluate to `0xE`, which
ignores bit 0. That bit distinguishes inner IPv6 from inner ARP. The
default parser profile emits both types. |
| 2.4 Quality | `ltype_mask` is four bits wide, so `0xF` gives the
intended exact match. A compiled comparison of the original and patched
helpers confirmed that only the inner mask changed across all 16 tested
configurations. The diff introduces no allocation, locking, interface,
or error-path change. |

The register comparison gives the following complete match sets. The
IPv4 row describes the comparator result for numeric type `0` without
assuming what a particular packet does on hardware. [NIX flow-key
register definition](https://github.com/Gateworks/bdk-
newport/blob/sdk-10.1.1.0-newport/libbdk-arch/bdk-csrs-
nix.h#L17989-L18002) · [Local parser type
definitions](/home/sasha/linux-
cve/drivers/net/ethernet/marvell/octeontx2/af/npc.h:68) · [Local parser
profile for inner ARP](/home/sasha/linux-
cve/drivers/net/ethernet/marvell/octeontx2/af/npc_profile.h:16038)

| RSS field | Types accepted by v7.3.6 | Types accepted after patch |
|---|---|---|
| Inner IPv4, LG | `0`, `1` | `1` — inner IPv4 |
| Inner IPv6, LG | `2`, `3` | `2` — inner IPv6. Inner ARP is `3`. |
| Outer IPv4, LC | `2`, `3` | `2`, `3` — IPv4 and IPv4 with options |
| Outer IPv6, LC | `4`, `5` | `4`, `5` — IPv6 and IPv6 with extensions |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `206ff848a1ab` added the inner RSS cases in 2019. The
regression came later. `e23ac1095b9e` broadened the IPv6 mask and
`60795bbf0476` broadened the IPv4 mask. Each replaced a trailing `0xF`
assignment shared by the inner and outer cases. Both first appeared in
the mainline **v6.10** release and are ancestors of this checkout. |
| 3.2 `Fixes` target | The candidate has no `Fixes` trailer to follow.
Direct inspection of the two commits identified by blame establishes the
origin independently. Their messages explain the need to recognize outer
IPv6 extensions and IPv4 options. |
| 3.3 Related history | Recent file history includes CQ enable-state
fixes and RoCEv2 RSS support. Comparison with the candidate’s parent
shows that the local field-generation helper is identical. The
correction stands alone. |
| 3.4 Author | Kiran Kumar K is a recurring contributor to this driver.
The author history includes the original inner RSS cases, the IPv6
extension change, and later RSS offload work. The local `MAINTAINERS`
entry lists four other people for the AF driver. |
| 3.5 Prerequisites | The local tree has the inner-key mailbox bits, LG
parser types, four-bit mask field, and runtime RSS algorithm
reservation. The patch uses existing definitions and requires no
prerequisite backport. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the patch by patch ID.
`b4 dig -a` identified an October 23, 2026 v1. An automated review
flagged the LC/LG wording and identified both regression commits.
Another bot asked how the issue was discovered and which hardware was
tested. The three replies recorded by Patchwork contain no NAK or
hardware-test report. [Original submission](https://patch.msgid.link/202
61023071905.2922825-1-kmahammadraf@marvell.com) · [Archived replies](htt
ps://patchwork.kernel.org/api/1.2/patches/14909696/comments/) |
| 4.2 Recipients | `b4 dig -w` confirmed that `netdev`, `linux-kernel`,
all four listed AF maintainers, and the networking maintainers received
the patch. There is no formal `Reviewed-by` trailer. [Original mail
headers](https://lists.openwall.net/linux-kernel/2026/10/23/535) |
| 4.3 Bug report and testing | Neither the commit nor the retrieved
discussion identifies an affected installation, user count, or hardware
test. Patchwork marked the 32-bit, allmodconfig-warning, and Clang build
checks successful. Its aggregate also includes broader test warnings and
a missing-`Fixes` metadata failure. [Patchwork
checks](https://patchwork.kernel.org/api/1.2/patches/14909696/checks/) |
| 4.4 Series | Patchwork records one patch in v1. The exact-subject
project search returned that submission. No companion patch or later
revision was found. [Series
record](https://patchwork.kernel.org/api/1.2/series/1191860/) |
| 4.5 Stable discussion | The automated netdev review suggested adding
the two regression tags to help the fix reach affected trees. The stable
archive mirror returned no result for the candidate subject or SHA.
Direct lore access was intermittent, so archive coverage is incomplete.
[Review](https://lists.openwall.net/netdev/2026/10/27/127) · [Stable
archive query](https://lore-
kernel.gnuweeb.org/stable/?q=s%3A%22inner+LC+ltype%22) |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | `set_flowkey_fields()` is the only modified function.
|
| 5.2 Callers | Its sole direct caller is `reserve_flowkey_alg_idx()`.
Both NIX initialization and the AF RSS mailbox handler call that
reservation function. Initialization requests outer IP keys. The mailbox
path can request inner keys when reserving a new algorithm. |
| 5.3 Callees and effects | The helper clears and fills the algorithm
fields using `memset`, `fls`, and `memcpy` among its operations. Its
caller writes the resulting words to `NIX_AF_RX_FLOW_KEY_ALGX_FIELDX`.
The mailbox handler then associates the algorithm index with the
requested RSS configuration. [Local helper and register
writer](/home/sasha/linux-
cve/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c:4381) |
| 5.4 Userspace reachability | DPDK’s CNXK driver provides a concrete
caller. It maps an inner RSS request to the inner IPv4/IPv6 bits and
sends `NIX_RSS_FLOWKEY_CFG` through a device function’s mailbox. The
local AF handles that message. The local Linux NIC ethtool setter does
not select those inner bits. [DPDK key selection](https://github.com/DPD
K/dpdk/blob/v25.11/drivers/net/cnxk/cnxk_ethdev.c#L968-L1015) · [DPDK
mailbox request](https://github.com/DPDK/dpdk/blob/v25.11/drivers/common
/cnxk/roc_nix_rss.c#L297-L333) · [Local AF handler](/home/sasha/linux-
cve/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c:4415) |
| 5.5 Similar patterns | The local NIX parser profile independently uses
`0x0F` for inner IPv4 and IPv6 and `0x0E` for their outer counterparts.
The adjacent inner Ethernet destination-address RSS case also uses an
exact mask. [Parser profile](/home/sasha/linux-
cve/drivers/net/ethernet/marvell/octeontx2/af/npc_profile.h:16515) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The Makefile agrees. Both trailing outer-mask
assignments are present in the checked-out source. [IPv4
assignment](/home/sasha/linux-
cve/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c:4136) · [IPv6
assignment](/home/sasha/linux-
cve/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c:4165) |
| 6.2 Application | `git apply --check --verbose` succeeded for all
three hunks, each at a one-line offset. No backport adjustment is
required. |
| 6.3 Related fixes | Local history contains both outer-header fixes.
Direct inspection and execution of the local helper confirm that the
inner fields still receive `0xE`. There is no equivalent local
correction. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Subsystem | **PERIPHERAL by reach** under the requested
classification. This is the Marvell OcteonTX2 RVU Admin Function
Ethernet driver, selected by `CONFIG_OCTEONTX2_AF`. It supplies hardware
configuration for supported PFs and VFs. [Driver
Kconfig](/home/sasha/linux-
cve/drivers/net/ethernet/marvell/octeontx2/Kconfig:9) |
| 7.2 Activity | The last 20 local AF-directory changes span
July–October 2026 and include fixes for queue configuration, SR-IOV,
mailbox lifetime, and resource cleanup. The affected RSS assignments
date to 2024. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of supported hardware who configure RSS over
inner tunnel IP addresses. The default outer-IP algorithms do not
exercise the faulty selection. |
| 8.2 Trigger | A device-function client selects an inner IP RSS key,
and traffic reaches that algorithm with a parser type admitted by the
overbroad mask. This is deterministic. Configuration through an assigned
userspace device function is verified. A general unprivileged
configuration path and production frequency are unverified. |
| 8.3 Severity | **MEDIUM — receive-steering correctness.** For example,
a tunneled ARP header can qualify for the configured IPv6 address
extraction. That gives RSS incorrect hash input and can change receive-
queue selection. No crash, packet loss, or measured throughput impact
was established. [Local ingress and queue-selection
documentation](/home/sasha/linux-cve/Documentation/networking/device_dri
vers/ethernet/marvell/octeontx2.rst:146) |
| 8.4 Trade-off | **Meaningful benefit for affected deployments, low
regression risk.** The patch restores the historically exact inner
encoding. Byte-for-byte comparison of the generated fields showed
identical outer configurations and identical inner configurations apart
from the mask. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is a demonstrable selector
collision, a parser profile that emits the colliding type, a verified
userspace client, two identified regression commits in the local tree,
and a cleanly applicable correction. The limits are the hardware-
specific population and the absence of a packet-level hardware test or
production measurements.

**9.2 Record:** The local stable rules include concrete user-visible
correctness problems among qualifying fixes. [Local stable-kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:6)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Documented register
semantics, 16 passing software configurations, and successful build
checks. Hardware validation is unverified. |
| Fixes a real user-affecting bug | **PASS** | An existing userspace
driver can request an inner IPv6 key whose mask also accepts ARP. |
| Important issue | **PASS** | The hardware receives an incorrect
selector for an existing packet-steering function. Severity is medium. |
| Small and contained | **PASS** | One function, one file, `+6/−2`. |
| No new feature or API | **PASS** | Only an existing register field’s
value changes for the two inner IP cases. |
| Applies to the local tree | **PASS** | All hunks passed the dry run. |

**9.3 Record:** No exception category is needed. This is a driver
programming regression.

**9.4 Record:** Restoring exact inner-layer matching is warranted for
v7.3.6 on the verified functional impact alone.

### Verification

- **Phase 1.** Located the candidate with a path-limited subject search
  and read the Git author, body, and trailers. The subject, body, and
  sign-offs match the supplied candidate.
- **Phase 2.** Checked the commit diff, numstat, local parser enums,
  four-bit register layout, and the BDK definition of the specific flow-
  key register. Enumerated all 16 possible parser values for each
  selector to produce the match-set table.
- **Phase 3.** Blamed the changed ranges, inspected both introducing
  diffs, and tested ancestry. Both regressions are absent at
  `v6.10-rc7`, present at `v6.10`, and present at `HEAD`. Checked path-
  limited file, function, and author history, the AF maintainer entry,
  and candidate ancestry in `origin/master`.
- **Phase 4.** Ran `b4 dig -c`, `-a`, and `-w`. The combined `-a -w`
  invocation was rejected because the options are mutually exclusive.
  Separate invocations recovered the revision and recipients. Direct
  lore requests returned intermittent HTTP 403/503 errors, and an
  alternate archive request timed out. The original message, comments,
  series, and CI checks were recovered through mail mirrors and
  Patchwork. A project-scoped Patchwork search succeeded after an
  unscoped query returned HTTP 400. Stable mirror searches by subject
  and SHA returned no results.
- **Phase 5.** Semcode was unavailable. Used `git grep`, `rg`, and
  function-body inspection to trace the mailbox, reservation, field
  generation, register writes, and initialization defaults. Cross-
  checked the Linux ethtool setter, DPDK request construction, default
  parser actions, and sibling exact-mask uses.
- **Phase 6.** Checked `HEAD`, the Makefile, local assignments, file
  history, and candidate-parent differences. The local helper matched
  the candidate parent exactly. The patch dry run succeeded, and the
  working-tree diff was clean.
- **Phase 7.** Read the driver Kconfig and `MAINTAINERS` entry, and
  inspected the last 20 AF-directory commits to establish scope and
  activity.
- **Phase 8.** Compiled and executed the original and patched helpers in
  an isolated software harness. Tested inner and outer IPv4 and IPv6
  with default, source-only, destination-only, and both-address
  selections. All 16 passed. Also checked the driver documentation
  connecting RSS to receive-queue selection.
- **Phase 9.** Compared the verified behavior, patch size, test results,
  and applicability with the local stable rules. **Unverified:**
  physical-device packet hashes and queue outcomes, affected user count,
  production frequency, and comprehensive stable-list coverage.

**YES**

 drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
index 95f782d479276..9cace7c4c9e15 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
@@ -4112,9 +4112,12 @@ static int set_flowkey_fields(struct nix_rx_flowkey_alg *alg, u32 flow_cfg)
 		case NIX_FLOW_KEY_TYPE_INNR_IPV4:
 			field->lid = NPC_LID_LC;
 			field->ltype_match = NPC_LT_LC_IP;
+			field->ltype_mask = NPC_LT_LC_IP_MATCH_MSK;
+
 			if (key_type == NIX_FLOW_KEY_TYPE_INNR_IPV4) {
 				field->lid = NPC_LID_LG;
 				field->ltype_match = NPC_LT_LG_TU_IP;
+				field->ltype_mask = 0xF;
 			}
 			field->hdr_offset = 12; /* SIP offset */
 			field->bytesm1 = 7; /* SIP + DIP, 8 bytes */
@@ -4133,16 +4136,18 @@ static int set_flowkey_fields(struct nix_rx_flowkey_alg *alg, u32 flow_cfg)
 					field->bytesm1 = 3; /* DIP, 4 bytes */
 				}
 			}
-			field->ltype_mask = NPC_LT_LC_IP_MATCH_MSK;
 			keyoff_marker = false;
 			break;
 		case NIX_FLOW_KEY_TYPE_IPV6:
 		case NIX_FLOW_KEY_TYPE_INNR_IPV6:
 			field->lid = NPC_LID_LC;
 			field->ltype_match = NPC_LT_LC_IP6;
+			field->ltype_mask = NPC_LT_LC_IP6_MATCH_MSK;
+
 			if (key_type == NIX_FLOW_KEY_TYPE_INNR_IPV6) {
 				field->lid = NPC_LID_LG;
 				field->ltype_match = NPC_LT_LG_TU_IP6;
+				field->ltype_mask = 0xF;
 			}
 			field->hdr_offset = 8; /* SIP offset */
 			field->bytesm1 = 31; /* SIP + DIP, 32 bytes */
@@ -4162,7 +4167,6 @@ static int set_flowkey_fields(struct nix_rx_flowkey_alg *alg, u32 flow_cfg)
 					field->bytesm1 = 15; /* DIP,16 bytes */
 				}
 			}
-			field->ltype_mask = NPC_LT_LC_IP6_MATCH_MSK;
 			break;
 		case NIX_FLOW_KEY_TYPE_TCP:
 		case NIX_FLOW_KEY_TYPE_UDP:
-- 
2.53.0

