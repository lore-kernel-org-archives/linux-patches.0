Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874468;
	b=x3PVidBEObOsFSqcrwc3h4ugFb6H66Ck77t//XZ7X0HyD4EjVYCt+p6gTKqU+RbpHld9
	 sRQ1q6pNLTWv9glN7Uuh8x2r6huCQ4E1k5VgZM7qvEls5M1zByyMCXH2WTXqiqqlNXLUO
	 +0HIMnKy+Rv7ObKSJYBJ3+2IvYW7CFlr3S/yt4dAzr8Ok1y0zLidj1cvoCl242hpMEkaw
	 WxMCCFuaXll8Prw7EIoHBOqhGOUpMI3dkMJbt2Rqwk0pkFjJJannnzf70gq+l9Er/M/0Y
	 JcV4y8tuhnRfAVg7Egkkx7AOq/dQdWiMI4bc2dqvfX6j/FUOzEJpNzQghKHEHAI3gwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=T1Qjs4E04WdvQZFyzYIHgjB6z0ZlzbnG+pYyg+8AC+U=;
	b=4NnXbFRtian2z8bm2pQCCDBdXytvTdukNAuOlUB2W4xYTyeuYgfSR7Fhbrkw/4nm96L9
	 a08eJW5kj7dFHavWlDCnBIKrodW/maG8MXCMUpfu1WHT2mEGELfhIHXHm99WJuZHSlSm9
	 wl9oU5wdtuVRsDhDYbjXfF1cSfLD39/JS69vSL2jfybF182JA0mEsi1SkvOSuzmGWHoec
	 jxMEJvT9hUjkXA9Q7I/RGPjk1Px7PdJmJW6cLKODWFynQrBQcaUCLIKXwPYM3rV43zFgS
	 KHTpihy3/Ngp2pwNq6fIayWjAmvoP2Gi99Fta+ucKsom7nzFIO7aBB4LrRoMNF851aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9hqZNvY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AF160A86E1;
	Mon, 21 Dec 2026 17:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9hqZNvY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BBCC1F000DE;
	Mon, 21 Dec 2026 17:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874468;
	bh=T1Qjs4E04WdvQZFyzYIHgjB6z0ZlzbnG+pYyg+8AC+U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B9hqZNvYgKt6U/TZ2BDm4MpwfeJLevYqvnqYoreSRynb71gv78pGLXop34MR4urqX
	 gY0gJwi67XN5MrDkHc9iiQJ+b8Nk0eNjPuemrYqKqxsEMRKCnhtsLS13XaQUCB0nSz
	 fyuAJRbbFiOldpGfj11FhYLXpVkienhEFbpXzMAO46ztiCCduivnShGIXrdHM+Uhr3
	 LyQrBw8wCSMK7/qtT/JeOu59B52x7zxzJylcvdYe2RoGiiiMWbOc/Yk+QbOXesd6Bp
	 OZgfn8jHxXG/i0ZeypEnxRCd+qVNFMzwX8PcD+nfpHZl62PHo7KbbvArPijm9jvnR9
	 055/83Bh1LBQA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Teshan Kannangara <tpk.teshan@gmail.com>,
	Juergen Gross <jgross@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	sstabellini@kernel.org,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] xen/platform-pci: Disable device before releasing PCI regions
Date: Mon, 21 Dec 2026 11:59:57 -0500
Message-ID: <20261221171316.1184659-682-sashal@kernel.org>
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

From: Teshan Kannangara <tpk.teshan@gmail.com>

[ Upstream commit 8fd530e85649c9cfb974605c8482aee5ff6d8091 ]

   The probe error paths release the PCI regions before disabling the
   device. Documentation/PCI/pci.rst specifies that drivers should disable
   the device before releasing its regions to prevent devices from
   colliding on the same address range.

   Track successfully requested BARs in a bitmask and use a common cleanup
   path to disable the device before releasing those regions.

Signed-off-by: Teshan Kannangara <tpk.teshan@gmail.com>
Reviewed-by: Juergen Gross <jgross@suse.com>
Signed-off-by: Juergen Gross <jgross@suse.com>
Message-ID: <20261013053614.1337340-1-tpk.teshan@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `8fd530e85649` to the checked-out **Linux
v7.3.6** tree. On a failed Xen platform probe, this tree can make a PCI
address range available for another claimant before calling
`pci_disable_device()`. The patch keeps each successfully requested BAR
reserved through that call. It applies cleanly, the patched driver
builds, and a controlled test verified the cleanup order. An actual
address collision in a Xen guest remains unverified.

