Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875365;
	b=aqCIHI6eq/rvB6Gb3+aVsXtEPpsz4DqKPqJ3EuUq5RmP99m1T9OzMaHzAWv4ZcfZbIys
	 VlpDLhnufycTn+K33XU+DJD6u+yja2aDdVchbcMmvuJrAyiQO4xhR/mQqPltcOjb0Vz9p
	 mKJ4riOH6ePzgfIHh0p3jQP68O1P/75MaBEj5Sl8tsaRa9aZs9W9WK4y4qUmIn+3AWq59
	 qWr73BJab3Xgr/QlRzkFX1qqhO97PwyK0PvFls0VvnW229l5UUuWQNm6WH0qO9nnTMllO
	 ejk8JZTE7zztKBbK+kZWS2870jOGIfPNZkm0CN/XFmMu/LejDRlN+AmFN5mDCi5bICg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=FtskRIWTBTH8pq6RKZnF9ESAu39M1lIg7rwq0nnYA1Y=;
	b=v4TBchYqJvtXwx/crtc3fg4ndCnxgSJ55CReRsfj8PuB8cRL02H70+QdYKxqTuQDwBRr
	 wK4UgKRMg2wd2rl4i3wRmTC7arrQ6Z8Yp72hLxagJiKg8gOnJVBfxT0hQXfEne/dpO4KE
	 vAzIDzqrPdxQzEWf52uPzf1U5L1HaTGCu8MmG/q2QCn3x2V/Oxr79EMNUtj73RRaRheDW
	 9VjenED1jxekxl5/G6T3kAyhkMGZoKe0ZkfqytRfeBuBKBsUck2vOTnfUNke8cW59MDqs
	 ZAwLdc/w7L0DzDlBihcMrLnp2XBBtgcw0WLJNwkmjiwxicwLWgryv03rqkSR1BrvrDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ow2H6FzU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 921856075AE6;
	Mon, 21 Dec 2026 17:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ow2H6FzU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F6911F000DB;
	Mon, 21 Dec 2026 17:49:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875365;
	bh=FtskRIWTBTH8pq6RKZnF9ESAu39M1lIg7rwq0nnYA1Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ow2H6FzUTj5g5iIzYCDfemy+nxKnNAV3yPkUvCHoIUzCMu2qtlBWLbBRWSHOlBckJ
	 FW8B1T/FZ1BM3boUGuAsT3DdtWbsjf6bV/1VfIypbDul5uNhwd+o+ZYpqDOAUvnpqL
	 xodbwrfxN4hL7Ty2yBScMkegH9E2NkeK7MqdJEsG3ZQDet4J9dfxcXJCpcw6+r/9rj
	 9tQ44z6pGd0S/RK3K8OvCTi9szWKZ9vru2X0CeqgEKa6XfVSIUmfP1XAKCxKnJ7xZd
	 Rp5mMyGgMcggbB8GbD/gf9AbKzABbOzbeUVTeRxLFHyyz/+bhnSiNDgv9RgmnhlZca
	 ehRAsOL1/o8PQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Wei Deng <wei.deng@oss.qualcomm.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] power: sequencing: pwrseq-pcie-m2: Support PCIe switch topologies
Date: Mon, 21 Dec 2026 12:08:16 -0500
Message-ID: <20261221171316.1184659-1181-sashal@kernel.org>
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

From: Wei Deng <wei.deng@oss.qualcomm.com>

[ Upstream commit 935ecc5c86c5ae2693b2fbff83fc1bd086a9c915 ]

The PCI parent OF node check in pwrseq_pcie_m2_notify() and
pwrseq_pcie_m2_create_serdev() only looks at the immediate parent of the
PCI endpoint device. This fails when a PCIe switch inserts one or more
intermediate bridges between the root port and the endpoint.

For example, on lemans-evk with IFP Mezzanine board, the Toshiba TC9562
PCIe switch creates two bridge devices (upstream and downstream ports)
without OF nodes, so the WCN6855 BT device appears at depth 3 and its
immediate parent has of_node=NULL.

