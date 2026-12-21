Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874291;
	b=F9dN1kjW0+AihyJ/K/YwSLJ7/zueXhoIgRFq5NQQnwGQp0BZSckEttt1dL1a4ow9Gd0+
	 KhvxdA7FJa92fG9koqwyz2g9x9K/i5IRGW9ISaoCfRtHKHS4neCDBMWoewIQzNACqor/o
	 BRvFyopW1kjKreIzfDOTm4Fp98qbg+elmtkG9gB0XOP/WouGx14XvWJTFKptUt3HjLHMH
	 d2yNh7J0QG0jPENmeT3626dXkfqvlaNw7fYs/K2Z7wuZriAh1kHPgQE5MqQFY1ovy1R4W
	 oGLzSnvzv2CWjuRpn25jox93CMDtnA5dWH8KPkyDjDU5ULZylo3Kp4oUWmMIFKyNBjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874291;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=lhCceY6lYYM32ODpekmCM/F/GsAw2InwQJD+KWCldo4=;
	b=U00DOeALQ2gpTRZWI1k13Eh+9aNd4UOeyzmid5wiNHQn7KsP77uX2QfsWzBzzY8/+UdL
	 lnfzsGoVKcv0iFvUjgZg9hCB1Fi/pravxA+OELZBpF7Sq6RBJpnQVayI8nAo7gi4vveG6
	 ScneQvOne/ZlL8TcvsgMV9vL/ZBXd8ZLLrKrinrQTWT6oG1n1JbK41e7RrWXcuoTbzaro
	 4YzImBlmWbLNPlajxQ76IvJzNf9htFAwCrT91USevCbSPUmRizpOlHekhALI0qakQ/l4A
	 tfgmrg7GaFHxUmou3JcgK+f0eA7uyw+6hiMMEqiJVAKHlsQZMaobbBv9VVp5LFGRq/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTY66gF7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BF2610237A;
	Mon, 21 Dec 2026 17:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTY66gF7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2882B1F000D9;
	Mon, 21 Dec 2026 17:31:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874291;
	bh=lhCceY6lYYM32ODpekmCM/F/GsAw2InwQJD+KWCldo4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JTY66gF7ifHmtoOQf6wWMp3Kd56V9iUBYQy1UkVQ11NObchJas5Kjg7MH7c8PLWZy
	 dJuP2y8w6B+e1qIWFSe/7zPFFg+FXRfvYxN+lcy/MQ+r2t6vIrxpYK3/U1/Ek4IH4V
	 3njFpfINk9ZsIn8wuLPq4VgYLZ6J5qIKMvOQ50M45HRf2wljiRTAy/T6tzOJbp6Xko
	 4lSy0Mz+YooESxKatiQ4z31vIjOPHaxyvLtEQwntnFDoQdZfeV1K+Sot0ugut0f2T7
	 jJScnavbPXUF7bXNK0fMYoAf34s/NE9bylNLBfQPetzH3gehJMqCmhEfo7VMe1OfW9
	 CYSqv/cBi2lPg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Kamil Bienkiewicz <perceivalpercy@gmail.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: ath12k: advertise AP_VLAN interface mode for IPQ5332
Date: Mon, 21 Dec 2026 11:58:18 -0500
Message-ID: <20261221171316.1184659-583-sashal@kernel.org>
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

From: Kamil Bienkiewicz <perceivalpercy@gmail.com>

[ Upstream commit 6a0832c986f14518645714be87724f13e9d59a95 ]

Only the two QCN9274 hw_params advertise NL80211_IFTYPE_AP_VLAN; the
IPQ5332 entry does not. ath12k sets SW_CRYPTO_CONTROL, so mac80211 does
not add the mode on the driver's behalf either -- ieee80211_alloc_hw_nm()
only does that for drivers that leave SW_CRYPTO_CONTROL clear, leaving
the declaration to drivers that can transmit software-encrypted frames.

AP/VLAN is therefore absent from the wiphy, and creating an AP_VLAN
interface without NL80211_ATTR_4ADDR is rejected by
cfg80211_iftype_allowed():

  nl80211: Failed to create interface <name>: -95 (Operation not supported)

