Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875375;
	b=uyTqyNPQGKAajUCfnN8P8fWtxPHn+aiO0EAe+5w0S7aytE357wZ2AWcmpauYMQbGLLE0
	 ONufTGO0Uzqb3HU0sty89bf1GJTwxOL2qsqH+qN5awWD/R4Df1sIoZHzgWO9z5ylvi5Ek
	 UP5USVdYzH3olLQC7kQrUw7orVsOUnXWWHrow9rTsXYL5hXZ8DyKNWpPP0iQ9LsuRc36k
	 4kdZf0UleI9Cx6CFGsqme9rVzw+X5z5hxsQ10ccSZsA5clGoxxmAcZLSLJf+rB87ClJe5
	 WZytk0cG1nJVxOYdWJ4Tynu+2Qa852viveFXFhVr9T2I3WlhtScb8PBIK5Px27ulHTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875375;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Dz7mgTxNMD8psRT3k/1SDvwLJUpzzRry6VoPB+Imeno=;
	b=kdNxKMqXxvc5EU52YcEZVHtTBCGFY65FsNSBZ83yOxtvhhbRi9RHysF7mkQ/GP2+/h/n
	 DZX6xXahA7P64loAWODbGZbKUrrtM9c1ksYnjVBNRznr1xDMCRCaZRm5/yrFr8P5s5p9h
	 FfODWJSPAdMMmR0PWogeSfinl6Qmmkf4urVnKClIAGGc5//P10X+BLEW0SMkTsHnNlqku
	 hoshfvvNc7LIZwlaHbz60C2n7xQiRrGKWD2Cb/ZgvbA6otPGldiCu0inE0fFFEgYFg3mk
	 sm+Y+cufpVCIhv+Gx5FP5/XBmOMX824SqOLbIHbRh0mbFIjaZia0NsbQDYc29jH42JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HlaseDJp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E748B608DAAB;
	Mon, 21 Dec 2026 17:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HlaseDJp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 228801F008B3;
	Mon, 21 Dec 2026 17:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875374;
	bh=Dz7mgTxNMD8psRT3k/1SDvwLJUpzzRry6VoPB+Imeno=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HlaseDJptD9GXO7vDNkblxUZSNv27ZY7nKVfhM2ubnLLdO5cEVrN2pOV76o3ePjg1
	 ipiG1qJgrPnL7BBF7EN6+N6xCvm8caWD4YBPy0tzQ9VOFWAfAi6DU6KLVhTKklp8zW
	 561eXa/bGejyqcdw6U4aj4H1H3KVY1oPGfncQ8OeGxmMLPswC4E+tvqtTX1uZ9FNvr
	 i37Cg+y/vxgFSIZP6V7InSci8pH2a/cS3q88S5RrEMhvbLkZS0g4ijte3ShC7gxh/s
	 OkWIPORBbSwmrUSJKQGo6HuWnrWaZSUa/hGw1c/F7iNPicVj33Y01NBAtowMnS9AvS
	 PbSV2L3sD5MeQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Vitor Soares <vitor.soares@toradex.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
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
Subject: [PATCH AUTOSEL 7.3] wifi: ath12k: advertise interface MAC address pool
Date: Mon, 21 Dec 2026 12:08:21 -0500
Message-ID: <20261221171316.1184659-1186-sashal@kernel.org>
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

From: Vitor Soares <vitor.soares@toradex.com>

[ Upstream commit 4b2f8de21708c02203a31e2e83f8240dbdc702e8 ]

ath12k supports creating vdevs with addresses provided by mac80211.
Userspace can already make concurrent interfaces work by explicitly
assigning different locally administered addresses.

However, ath12k does not advertise an address list, so when a second
interface is created without an explicit address, mac80211 has nothing
to pick from and falls back to the permanent address. If the first
interface is already running with that address, bringing up the second
one fails with -ENOTUNIQ.

As in ath11k, provide a list of usable addresses so
ieee80211_assign_perm_addr() can hand each new interface an unused one.
Keep the first entry as the wiphy's permanent MAC address. Generate the
remaining entries as locally administered variants by changing only the
upper nibble of the first octet, which naturally limits the pool to 16
unique addresses.

The cfg80211 definition of wiphy->addresses does not specify where the
addresses must come from. Some ath12k platforms use it as an interface
MAC address pool, while others use it for firmware-provided per-radio
addresses. Gate the generated address pool behind
advertise_iface_mac_pool and enable it for WCN7850 and QCC2072. The flag
is read from the first radio, as all radios behind a wiphy are
expected to have the same setting.

