Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874532;
	b=lC3PJpKzxFhpbnrmaAlMuvfYZRQzM37TpYaUGI0TibBEulJ8G13XFdnu6vSZ8l+l/t7V
	 EHmrULGEFoipG5Q9hRiAdqfRfPlYrk0h8LKdchRapzflkp+VDGchfgrDHIv1vHz35Qk/+
	 FB4RsR0md5/fr0txOAIqOSKkmOiRuvUj3j8BAe8NGqEC9WUCKv2MVFtthAswmW9vuZ4J5
	 vNAipHlYc1DaFiEkLJW9ulqrkqvPojwP/5MfoomRarX79JcT5KY3WlAqBmUj5fUuXn8hm
	 fWwboKMD8bqPmUDuq6vWCveoaMaIN+NUN08ZjPQ3uNBODW1PUg33sk3w6/11Nfa1qfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874532;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=CtJgDMYhRmns3CLqmnkvstvBaqbTuiJomvkx27v0pHc=;
	b=GxwqPqVOftEK3/aeTzc7Yx8/fk90EIjj12EcQMB4M1lo4hitILLGKF6cVEsmvezIXRRN
	 hBk6mMBcQ1rZ6j93SJlxsH58YszI75PH1zH4s+RNXh8coyNDp/iI8ZvnUCKKBzhBKc5mC
	 ShMQhl86SH3mqHZiBTLdYymP5bYqXtNera3kt7i0arHXm5Ei5V1cvuBPs/dMvRTJXw3Sp
	 SK7oBTA8Dau41B07ZXi2FZnbItn+kVqsqIVK79M6m9fezFrqfslRDBhbXXamLVu8ee5MT
	 SSICap0hFs9yWb5zuooh6AkOHMvPrs+8qkfpMEQLMXgKwcijmzK1o+Y58FObJDHrxrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V6jwi/j/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B844260AB5F7;
	Mon, 21 Dec 2026 17:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6jwi/j/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0F651F00ACA;
	Mon, 21 Dec 2026 17:35:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874532;
	bh=CtJgDMYhRmns3CLqmnkvstvBaqbTuiJomvkx27v0pHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V6jwi/j/Fuy9Y/hpATNO11p8h8ZHjQrB/xYh7aR2NaB8eZx6ccZU4uQyEHRkAIASW
	 xC4fXuXqRtJmvtpBpgw4hHgMRybzsUqWfkVV+BNF3cxoPCgtbfw5681Vcupl+2FH3X
	 s0i1pPQu14H5nE8YRUkuhz+LL+y9N1OPnQrzJueioEA83Ra4Gx58jvkphqQrGWsKz7
	 RbT4ebSsFza6Bkbz1kCNKXMYdludafL+TxUexxK+MFqCKNrlch1Ovto7hfOg8F7y+L
	 KkWNj5lkRTLKTndgL2IMX7k/8Ym43oJwUa/AJJ7y4+IWoFX7vruyhEUqTPkfu8xSM0
	 JlKTQ9mM20RkQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: LeoLiu-oc <leoliu-oc@zhaoxin.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Sasha Levin <sashal@kernel.org>,
	logang@deltatee.com,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] PCI/P2PDMA: Add Zhaoxin host bridges to allowlist
Date: Mon, 21 Dec 2026 12:00:36 -0500
Message-ID: <20261221171316.1184659-721-sashal@kernel.org>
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

From: LeoLiu-oc <leoliu-oc@zhaoxin.com>

[ Upstream commit f7c2204047009dd488ef05288c8cc9a8d70c058a ]

Zhaoxin host bridges support peer-to-peer DMA. Add their device IDs
(0x1003, 0x1005-0x1008) to the allowlist so p2pdma works on these
platforms.

The entries cover the KX-6000, KH-40000, KX-6000G, KX-7000 and KH-50000
families.

Mark the KX-6000/KH-40000/KX-6000G/KX-7000 entries REQ_SAME_HOST_BRIDGE
because P2P requests are only supported between devices below the same host
bridge.  KH-50000 doesn't have this restriction.

Signed-off-by: LeoLiu-oc <leoliu-oc@zhaoxin.com>
Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
Link: https://patch.msgid.link/20260901083653.48890-1-leoliu-oc@zhaoxin.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The Zhaoxin P2PDMA allowlist entries belong in this tree. v7.3.6 already
has the P2PDMA host-bridge allowlist, `PCI_VENDOR_ID_ZHAOXIN`, and
`REQ_SAME_HOST_BRIDGE`, and it still rejects these bridges.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [PCI/P2PDMA] [Add] Zhaoxin host-bridge device IDs
`0x1003` and `0x1005`–`0x1008` to `pci_p2pdma_whitelist[]` so peer-to-
peer DMA is allowed on KX-6000, KH-40000, KX-6000G, KX-7000, and
KH-50000.