That is the path hostapd uses for dynamic per-station VLANs, in
hostapd_vlan_if_add(). The 4-address (WDS) case is not affected, as
cfg80211_iftype_allowed() short-circuits it on WIPHY_FLAG_4ADDR_AP,
which mac80211 sets unconditionally at alloc time.

The QCN9274 entries already declare AP_VLAN, and the transmit path is
shared Wi-Fi 7 code with no per-chip or per-bus gating, so IPQ5332 can
deliver it as well. AP_VLAN is a software interface type, so no
interface combination changes are needed.

On a mixed-bus single-wiphy group the effect is wider still, since
ath12k_mac_get_ifmodes() intersects interface_modes across all radios:
one IPQ5332 masks AP_VLAN for the QCN9274 radios too.

Advertise AP_VLAN on IPQ5332 as QCN9274 does. With the mode advertised,
a non-4addr AP_VLAN interface can be created on an AP interface of an
IPQ5332 + 2x QCN9274 single-wiphy group:

  # iw dev phy0.0-ap0 interface add tvlan0 type __ap_vlan
  # iw dev tvlan0 info
  Interface tvlan0
  	ifindex 19
  	wdev 0x9
  	addr 00:03:7f:12:0b:0b
  	type AP/VLAN
  	wiphy 0
  	Radios: 0 1 2

RADIUS-assigned dynamic VLANs were not exercised end to end.