Other platforms keep the existing behavior.

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00074-QCACOLSWPL_V1_TO_SILICONZ-1

Assisted-by: LLM
Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
Tested-by: Kang Yang <kang.yang@oss.qualcomm.com>
Reviewed-by: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Link: https://patch.msgid.link/20260922200643.1133491-2-ivitro@gmail.com
Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `4b2f8de21708c` to the checked-out v7.3.6 tree.** On WCN7850
and QCC2072, ath12k advertises interface combinations that can run
together, but automatic MAC assignment can give both interfaces the
permanent address. mac80211 then rejects the second interface at bring-
up with `-ENOTUNIQ`. The patch fixes that default path on the two tested
chips. It applies cleanly, and both changed C files compiled against the
local v7.3.6 headers.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `wifi: ath12k`. Action `advertise`. The
  driver supplies a per-wiphy MAC address pool so mac80211 can choose an
  unused address for a new interface.
- **1.2 Record:** The commit carries the following tags. It has no
  `Fixes`, `Reported-by`, `Acked-by`, or `Cc: stable` trailer. [Original
  submission](https://lore.kernel.org/ath12k/20260922200643.1133491-2-
  ivitro@gmail.com/)

  | Tag | Value |
  |---|---|
  | `Tested-on` | WCN7850 hw2.0 PCI
  `WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3` |
  | `Tested-on` | QCC2072 hw1.0 PCI
  `WLAN.COL.1.0.c2-00074-QCACOLSWPL_V1_TO_SILICONZ-1` |
  | `Assisted-by` | LLM |
  | `Signed-off-by` | Vitor Soares `<vitor.soares@toradex.com>` |
  | `Tested-by` | Kang Yang `<kang.yang@oss.qualcomm.com>` |
  | `Reviewed-by` | Rameshkumar Sundaram
  `<rameshkumar.sundaram@oss.qualcomm.com>` |
  | `Reviewed-by` | Baochen Qiang `<baochen.qiang@oss.qualcomm.com>` |
  | `Link` | [20260922200643.1133491-2-
  ivitro@gmail.com](https://patch.msgid.link/20260922200643.1133491-2-
  ivitro@gmail.com) |
  | `Signed-off-by` | Jeff Johnson `<jeff.johnson@oss.qualcomm.com>` |

- **1.3 Record:** The failure occurs when an interface is brought up
  alongside a running interface with the same MAC and their types
  require distinct addresses. The author reports that assigning distinct
  addresses explicitly works. The message gives the errno and firmware
  versions, with no kernel-version claim or crash trace.
- **1.4 Record:** The subject describes an addition, but the body
  identifies a functional bug. The local driver already accepts the
  address supplied by mac80211 when it creates a firmware vdev. The
  missing part is automatic address selection. [Local vdev
  creation](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath12k/mac.c:10468)

### Phase 2 — Diff

- **2.1 Record:** Three ath12k files change, totaling **61 insertions
  and zero deletions**. `hw.h` adds one line to `struct
  ath12k_hw_params`. `mac.c` adds 54 lines across two new helpers and
  the existing hardware registration and unregistration functions.
  `wifi7/hw.c` adds six hardware-table initializers.
- **2.2 Record:** The header hunk adds the hardware flag. The first
  `mac.c` hunk adds pool setup and cleanup. The other three call setup
  immediately after setting the permanent address, free the pool on
  normal unregister, and free it on registration unwind. The six table
  hunks enable WCN7850 hw2.0 and QCC2072 hw1.0 and disable the flag for
  both QCN9274 revisions, IPQ5332, and IPQ5424.
- **2.3 Record:** This is a driver configuration and address-selection
  bug. Entry zero copies the permanent address. Each subsequent entry
  sets the local-address bit and increments the upper nibble by its
  index. The pool is capped at the smaller of the configured vdev count
  and 16. That cap keeps entries distinct even when the permanent
  address is already locally administered.
- **2.4 Record:** The first entry satisfies cfg80211’s permanent-address
  check. Allocation failure lets registration continue with its previous
  behavior. Cleanup frees the allocation and resets both pointer and
  count. I found no other ath12k writer of the wiphy address list in
  this tree. The remaining design assumption is that radios sharing a
  wiphy agree on the capability flag. [cfg80211 registration
  checks](/home/sasha/linux-cve/net/wireless/core.c:1007)