**Step 1.2:** Upstream commit `f7c2204047009`. Tags present:

- Signed-off-by: LeoLiu-oc \<leoliu-oc@zhaoxin.com\> (author, Zhaoxin)
- Signed-off-by: Bjorn Helgaas \<bhelgaas@google.com\> (PCI maintainer,
  committer)
- Link: https://patch.msgid.link/20260901083653.48890-1-leoliu-
  oc@zhaoxin.com

No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Acked-by:, or Cc:
stable. Absence of Fixes: and Cc: stable is expected for this review and
is not a negative signal. No Sasha Levin sign-off on the upstream
commit.

**Step 1.3:** Record: Zhaoxin host bridges can do peer-to-peer DMA, but
they are not on the allowlist, so P2PDMA through those bridges stays
disabled. KX-6000, KH-40000, KX-6000G, and KX-7000 only support P2P
between devices under the same host bridge (`REQ_SAME_HOST_BRIDGE`).
KH-50000 (`0x1008`) does not have that restriction. No stack trace,
oops, or version range in the message. The patch was applied to
`pci/p2pdma` for v7.4 on 3 Sep 2026; this tree is v7.3.6 (v7.3 released
18 Oct 2026). `git merge-base --is-ancestor f7c2204047009 HEAD` is
false.

**Step 1.4:** Record: This is not a disguised cleanup. It is a device-ID
addition to an existing allowlist.

## Phase 2: Diff analysis

**Step 2.1:** Record: `drivers/pci/p2pdma.c` only, +6/−0. No function
body changes. The only edit is five entries in `pci_p2pdma_whitelist[]`.
Single-file, surgical.

**Step 2.2:** Record: Before, the table ends at the Nvidia Vera Rubin
IDs (`0x2f95`–`0x2f98`) and `{}`. After, these rows are inserted before
the terminator:

- `{PCI_VENDOR_ID_ZHAOXIN, 0x1003, REQ_SAME_HOST_BRIDGE}`
- `{PCI_VENDOR_ID_ZHAOXIN, 0x1005, REQ_SAME_HOST_BRIDGE}`
- `{PCI_VENDOR_ID_ZHAOXIN, 0x1006, REQ_SAME_HOST_BRIDGE}`
- `{PCI_VENDOR_ID_ZHAOXIN, 0x1007, REQ_SAME_HOST_BRIDGE}`
- `{PCI_VENDOR_ID_ZHAOXIN, 0x1008, 0}`

The affected path is `calc_map_type_and_dist()` when two peers do not
share an upstream bridge (or ACS redirect forces the path through the
host bridge). Matching is vendor and device ID. `REQ_SAME_HOST_BRIDGE`
still returns false when the two devices sit under different host
bridges.

**Step 2.3:** Record: Hardware device-ID / allowlist enablement. Not a
leak, race, refcount, or memory-safety fix. On these platforms,
`cpu_supports_p2pdma()` is false (it returns true only for AMD family ≥
Zen, `x86 >= 0x17`), so the allowlist is the only way through. Without
the entries, `host_bridge_whitelist()` fails and the map type becomes
`PCI_P2PDMA_MAP_NOT_SUPPORTED`.

**Step 2.4:** Record: Obviously correct for the mechanism that already
exists. No new API, lock, or control flow. Regression risk is limited to
the listed `1d17:` devices: a wrong “known good” entry can allow a host-
bridge P2P path the hardware mishandles. Four of the five IDs keep
`REQ_SAME_HOST_BRIDGE`, the same conservative flag used for older Intel
bridges. Other vendors are unchanged.

## Phase 3: Git history

**Step 3.1:** Record: The allowlist array was introduced by
`494d63b0d5d0` (Logan Gunthorpe, 2019). `REQ_SAME_HOST_BRIDGE` is from
that commit. `PCI_VENDOR_ID_ZHAOXIN` (`0x1d17`) is already in
`include/linux/pci_ids.h`. The Nvidia rows the patch context matches
were added by `894a78088fc3d` (Jul 2026) and are in this tree. The
Zhaoxin rows are not.

**Step 3.2:** Record: No Fixes: tag. Nothing to follow. The “bug” is the
missing IDs, not a regression from a specific commit.

