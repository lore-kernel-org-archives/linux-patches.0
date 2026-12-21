Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873937;
	b=l1npR4bKxAAi+T9AHR+qB/kWHlFP9shosBOqL4uZPIbxwarEK1vBYRR3mII22aPnCDqD
	 wZawSIUWLI307V4OMBFiHlqpXviKuLCSUF0cq+nl+ZmZ9Fxv2mX364BuGiM5eeb1l/u6u
	 LdFcWFiZmd3ALQU+ibDUKxIlW10TmTgFqStjhBKOPT8AvxHPZCqsUoHlXNF3xa11bmT8E
	 77nttzldL9eQh2v4UZeSolYZixkAXKKq8hQK8rqe/EP59yxrxiOUj3bgiUvebzK3kRqZ+
	 lPW+cMoeDaquKdhAvsS7TvS7gwDELvh8iMwvNVp0ZIjr/H8LwOTQEXhbDqN3A/M6ljA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873937;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=FRarFcub01HHdFt3Z6jNQ8kFx97GW8sjSXnu6usIHRU=;
	b=s/YhvjLT8gXZOVce9Z5WLbXln/y66YwXuNUI/tJ38wprrUCog9dD18W1zPqbrdLAvsBt
	 oZH6bRHeZ9U+PmTB0M36H0mVE5jpFTw9jwXPK2WodEWGHFjh5Wy1bguvt4jfRW/ckO0Yf
	 fDcDb/49q5dfvn9x6ecLNxi30//2dIri9RDJHBm0VDS2bNi5ZyifDkKrXVRSU9qk4ihIu
	 0mT8Ti/Z/7y7C09DQ1s87OzisW3/JKa1Ox2v+UtMG7p7MfSs46CZU8l+2MK/aObHHm0S0
	 EOMSNgTCvLGSRnLuhGhhPWlryczjhmykIFECfA+0hWItAdA/2bbX5CxIBFG3cVcenJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltYqLXuR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2311860A382D;
	Mon, 21 Dec 2026 17:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltYqLXuR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B60171F008B4;
	Mon, 21 Dec 2026 17:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873937;
	bh=FRarFcub01HHdFt3Z6jNQ8kFx97GW8sjSXnu6usIHRU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ltYqLXuRvubsf/hArZTi1ggbvT4Dmgea2ZzmOeO926bOAidpCxHPTic6seksvv6Kf
	 1T8beUPMtRO4Wwcbd4sGef0m5ULBGNzlGfI9yRAShHfjDd51hBkbB9GzT5YpdwwF7q
	 rixucoTgVsoZQQ+LW0ULLxcBCxfxxcRXLczs3jvbHrVAK7Fz4hToH6VgmuWMUbs2Gm
	 MuNwM2Dq3Pt3aWN/1pu0NYNH63wwKz8epuY9oIEXNH+7iHJbgOco8HR5GSJyvFOvkD
	 MDsWz0dsW2LyQDSBs1VbRbjT81zPCjLJVgNWVqtylud5NxxwSK6Dca6F+Py3f7DKhS
	 wZ1o8iZ8lM1+w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	ryder.lee@mediatek.com,
	jianjun.wang@mediatek.com,
	lpieralisi@kernel.org,
	bhelgaas@google.com,
	linux-pci@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] PCI: mediatek-gen3: Fix 64-bit type truncation in mtk_pcie_set_trans_table()
Date: Mon, 21 Dec 2026 11:55:13 -0500
Message-ID: <20261221171316.1184659-398-sashal@kernel.org>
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

From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

[ Upstream commit 13335fca4c23b1a6736ec9c7efc3750154a2ca24 ]

The variables cpu_addr, pci_addr, and remaining in
mtk_pcie_set_trans_table() are of type resource_size_t, which is 64-bit
on 64-bit architectures.

Using 32-bit helpers fls(), ffs(), and BIT() causes 64-bit integer
truncation when computing window sizes and address alignments above 4GB.