### Phase 3 — Git history

- **3.1 Record:** The permanent-address-only setup dates to the original
  driver, `d889913205cf7`, first released in v6.3. WCN7850 initially
  advertised station mode alone. The verified station-plus-AP case
  became relevant with `ed7e818a7b501` in v6.8. QCC2072 gained its
  hardware parameters in `12048e2c052b1` and PCI enablement in
  `d8e1f4a193101` in v7.0. Blame attributes the current permanent-
  address assignment to the later registration refactor `ba12f08f31674`.
- **3.2 Record:** There is no `Fixes` target to follow. Inspection of
  the original source and ancestry checks independently establish that
  the omission and both devices’ relevant support predate this checkout.
- **3.3 Record:** Recent local changes include `afeeced83707b` and
  `2d6acb04562dd`, both concerning management-TX IDR cleanup. Neither
  supplies interface addresses. The candidate is a standalone patch.
- **3.4 Record:** The path-limited author search found this submission
  in the candidate history and no earlier ath12k commit by Vitor Soares
  in the local history searched. `MAINTAINERS` names Jeff Johnson, the
  final signatory, as the ath12k maintainer. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:22297)
- **3.5 Record:** The checkout has the per-wiphy registration functions,
  hardware table, `TARGET_NUM_VDEVS()`, `kzalloc_objs()`, and mac80211
  address-list consumer. No prerequisite commit or source adaptation was
  needed for the local object build.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched v4 by exact patch ID. Its revision
  search found v3 and v4. The v4 changelog linked v1 and v2 under the
  earlier subject. Baochen Qiang reported that a similar broad
  implementation broke QCN9274. Kang Yang requested a hardware gate
  because platforms use the address list differently. Subsequent
  revisions added the gate, reset the list on cleanup, included QCC2072,
  and documented the first-radio choice. The v4 thread contains two
  positive reviews and no outstanding objection or stable nomination.
  [Initial hardware concern](https://lore.kernel.org/ath12k/54f89935-
  526c-4582-a8ca-4f645257db53@oss.qualcomm.com/) · [Hardware-gating rati
  onale](https://lore.kernel.org/ath12k/24d3c84a-a4a8-47c5-ba46-
  1d928b463f56@oss.qualcomm.com/) · [Final thread](https://lore.kernel.o
  rg/ath12k/20260922200643.1133491-2-ivitro@gmail.com/)
- **4.2 Record:** `b4 dig -w` confirmed that Jeff Johnson, Baochen
  Qiang, Kang Yang, `ath12k`, `linux-wireless`, and `linux-kernel` were
  original recipients. Rameshkumar Sundaram and Baochen Qiang supplied
  the recorded reviews.
- **4.3 Record:** The linked submission is the bug description. Kang
  Yang independently showed three created QCC2072 interfaces with
  distinct addresses. That output verifies automatic assignment. It does
  not demonstrate three simultaneously running stations, and the local
  driver advertises a one-station limit. The number of affected users is
  unknown. [QCC2072 test output](https://lore.kernel.org/ath12k/974e540d
  -d6e2-4ebf-8714-98e4056083d9@oss.qualcomm.com/) · [Local interface
  limits](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath12k/mac.c:14485)
- **4.4 Record:** The maintainer’s response identifies the patch as
  `1/1`. The four submissions are revisions of the same change. No
  companion patch was identified. [Maintainer response](https://lore.ker
  nel.org/ath12k/179155393169.875832.17468268809769517120.b4-
  ty@oss.qualcomm.com/)
- **4.5 Record:** A stable-list archive search for the subject or ath12k
  with `ENOTUNIQ` returned no matching discussion. A control search
  returned other ath12k stable mail. The verdict relies on the local
  code and hardware evidence.

### Phase 5 — Code semantics

- **5.1 Record:** The new functions are
  `ath12k_mac_setup_mac_address_list()` and
  `ath12k_mac_cleanup_mac_address_list()`. The modified functions are
  `ath12k_mac_hw_register()` and `ath12k_mac_hw_unregister()`.
- **5.2 Record:** `ath12k_mac_register()` calls hardware registration
  for each hardware instance. `ath12k_mac_unregister()` and partial-
  registration rollback call hardware unregistration. Pool setup
  therefore runs at device registration. Cleanup runs on registration
  failure or device teardown. [Local callers](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath12k/mac.c:15316)