Tested-on: IPQ5332 hw1.0 AHB WLAN.WBE.1.6-01270-QCAHKSWPL_SILICONZ-1
Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Signed-off-by: Kamil Bienkiewicz <perceivalpercy@gmail.com>
Reviewed-by: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
Link: https://patch.msgid.link/20260828005126.1685832-1-perceivalpercy@gmail.com
Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `6a0832c986f1` to the checked-out v7.3.6 tree.** The IPQ5332
hardware table omits a capability that the local ath12k transmit path
already implements. That omission makes the kernel reject the AP/VLAN
interface hostapd needs for dynamic per-station VLANs. On a shared
wireless device, one IPQ5332 also suppresses the capability for its
QCN9274 peers. The patch applies cleanly, the changed object compiles,
and the author verified interface creation on the affected three-radio
configuration. End-to-end RADIUS VLAN operation remains unverified.
[Upstream commit](https://kernel.googlesource.com/pub/scm/linux/kernel/g
it/ath/ath/+/6a0832c986f14518645714be87724f13e9d59a95)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `wifi: ath12k`. Action `advertise`. The patch
declares `NL80211_IFTYPE_AP_VLAN` for IPQ5332. |
| 1.2 Tags | `Tested-on` IPQ5332 hw1.0 AHB
`WLAN.WBE.1.6-01270-QCAHKSWPL_SILICONZ-1` and QCN9274 hw2.0 PCI
`WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1`. `Signed-off-by` Kamil
Bienkiewicz `<perceivalpercy@gmail.com>`. `Reviewed-by` Rameshkumar
Sundaram `<rameshkumar.sundaram@oss.qualcomm.com>`. `Signed-off-by` Jeff
Johnson `<jeff.johnson@oss.qualcomm.com>`. There are no `Fixes`,
`Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc` trailers. The
`Link` trailer points to the [v3 submission](https://patch.msgid.link/20
260828005126.1685832-1-perceivalpercy@gmail.com). |
| 1.3 Body | The described failure is `-EOPNOTSUPP` (`-95`) on non-four-
address AP/VLAN creation. The author shows `iw` successfully creating
the interface after the change on one IPQ5332 plus two QCN9274 radios.
The body gives hardware and firmware revisions, but no affected kernel
release. One detail needs correction for this checkout: mac80211 adds
the fallback AP/VLAN capability in `ieee80211_register_hw()`.
`ieee80211_alloc_hw_nm()` sets the separate `WIPHY_FLAG_4ADDR_AP` flag.
[Registration code](/home/sasha/linux-cve/net/mac80211/main.c:1365) ·
[Allocation code](/home/sasha/linux-cve/net/mac80211/main.c:862) |
| 1.4 Hidden fix | The verb “advertise” describes a real correctness
fix. The missing bit directly controls whether nl80211 permits an
existing interface-creation operation. [Rejection
site](/home/sasha/linux-cve/net/wireless/nl80211.c:5163) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`drivers/net/wireless/ath/ath12k/wifi7/hw.c`, with two insertions and
one deletion. The single hunk changes the IPQ5332 initializer in
`ath12k_wifi7_hw_params[]`. No function changes. |
| 2.2 Before and after | Before, IPQ5332 declares station, AP and mesh-
point modes. After, it also declares AP/VLAN. Registration consumes this
table, so the effect is visible when userspace queries capabilities or
requests an interface. [IPQ5332 mode mask](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/wifi7/hw.c:665) |
| 2.3 Mechanism | Capability-reporting error. `ath12k_mac_get_ifmodes()`
intersects every radio’s mask. With `SW_CRYPTO_CONTROL` set, mac80211
leaves AP/VLAN advertisement to the driver. The missing bit therefore
survives through registration and fails the non-four-address creation
check. [Radio intersection](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/mac.c:14414) · [Interface-type
check](/home/sasha/linux-cve/net/wireless/util.c:3006) |
| 2.4 Quality | The edit preserves all existing bits and matches both
QCN9274 entries. It changes no transmit instructions, locking, firmware
interface or UAPI. The residual risk is that the new advertisement
allows traffic on configurations beyond the author’s interface-creation
test. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | All three original IPQ5332 mode lines trace to
`5fa2fab69f59` (“wifi: ath12k: add ath12k_hw_params for IPQ5332”). The
commit is absent from v6.15, present in v6.16-rc1 and v6.16, and an
ancestor of local `HEAD`. The omission dates to the hardware entry’s
first mainline release, v6.16. |
| 3.2 Introducing commit | There is no `Fixes` trailer to follow.
Inspecting the blame-identified commit independently confirmed it
introduced the IPQ5332 table. |
| 3.3 File history | `26dd8ccdba4d` introduced ath12k dynamic VLAN
support. Two relevant follow-ups, `af1c6007a64e` for transmit metadata
and `a5f95d3d02d9` for multicast duplication, are also ancestors of
`HEAD`. Neither corrects the IPQ5332 mask. The candidate is a standalone
patch. |
| 3.4 Author and maintainer | A path-limited author search through the
candidate found this as Kamil Bienkiewicz’s only ath12k commit under
that name. Local `MAINTAINERS` identifies Jeff Johnson as the ath12k
maintainer. Johnson signed off, and Rameshkumar Sundaram reviewed the
change. [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:22297) |
| 3.5 Prerequisites | The existing interface type, per-chip masks,
shared transmit handling and mixed-radio registration logic are present
locally. No companion commit or backport adjustment is needed. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Revisions and review | `b4` and the retrieved mailboxes establish
v1, v2 and v3. Jeff Johnson requested a rebase of v1. On v2, Rameshkumar
Sundaram identified that four-address WDS bypasses this capability
check. The author acknowledged that a concurrent hostapd change
confounded the original WDS test. V3 kept the v2 code, corrected the
rationale and added the relevant non-four-address hardware test. The
newer-revision check returned the same v3 thread. [V1 discussion](https:
//lore.kernel.org/ath12k/20260728193105.1064227-1-
perceivalpercy@gmail.com/) · [V2 review](https://lore.kernel.org/ath12k/
88d5042e-21e2-497c-b86d-3cdf8c0642dc@oss.qualcomm.com/) · [V3 thread](ht
tps://lore.kernel.org/ath12k/20260828005126.1685832-1-
perceivalpercy@gmail.com/) |
| 4.2 Recipients | `b4 dig -w` returned the v2 recipients, including
Jeff Johnson, `linux-wireless` and `ath12k`. The v3 headers confirm the
same maintainer and lists, with Sundaram copied explicitly. |
| 4.3 Bug report | The linked material is the author’s submission and
hardware result. The evidence establishes successful post-fix interface
creation on one mixed-radio setup. I found no independent reporter,
affected-user count or end-to-end RADIUS test in those threads. |
| 4.4 Series | The maintainer’s v3 reply identifies the submission as
`1/1`. The revisions are successive versions of the same change.
[Maintainer reply](https://lore.kernel.org/ath12k/178897666026.2048605.8
140168520113839058.b4-ty@oss.qualcomm.com/) |
| 4.5 Stable discussion | The retrieved review threads contained no
stable nomination or outstanding objection. The direct stable-list query
returned HTTP 403, and the list-filtered `b4` query returned a server
error. Separate stable-list discussion remains **unverified** and
carries no weight in the decision. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified symbols | Only the static `ath12k_wifi7_hw_params[]`
table changes. |
| 5.2 Consumers | The Wi-Fi 7 AHB and PCI probe paths call
`ath12k_wifi7_hw_init()`, which selects a table entry by hardware
revision. Later, `ath12k_mac_hw_register()` obtains the group mask
through `ath12k_mac_get_ifmodes()`. These are probe and registration
paths. [Hardware selection](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/wifi7/hw.c:1221) · [Wiphy
assignment](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/mac.c:14890) |
| 5.3 Relevant callees | Registration sets `SW_CRYPTO_CONTROL` when the
group is outside raw mode, then calls `ieee80211_register_hw()`. For
transmission, the shared `ath12k_wifi7_mac_op_tx()` recognizes dynamic
VLAN frames and calls `ath12k_wifi7_dp_tx()`. Its software-encrypted
group-frame handling sets the firmware metadata and RAW/OPEN
encapsulation and encryption fields without an IPQ5332- or bus-specific
check. [Registration condition](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/mac.c:15008) · [Transmit
dispatch](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/wifi7/hw.c:1014) · [Metadata
handling](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c:346) |
| 5.4 Userspace path | `hostapd_vlan_if_add()` requests an AP/VLAN
interface. In the kernel, `NL80211_CMD_NEW_INTERFACE` reaches
`_nl80211_new_interface()`, which calls `cfg80211_iftype_allowed()`.
With four-address mode clear, the missing bit returns `-EOPNOTSUPP`
before `rdev_add_virtual_intf()` can reach mac80211’s
`ieee80211_add_iface()`. Four-address requests consult
`WIPHY_FLAG_4ADDR_AP` instead. [Hostapd source](https://android.googleso
urce.com/platform/external/wpa_supplicant_8/+/57c2d39/src/ap/ap_drv_ops.
c) · [Kernel request path](/home/sasha/linux-
cve/net/wireless/nl80211.c:5125) |
| 5.5 Sibling patterns | QCN9274 hw1.0 and hw2.0 both declare AP/VLAN.
The software-interface check used during interface-combination
validation already accepts AP/VLAN through the four-address AP
capability flag when needed. This explains why the patch requires no
interface-combination edit. [QCN9274 hw1.0](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/wifi7/hw.c:394) · [QCN9274
hw2.0](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/wifi7/hw.c:578) · [Combination
check](/home/sasha/linux-cve/net/mac80211/util.c:4365) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local bug | `git describe HEAD` reports **v7.3.6**, commit
`1a0388846138`. Its IPQ5332 entry still omits AP/VLAN. |
| 6.2 Backport difficulty | **Clean apply.** The entire local
`wifi7/hw.c` has the same Git blob ID as the candidate’s parent,
`7b86f324b2e68`. `git apply --check --verbose` passed. The patched
`hw.o` also compiled against this checkout’s configured x86-64 headers
in a temporary build directory. |
| 6.3 Equivalent fixes | The file history and current mode mask show no
equivalent IPQ5332 correction. The local transmit fixes address later
stages of packet handling and cannot bypass the earlier interface-
creation check. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL, hardware-specific.** The changed code
belongs to the Qualcomm ath12k Wi-Fi 7 driver. The effect can extend
across radios sharing the IPQ5332’s wiphy. |
| 7.2 Activity | The 20 most recent local ath12k commits include AHB
interrupt cleanup, transmit fixes and monitor receive fixes. The driver
is actively maintained, and the target file still matches the patch
preimage exactly. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Operators of ath12k IPQ5332 access points using
non-four-address AP/VLAN interfaces, including mixed IPQ5332/QCN9274
groups. The IPQ5332 probe is part of ath12k AHB support. [AHB device
match](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/wifi7/ahb.c:31) |
| 8.2 Trigger | On an affected non-raw-mode wiphy, the rejection is
deterministic when the AP/VLAN interface is requested. Direct creation
requires `CAP_NET_ADMIN` in the relevant network namespace. Deployment
frequency is unknown. [nl80211 command permissions](/home/sasha/linux-
cve/net/wireless/nl80211.c:19843) · [Capability
enforcement](/home/sasha/linux-cve/net/netlink/genetlink.c:1186) |
| 8.3 Failure severity | **MEDIUM.** A required network interface cannot
be created, blocking setup of dynamic per-station VLANs. The verified
failure is an operational one. The review provides no evidence of a
kernel crash, data loss or VLAN isolation breach. |
| 8.4 Risk versus benefit | **High benefit for affected deployments, low
regression risk.** One capability bit removes a deterministic setup
failure. Existing shared transmit support, the QCN9274 precedent and the
hardware creation test support the change. End-to-end traffic and RADIUS
assignment are the remaining test limits. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is the locally verified
rejection, the wider shared-radio impact, existing transmit support,
reviewer confirmation, successful hardware interface creation and an
exact patch preimage. The evidence limiting confidence is the scope of
runtime testing. The original WDS observation is excluded from the
justification. Separate stable-list discussion and deployment prevalence
remain unverified.

