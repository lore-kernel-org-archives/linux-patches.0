Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875185;
	b=pH6jcv/l0xRN05RbeIt/ki7Hyshw0MBc3s6BT48BbAaZqBvC2nlBNjgr38Xcke8HRhRa
	 3jiOuGHK4pbwoOGLPP8XrRCs8oYdGu38gmtplJj/CNbtbao2p/hSakee+IvgeynPZJj3i
	 x4O9F/echZphKWS59uwSnNyAlLHoOR610hL9yXebOKNXg/salCd/FcypyR+J/hc9PGxL5
	 3y8ZS5tOUOy6JgjJ6nh4NUehSFW3eaq5dZZvzuzPo3jnzYIgx9+nbV80VMgDQ/mNvxXBR
	 /mIo1TvPzF+azHs12YZF8NFmxQHOv3WxifC2c05AqoL0GYSs10AKK2qVjzOJ3n2HB9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875185;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=WUEDpbaK/Bg6raZdsg4yLS16Ld/r8AZSnKOrXTDZ3jk=;
	b=TP4uAKil+koiE8R+93K07Dj1Ymh9Uh7Au2K8KAFnVE0x9+KZkUTCaVqVBmn5s0BSHyRP
	 dSA4We9rSiC88dJFBJlfp9e+OXbiUjDE8fOMZgULYKRed8qEnfy9jCm8WisTEA5HzFZnW
	 3jwvI7KKJ+fTN4j0A+gCuB8xh5vNy5Kynim8LwNBkW2rx4HJIpn3Dkvx82ZNl4B+Yxq3S
	 dlF/JhGC18oTmFH51Iv+Q+PaRBlDEzfXsQDIpXqrgIMOYYMsI0XtXD1m2fzIfaQkZIlJs
	 fhbuNbyBIeB6gqlfS9bmlBz549Zc5gJSPitHXH2eST4dAj+OattdRPm9s4ii8qddU6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0T6jZJJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7558618929E;
	Mon, 21 Dec 2026 17:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0T6jZJJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9F651F000D9;
	Mon, 21 Dec 2026 17:46:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875184;
	bh=WUEDpbaK/Bg6raZdsg4yLS16Ld/r8AZSnKOrXTDZ3jk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h0T6jZJJyYCN2AXN2lApVO0qfG7pyQEEAsabwBrQqXu2o266j9qI5GEZBPhtsWuQE
	 Ot0Nhyn/6Vug2eFxmVsk15P98LQEAtlV8TWmUMBbX41y++4OpCHpi2rYl0h1IFeWVB
	 SWBxcw7y19H7huYRJ3LMvhKIcvJ8sXK4SXuH4YjvzlqLns444A1RPWQa0wujwxX/0H
	 k6mlgV5Zs4s5aGxzuvkIbu+9SnQXbwWLDLF6BxBW/v+WX0+/OgvIF1zN72E0zRLNQu
	 OPYcuinkbS/DUwAZAba3vJAATq3//iEPlBa/jhi5rB7ryk32tZXXhjgzUn5HTOyR3g
	 R6F46ibUgqg/w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: kai zhang <zhangkai.cool@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Sasha Levin <sashal@kernel.org>,
	logang@deltatee.com,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] PCI/P2PDMA: Add Intel Xeon E3 v4/E5 v4/E7 v4 host bridge to allowlist
Date: Mon, 21 Dec 2026 12:06:43 -0500
Message-ID: <20261221171316.1184659-1088-sashal@kernel.org>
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

From: kai zhang <zhangkai.cool@gmail.com>

[ Upstream commit e7b44579a6b4495c03720da49f2eeaf13a94ba69 ]

For P2P paths routed through a host bridge, the P2PDMA core consults an
allowlist of known-good hardware. Add Intel 8086:6f00 with
REQ_SAME_HOST_BRIDGE so the entry permits peers only below the same host
bridge.

The bridge was tested on a single-socket Intel Xeon E5-2697A v4 system
with two PCIe GPUs below different Root Ports of the same host bridge.
Without the allowlist entry, peer access was rejected before a transfer
was issued. With the entry, 64 MiB peer transfers completed in both
directions with data integrity verified while the IOMMU used translated
mode.