- **5.3 Record:** Setup reads radio zero’s hardware parameters, bounds
  the count, allocates the array, copies the addresses, and publishes it
  before `ieee80211_register_hw()`. When hardware was registered,
  teardown calls `ieee80211_unregister_hw()` before freeing the list.
  The local WMI vdev-create path accepts the link or vif MAC selected by
  mac80211. [Registration](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath12k/mac.c:15042) · [WMI address
  handling](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath12k/wmi.c:944)
- **5.4 Record:** `NL80211_CMD_NEW_INTERFACE` reaches
  `ieee80211_add_iface()`, then `ieee80211_if_add()` and
  `ieee80211_assign_perm_addr()`. With a zero mask and at most one
  advertised address, assignment returns the permanent MAC. With a pool,
  it scans for an unused entry. Later, `ieee80211_open()` calls
  `ieee80211_check_concurrent_iface()`, which returns `-ENOTUNIQ` for a
  disallowed duplicate. Station plus AP is one such pair. [Address
  selection](/home/sasha/linux-cve/net/mac80211/iface.c:2139) ·
  [Duplicate check](/home/sasha/linux-cve/net/mac80211/iface.c:329) ·
  [Open path](/home/sasha/linux-cve/net/mac80211/iface.c:461)
- **5.5 Record:** The sibling ath11k driver already advertises a
  hardware-gated interface address list. Its arithmetic differs
  slightly. I checked the ath12k candidate’s arithmetic independently
  for all 128 unicast first octets and every pool size from 2 through
  16. All 1,920 cases preserved entry zero and produced distinct locally
  administered unicast secondary addresses. [ath11k
  implementation](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath11k/mac.c:10272)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. Both hardware entries exist and advertise station and
  AP modes. Local ath12k registration sets the permanent address and
  supplies neither an address list nor an address mask. The reported
  failure path exists here. [Registration site](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath12k/mac.c:14881) · [WCN7850
  modes](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath12k/wifi7/hw.c:483) · [QCC2072
  modes](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath12k/wifi7/hw.c:750)
- **6.2 Record:** `git apply --check --verbose` accepted every upstream
  hunk with line offsets only. In a disposable copy, the patch also
  applied with zero fuzz. The patched `mac.o` and `wifi7/hw.o` both
  compiled against this tree’s prepared headers with `CONFIG_ATH12K=m`
  for the build.
- **6.3 Record:** A path-limited history search found no equivalent fix.
  Inspection of the current registration code and the driver-wide search
  for address-list or mask assignments confirmed the omission directly.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT**, with driver-specific scope. The change
  affects Qualcomm ath12k Wi-Fi hardware. All modified files are in
  ath12k. [Driver Kconfig](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath12k/Kconfig:2)
- **7.2 Record:** The subsystem is actively maintained. Its latest 20
  local commits include fixes to management-TX cleanup, NAPI error
  paths, DMA handling, and RX buffers. The address-selection omission
  predates that recent activity.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of WCN7850 hw2.0 or
  QCC2072 hw1.0 with ath12k enabled who need concurrent interfaces with
  distinct MACs. Both chip entries advertise a supported station-plus-AP
  combination subject to the driver’s existing limits. [Combination
  setup](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath12k/mac.c:14450)
- **8.2 Record:** The trigger is deterministic under the stated
  conditions. One interface is running, the second receives the same
  default MAC, and their types require different addresses. An
  explicitly supplied valid, distinct MAC avoids this collision.
  Creating the interface through nl80211 requires `CAP_NET_ADMIN` in the
  applicable namespace. [Explicit address handling](/home/sasha/linux-
  cve/net/mac80211/iface.c:2352) · [nl80211
  permission](/home/sasha/linux-cve/net/wireless/nl80211.c:19843) ·
  [Capability enforcement](/home/sasha/linux-
  cve/net/netlink/genetlink.c:1186)
- **8.3 Record:** **MEDIUM severity.** The second interface cannot be
  brought up, which blocks an advertised networking configuration with
  default addressing. The verified failure is an errno returned to the
  caller.
- **8.4 Record:** **High benefit for affected configurations, low
  regression risk.** The workaround requires userspace to manage
  addresses. The fix supplies them once at registration, limits
  generation to two tested chips, preserves the permanent address, and
  leaves the driver’s interface-combination limits intact.

### Phase 9 — Synthesis and stable rules