**9.2 Record:** Applying the requested criteria and the checkout’s
[stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:7):

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | The bit directly controls the
failing check. The author tested the corrected operation on hardware,
and the patched object compiled locally. |
| 2. Fixes a real user-facing bug | PASS | The kernel rejects an
interface required by hostapd’s dynamic VLAN path. |
| 3. Important issue | PASS | A complete configuration operation fails
on supported hardware and can fail across the shared radio group.
Functional severity is medium. |
| 4. Small and contained | PASS | One table entry, one bit, two lines
added and one removed. |
| 5. No new feature or API | PASS | The interface type and transmit
implementation already exist in this tree. |
| 6. Applies to the local tree | PASS | Identical preimage, successful
`git apply --check`, successful object build. |

**9.3 Record:** No exception is needed. This qualifies as a driver
capability-reporting bug for existing hardware.

**9.4 Record:** Backport the upstream change unchanged to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject in path-limited Git history and read the full
commit message and trailers. Confirmed the author, reviewer, firmware
revisions, reported test and test limitation. |
| 2 | Inspected `git show --numstat --stat` and the complete hunk.
Confirmed one initializer edit and no function or API changes. |
| 3 | Blamed the local and upstream-parent lines, inspected the
introducing and transmit-support commits, and checked ancestry with `git
merge-base --is-ancestor`. Searched the file and author histories with
path limits and checked `MAINTAINERS`. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w` and `-m` variants. The revision
listing had partial server errors, so I retrieved and read all three
revision threads by message ID. The newer-revision lookup returned the
same v3 mailbox. Direct web access to lore failed, but the retrieved
mailboxes supplied the review. The separate stable-list search remained
inconclusive. |
| 5 | Traced AHB/PCI probe, hardware-table selection, radio-mask
intersection, mac80211 registration, nl80211 creation, software-
interface handling and Wi-Fi 7 transmit metadata in local source.
Checked the hostapd AP/VLAN request against its source and the
reviewer’s explanation. |
| 6 | Verified `HEAD` with `git describe` and the Makefile, compared the
target blob to the upstream parent, and dry-ran the patch. Built the
exact patched `hw.c` as `hw.o` in a temporary copy and confirmed the
object contains the Wi-Fi 7 hardware table. This was an object build,
with no local hardware runtime test. |
| 7 | Read the driver’s maintainer entry, Kconfig, Makefiles, AHB device
match and 20 path-limited recent commits. |
| 8 | Checked the nl80211 command permissions, generic-netlink
capability enforcement, errno value and both branches of the interface-
type check. Used the v3 hardware result only for the interface-creation
outcome it demonstrates. |
| 9 | Compared the verified behavior, patch size, test coverage and
clean application against this checkout’s stable rules. RADIUS data-
plane behavior, user prevalence and any separate stable-list discussion
were excluded from the verdict. |

**YES**

 drivers/net/wireless/ath/ath12k/wifi7/hw.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hw.c b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
index 7b86f324b2e68..a20c218073449 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
@@ -664,7 +664,8 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 
 		.interface_modes = BIT(NL80211_IFTYPE_STATION) |
 				   BIT(NL80211_IFTYPE_AP) |
-				   BIT(NL80211_IFTYPE_MESH_POINT),
+				   BIT(NL80211_IFTYPE_MESH_POINT) |
+				   BIT(NL80211_IFTYPE_AP_VLAN),
 		.supports_monitor = true,
 		.supports_cong_ctrl_max_msdus = true,
 
-- 
2.53.0