Assisted-by: LLM
Signed-off-by: kai zhang <zhangkai.cool@gmail.com>
Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
Link: https://patch.msgid.link/20261007141558.59852-1-zhangkai.cool@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `e7b44579a6b4` to the checked-out **Linux v7.3.6** tree. It
adds the exact PCI ID `8086:6f00` to an existing allowlist. The author
demonstrated that the current rejection blocks working GPU peer
transfers. The patch applies cleanly, and the existing
`REQ_SAME_HOST_BRIDGE` check confines the change to peers below one host
bridge. [Hardware test report](https://lists.openwall.net/linux-
kernel/2026/10/07/1245) · [Local matching code](/home/sasha/linux-
cve/drivers/pci/p2pdma.c:612)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **PCI/P2PDMA**, verb **Add**. Recognize an Intel Xeon host
bridge for peer DMA across Root Ports. |
| 1.2 | All trailers are `Assisted-by: LLM`, `Signed-off-by: kai zhang
<zhangkai.cool@gmail.com>`, `Signed-off-by: Bjorn Helgaas
<bhelgaas@google.com>`, and `Link: https://patch.msgid.link/202610071415
58.59852-1-zhangkai.cool@gmail.com`. There are no `Fixes`, `Reported-
by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc` trailers. |
| 1.3 | On a single-socket Xeon E5-2697A v4, two GPUs sat below
different Root Ports of the same host bridge. The author reported
rejection before a transfer was issued. With the entry, 64 MiB transfers
completed in both directions with data integrity verified and the IOMMU
in translated mode. The report gives no test kernel version. [Original
submission](https://lists.openwall.net/linux-kernel/2026/10/07/1245) |
| 1.4 | The subject describes the change accurately. Its practical
effect is to correct a hardware-compatibility false negative with a
documented user-visible symptom. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One hunk in `drivers/pci/p2pdma.c`, **+2/−0**. It adds a model
comment and one initializer in `pci_p2pdma_whitelist[]`. No function
changes. |
| 2.2 | On the normal host-routed mapping path, the missing Intel ID
yields `PCI_P2PDMA_MAP_NOT_SUPPORTED`. With the entry and matching host
bridges, the result is `PCI_P2PDMA_MAP_THRU_HOST_BRIDGE`. A request
spanning distinct host bridges still fails the flag check. [Mapping
decision](/home/sasha/linux-cve/drivers/pci/p2pdma.c:783) |
| 2.3 | Hardware identification is the entire mechanism. The new entry
uses an exact vendor/device pair and the same restriction as the
neighboring Xeon entries. |
| 2.4 | The change is surgical. The remaining hardware risk is that the
ID may occur in configurations beyond the one tested. The exact match
and host-bridge identity check limit that exposure. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | `52916982af48d` introduced P2PDMA’s conservative cross-Root-Port
rejection in v4.20. `0f97da8310261` introduced the allowlist in v5.2.
Blame attributes the neighboring Intel entries and
`REQ_SAME_HOST_BRIDGE` to `494d63b0d5d0a`, first present in v5.4. All
three are ancestors of local `HEAD`. This is a longstanding omission. |
| 3.2 | No `Fixes` target to follow. The originating Intel allowlist
commit explicitly anticipated adding further devices after hardware
testing. |
| 3.3 | Recent local file history includes other hardware IDs and
`a77870df1b59b`, which gates the warning on verbosity. Upstream’s nearby
Haswell ID addition, `0b9df403ddfa6`, affects a distinct entry. Neither
is a prerequisite for this row. |
| 3.4 | The author-email search under `drivers/pci/` found only this
candidate on `origin/master` and no commits on local `HEAD`. The listed
P2PDMA maintainers are Bjorn Helgaas and Logan Gunthorpe.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:21094) |
| 3.5 | The local table, vendor constant, flag, and comparison logic
supply every dependency. The patch stands alone. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` recovered the submission by message ID after its search
endpoint returned errors. `-a` identified one v1, and the PCI archive
search found the same submission. The posted patch has the identical
functional initializer. The committed version adds the model comment.
[Submission and replies](https://lore-kernel.gnuweeb.org/linux-
pci/20261007215936.GA847773@bhelgaas/T/) |
| 4.2 | `b4 dig -w` identified both P2PDMA maintainers as recipients,
with `linux-pci` and `linux-kernel` copied. Helgaas replied that he
applied it upstream. Sashiko reported no issues in an automated review.
The three-message thread contains no objection or stable nomination.
[Review thread](https://lore-kernel.gnuweeb.org/linux-
pci/20261007215936.GA847773@bhelgaas/T/) |
| 4.3 | The linked submission is the first-hand hardware report. It
documents one system. The author/topology searches found no separate bug
report or additional affected user. [Author’s
report](https://lists.openwall.net/linux-kernel/2026/10/07/1245) |
| 4.4 | The submission is a single, unnumbered patch. The retrieved
thread and author search identified no companion patch or later
revision. |
| 4.5 | The stable archive mirror returned no results for `P2PDMA` and
`6f00`. Direct lore queries were inaccessible, and additional mirror
queries encountered an anti-bot page. No stable-specific endorsement or
objection was verified. [Stable archive query](https://lore-
kernel.gnuweeb.org/stable/?q=%22P2PDMA%22+%226f00%22) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | Only the static table changes. Its direct reader is
`__host_bridge_whitelist()`. |
| 5.2 | `host_bridge_whitelist()` calls that reader from
`calc_map_type_and_dist()`. The calculation serves
`pci_p2pdma_distance_many()` and, on a mapping-cache miss,
`pci_p2pdma_map_type()`. These are device compatibility and DMA mapping
paths. [Call sites](/home/sasha/linux-cve/drivers/pci/p2pdma.c:818) |
| 5.3 | `pci_find_host_bridge()` identifies each endpoint’s host bridge.
The outer helper compares their pointers. The inner helper obtains the
root device through `pci_host_bridge_dev()`, checks vendor/device, and
rejects a flagged entry when the pointers differ. [Host-bridge
comparison](/home/sasha/linux-cve/drivers/pci/p2pdma.c:649) |
| 5.4 | One verified userspace path is a DRM PRIME import between Xe
devices. `xe_gem_prime_import()` attaches the DMA buffer, and
`xe_dma_buf_attach()` checks P2P distance. A negative distance clears
peer access. A second path is NVMe target namespace enable through
configfs, where an incompatible explicitly selected provider produces
`-EINVAL`. These are in-tree examples. The report does not identify the
GPU driver used in the test. [Xe attachment](/home/sasha/linux-
cve/drivers/gpu/drm/xe/xe_dma_buf.c:25) · [NVMe target
check](/home/sasha/linux-cve/drivers/nvme/target/core.c:492) |
| 5.5 | Local Intel IDs `3c00`, `3c01`, `2f00`, and `2f01` use the same
flag. The table has no Intel wildcard that already covers `6f00`. [Local
allowlist](/home/sasha/linux-cve/drivers/pci/p2pdma.c:542) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, at `1a0388846138e`. The
Makefile agrees. The checked-out file contains the rejecting code and
lacks the candidate ID. |
| 6.2 | `git apply --check --verbose` succeeded at line 543 with a one-
line offset. The actual upstream diff also applied to a temporary copy
of the file from `HEAD`. No backport edits are needed. |
| 6.3 | Path-limited ID and commit-message searches found no equivalent
local change. Inspection of the numeric constants behind the named Intel
entries also ruled out an existing alias for `6f00`. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT** — shared PCI peer-DMA infrastructure used by GPU
and storage drivers. This change affects a specific host bridge and
routing topology. |
| 7.2 | The latest 20 commits under `drivers/pci/` show active
maintenance, including four P2PDMA fixes. Blame shows that the same-host
restriction itself dates to 2019. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users need `CONFIG_PCI_P2PDMA`, a matching `8086:6f00`
bridge, and a workload requesting host-routed peer DMA. [Build
configuration](/home/sasha/linux-cve/drivers/pci/Kconfig:206) |
| 8.2 | The rejection is deterministic for the reported topology. A user
with render-node access and a suitable DMA-buffer file descriptor can
reach the Xe compatibility check through `DRM_IOCTL_PRIME_FD_TO_HANDLE`,
which permits render clients. Deployment prevalence and the test
author’s privileges are unverified. [DRM ioctl
permissions](/home/sasha/linux-cve/drivers/gpu/drm/drm_ioctl.c:681) |
| 8.3 | **MEDIUM** — the requested hardware operation is unavailable.
The report documents denial before DMA and gives no evidence of a crash,
corruption, or security failure. |
| 8.4 | **High benefit for affected workloads, low regression risk.** An
isolated before/after test of the local matching functions exercised
393,216 cases using stand-in host bridges. The sole changed result was
acceptance of same-host Intel `6f00`. Pairing it with a distinct,
allowlisted Intel `2030` bridge still yielded rejection. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 | **For:** demonstrated hardware function, verified rejection in
local code, exact ID, existing topology restriction, clean application,
and an explicit stable-rule exception. **Against:** hardware coverage is
limited to one reported configuration. **Unverified:** behavior on other
systems sharing the ID, independent hardware replication, and the exact
kernel used in the report. |
| 9.2 | **1. Correct and tested — PASS.** Author’s bidirectional
hardware test and local matcher comparison. **2. Real user impact —
PASS.** Peer access was refused. **3. Serious failure — FAIL** under the
crash/security/corruption/deadlock criterion. The demonstrated severity
is functional. **4. Small and contained — PASS.** Two added lines in one
table. **5. No new feature or API — PASS.** The existing mapping policy
gains one device ID. **6. Local applicability — PASS.** The upstream
diff applies cleanly. |
| 9.3 | **Device-ID addition.** The checked-out stable rules explicitly
admit a patch that adds a device ID as an independent ground for
inclusion. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15) |
| 9.4 | Recommend inclusion in **v7.3.6** on the device-ID exception,
supported by the hardware result and the verified scope of the local
behavior change. |

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject on `origin/master`, read the commit body
and every trailer, and confirmed mainline ancestry. |
| 2 | Examined `git show --numstat --patch`, the complete local table,
and the mapping decision. Confirmed one initializer and one comment. |
| 3 | Ran line-limited blame, inspected the originating commits, checked
release boundaries and local ancestry with `git merge-base --is-
ancestor`, and searched path-limited file, function, and author history.
Checked maintainer roles against `MAINTAINERS`. |
| 4 | Ran `b4 dig` in default, revision, recipient, and mbox modes. Read
all three recovered messages, cross-checked public thread mirrors, and
searched PCI and stable archives. Direct lore access and some search
variants failed as recorded above. |
| 5 | Traced readers, callers, and callees in PCI, DRM PRIME, Xe, DMA-
BUF, and NVMe target code. Checked the neighboring IDs, flag handling,
render permission, and configfs entry point. |
| 6 | Checked the tag, Makefile, `HEAD` file, named PCI ID constants,
and path-limited history. Compared upstream context, dry-ran the diff,
and applied it to a temporary copy. |
| 7 | Read the PCI/P2PDMA maintainer entry and the latest 20 local PCI
commits. |
| 8 | Checked Kconfig, object selection, and caller error handling.
Compiled the original and patched matching functions and compared every
16-bit device ID for Intel, Google, and NVIDIA in same-host and
distinct-host cases. This exercised software policy only. I did not run
a kernel build or repeat the physical DMA test. |
| 9 | Compared the findings with the checked-out stable rules, including
the separate device-ID provision. |

**YES**

 drivers/pci/p2pdma.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
index 19dbc98c4cb9d..3efb334b08e9c 100644
--- a/drivers/pci/p2pdma.c
+++ b/drivers/pci/p2pdma.c
@@ -543,6 +543,8 @@ static const struct pci_p2pdma_whitelist_entry {
 	/* Intel Xeon E5/Core i7 */
 	{PCI_VENDOR_ID_INTEL,	0x3c00, REQ_SAME_HOST_BRIDGE},
 	{PCI_VENDOR_ID_INTEL,	0x3c01, REQ_SAME_HOST_BRIDGE},
+	/* Intel Xeon E7 v4/Xeon E5 v4/Xeon E3 v4/Xeon D */
+	{PCI_VENDOR_ID_INTEL,	0x6f00, REQ_SAME_HOST_BRIDGE},
 	/* Intel Xeon E7 v3/Xeon E5 v3/Core i7 */
 	{PCI_VENDOR_ID_INTEL,	0x2f00, REQ_SAME_HOST_BRIDGE},
 	{PCI_VENDOR_ID_INTEL,	0x2f01, REQ_SAME_HOST_BRIDGE},
-- 
2.53.0

