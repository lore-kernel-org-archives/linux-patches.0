Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874104;
	b=WfltiVs8/RiyNVAogYW72AsPCK8mI1SSLGTtgfDSIpKzis0ga+QuHGr3r3bSa9NuDPjc
	 5ZA2m3Wd39DVqqhp0wsKLKwkwvQcE1iasts+GfWoPHFXT2lOna62IyoWyLBQnsXLeo6SD
	 7WHkXrhBRcTyf+DZPgQ0X8mwhC6lq9BxCIWnt/an6yI4beHKhHlAY7rRkMMafRQ/Zg97O
	 M6GRidwI9rp1l1zcAiwTC73uDdigvjIb9V/vyJPP2gJnHtF6bJigX5py4L1J6lNeZH4K2
	 vOjFCKASRYZkeslDW7Q+GcQVzNbCHQXaNT58teGOf4OhDRFSTySUz7oCy+CUatWr8Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874104;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=IpUohFub3+Cny3MFrcVHsIodPflO6mh5IgQ83ycmK+U=;
	b=jjWP7e9/wOLj90e5i0cCv3wtFlJfnhDM8acKSLeTjsvIBIX6vN+esPNur+uyBPhsy345
	 8LQQaqgjYJ3TIRAOZZZZtg5CbRUBu/UT7QdHurpuCa5a+BbNES+ZQ3iEyuuLQXYezSRHY
	 RCbHZUZ5S3f6LtQuQB2Vs4+yZRfRWn2EL4hHhYVCDd93X8xtG9SLeicaezRNNB1pUF6Eg
	 DXHPkCXeqnefHoQ9NVd0iXTaeDNpl3k4FvSzKROagpea4f47bJqkCM8FTAXHVALPbx9R4
	 kka1pBIalFEH1QNHFlgMxtBNdKNc0pH2F5E0Vm3yq2RKfFkRXAy8rQy4kvX51fvVKLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hf38SL6I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8EE60E4F75;
	Mon, 21 Dec 2026 17:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hf38SL6I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 172851F000DE;
	Mon, 21 Dec 2026 17:28:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874104;
	bh=IpUohFub3+Cny3MFrcVHsIodPflO6mh5IgQ83ycmK+U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hf38SL6Iuq+HXlDEPepsz2neQRr49hZXA02XWioTBlEKz0JrsgWZDyGkiaC1St0uA
	 jXbct0m5BIHx2VAFdH73joTxnRfC5IWvmLp2E2Io5FJOI11RWH7grbkB0zFuc8W5FF
	 M8vNUlcHcRAKhY5STAwGC4rL+5ceEKl1grMlGaIRDQ2MkUiAME8X4ZwwQYV1zw16W1
	 lgGlDwjS5CumOOgb3QPiJMcYoOhCag3mIgiK+MXuj59NWMqrnMW70HwkH1yU3Zkfkc
	 Ufut9m5nWxs6s4Mh1aYX1FSSIqnq6ac1GzkitZaFeoEjExKH7DmG2tnp7Uwgef+0wd
	 Z/AJ43hBTJ2JQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Feng Tang <feng.tang@linux.alibaba.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Logan Gunthorpe <logang@deltatee.com>,
	Sasha Levin <sashal@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] PCI/P2PDMA: Add Alibaba T-HEAD Yitian 710 to allowlist
Date: Mon, 21 Dec 2026 11:56:37 -0500
Message-ID: <20261221171316.1184659-482-sashal@kernel.org>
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

From: Feng Tang <feng.tang@linux.alibaba.com>

[ Upstream commit 6a0b9a75b9863afd14fce33f650335f285fb90a4 ]

Alibaba T-HEAD Yitian 710 supports PCI peer-to-peer transactions. Add it to
the allowlist.

Two NVMe cards with CMB (Command  Memory Buffer) have run p2pmem-test [1]
fine, under same root complex and different root complexes.

[1] https://github.com/sbates130272/p2pmem-test