- **9.1 Record:** Evidence for backporting includes a reachable
  functional failure, existing hardware support for the operation, tests
  on both enabled chips, two reviews, clean application, and successful
  local object builds. Factors weighing against it are the available
  workaround, limited hardware scope, and the size of the default-
  context diff. Local runtime behavior on physical hardware and the
  affected-user count remain unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:8)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Hardware test records,
  independent QCC2072 address output, arithmetic check, and local
  compilation |
  | Fixes a real user-visible bug | PASS | Local mac80211 rejects the
  duplicate at bring-up |
  | Important issue | PASS | A supported concurrent configuration fails
  under default addressing |
  | Small and contained | PASS | 61 added lines in one driver. The
  normal three-context diff has 127 changed-plus-context lines, above
  the documented 100-line limit. The identical change with one context
  line has 83 and also passes the local apply check |
  | No new feature or API | PASS | Uses existing `wiphy->addresses` and
  existing vdev capabilities |
  | Applies to this tree | PASS | All hunks apply unmodified and both
  affected objects compile |

- **9.3 Record:** No automatic exception is needed. This is a hardware-
  gated correction to default addressing for an existing operation.
- **9.4 Record:** The verified bring-up failure and narrow, tested
  remedy justify backporting the commit to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the repository root and HEAD, checked the Makefile
version, found the upstream commit by path-limited subject search, and
read the full message and trailers. Initial sandbox commands failed
before execution because `/tmp` had exhausted its inode allocation. The
checkout checks succeeded on retry. The matching project directory had
no `memory/` subdirectory. |
| 2 | Read the full upstream diff and `git show --numstat`. Counted
`+1`, `+54`, and `+6`. Checked every hardware initializer, allocation
branch, registration call site, and cleanup path. |
| 3 | Ran scoped blame on all three files, inspected the original driver
and device-enablement commits, and checked release boundaries and local
ancestry with `git merge-base --is-ancestor`. Examined file, author, and
function histories and the local maintainer entry. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read v1 through v4, the
QCC2072 test, review replies, and the maintainer response. Direct web
fetches failed, including HTTP 403 responses. The b4 archive supplied
the messages. An initial archive API query lacked configuration and was
rerun successfully. Searches found no separate earlier matching report
or stable-specific discussion. |
| 5 | Traced registration, nl80211 creation, mac80211 assignment and
open, and WMI vdev creation in source. Compared ath11k and exhaustively
checked the first-octet arithmetic. An initial search included the
obsolete `ath12k/hw.c` pathname. The active hardware table was verified
in `ath12k/wifi7/hw.c`. |
| 6 | Verified v7.3.6, searched the local driver and history for an
equivalent fix, checked every hunk, applied the patch in a disposable
copy, and compiled both changed objects. The checkout’s saved
configuration has ath12k disabled. The build override was confined to
the object check. |
| 7 | Read ath12k Kconfig and `MAINTAINERS`, and inspected the 20 most
recent path-limited subsystem commits. |
| 8 | Checked hardware mode tables, combination limits, duplicate-
address exceptions, explicit-MAC handling, and the netlink capability
check. These establish the trigger, workaround, privilege requirement,
and functional impact. |
| 9 | Read the checkout’s stable rules, counted context at both diff
settings, verified both forms apply, and confirmed the upstream commit
is an ancestor of `origin/master`. **Unverified:** a local physical-
hardware run, a full kernel or module link, and the number of affected
users. |

**YES**

 drivers/net/wireless/ath/ath12k/hw.h       |  1 +
 drivers/net/wireless/ath/ath12k/mac.c      | 54 ++++++++++++++++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hw.c |  6 +++
 3 files changed, 61 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/hw.h b/drivers/net/wireless/ath/ath12k/hw.h
index 98a6634ff1e81..a55d08e89aba2 100644
--- a/drivers/net/wireless/ath/ath12k/hw.h
+++ b/drivers/net/wireless/ath/ath12k/hw.h
@@ -239,6 +239,7 @@ struct ath12k_hw_params {
 	} client;
 
 	bool host_alloc_ml_id;
+	bool advertise_iface_mac_pool;
 };
 
 struct ath12k_hw_ops {
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index beccf11eb8aad..8623500ce9d5a 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -14757,6 +14757,56 @@ static void ath12k_mac_cleanup_unregister(struct ath12k *ar)
 	kfree(ar->mac.sbands[NL80211_BAND_6GHZ].channels);
 }
 