Add a helper pwrseq_pcie_m2_pci_parent_matches() that walks the PCI
parent chain upward until it finds a device whose OF node matches the
expected connector port node, or reaches a non-PCI device. Replace both
single-level checks with this helper to handle arbitrary PCIe switch
depths.

Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Link: https://patch.msgid.link/20260907122129.1577279-1-wei.deng@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `935ecc5c86c5` to the checked-out Linux v7.3.6 tree.** The
driver already supports WCN6855 Bluetooth, and the local Lemans EVK
device tree already connects the M.2 slot to a PCIe root port and a
UART. With a switch between the root port and the card, both discovery
paths skip the card before creating its Bluetooth serial device. The
patch applies cleanly, the patched arm64 driver compiles, and the exact
matching helper passed eight topology tests. Physical-board operation
remains unverified.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `power: sequencing: pwrseq-pcie-m2`.
  The verb is “Support.” The stated intent is to recognize an M.2 card
  behind intermediate PCIe bridges.
- **1.2 Record:** The complete trailers are `Signed-off-by: Wei Deng
  <wei.deng@oss.qualcomm.com>`, `Reviewed-by: Manivannan Sadhasivam
  <manivannan.sadhasivam@oss.qualcomm.com>`, the original submission
  link, and `Signed-off-by: Bartosz Golaszewski
  <bartosz.golaszewski@oss.qualcomm.com>`. There is no `Fixes`,
  `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc` trailer.
  [Original submission](https://patch.msgid.link/20260907122129.1577279-
  1-wei.deng@oss.qualcomm.com)
- **1.3 Record:** Wei Deng describes a Lemans EVK with an IFP Mezzanine
  and WCN6855. Two switch ports intervene between the card and root
  port. The reported immediate parent has no OF node, so it cannot match
  the connector’s root-port node. The message gives no affected kernel
  version or crash trace. [Author’s hardware report](https://lkml.indian
  a.edu/hypermail/linux/kernel/2609.0/15736.html)
- **1.4 Record:** Despite the subject’s wording, this fixes an existing
  function. v7.3.6 already identifies WCN6855 UART variants by PCI
  subsystem ID and maps them to `qcom,wcn6855-bt`. The faulty topology
  check prevents the driver from reaching that table. [Local device
  table](/home/sasha/linux-cve/drivers/power/sequencing/pwrseq-
  pcie-m2.c:187)

### Phase 2 — Diff

- **2.1 Record:** One file changes, `drivers/power/sequencing/pwrseq-
  pcie-m2.c`, with **17 insertions and 2 deletions**. The patch adds
  `pwrseq_pcie_m2_pci_parent_matches()` and changes one condition each
  in `pwrseq_pcie_m2_notify()` and `pwrseq_pcie_m2_create_serdev()`.
  [Upstream commit](https://kernel.googlesource.com/pub/scm/linux/kernel
  /git/next/linux-next/+/935ecc5c86c5ae2693b2fbff83fc1bd086a9c915)
- **2.2 Record:** The helper starts at the immediate parent, compares
  its OF node, and advances while the current device is PCI. It checks
  the first non-PCI ancestor once and goes no farther. The notifier uses
  this predicate before add/remove handling. The probe-time scan uses it
  before the PCI ID check for already-enumerated devices. Both callers
  guard against a missing target node.
- **2.3 Record:** This is a device-association logic bug. The old test
  requires the connector’s root port to be the *immediate* parent. An
  intervening bridge defeats that test whether its OF node is absent or
  simply different. Walking the parent chain finds the root port in
  either case.
- **2.4 Record:** The fix is surgical. Direct attachment still matches
  on the first comparison. The principal regression consideration is
  that every qualifying card beneath the same graph-linked root port can
  pass the topology check. The existing PCI ID filter and occupied-UART-
  controller check still constrain creation. I found no reported
  misassociation in the review thread. [Controller
  check](/home/sasha/linux-cve/drivers/power/sequencing/pwrseq-
  pcie-m2.c:275)

### Phase 3 — Git history

- **3.1 Record:** Blame identifies `3f736aecbdc8` as the origin of the
  notifier comparison, first present in v7.1-rc1, and `c4be520907a4` as
  the origin of the probe-scan comparison, first present in v7.2-rc1.
  Both commits are ancestors of local `HEAD`.
- **3.2 Record:** There is no `Fixes` trailer to follow. Inspection of
  both blame-identified commits confirms that the first introduced
  Bluetooth serdev creation after PCI enumeration and the second added
  the scan for devices present before probe.