**Step 3.3:** Record: Recent allowlist additions already in this tree:
Google SoCs (`70cf146a674c4`), Intel QAT/DSA/IAA (`0ba76b19fd4c7`, which
carries `Cc: stable@vger.kernel.org`), Nvidia Vera Rubin
(`894a78088fc3d`). On `origin/master`, later unrelated additions (Intel
Haswell, Xeon E3/E5/E7 v4, Alibaba Yitian 710) are separate entries, not
prerequisites. This patch is standalone, not “patch X/Y”.

**Step 3.4:** Record: LeoLiu-oc already has Zhaoxin PCI work in this
tree (`e367e3c765f54`, ACS quirk for more Zhaoxin Root Ports). Bjorn
Helgaas committed the allowlist patch. Logan Gunthorpe (P2PDMA) was on
the original To: list but did not Ack this thread.

**Step 3.5:** Record: No prerequisite commit. `PCI_VENDOR_ID_ZHAOXIN`
and `REQ_SAME_HOST_BRIDGE` both exist here. The hunk context (Nvidia
`0x2f95`–`0x2f98`, then `{}`) matches `drivers/pci/p2pdma.c` in this
checkout line for line. It applies on its own.

## Phase 4: Mailing list

**Step 4.1:** Record: `b4 dig -c f7c2204047009` matched one series. v1
only: https://patch.msgid.link/20260901083653.48890-1-leoliu-
oc@zhaoxin.com (1 Sep 2026). Thread has three messages. Bjorn Helgaas
replied on 3 Sep 2026: “Applied to pci/p2pdma for v7.4, thank you!” No
NAK, no requested changes, no later revision. A sashiko-bot mail said it
found no issues; that is not a maintainer review. No reviewer asked for
Cc: stable.

**Step 4.2:** Record: Original recipients were Bjorn Helgaas, Logan
Gunthorpe, linux-pci, linux-kernel, and Zhaoxin colleagues (Eros Zhang,
Cobe Chen, Tony W. Wang). The PCI maintainer applied it. The P2PDMA
author was addressed and did not reply in this thread.

**Step 4.3:** Record: No Reported-by and no bugzilla or syzbot link. The
report is the vendor stating that these bridges support P2P and how the
restriction differs on KH-50000. No separate user crash report.

**Step 4.4:** Record: Single patch, not a series. No companion patch is
required for the entries to work.

**Step 4.5:** Record: The pci thread contains no stable discussion. A
direct lore.kernel.org HTML fetch was blocked by the site’s bot check,
so a separate stable-list search was not retrieved. Nothing in the
thread says the patch was rejected for stable.

## Phase 5: Code semantics

**Step 5.1:** Record: No function added or edited. Data change only, in
`pci_p2pdma_whitelist[]`, consumed by `__host_bridge_whitelist()`.

**Step 5.2:** Record: `__host_bridge_whitelist()` is called only from
`host_bridge_whitelist()`, which is called from
`calc_map_type_and_dist()`. That feeds `pci_p2pdma_distance_many()`
(exported) and `pci_p2pdma_map_type()`. In this tree the distance helper
is used by amdgpu, xe, habanalabs, and nvmet. `pci_p2pdma_map_type()` is
used by nvme and dma-buf mapping. Those paths run when a driver asks
whether two PCI devices can DMA to each other. Not an interrupt handler
and not a boot-time init bug.

**Step 5.3:** Record: The matcher compares `root->vendor` /
`root->device` from `pci_host_bridge_dev()` (first device on the root
bus if it is devfn 00.0 or a PCIe Root Port). On a hit with
`REQ_SAME_HOST_BRIDGE`, it still requires `same_host_bridge`. Callees on
the failure path are `pci_warn()` and a return of not-supported. No
allocation.

**Step 5.4:** Record: Reachable when `CONFIG_PCI_P2PDMA` is on (Kconfig
default is off: “If unsure, say N”) and a driver evaluates a P2P map
that would traverse the host bridge. Userspace can reach it indirectly
through NVMe and GPU dma-buf. Today the result on these CPUs is a
warning and `PCI_P2PDMA_MAP_NOT_SUPPORTED`, not an oops.