Fix this by switching to fls64(), __ffs64(), and BIT_ULL(). Note that
__ffs64() uses 0-based indexing, so the '- 1' offset is removed.
Additionally, return -ENOMEM when translation tables are exhausted to
prevent silent failure.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Link: https://patch.msgid.link/20260728122810.3475-1-sreekuttan2156239@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport commit `13335fca4c23b` to the checked-out Linux v7.3.6
tree.** The local driver can misprogram a PCIe outbound window at the 4
GiB boundary and can report success with part of a host-bridge range
unmapped. The patch applies exactly, the patched driver cross-compiles
for arm64, and all 12 focused tests passed. The main compatibility risk
is that a configuration requiring more than eight translation entries
will now fail probe or resume.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `PCI: mediatek-gen3`, action `Fix`. The stated intent is
to preserve 64-bit values when sizing and aligning outbound translation
windows. |
| 1.2 Tags | `Signed-off-by: Sreeraj S Kurup
<sreekuttan2156239@gmail.com>` and `Signed-off-by: Manivannan Sadhasivam
<manivannan.sadhasivam@oss.qualcomm.com>`. The only other trailer is the
`Link` to the [v3 submission](https://patch.msgid.link/20260728122810.34
75-1-sreekuttan2156239@gmail.com). |
| 1.3 Body | The author describes truncated window calculations and
success after translation entries run out. The message gives no affected
kernel version, board report, or crash trace. |
| 1.4 Hidden fix | Both fixes are explicit. The old exhaustion path
already logged a warning. The defect was the success return to the
caller. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | One driver file, **10 insertions and 5 deletions**.
The only function changed is `mtk_pcie_set_trans_table()`. |
| 2.2 Hunk behavior | The four hunks add bit-helper headers, widen the
window-size and CPU-alignment calculations, widen the size calculation
used for the hardware register, and return `-ENOMEM` with an error log
when bytes remain after the last slot. |
| 2.3 Mechanism | For a 4 GiB window, the 32-bit argument to `fls()`
becomes zero. `fls(0) - 1` is `-1`, an invalid shift count for `BIT()`.
A nonzero CPU base aligned to 4 GiB has the analogous `ffs()` problem.
`BIT()` itself is `unsigned long` and is already 64-bit on arm64. The
PCI target address is already written in separate low and high halves. |
| 2.4 Quality and risk | `remaining` is nonzero inside the loop, and
`cpu_addr` is checked before `__ffs64()`. The one-based `fls64()` and
zero-based `__ffs64()` are used correctly. A 4 GiB window now gives
exponent 32 and hardware size-field value 31. The behavior change on
genuine exhaustion is intentional and observable. [Local translation
routine and register writes](/home/sasha/linux-
cve/drivers/pci/controller/pcie-mediatek-gen3.c:322) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `9ccc1318cf4b` introduced the current splitting loop,
alignment calculation, and warning-only exhaustion path. It first
appeared in the v6.8 development cycle. The original driver already used
`fls(size)` for register encoding in `d3bf75b579b9`, first released in
v5.13. |
| 3.2 Introducing commit | The candidate has no `Fixes` trailer.
Inspecting the blame target showed that `9ccc1318cf4b` split non-power-
of-two windows across entries. That commit is an ancestor of local
`HEAD`. |
| 3.3 File history | Subsequent changes included startup sequencing,
power-down on setup failure, and resume error handling. The local
function retains the three narrow bit scans and the warning followed by
success. |
| 3.4 Author | The path-limited `drivers/pci` author search found this
candidate and no other change by Sreeraj S Kurup in the histories
checked. `MAINTAINERS` lists Ryder Lee for the MediaTek PCIe driver and
Manivannan Sadhasivam among the PCI host-bridge maintainers. |
| 3.5 Dependencies | No prerequisite is missing. The local headers
supply the helpers, the existing callers propagate errors, and the
candidate builds as a standalone change. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Revisions and review | `b4 dig` initially matched v2 by patch ID.
Revision lookup found v1, two postings labeled v2, and v3. The v1 review
identified the nonexistent `ffs64()`, the indexing issue, and the
exhaustion path. Intel’s kernel test robot independently reported the v1
build error. V2 corrected these points. V3 reported formatting changes
and is the revision identified by the maintainer’s reply. No v3
objection or reviewer stable nomination appeared in the retrieved
thread. [Original discussion](https://lore.kernel.org/linux-
pci/20260728101413.4575-1-sreekuttan2156239@gmail.com/) · [V3
discussion](https://lore.kernel.org/linux-
pci/20260728122810.3475-1-sreekuttan2156239@gmail.com/) |
| 4.2 Recipients | `b4 dig -w` confirmed that Ryder Lee, the PCI host-
bridge maintainers, Bjorn Helgaas, and the PCI, MediaTek, ARM, and
kernel lists were included. Manivannan replied on v3. The positive
review reply came from Sashiko, an automated reviewer. |
| 4.3 Bug report | The linked threads contain a build report against v1.
I found no physical-board failure report, hardware test result, or
affected-user count for the underlying bug. [Kernel test robot
report](https://lore.kernel.org/oe-kbuild-
all/202608050123.GZC7hug7-lkp@intel.com/) |
| 4.4 Series | The maintainer identified the patch as `1/1`. The
revisions are replacements for the same change. [Maintainer
reply](https://lore.kernel.org/linux-
pci/178902783731.2684.801323745956768589.b4-ty@b4/) |
| 4.5 Stable archive | Searches by candidate subject and by function
plus `truncation` returned no matches. A broader function search found
the earlier window-splitting fix. I found no stable-specific technical
objection to this candidate. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | `mtk_pcie_set_trans_table()` is the sole modified
function. |
| 5.2 Callers | Its sole direct caller is `mtk_pcie_startup_port()`,
which shares one table index across the host bridge’s I/O and memory
ranges and checks each return value. [Startup window
loop](/home/sasha/linux-cve/drivers/pci/controller/pcie-mediatek-
gen3.c:547) |
| 5.3 Callees | The function computes a power-of-two window, limits it
to CPU-address alignment, enforces the 4 KiB minimum, and uses
`writel_relaxed()` to program the source, destination, size, and
transaction type. |
| 5.4 Reachability | Probe calls `mtk_pcie_setup()` →
`mtk_pcie_startup_port()` → the translation routine before
`pci_host_probe()` scans the bus. System resume also calls
`mtk_pcie_startup_port()`. Both paths propagate setup errors and power
the controller down on startup failure. I found no direct unprivileged
interface for supplying these ranges. [Probe](/home/sasha/linux-
cve/drivers/pci/controller/pcie-mediatek-gen3.c:1224) ·
[Resume](/home/sasha/linux-cve/drivers/pci/controller/pcie-mediatek-
gen3.c:1371) |
| 5.5 Similar code | The Aardvark PCIe driver also uses `fls64()` and
`__ffs64()` when calculating outbound windows. [Aardvark window
setup](/home/sasha/linux-cve/drivers/pci/controller/pci-aardvark.c:1784)
|

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The affected routine is present with all three narrow
scans and the warning-only exhaustion path. |
| 6.2 Apply check | The complete local driver blob, `bcbd08c82a5ce`,
matches the upstream patch preimage. `git apply --check` passed. No
backport adjustment is needed. |
| 6.3 Equivalent fixes | The local file history contains the earlier
splitting fix. Inspection of the current function confirms neither
defect has an equivalent local fix. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT, driver-specific.** This code programs
the outbound address space for devices behind a matching MediaTek or
Airoha PCIe host bridge. |
| 7.2 Activity | The last 20 changes under `drivers/pci/controller/`
include active probe, power-management, and outbound-window work. The
MediaTek driver itself has recent startup and error-path fixes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using `CONFIG_PCIE_MEDIATEK_GEN3` with a
matching controller. The local arm64 defconfig builds the driver as a
module. [Driver configuration](/home/sasha/linux-
cve/drivers/pci/controller/Kconfig:220) |
| 8.2 Trigger | The arithmetic defect depends on the firmware window
size and CPU-base alignment. A high PCI target address alone is
insufficient. Exhaustion occurs when the ranges collectively require
more than eight entries. These are deterministic probe or resume
conditions. Their prevalence on deployed boards is unverified. |
| 8.3 Severity | **HIGH for an affected controller.** The driver can
program the wrong outbound window or let PCI resource assignment proceed
with part of the advertised range untranslated. The evidence establishes
a device-access correctness issue. A panic, data loss, or security
impact is unverified. |
| 8.4 Balance | Benefit is high on affected configurations. Regression
risk is low and concentrated in systems that previously continued with
partial coverage. Those systems can lose use of the controller when
probe or resume now returns an error. Exactly eight entries still
succeed when they cover the entire range. |