## Verification

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `xen/platform-pci` is the subsystem. **Disable** is the
action. The stated intent is to disable the PCI device before releasing
its regions on probe failure. |
| 1.2 Tags | `git show` found `Signed-off-by: Teshan Kannangara
<tpk.teshan@gmail.com>`, `Reviewed-by: Juergen Gross <jgross@suse.com>`,
`Signed-off-by: Juergen Gross <jgross@suse.com>`, and `Message-ID:
<20261013053614.1337340-1-tpk.teshan@gmail.com>`. There are no other
trailers. |
| 1.3 Body | The author identifies premature release as the defect and
an address-range collision as the hazard. The body gives no incident,
crash trace, reproducer, or affected version. The cited PCI guide does
prescribe this exact ordering. [Local PCI
documentation](/home/sasha/linux-cve/Documentation/PCI/pci.rst:246) |
| 1.4 Hidden fix | The fix is explicit. The bitmask and common exit
implement the ordering change while preserving which regions each
failure path releases. |

### Phase 2 — Diff and fix quality

| Step | Record: |
|---|---|
| 2.1 Inventory | `git show --numstat` reports **7 insertions and 7
deletions** in `drivers/xen/platform-pci.c`. All three hunks are in
`platform_pci_probe()`. |
| 2.2 Hunk behavior | The first hunk initializes an empty BAR mask. The
second sets bit 1 after the BAR 1 request succeeds and bit 0 after the
BAR 0 request succeeds. The third disables the device, then releases the
recorded BARs. Missing resources or a failed BAR 1 request release
nothing. A failed BAR 0 request releases only BAR 1. Later failures
release BAR 0 followed by BAR 1. [Local probe](/home/sasha/linux-
cve/drivers/xen/platform-pci.c:94) |
| 2.3 Mechanism | This is a resource-lifetime ordering bug.
`__release_region()` removes the busy reservation and drops
`resource_lock` before returning. In the old probe, the subsequent
disable call therefore runs after that reservation has ended. [Resource
release](/home/sasha/linux-cve/kernel/resource.c:1409) |
| 2.4 Quality | `pci_release_selected_regions()` iterates set bits in
ascending BAR order and calls the same `pci_release_region()` helper the
driver used directly. Inspection and the tests below verified the return
codes, acquired resource sets, IRQ and grant cleanup, and successful
probe behavior. Regression risk is low. [PCI helper](/home/sasha/linux-
cve/drivers/pci/pci.c:3957) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | `git blame` and `git show` trace release-
before-disable to `183d03cc4ff39` (“xen: Xen PCI platform device
driver.”). Its original cleanup released the I/O and memory regions
before disabling. Ancestry checks place it in v2.6.36, outside v2.6.35,
and in local `HEAD`. `00f28e4037c8d` later switched to PCI
request/release helpers and retained the order. |
| 3.2 Introducing tag | There is no `Fixes:` target to follow. The
original driver and the helper conversion were independently verified
from their diffs and ancestry. |
| 3.3 File history | The path-limited 20-commit history includes
`c53717e1e3f0d`, which added missing IRQ cleanup, and `74b94fc5bb7a5`,
which simplified the device ID table. The candidate preserves the IRQ
cleanup. Neither change supplies a missing prerequisite. |
| 3.4 Author | A path-limited author search through the candidate found
this commit as Teshan Kannangara’s only match under `drivers/xen`.
`MAINTAINERS` lists reviewer Juergen Gross as a Xen hypervisor interface
maintainer covering this file. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:29780) |
| 3.5 Dependencies | The function-name history search, local helper
declaration and implementation, and successful build establish that the
candidate can stand alone. [PCI declaration](/home/sasha/linux-
cve/include/linux/pci.h:1586) |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig -c 8fd530e85649` matched the
October 13 submission by patch ID. `-a` identified v1. The `-m` thread
contains the patch and Gross’s November 9 `Reviewed-by` reply. There was
no objection, change request, test report, or stable nomination in that
thread. [Original submission](https://lore.kernel.org/all/20261013053614
.1337340-1-tpk.teshan@gmail.com/) · [Review
reply](https://lists.xen.org/archives/html/xen-
devel/2026-11/msg00776.html) |
| 4.2 Recipients | `b4 dig -w` and the message headers identify Juergen
Gross, Stefano Stabellini, Oleksandr Tyshchenko, `xen-devel`, and
`linux-kernel`. Gross supplied the review. |
| 4.3 Bug report | There is no `Reported-by:` or `Link:` trailer. The
retrieved discussion supplies no affected-user count or observed
collision. |
| 4.4 Series | The author-and-subsystem archive search returned two
unnumbered October 13 postings. I fetched both and computed their patch
IDs. Both are `937500455f9ba4d19a524cc1428ddd7e850d189c`. They contain
the same diff. No companion patch or later revision surfaced. |
| 4.5 Stable discussion | Direct archive HTML fetches failed. The
public-inbox mailbox endpoint worked. Stable-list searches for the exact
subject and for Xen platform PCI address-range collisions both returned
“No results found.” |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Changed function | Hunk headers identify only
`platform_pci_probe()`. No function is added. Semcode was unavailable,
so I traced symbols in the checkout. |
| 5.2 Callers | `platform_driver.probe` points to
`platform_pci_probe()`. The PCI core invokes it through
`local_pci_probe()` after matching a device. This is driver-binding
context. [Driver registration](/home/sasha/linux-
cve/drivers/xen/platform-pci.c:186) · [PCI callback
invocation](/home/sasha/linux-cve/drivers/pci/pci-driver.c:354) |
| 5.3 Callees | The probe enables PCI, requests BAR 1 then BAR 0,
optionally sets up an IRQ and event callback, and sets up grant frames
and the grant table. Verified failure returns include `-EBUSY` from a
region request and `-ENOMEM` from grant setup. Both can reach cleanup
after at least one successful BAR request. [PCI
request](/home/sasha/linux-cve/drivers/pci/pci.c:3900) · [Grant
setup](/home/sasha/linux-cve/drivers/xen/grant-table.c:819) |
| 5.4 Reachability | Driver attach reaches `pci_device_probe()` →
`__pci_device_probe()` → `pci_call_probe()` → `local_pci_probe()` → the
Xen probe. Manual binding also enters through an owner-write-only sysfs
attribute, mode `0200`. I found no direct unprivileged trigger. [PCI
matching](/home/sasha/linux-cve/drivers/pci/pci-driver.c:467) · [Sysfs
bind](/home/sasha/linux-cve/drivers/base/bus.c:258) |
| 5.5 Similar code | A search under `drivers/xen` found the relevant
BAR-release sequence in this driver. The local `hpsa` driver provides an
independent example of disabling PCI before releasing regions. [hpsa
teardown](/home/sasha/linux-cve/drivers/scsi/hpsa.c:7934) |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 Target and defect | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The Makefile agrees. The checked-out probe releases BARs
at lines 168 and 170 and disables at line 172. [Local
teardown](/home/sasha/linux-cve/drivers/xen/platform-pci.c:167) |
| 6.2 Backport difficulty | The working file, `HEAD` blob, and
candidate-parent blob all hash to
`f2438232518c2cc93572e18643ea53f6dab39ac7`. `git apply --check
--verbose` succeeded. No adjustment is needed. |
| 6.3 Equivalent fixes | The local file history and cleanup body
establish that the earlier IRQ fix is present and the BAR ordering
defect persists. The candidate’s commit is outside local `HEAD`
ancestry. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT, platform-specific.** This built-in Xen
guest driver handles event callback and grant-table setup for matching
Xen platform PCI devices. Its build is gated by
`CONFIG_XEN_PVHVM_GUEST`, which depends on Xen and PCI. [Build
rule](/home/sasha/linux-cve/drivers/xen/Makefile:25) ·
[Kconfig](/home/sasha/linux-cve/arch/x86/xen/Kconfig:53) |
| 7.2 Activity | The local 20-commit Xen directory history shows active
maintenance, including `gntdev` and `xen-pciback` fixes. The narrower
file history and blame show that this specific teardown order dates back
to the original driver. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected population | Xen guests with this driver enabled and a
matching platform device. The table contains the Xen platform and
XenServer 6.1 platform device IDs. [Device table](/home/sasha/linux-
cve/drivers/xen/platform-pci.c:176) |
| 8.2 Trigger | Probe must fail after at least one BAR request has
succeeded. The faulty order occurs deterministically on those exits. A
competing claim during the interval would be timing-dependent. Its
frequency is unknown. |
| 8.3 Severity | **MEDIUM for the verified defect.** The driver
surrenders its busy reservation before completing its PCI disable call.
The PCI guide identifies overlapping use as the hazard. The generic
disable path conditionally clears bus mastering and calls platform
hooks. The x86 hook handles IRQ disable. Neither establishes that this
patch turns off BAR decoding or that a guest experienced corruption.
[Generic PCI disable](/home/sasha/linux-cve/drivers/pci/pci.c:2218) ·
[x86 hook](/home/sasha/linux-cve/arch/x86/pci/common.c:703) |
| 8.4 Benefit and risk | **Targeted benefit, low regression risk.** I
compiled and ran the original and patched probe bodies with mocked
PCI/Xen services across 20 cases each, covering partial acquisition,
later failures, both callback modes, and success. Eight original cases
released a BAR before disable. Zero patched cases did. All expected
return values, resource sets, and teardown sequences passed. I also
built the patched `platform-pci.o` against the local tree with x86-64,
Xen PVHVM guest support, and PCI enabled. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence balance | The documented ordering violation, reachable
error exits, exact source match, maintainer review, successful build,
and controlled tests favor inclusion. The benefit is confined to failed
probes. **Unverified:** live Xen behavior, occurrence of a competing
claim, and any resulting guest-visible damage. The recommendation rests
on the verified reservation-lifetime defect. |
| 9.2 Stable rules | **1. Correct and tested — PASS.** Driver-object
build and 20 patched control-flow cases. **2. Real bug — PASS.**
Reachable exits give up an acquired reservation prematurely. **3.
Important issue — PASS.** Preserving ownership of I/O and MMIO ranges
through teardown meets the local rules’ correctness threshold. **4.
Small and contained — PASS.** One function, +7/−7. **5. No new feature
or API — PASS.** Uses the existing PCI release helper. **6. Applies
locally — PASS.** Identical preimage and successful dry-run application.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:7) |
| 9.3 Exceptions | No exception is needed. This is a driver error-path
correction. |
| 9.4 Decision | Backport the candidate unchanged to **v7.3.6**. |

**YES**

 drivers/xen/platform-pci.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/xen/platform-pci.c b/drivers/xen/platform-pci.c
index f2438232518c2..a12ac57274a69 100644
--- a/drivers/xen/platform-pci.c
+++ b/drivers/xen/platform-pci.c
@@ -95,6 +95,7 @@ static int platform_pci_probe(struct pci_dev *pdev,
 			      const struct pci_device_id *ent)
 {
 	int i, ret;
+	int requested_bars = 0;
 	long ioaddr;
 	long mmio_addr, mmio_len;
 	unsigned int max_nr_gframes;
@@ -115,16 +116,18 @@ static int platform_pci_probe(struct pci_dev *pdev,
 	if (mmio_addr == 0 || ioaddr == 0) {
 		dev_err(&pdev->dev, "no resources found\n");
 		ret = -ENOENT;
-		goto pci_out;
+		goto out;
 	}
 
 	ret = pci_request_region(pdev, 1, DRV_NAME);
 	if (ret < 0)
-		goto pci_out;
+		goto out;
+	requested_bars |= BIT(1);
 
 	ret = pci_request_region(pdev, 0, DRV_NAME);
 	if (ret < 0)
-		goto mem_out;
+		goto out;
+	requested_bars |= BIT(0);
 
 	platform_mmio = mmio_addr;
 	platform_mmiolen = mmio_len;
@@ -165,11 +168,8 @@ static int platform_pci_probe(struct pci_dev *pdev,
 	if (!xen_have_vector_callback)
 		free_irq(pdev->irq, pdev);
 out:
-	pci_release_region(pdev, 0);
-mem_out:
-	pci_release_region(pdev, 1);
-pci_out:
 	pci_disable_device(pdev);
+	pci_release_selected_regions(pdev, requested_bars);
 	return ret;
 }
 
-- 
2.53.0