**Step 5.5:** Record: The same table is how Intel, Google, and Nvidia
bridges are enabled. Zhaoxin is not covered by the AMD-only
`cpu_supports_p2pdma()` shortcut. KX-6000 already appears in this tree
as HDA codec IDs `0x1d179f8a`–`0x1d179f8d` in
`sound/hda/codecs/hdmi/hdmi.c`, so the product family is real hardware
this kernel already knows. The host-bridge device IDs themselves are not
referenced anywhere else in the tree; that is normal for a new allowlist
row.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`). `drivers/pci/p2pdma.c` and the whitelist
exist. The five Zhaoxin rows do not. `f7c2204047009` is not an ancestor
of `HEAD` or of `v7.3`. The allowlist mechanism dates to 2019, so the
missing-ID behavior is present in this tree.

**Step 6.2:** Record: Clean apply. The local file still ends the array
at the Nvidia IDs the hunk context uses. No conflicting Zhaoxin rows and
no structural change to the entry format (`vendor`, `int device`,
`flags`).

**Step 6.3:** Record: `git log -S PCI_VENDOR_ID_ZHAOXIN --
drivers/pci/p2pdma.c` is empty. No earlier or alternative fix for these
IDs is in this tree.

## Phase 7: Subsystem

**Step 7.1:** Record: PCI core, `drivers/pci/p2pdma.c`. Important for
machines that use peer DMA (NVMe CMB, GPU P2P), not universal. Platform-
specific once the IDs are added: only Zhaoxin host bridges `1d17:1003`
and `1d17:1005`–`1d17:1008`.

**Step 7.2:** Record: The file is active. This tree already took Google,
Intel accelerator, and Nvidia allowlist updates in 2026, plus several
P2PDMA correctness fixes. Adding a vendor’s host bridges is the
established maintenance pattern, not a new subsystem.

## Phase 8: Impact and risk

**Step 8.1:** Record: Platform-specific and config-specific. Only
Zhaoxin KX-6000 / KH-40000 / KX-6000G / KX-7000 / KH-50000 hosts, and
only when `CONFIG_PCI_P2PDMA=y`.

**Step 8.2:** Record: Trigger is a P2P mapping whose path goes through
the host bridge (devices behind different root ports, or ACS redirect).
It is not every boot. An unprivileged user does not get a new syscall; a
workload that already tries P2P (GPU peer access, NVMe P2P) hits the
rejection.

**Step 8.3:** Record: Failure mode without the patch is functional
refusal plus `pci_warn`, not a panic, deadlock, or silent corruption.
Severity for affected machines is the loss of a supported DMA path.
Severity of a mistaken allowlist entry would be bad P2P traffic on that
bridge only. MEDIUM as a crash-class bug, and the case stable rules
explicitly allow as a device ID.

**Step 8.4:** Record: Benefit is that existing P2PDMA starts working on
shipping Zhaoxin CPUs the vendor says support it, with the same-bridge
limit on the four older families. Risk is six lines of table data, no
behavior change on any other vendor, and a maintainer-applied patch.
Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1:** For: device IDs on an existing driver; the local stable
rules say a patch may “just add a device ID”; the same file’s Intel
QAT/DSA/IAA allowlist update was sent to stable; prerequisites and hunk
context are already in v7.3.6; PCI maintainer applied it;
`REQ_SAME_HOST_BRIDGE` keeps the older families conservative; Zhaoxin is
not covered by the AMD CPU bypass.

Against: no Tested-by and no Ack from the P2PDMA author; the failure is
“P2P refused,” not an oops; `CONFIG_PCI_P2PDMA` is off by default; a
wrong KH-50000 flag (no same-bridge restriction) would allow cross-
bridge P2P on that one device ID. Those are the usual bounds of a vendor
allowlist entry, not a reason to keep the IDs out.

Unresolved: no independent public test log in the thread; stable-list
archive beyond this thread was not retrieved.

**Step 9.2:**

1. Obviously correct and tested? PASS. The change is five rows in an
   existing table, applied by the PCI maintainer. Explicit Tested-by is
   absent; the vendor authored it for their own bridges and the code
   path is the same one already used for Intel, Google, and Nvidia.
2. Fixes a real bug that affects users? PASS. On these host bridges,
   P2PDMA through the root complex is refused even though the hardware
   supports it. Stable rules also accept a device ID on its own.
3. Important issue? PASS as a device-ID / hardware-enablement exception.
   Not a crash or CVE. Affected users cannot use host-bridge P2P until
   the IDs are listed.
4. Small and contained? PASS. +6 lines, one file, no function changes.
5. No new features or APIs? PASS. No new symbol, parameter, or userspace
   ABI. Existing P2PDMA is permitted on additional device IDs.
6. Applies to this tree? PASS. Context matches v7.3.6;
   `PCI_VENDOR_ID_ZHAOXIN` and `REQ_SAME_HOST_BRIDGE` are already
   defined.

**Step 9.3:** Record: Device ID addition to an existing driver (PCI
host-bridge allowlist). That exception is listed in
`Documentation/process/stable-kernel-rules.rst` in this tree.

**Step 9.4:** Backport to v7.3.6. The P2PDMA code is already here, these
Zhaoxin bridges are not recognized, and the patch is the usual small
allowlist update.

Verification:
- [Phase 1] `git show -s --format=fuller f7c2204047009`: subject, body,
  two Sign-offs, Link; no Fixes/Reported-by/Tested-by/Cc: stable
- [Phase 1] Commit message describes IDs `0x1003`, `0x1005`–`0x1008` and
  `REQ_SAME_HOST_BRIDGE` on all but KH-50000
- [Phase 2] Diff is +6 in `drivers/pci/p2pdma.c` only; local whitelist
  read at lines 536–574 matches the hunk context and has no Zhaoxin rows
- [Phase 2] `cpu_supports_p2pdma()` returns true only for AMD `x86 >=
  0x17`; Zhaoxin is `X86_VENDOR_ZHAOXIN` (10) in
  `arch/x86/include/asm/processor.h`
- [Phase 2] `__host_bridge_whitelist()` skips an entry when
  `REQ_SAME_HOST_BRIDGE` is set and `same_host_bridge` is false (line
  632)
- [Phase 3] `git blame -L 530,580 drivers/pci/p2pdma.c`: array from
  `494d63b0d5d0` (2019); Nvidia lines from `894a78088fc3d`
- [Phase 3] `git log -S PCI_VENDOR_ID_ZHAOXIN -- drivers/pci/p2pdma.c`:
  empty
- [Phase 3] `0ba76b19fd4c7` (Intel QAT/DSA/IAA allowlist, already in
  this tree) contains `Cc: stable@vger.kernel.org`
- [Phase 3] `git log origin/master --oneline --author=LeoLiu-oc --
  drivers/pci/`: this patch and `e367e3c765f54` (Zhaoxin ACS quirk,
  already in this tree)
- [Phase 4] `b4 dig -c f7c2204047009` and `b4 mbox`: one v1, three
  messages; Bjorn Helgaas applied it for v7.4; no NAK
- [Phase 4] `b4 dig -w`: Bjorn Helgaas and Logan Gunthorpe were on the
  original recipients; only Bjorn replied
- [Phase 4] lore HTML fetch returned 403 / bot check; stable-list search
  beyond this thread is UNVERIFIED
- [Phase 5] `git grep pci_p2pdma_distance`: amdgpu, xe, habanalabs,
  nvmet; `pci_p2pdma_map_type` used by nvme and dma-buf
- [Phase 5] KX-6000 HDMI IDs `0x1d179f8a`–`0x1d179f8d` in
  `sound/hda/codecs/hdmi/hdmi.c`
- [Phase 6] `git describe HEAD` = `v7.3.6`; Makefile `7.3.6`
- [Phase 6] `git merge-base --is-ancestor f7c2204047009 HEAD` exit 1;
  same for `v7.3`
- [Phase 6] `PCI_VENDOR_ID_ZHAOXIN` is `0x1d17` in
  `include/linux/pci_ids.h`
- [Phase 7] `drivers/pci/Kconfig`: `PCI_P2PDMA` bool, no `default y`
- [Phase 8] Failure path in `calc_map_type_and_dist()` sets
  `PCI_P2PDMA_MAP_NOT_SUPPORTED` and warns; no BUG/oops on this path
- UNVERIFIED: no public test log that these five device IDs were
  measured on hardware; the vendor statement and maintainer apply are
  the evidence

**YES**

 drivers/pci/p2pdma.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
index 82d37704536b8..f7e1e90d015af 100644
--- a/drivers/pci/p2pdma.c
+++ b/drivers/pci/p2pdma.c
@@ -570,6 +570,12 @@ static const struct pci_p2pdma_whitelist_entry {
 	{PCI_VENDOR_ID_NVIDIA, 0x2f96, 0},
 	{PCI_VENDOR_ID_NVIDIA, 0x2f97, 0},
 	{PCI_VENDOR_ID_NVIDIA, 0x2f98, 0},
+	/* Zhaoxin KX-6000/KH-40000/KX-6000G/KX-7000/KH-50000 */
+	{PCI_VENDOR_ID_ZHAOXIN, 0x1003, REQ_SAME_HOST_BRIDGE},
+	{PCI_VENDOR_ID_ZHAOXIN, 0x1005, REQ_SAME_HOST_BRIDGE},
+	{PCI_VENDOR_ID_ZHAOXIN, 0x1006, REQ_SAME_HOST_BRIDGE},
+	{PCI_VENDOR_ID_ZHAOXIN, 0x1007, REQ_SAME_HOST_BRIDGE},
+	{PCI_VENDOR_ID_ZHAOXIN, 0x1008, 0},
 	{}
 };
 
-- 
2.53.0