### Phase 9 — Synthesis

**9.1 Record:** The exact preimage match, verified arithmetic defect,
existing error propagation, successful arm64 build, and passing boundary
tests favor backporting. The evidence against is the loss of partial
operation for over-capacity configurations. Physical-board behavior and
field prevalence remain unverified.

**9.2 Record:** The requested stable criteria are assessed against the
[local stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9).

| Criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — arm64 cross-build and 12
executed tests of the patched function with simulated register writes. |
| Fixes a real bug affecting users | **PASS** — valid 64-bit resource
values lose significant bits, and incomplete mappings return success to
PCI setup. |
| Important issue | **PASS** — incorrect outbound address translation
compromises access to resources behind the controller. |
| Small and contained | **PASS** — one file, one function, +10/−5 lines.
|
| No new feature or API | **PASS** — the patch corrects the existing
window programming and error return. |
| Applies to the local tree | **PASS** — identical preimage, clean apply
check, successful object build. |

**9.3 Record:** No exception category is needed. This is a runtime
driver correctness fix.

**9.4 Record:** Backport the complete candidate to v7.3.6, including the
exhaustion error.

### Verification

- **Phase 1:** Checked the repository identity, Makefile version,
  project-memory location, and candidate commit message. The project had
  no memory index. The subject lookup found the upstream object on
  `v7.4-rc4`.