Signed-off-by: Feng Tang <feng.tang@linux.alibaba.com>
Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
Acked-by: Logan Gunthorpe <logang@deltatee.com>
Link: https://patch.msgid.link/20260918082412.15967-1-feng.tang@linux.alibaba.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `6a0b9a75b986` to the checked-out v7.3.6 tree.** Its PCI
P2PDMA code rejects host-bridge routes on Alibaba Yitian 710 that the
submitter tested successfully, including transfers across root
complexes. The backport needs one context adjustment. Insert the
upstream comment and device ID after the last NVIDIA entry, immediately
before the table terminator. I verified that this adjustment applies and
that the local matching logic accepts the intended ID. [Verified v7.3.6
patch](/tmp/yitian710-review.G35Qvh/yitian-710-v7.3.6.patch)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `PCI/P2PDMA`. Action `Add`. Recognize the
Alibaba T-HEAD Yitian 710 as supporting host-bridge P2P transactions. |
| 1.2 Tags | `Signed-off-by: Feng Tang <feng.tang@linux.alibaba.com>` ·
`Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>` · `Acked-by: Logan
Gunthorpe <logang@deltatee.com>` · `Link:` [original submission](https:/
/patch.msgid.link/20260918082412.15967-1-feng.tang@linux.alibaba.com).
These are all four trailers. |
| 1.3 Body | Feng Tang reports successful `p2pmem-test` runs using two
NVMe cards with Controller Memory Buffers, both under one root complex
and under different root complexes. The message gives no affected kernel
version, crash trace, or separate user report. [Archived test
report](https://lists.openwall.net/linux-kernel/2026/09/18/984) |
| 1.4 Hidden fix | The subject accurately describes a hardware-ID
addition. Its practical effect is to remove a false rejection when the
kernel checks whether a Yitian host bridge can forward peer traffic. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `drivers/pci/p2pdma.c`, **+2/−0**, one hunk. It adds a
comment and one initializer to `pci_p2pdma_whitelist[]`. No function
changes. |
| 2.2 Before and after | On a route requiring host-bridge approval,
`1ded:8000` currently fails the lookup. The new entry permits
`PCI_P2PDMA_MAP_THRU_HOST_BRIDGE` when the route passes the existing
checks. For distinct host bridges, **both ends must qualify**. |
| 2.3 Mechanism | The third field is `0`, so this ID does not require
`REQ_SAME_HOST_BRIDGE`. That detail matters because the author
specifically tested the cross-root-complex case. Direct paths through a
common upstream bridge with no ACS redirection already use
`PCI_P2PDMA_MAP_BUS_ADDR`. |
| 2.4 Quality | The match uses an exact vendor and device ID. It adds no
wildcard, locking change, allocation, or interface. The hardware
assumption is narrowly scoped and supported by the reported tests.
[Local bridge checks](/home/sasha/linux-cve/drivers/pci/p2pdma.c:612) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `494d63b0d5d0` introduced the table and same-host flag in
v5.4. Blame dates the mechanism, but cannot date a missing row. I found
no specific commit that regressed Yitian support. |
| 3.2 `Fixes:` target | No `Fixes:` trailer, so there is no nominated
introducing commit to follow. |
| 3.3 File history | Local history includes comparable NVIDIA
(`894a78088fc3`) and Intel (`0ba76b19fd4c`) additions. Upstream,
`f7c220404700` added the neighboring Zhaoxin rows. Its diff contains
only those rows and their comment. |
| 3.4 Author | Feng Tang has prior PCI contributions, including
`9d7db4db1982` in `PCI/portdrv`. The local `MAINTAINERS` file lists
Bjorn Helgaas and Logan Gunthorpe for P2PDMA. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:21094) |
| 3.5 Dependencies | The local tree already contains the table, matching
logic, and `PCI_VENDOR_ID_ALIBABA`, defined as `0x1ded` by
`ad6534c626fe`. The Zhaoxin commit supplies patch context only. [Vendor
definition](/home/sasha/linux-cve/include/linux/pci_ids.h:2631) |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the submitted diff by
patch ID. It found one revision, posted September 18, 2026, with
“whitelist” in the subject. The four-message thread contains the
submission, an automated review, Logan’s acknowledgment, and Bjorn’s
acceptance. It contains no objection, requested code change, or stable
nomination. [Original thread](https://patch.msgid.link/20260918082412.15
967-1-feng.tang@linux.alibaba.com) |
| 4.2 Recipients | Feng addressed both P2PDMA maintainers, Bjorn Helgaas
and Logan Gunthorpe, and copied Stephen Bates, `linux-pci`, `linux-
kernel`, and himself. [Archived
headers](https://lists.openwall.net/linux-kernel/2026/09/18/984) |
| 4.3 Bug report | The linked evidence is the author’s hardware test.
There is no independent `Tested-by`, failure log, or affected-user count
in the thread. The tool’s README confirms its purpose is to exercise
P2PDMA with NVMe and peer memory. [Test
tool](https://github.com/sbates130272/p2pmem-test) |
| 4.4 Series | A single, unnumbered patch. `b4 dig -a` found only v1.
The submitted and committed patches have the same patch ID. |
| 4.5 Stable discussion | The stable archive mirror returned no subject
matches for “Yitian 710.” Direct lore searches were access-limited, so a
discussion under another subject remains unverified. This does not
affect the technical decision. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Changed functions | None. The sole executable consumer of the
changed table is `__host_bridge_whitelist()`. |
| 5.2 Callers | `host_bridge_whitelist()` calls the table reader.
`calc_map_type_and_dist()` calls that wrapper during route evaluation.
Both provider-distance checking and an uncached `pci_p2pdma_map_type()`
lookup reach it. |
| 5.3 Callees | `pci_find_host_bridge()` identifies the hosts.
`pci_host_bridge_dev()` selects the first device on the root bus if it
is at `00.0` or is a PCIe Root Port. The table reader checks that
device’s vendor, device ID, and flags. [Local
implementation](/home/sasha/linux-cve/drivers/pci/p2pdma.c:593) |
| 5.4 User-visible path | Enabling an NVMe target namespace through
configfs calls `nvmet_ns_enable()` and `nvmet_p2pmem_ns_enable()`. With
a selected peer-memory provider, `pci_p2pdma_distance()` checks the
route. An unsupported route produces a negative distance, which
namespace enable returns to userspace as `-EINVAL`. [Configfs entry
point](/home/sasha/linux-cve/drivers/nvme/target/configfs.c:730) ·
[Provider check](/home/sasha/linux-cve/drivers/nvme/target/core.c:492) |
| 5.5 Comparable entries | The local NVIDIA entries also use exact
device IDs with zero flags. Several Intel entries use
`REQ_SAME_HOST_BRIDGE`. The local table therefore already expresses both
policies. [Local table](/home/sasha/linux-cve/drivers/pci/p2pdma.c:542)
|

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local state | `git describe HEAD` returned **v7.3.6**, HEAD
`1a0388846138`. The Makefile independently reports 7.3.6. This tree has
the host-bridge check and lacks the Alibaba entry. |
| 6.2 Backport difficulty | **Minor context conflict.** The original
patch failed `git apply --check` on the absent Zhaoxin rows. A three-way
file merge also conflicted. Moving the identical two added lines
immediately before the local terminator passed `git apply --check
--index`. |
| 6.3 Equivalent fix | The current table has no Alibaba match. The CPU
bypass covers AMD Zen-family x86 systems, and a path-limited history
search found no earlier Alibaba-ID change in this file. [CPU check and
table](/home/sasha/linux-cve/drivers/pci/p2pdma.c:523) |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** — PCI peer-to-peer DMA is shared
infrastructure for participating drivers. This entry affects host-bridge
routing for a specific platform. |
| 7.2 Activity | The last 20 local PCI commits and the P2PDMA file
history show active maintenance, including fixes to route diagnostics,
resource lifetime, and new hardware entries. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Yitian 710 systems with `CONFIG_PCI_P2PDMA` and a
provider/client pair whose route requires host-bridge approval. [Build
configuration](/home/sasha/linux-cve/drivers/pci/Kconfig:206) |
| 8.2 Trigger | Requesting that route triggers the check
deterministically. It can occur when there is no common upstream PCI
bridge or ACS redirects the path upstream. The traced configfs attribute
is owner-writable. General unprivileged reachability and deployment
frequency are unverified. |
| 8.3 Failure | **MEDIUM functional impact.** The kernel rejects a
supported P2P route. In the verified NVMe target path, this can prevent
enabling a namespace configured with that provider. The submission
reports no crash, corruption, or security failure. |
| 8.4 Trade-off | **High benefit for affected users, low regression
risk.** The entry enables a hardware-tested route. The exact ID and the
check on the other host bridge limit its reach. A local test of the
matching functions confirmed both properties. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** Evidence for backporting includes the observable route
rejection, hardware tests in both relevant topologies, maintainer
acknowledgment, and an exact two-line backport. The evidence limits are
the single author-reported hardware setup and lack of a local hardware
rerun. The only integration issue found was the verified context
conflict.

**9.2 Record:**

| Requested criterion | Result |
|---|---|
| 1. Obviously correct and tested | **PASS** — Exact matching and flag
behavior verified locally. The submitter tested both root-complex
arrangements on hardware. |
| 2. Fixes a real user-facing problem | **PASS** — The current code
rejects the demonstrated route and can return `-EINVAL` to a configured
user. |
| 3. Serious crash, security, corruption, or deadlock | **FAIL** — The
verified impact is loss of P2P functionality. The local stable rules
independently admit device-ID additions. |
| 4. Small and contained | **PASS** — Two added lines in one table. |
| 5. No new feature or API | **PASS** — One hardware ID enables existing
routing behavior. |
| 6. Applies to this tree | **PASS** — Verified with the context-
adjusted backport. |

**9.3 Record:** The applicable exception is a device-ID addition to
existing kernel support. The checked-out stable rules expressly allow
this as an independent basis for inclusion. [Stable rules, line
15](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:15)

**9.4 Record:** Backport the Alibaba entry alone to v7.3.6 using the
verified local context.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit by subject with a path-limited `git log`. `git
show` verified the SHA, author, committer, complete message, four
trailers, and reported hardware test. |
| 2 | `git show --numstat --patch` confirmed one hunk, +2/−0. Read the
parent and local table, flag, host comparison, and map-type branches. |
| 3 | Ran line-limited `git blame`, path-limited file and author
histories, and `git merge-base --is-ancestor`. Verified the table’s v5.4
origin, the local vendor definition, the absence of the Zhaoxin commit
from HEAD, and the content of its six-line diff. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read all four messages from
the saved mailbox. Direct archive requests returned 403 or 503 on some
endpoints. The mailbox and an independent archive supplied the original
thread. The stable mirror’s subject search returned no matches, while
its broader search encountered a bot challenge. |
| 5 | Used `git grep` and source reads to trace the table through both
direct callers of `calc_map_type_and_dist()`, the distance wrapper, NVMe
target namespace setup, and the configfs return path. Checked
neighboring table entries and configfs permissions. |
| 6 | Checked `git describe HEAD`, `git rev-parse HEAD`, Makefile
version fields, local file history, and the current source. Tested the
original diff, three-way file merge, and adjusted diff. Only the
adjusted diff applied cleanly. |
| 7 | Checked the PCI and P2PDMA `MAINTAINERS` entries, the last 20
path-limited PCI commits, and the P2PDMA history. |
| 8 | Compiled the original and adjusted local table and matching
functions in a harness with simulated bridge identities. **Seven checks
passed on each version**, covering same-host and cross-host Yitian
matches, a different Alibaba device, a different vendor, an unlisted
peer, and an existing same-host restriction. This tested software
matching. A full kernel build and local Yitian hardware run were not
performed. |
| 9 | Read the checked-out stable rules, verified upstream ancestry
against `v7.4-rc1`, and ran `checkpatch.pl` on the upstream patch. It
reported zero errors and zero warnings. |

**YES**

 drivers/pci/p2pdma.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
index f7e1e90d015af..19dbc98c4cb9d 100644
--- a/drivers/pci/p2pdma.c
+++ b/drivers/pci/p2pdma.c
@@ -576,6 +576,8 @@ static const struct pci_p2pdma_whitelist_entry {
 	{PCI_VENDOR_ID_ZHAOXIN, 0x1006, REQ_SAME_HOST_BRIDGE},
 	{PCI_VENDOR_ID_ZHAOXIN, 0x1007, REQ_SAME_HOST_BRIDGE},
 	{PCI_VENDOR_ID_ZHAOXIN, 0x1008, 0},
+	/* Alibaba T-HEAD Yitian 710 CPU */
+	{PCI_VENDOR_ID_ALIBABA, 0x8000, 0},
 	{}
 };
 
-- 
2.53.0