+static void ath12k_mac_cleanup_mac_address_list(struct ath12k_hw *ah)
+{
+	kfree(ah->hw->wiphy->addresses);
+	ah->hw->wiphy->addresses = NULL;
+	ah->hw->wiphy->n_addresses = 0;
+}
+
+static void ath12k_mac_setup_mac_address_list(struct ath12k_hw *ah,
+					      const u8 *mac_addr)
+{
+	struct mac_address *addresses;
+	struct ath12k *ar;
+	u16 n_addresses;
+	int i;
+
+	/*
+	 * wiphy->addresses is per wiphy, so the generated interface MAC
+	 * pool is advertised for the whole ath12k_hw. The hw_params flag is
+	 * expected to be consistent across all radios in an ath12k_hw, so
+	 * use the first radio as the source.
+	 */
+	ar = ath12k_ah_to_ar(ah, 0);
+	if (!ar->ab->hw_params->advertise_iface_mac_pool)
+		return;
+
+	/*
+	 * Only the upper nibble of the first octet is varied, so at most 16
+	 * addresses can be derived from one base.
+	 */
+	n_addresses = min_t(u16, TARGET_NUM_VDEVS(ar->ab), 16);
+	if (n_addresses <= 1)
+		return;
+
+	addresses = kzalloc_objs(*addresses, n_addresses);
+	if (!addresses)
+		return;
+
+	ether_addr_copy(addresses[0].addr, mac_addr);
+	for (i = 1; i < n_addresses; i++) {
+		ether_addr_copy(addresses[i].addr, mac_addr);
+		/* set Local Administered Address bit */
+		addresses[i].addr[0] |= 0x2;
+
+		addresses[i].addr[0] += i << 4;
+	}
+
+	ah->hw->wiphy->addresses = addresses;
+	ah->hw->wiphy->n_addresses = n_addresses;
+}
+
 static void ath12k_mac_hw_unregister(struct ath12k_hw *ah)
 {
 	struct ieee80211_hw *hw = ah->hw;
@@ -14776,6 +14826,7 @@ static void ath12k_mac_hw_unregister(struct ath12k_hw *ah)
 		ath12k_mac_cleanup_unregister(ar);
 
 	ath12k_mac_cleanup_iface_combinations(ah);
+	ath12k_mac_cleanup_mac_address_list(ah);
 
 	SET_IEEE80211_DEV(hw, NULL);
 }
@@ -14892,6 +14943,7 @@ static int ath12k_mac_hw_register(struct ath12k_hw *ah)
 	wiphy->available_antennas_tx = antennas_tx;
 
 	SET_IEEE80211_PERM_ADDR(hw, mac_addr);
+	ath12k_mac_setup_mac_address_list(ah, mac_addr);
 	SET_IEEE80211_DEV(hw, ab->dev);
 
 	ret = ath12k_mac_setup_iface_combinations(ah);
@@ -15113,6 +15165,8 @@ static int ath12k_mac_hw_register(struct ath12k_hw *ah)
 		ath12k_mac_cleanup_unregister(ar);
 	}
 
+	ath12k_mac_cleanup_mac_address_list(ah);
+
 	SET_IEEE80211_DEV(hw, NULL);
 
 	return ret;
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hw.c b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
index e53f4ccb9ef32..ecffe85339497 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
@@ -447,6 +447,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		},
 
 		.host_alloc_ml_id = true,
+		.advertise_iface_mac_pool = false,
 	},
 	{
 		.name = "wcn7850 hw2.0",
@@ -542,6 +543,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		},
 
 		.host_alloc_ml_id = false,
+		.advertise_iface_mac_pool = true,
 	},
 	{
 		.name = "qcn9274 hw2.0",
@@ -633,6 +635,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		},
 
 		.host_alloc_ml_id = true,
+		.advertise_iface_mac_pool = false,
 	},
 	{
 		.name = "ipq5332 hw1.0",
@@ -718,6 +721,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		},
 
 		.host_alloc_ml_id = true,
+		.advertise_iface_mac_pool = false,
 	},
 	{
 		.name = "qcc2072 hw1.0",
@@ -814,6 +818,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		},
 
 		.host_alloc_ml_id = false,
+		.advertise_iface_mac_pool = true,
 	},
 	{
 		.name = "ipq5424 hw1.0",
@@ -902,6 +907,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		},
 
 		.host_alloc_ml_id = true,
+		.advertise_iface_mac_pool = false,
 	},
 };
 
-- 
2.53.0