- **Phase 2:** Read `git show`, `--numstat`, the register definitions,
  the arm64 bit helpers, and the `resource_size_t` typedef. These
  establish the line counts, operand widths, index conventions, zero
  guards, and register encoding.
- **Phase 3:** Ran line-limited `git blame`, inspected both introducing
  commits, and checked release boundaries with `git merge-base --is-
  ancestor`. Path-limited file, function-name, and author histories
  supplied the chronology and contributor evidence.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read the
  revision mailboxes and maintainer reply. Browser access and some
  archive queries failed. The `b4` mailboxes and direct Lore mailbox
  searches supplied the reported thread and stable-list results.
- **Phase 5:** Used `git grep` and source inspection to trace the driver
  callbacks, firmware ranges, resource assignment, register writes, and
  sibling implementation. No semcode tool was available.
- **Phase 6:** Compared local and upstream preimage hashes, ran `git
  apply --check`, searched for equivalent fixes, and verified the
  patched source hash. The working tree had no tracked changes after
  verification.
- **Phase 7:** Checked `MAINTAINERS`, Kconfig, the OF match table, and
  the last 20 path-limited subsystem commits.
- **Phase 8:** Cross-compiled the patched driver object with the local
  arm64 defconfig. Under QEMU AArch64, ran the extracted patched
  function with real kernel bit helpers and memory-backed register
  writes. All 12 cases passed, including the local MT8195 I/O and memory
  ranges, 4 GiB and 8 GiB windows, alignment-limited splitting, an exact
  eight-entry fit, and exhaustion. [MT8195 test
  inputs](/home/sasha/linux-
  cve/arch/arm64/boot/dts/mediatek/mt8195.dtsi:1606)
- **Phase 9:** Compared those results with the local stable rules.
  Hardware execution, a deployed-board incident, and the number of
  affected users remain **unverified**.

**YES**

 drivers/pci/controller/pcie-mediatek-gen3.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/controller/pcie-mediatek-gen3.c
index bcbd08c82a5ce..e2fb6e372ede5 100644
--- a/drivers/pci/controller/pcie-mediatek-gen3.c
+++ b/drivers/pci/controller/pcie-mediatek-gen3.c
@@ -7,6 +7,8 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/bits.h>
 #include <linux/clk.h>
 #include <linux/clk-provider.h>
 #include <linux/delay.h>
@@ -334,10 +336,10 @@ static int mtk_pcie_set_trans_table(struct mtk_gen3_pcie *pcie,
 
 	while (remaining && (*num < PCIE_MAX_TRANS_TABLES)) {
 		/* Table size needs to be a power of 2 */
-		table_size = BIT(fls(remaining) - 1);
+		table_size = BIT_ULL(fls64(remaining) - 1);
 
 		if (cpu_addr > 0) {
-			addr_align = BIT(ffs(cpu_addr) - 1);
+			addr_align = BIT_ULL(__ffs64(cpu_addr));
 			table_size = min(table_size, addr_align);
 		}
 
@@ -349,7 +351,8 @@ static int mtk_pcie_set_trans_table(struct mtk_gen3_pcie *pcie,
 		}
 
 		table = pcie->base + PCIE_TRANS_TABLE_BASE_REG + *num * PCIE_ATR_TLB_SET_OFFSET;
-		writel_relaxed(lower_32_bits(cpu_addr) | PCIE_ATR_SIZE(fls(table_size) - 1), table);
+		writel_relaxed(lower_32_bits(cpu_addr) |
+		PCIE_ATR_SIZE(fls64(table_size) - 1), table);
 		writel_relaxed(upper_32_bits(cpu_addr), table + PCIE_ATR_SRC_ADDR_MSB_OFFSET);
 		writel_relaxed(lower_32_bits(pci_addr), table + PCIE_ATR_TRSL_ADDR_LSB_OFFSET);
 		writel_relaxed(upper_32_bits(pci_addr), table + PCIE_ATR_TRSL_ADDR_MSB_OFFSET);
@@ -375,9 +378,11 @@ static int mtk_pcie_set_trans_table(struct mtk_gen3_pcie *pcie,
 		(*num)++;
 	}
 
-	if (remaining)
-		dev_warn(pcie->dev, "not enough translate table for addr: %#llx, limited to [%d]\n",
+	if (remaining) {
+		dev_err(pcie->dev, "not enough translate table for addr: %#llx, limited to [%d]\n",
 			 (unsigned long long)cpu_addr, PCIE_MAX_TRANS_TABLES);
+		return -ENOMEM;
+	}
 
 	return 0;
 }
-- 
2.53.0