- **3.3 Record:** Local file history includes `2abcfdd91e6a`, which
  added WCN6855 support, and `a39ac4651e3b`, which narrowed matching to
  UART variants. Subsequent ID and regulator changes leave both
  immediate-parent comparisons intact.
- **3.4 Record:** Wei Deng authored both WCN6855 changes and the Lemans
  connector description, `a6d4bb0a6ace`. The local `MAINTAINERS` file
  names reviewer Manivannan Sadhasivam as the M.2 driver maintainer and
  Bartosz Golaszewski as the power-sequencing maintainer. [Maintainer
  entries](/home/sasha/linux-cve/MAINTAINERS:21748)
- **3.5 Record:** No prerequisite backport was identified. Both callers,
  the graph lookup, the PCI ID filter, and `dev_is_pci()` exist locally.
  The patch introduces only a file-local helper.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the exact patch ID and found one
  revision, v1, submitted September 7, 2026. The four-message thread
  contains the submission, an automated review, Manivannan’s review, and
  Bartosz’s upstream acceptance. Manivannan mentioned a possible generic
  iterator but endorsed the patch as written. The thread contains no NAK
  or stable nomination. [Review](https://lists.openwall.net/linux-
  kernel/2026/09/09/1191) · [Maintainer
  reply](https://lists.openwall.net/linux-kernel/2026/09/09/1510)
- **4.2 Record:** `b4 dig -w` confirmed both maintainers received the
  submission, along with `linux-pci`, `linux-pm`, and `linux-kernel`.
  [Original thread](https://lore.kernel.org/all/20260907122129.1577279-
  1-wei.deng@oss.qualcomm.com/)
- **4.3 Record:** The submission itself is the hardware report. A
  targeted archive search returned that report. It documents one board
  configuration. An independent affected-user count and a post-fix
  hardware test are unverified.
- **4.4 Record:** `b4 dig -a` returned a standalone submission, and the
  upstream maintainer identified it as `[1/1]`. There is no companion
  patch in the series.
- **4.5 Record:** Stable-archive searches by subject and by `TC9562
  WCN6855 serdev` returned no matches. I found no stable-specific
  objection or nomination in those searches.

### Phase 5 — Code semantics

- **5.1 Record:** The affected functions are the new parent matcher, the
  PCI bus notifier, and the existing-device serdev scan.
- **5.2 Record:** `pwrseq_pcie_m2_probe()` calls the scan and then
  registers the PCI notifier. The driver core delivers device-add and
  device-removed events through a blocking notifier chain. Both entry
  points therefore handle device lifecycle events.
  [Probe](/home/sasha/linux-cve/drivers/power/sequencing/pwrseq-
  pcie-m2.c:552) · [Bus notifier](/home/sasha/linux-
  cve/drivers/base/bus.c:1093)
- **5.3 Record:** On a matching addition,
  `pwrseq_pcie_m2_create_serdev_one()` finds the UART controller,
  creates a Bluetooth OF node, and calls `serdev_device_add()`. On
  removal the notifier calls `pwrseq_pcie_m2_remove_serdev()`. The
  Qualcomm Bluetooth driver has a matching `qcom,wcn6855-bt` entry.
  [Serdev creation](/home/sasha/linux-
  cve/drivers/power/sequencing/pwrseq-pcie-m2.c:267) · [Bluetooth
  driver](/home/sasha/linux-cve/drivers/bluetooth/hci_qca.c:2792)
- **5.4 Record:** PCI setup assigns the endpoint’s device parent to its
  bus bridge. Thus ordinary enumeration on the switched topology reaches
  the faulty comparison without a userspace action. A user sees the
  consequence when the expected Bluetooth device fails to appear. [PCI
  parent assignment](/home/sasha/linux-cve/drivers/pci/probe.c:2036)
- **5.5 Record:** Searching `drivers/power/sequencing/` found exactly
  the two immediate-parent OF comparisons addressed by the patch. The
  separate `pwrseq_pcie_m2_match()` compares a power-sequencing consumer
  with a graph peer and serves a different purpose. [Consumer
  matching](/home/sasha/linux-cve/drivers/power/sequencing/pwrseq-
  pcie-m2.c:167)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. Both faulty predicates are present. The compiled local
  Lemans IFP device tree links connector port 0 to the root port and
  port 3 to UART17, with the switch bridges below that root port.
  [Notifier predicate](/home/sasha/linux-
  cve/drivers/power/sequencing/pwrseq-pcie-m2.c:397) · [Probe
  predicate](/home/sasha/linux-cve/drivers/power/sequencing/pwrseq-
  pcie-m2.c:471) · [Connector graph](/home/sasha/linux-
  cve/arch/arm64/boot/dts/qcom/lemans-evk.dts:123)
- **6.2 Record:** `git apply --check --verbose` accepted all three
  standard diff hunks with a four-line offset. No backport edits were
  required. The patched driver compiled as an arm64 object with PCI, OF,
  dynamic OF, serdev, and the M.2 sequencing driver enabled.
- **6.3 Record:** The target file’s history and current contents show no
  equivalent ancestry fix. There is one hardware-description discrepancy
  worth preserving. The submission names a TC9562 with node-less
  bridges. Local board commit `b64abb26a291` names a TC9563, and the
  shipped overlay explicitly describes the bridges. The local immediate-
  parent comparison fails in either representation because the connector
  graph names the root port. [Local switch hierarchy](/home/sasha/linux-
  cve/arch/arm64/boot/dts/qcom/lemans-evk-ifp-mezzanine.dtso:218)

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** in scope. This is the PCIe M.2
  connector power-sequencing driver’s Bluetooth enumeration path. PCI
  core and the Bluetooth subsystem have no changed files.
- **7.2 Record:** The subsystem is active. The latest 20 local power-
  sequencing commits include M.2 device IDs, regulator cleanup,
  sequencing-core fixes, and a build fix. File history places the faulty
  comparisons at the introduction of their respective paths.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is hardware- and
  configuration-specific. It requires the M.2 sequencing driver, a
  connector exposing PCIe and UART, and a supported card behind an
  intervening bridge. [Kconfig](/home/sasha/linux-
  cve/drivers/power/sequencing/Kconfig:40)
- **8.2 Record:** On that topology the mismatch is deterministic. It
  occurs during the scan at probe or on later PCI addition. Ordinary
  boot enumeration suffices. I found no direct unprivileged software
  trigger in the traced paths. The PCI bus rescan attribute is owner-
  write-only. [PCI rescan](/home/sasha/linux-cve/drivers/pci/pci-
  sysfs.c:463)
- **8.3 Record:** **HIGH for the affected peripheral.** The guard
  silently skips creation of the UART Bluetooth device, losing the
  entire Bluetooth function through this driver. The evidence
  establishes a functional failure. It supplies no crash, corruption, or
  security impact.
- **8.4 Record:** **High benefit on affected hardware, low regression
  risk.** The change restores both enumeration orders with one
  predicate. The remaining scope concern is a topology with multiple
  supported cards below one graph-linked root port, where ancestry alone
  cannot distinguish the slots. That follows from the matching rule.
  Such a failure was neither reported nor observed in this review.

### Phase 9 — Decision

- **9.1 Record:** Evidence for backporting includes an existing
  supported card, a matching topology in the local board description,
  two verified paths that skip Bluetooth creation, maintainer review,
  clean application, a successful arm64 build, and focused behavioral
  tests. The limitations are the broader subtree match and lack of a
  physical-board retest.
- **9.2 Record:** The six requested criteria give the following results.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Eight matched or rejected
topologies behaved as expected with the exact helper. The patched driver
compiled for arm64. |
| Fixes a real user-visible bug | PASS | A supported card loses its
Bluetooth serial device behind a switch. |
| Important issue | PASS | Complete loss of Bluetooth on the affected
configuration. |
| Small and contained | PASS | One driver, 17 insertions, 2 deletions. |
| No new feature or public API | PASS | Corrects connector association
for IDs and interfaces the driver already handles. |
| Applies to this checkout | PASS | Unmodified upstream diff applied and
compiled against v7.3.6. |

- **9.3 Record:** This qualifies under the ordinary real-bug rule. It
  needs no device-ID, DT, or hardware-quirk exception.
- **9.4 Record:** The verified loss of an existing hardware function and
  the small, tested correction justify backporting to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, `HEAD`, Makefile version, and `git
describe`. Read the upstream commit object and compared its subject,
body, author, and complete trailers with the submission. |
| 2 | Read `git show --numstat` and every diff hunk. Inspected both
local predicates, the PCI ID table, and controller and duplicate-device
checks. Confirmed the helper compares the first non-PCI ancestor before
stopping. |
| 3 | Blamed both predicates, read both introducing diffs, and checked
ancestry against release tags and `HEAD`. Examined path-limited file,
author, and function history, `MAINTAINERS`, and the diff between the
candidate’s parent and local driver. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m` and read all four archived
messages. Some direct web and archive fetches returned errors, including
HTTP 403 and 503. The `b4` mbox recovered the discussion. Separate `lei`
searches found the original hardware report and no stable-list matches
for the tested queries. |
| 5 | Semcode was unavailable. Used `git grep` and source inspection to
trace platform probe, PCI parent assignment, bus notifications, serdev
creation/removal, and the Bluetooth compatible match. Searched sibling
sequencing code for the same predicate. |
| 6 | Checked local ancestry, file history, and all patch hunks. Applied
the patch to a temporary copy. Two initial build attempts exposed
omitted inputs in that temporary source copy. Restoring those v7.3.6
build inputs produced a successful arm64 object. Built the combined
Lemans IFP DTB and verified reciprocal PCIe/UART graph links and the
switch nodes beneath the root port. The reviewed checkout’s driver was
left untouched. |
| 7 | Read the driver Kconfig and both maintainer entries. Inspected the
latest 20 local commits under `drivers/power/sequencing/`. |
| 8 | Compiled and ran the exact new helper against the old scan
expression using modeled device structures. All eight cases passed. They
covered direct PCI attachment, two node-less bridges, two bridges with
nonmatching nodes, an unrelated root, a missing parent, a direct non-PCI
match, a non-PCI match after a PCI hop, and a target beyond the non-PCI
boundary. Checked the PCI rescan implementation and sysfs mode. |
| 9 | Read the checkout’s stable rules and weighed the verified
functional loss against the expanded subtree match. **Unverified:**
physical-board operation after patching, the precise switch variant on
the reporter’s board, and behavior with multiple qualifying cards under
one shared root. |

**YES**

 drivers/power/sequencing/pwrseq-pcie-m2.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/power/sequencing/pwrseq-pcie-m2.c
index 5fe11e9540d14..211e9050352c1 100644
--- a/drivers/power/sequencing/pwrseq-pcie-m2.c
+++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
@@ -378,6 +378,21 @@ static void pwrseq_pcie_m2_remove_serdev(struct pwrseq_pcie_m2_ctx *ctx,
 	mutex_unlock(&ctx->list_lock);
 }
 
+static bool pwrseq_pcie_m2_pci_parent_matches(struct pci_dev *pdev,
+					       struct device_node *pci_parent)
+{
+	struct device *dev = pdev->dev.parent;
+
+	while (dev) {
+		if (dev->of_node == pci_parent)
+			return true;
+		if (!dev_is_pci(dev))
+			break;
+		dev = dev->parent;
+	}
+	return false;
+}
+
 static int pwrseq_pcie_m2_notify(struct notifier_block *nb, unsigned long action,
 			      void *data)
 {
@@ -392,7 +407,7 @@ static int pwrseq_pcie_m2_notify(struct notifier_block *nb, unsigned long action
 	 */
 	struct device_node *pci_parent __free(device_node) =
 			of_graph_get_remote_node(dev_of_node(ctx->dev), 0, 0);
-	if (!pci_parent || (pci_parent != pdev->dev.parent->of_node))
+	if (!pci_parent || !pwrseq_pcie_m2_pci_parent_matches(pdev, pci_parent))
 		return NOTIFY_DONE;
 
 	switch (action) {
@@ -466,7 +481,7 @@ static int pwrseq_pcie_m2_create_serdev(struct pwrseq_pcie_m2_ctx *ctx)
 
 	/* Create serdev for existing PCI devices if required */
 	for_each_pci_dev(pdev) {
-		if (!pdev->dev.parent || pci_parent != pdev->dev.parent->of_node)
+		if (!pwrseq_pcie_m2_pci_parent_matches(pdev, pci_parent))
 			continue;
 
 		if (!pci_match_id(pwrseq_m2_pci_ids, pdev))
-- 
2.53.0

