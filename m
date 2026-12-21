Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875149;
	b=UD33llErL2CN+B4FzdkDL9qJZ4ocaoaSb3EYvLUzMeXzrNHP63uFt3DifvXcNRoDVsKN
	 kLIwUc4I7Vwnr6musOwGqkkkLgMbnl2tubQ/pNECbJzyDUk1SLDxYArVtJ+tkI1zYTD3V
	 LsvbKRyasWdDJObOVb8KDCMvomIcg9A70AH0ODhfQ28EaCR2QS7hePArnGNJGfQm7telc
	 hpZfZsJM4FKaypgnqLrzJqdE0hB80scPkOHJ3oACYSP7/wLm+vLGh22N9JVTIzNa/vZSq
	 LjjNjQO33EdiSug6HblPfvWR1rGFck5qIrVm6j5b9gQR3gG3iS+hUp+FiCLwg020umA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875149;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=SgnjYnlXalaN/Odt3OtfsL6cIA7rH4UVNg8KvFGwx3s=;
	b=aXeFIpIwdcOTcTumf/sFDhvzcbV/kun/qix6u4INor4mAIjTaIoff4Qu9+YLPG1uuEXT
	 kpCJueNu+wXcqZSbuS7hmLYOQ5uzUT7wLIxIqNuT70868l8tB3/DV/HXQJbKLFdi3XJTp
	 jNp8coPjH7GahnyvGlbjLZS5Bl+t+nx2kr5GAVGSaNyBgc3YcdyFqfPZBDvqsIApGojkI
	 QpjOdC/MHcg2gD0ozuIZSu+zG9v1AXd6OQOrR9IYZEayxV0Km54Cnf9DvMNaJwX5yRVEL
	 QV3Z1xp2tRkfx1kcoLfrbkKfOxbyG69wMemcCGOKToQDG63k4S8W5AgQn9XRrRzYYaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRL9CAEy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E545C608A217;
	Mon, 21 Dec 2026 17:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRL9CAEy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA2E81F000DA;
	Mon, 21 Dec 2026 17:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875148;
	bh=SgnjYnlXalaN/Odt3OtfsL6cIA7rH4UVNg8KvFGwx3s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kRL9CAEybc/tDkjOkljh8GqCHpUtCoi8lTHixw5EmeohoIktgAij3+xHcAnHNudBW
	 vC9FMrUoE8DJ5Z4vF/zSDfTlut21chvZOPlzxX5NYv92GS0QIFH0j+T16fcd3OSmrc
	 YWdfm/O68O5bsP3ffJkSN1qJvfPV5h7kEBcnewYlWSqxuy7ZxKgjWpdjuKonZ9skJH
	 JdUJnySFSUdx/c9SD28kZ5gLZwCunzvnlpqprYD0BlUZl7fvKBWs9HBAXriHe0ONPe
	 1NGIPI+Q5P1Wd9fgnZN8bGmuR1ReRQchovpZwe7zA/lxaC7HK8G3YJL/K2qxgpos15
	 E6XRJQUVNT4Jg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Li RongQing <lirongqing@baidu.com>,
	Joerg Roedel <joerg.roedel@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	joro@8bytes.org,
	will@kernel.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] iommu/amd: Fix leak of data->entry in irq_remapping_alloc() error path
Date: Mon, 21 Dec 2026 12:06:23 -0500
Message-ID: <20261221171316.1184659-1068-sashal@kernel.org>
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

From: Li RongQing <lirongqing@baidu.com>

[ Upstream commit 108657f24706d2209c5ecc5bae933fab3975481e ]

In irq_remapping_alloc() each per-IRQ iteration allocates two objects:
the amd_ir_data (chip_data) and its data->entry (union irte / struct
irte_ga). The out_free_data error path only freed chip_data via
kfree(irq_data->chip_data), leaking data->entry for every already
initialized IRQ.

Free data->entry alongside data on the error path.

Signed-off-by: Li RongQing <lirongqing@baidu.com>
Signed-off-by: Joerg Roedel <joerg.roedel@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `108657f24706d` to the checked-out v7.3.6 tree.** If a multi-
vector PCI MSI allocation fails after the AMD IOMMU driver has
initialized one or more vectors, v7.3.6 leaks one heap allocation per
completed vector. The patch restores the same freeing order the driver
already uses on normal teardown. It applies cleanly, and the patched
cleanup loop passed 64 mock cases. [Local allocation and error
path](/home/sasha/linux-cve/drivers/iommu/amd/iommu.c:3862) · [Normal
teardown](/home/sasha/linux-cve/drivers/iommu/amd/iommu.c:3914)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `iommu/amd` · `Fix` · release `data->entry` when
`irq_remapping_alloc()` unwinds a partial allocation. |
| 1.2 Tags | The complete trailer list is `Signed-off-by: Li RongQing
<lirongqing@baidu.com>` and `Signed-off-by: Joerg Roedel
<joerg.roedel@amd.com>`. |
| 1.3 Body | The author identifies two allocations per vector and only
one free during unwind. The stated symptom is leaked kernel memory. The
message gives no affected version, field report, stack trace, or test
result. |
| 1.4 Hidden fix | The subject and body explicitly identify the
ownership bug. |

### Phase 2 — Diff and ownership

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/iommu/amd/iommu.c`, one hunk in
`irq_remapping_alloc()`, five lines added and two removed. |
| 2.2 Before and after | The old loop frees only `irq_data->chip_data`.
The patch checks that `irq_data` and `chip_data` exist, retrieves the
wrapper, frees `data->entry`, then frees the wrapper. |
| 2.3 Mechanism | `data->entry` is separately allocated for both
supported entry formats. `free_irte()` clears the hardware-table slot
and flushes the change. It does not release the heap object. [Entry
allocations](/home/sasha/linux-cve/drivers/iommu/amd/iommu.c:3870) ·
[Table-slot release](/home/sasha/linux-
cve/drivers/iommu/amd/iommu.c:3550) |
| 2.4 Correctness | The loop starts at `i - 1`, so it visits only
completed iterations. If the current entry allocation fails, the
existing branch has already freed its wrapper. The patch therefore
releases each completed pair once, in the order used by
`irq_remapping_free()`. [Failure branch and unwind](/home/sasha/linux-
cve/drivers/iommu/amd/iommu.c:3879) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Origin | Blame dates the wrapper-only cleanup to `7c71d306c97b`.
The **leak** began with `77bdab46f04f`, “iommu/amd: Add support for
multiple IRTE formats.” Its diff introduced the separate allocation and
added the matching free only to normal teardown. Ancestry checks place
its first mainline release at v4.9 and confirm it is in this checkout. |
| 3.2 Fixes tag | There is no `Fixes:` trailer to follow. The origin
above was verified independently from blame and the introducing diff. |
| 3.3 Related history | The last 20 local file changes include
`3ba149029a43`, concerning IRQ-domain selection, and `80a4e3ad8dab`,
concerning interrupt-handler checks. Neither supplies part of this
cleanup. The original submission was a single patch. |
| 3.4 Author | Li RongQing previously contributed `843e14998966` and
`1e0c8d6b6952` to this driver. The local maintainer entry lists Joerg
Roedel as AMD IOMMU maintainer. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:1182) |
| 3.5 Prerequisites | The function-name history found `9873ae6e944d`, an
IOMMU lookup change. The candidate needs only the local `data` variable,
its existing `entry` field, and `kfree()`. The exact patch passes the
local application check. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Submission | `b4 dig` matched the exact patch ID. It found one
revision, posted September 22, 2026. Roedel replied “Applied, thanks.”
The two-message thread contains no objection, requested revision, test
report, or stable nomination. [Original patch](https://lore.kernel.org/r
/20260922090035.1724-1-lirongqing@baidu.com/) · [Maintainer
reply](https://lore.kernel.org/r/arURoy4S2KIfvEhg@8bytes.org/) |
| 4.2 Recipients | `b4 dig -w` listed Li RongQing, Joerg Roedel, Suravee
Suthikulpanit, Vasant Hegde, Will Deacon, Robin Murphy,
`iommu@lists.linux.dev`, and `linux-kernel@vger.kernel.org`. Roedel’s
reply establishes maintainer acceptance. |
| 4.3 Bug report | The commit and submission contain no `Reported-by:`
or bug-report link. Field incidence and affected-user count are
unverified. |
| 4.4 Series | `b4 dig -a` returned only the standalone v1. No companion
patch was identified. |
| 4.5 Stable discussion | The stable inbox returned no results for the
allocator name and `leak` in the subject. A broader query failed, so the
search establishes no further stable-specific discussion. [Stable inbox
query](https://lore.kernel.org/stable/?q=s%3Airq_remapping_alloc+AND+s%3
Aleak&x=A) |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function | `irq_remapping_alloc()` is the only modified
function. |
| 5.2 Callers | `amd_ir_domain_ops.alloc` points to it. AMD
initialization registers those operations when interrupt remapping is
enabled. The IRQ-domain core invokes the callback through
`domain->ops->alloc`. [AMD domain registration](/home/sasha/linux-
cve/drivers/iommu/amd/iommu.c:4216) · [IRQ-domain
dispatch](/home/sasha/linux-cve/kernel/irq/irqdomain.c:1619) |
| 5.3 Callees | The allocator reserves parent IRQs and table slots,
allocates the two per-vector objects, and prepares the entry. On
failure, `irq_domain_free_irqs_common()` resets the IRQ data and frees
parent IRQs. That reset clears `chip_data`, so it cannot recover the
lost entry. [Common teardown](/home/sasha/linux-
cve/kernel/irq/irqdomain.c:1570) · [IRQ-data reset](/home/sasha/linux-
cve/kernel/irq/irqdomain.c:1312) |
| 5.4 Reachability | A PCI driver can request multiple MSI vectors
through `pci_alloc_irq_vectors_affinity()`. The MSI core passes
`desc->nvec_used` into IRQ-domain allocation and forwards the count to
the AMD parent, which advertises multi-vector PCI MSI support. This
verifies device-setup reachability. Direct unprivileged reachability is
unverified. [PCI entry point](/home/sasha/linux-
cve/drivers/pci/msi/api.c:252) · [Vector-count
handoff](/home/sasha/linux-cve/kernel/irq/msi.c:1336) · [Parent
allocation](/home/sasha/linux-cve/kernel/irq/msi.c:713) · [AMD domain
flags](/home/sasha/linux-cve/drivers/iommu/amd/iommu.c:4208) |
| 5.5 Similar pattern | The sibling `irq_remapping_free()` checks both
pointers and explicitly frees the entry before its wrapper. It provides
a direct ownership reference for the fix. [Normal
teardown](/home/sasha/linux-cve/drivers/iommu/amd/iommu.c:3914) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The Makefile agrees. The checked-out unwind still
contains only `kfree(irq_data->chip_data)`.
[Makefile](/home/sasha/linux-cve/Makefile:2) · [Local
unwind](/home/sasha/linux-cve/drivers/iommu/amd/iommu.c:3893) |
| 6.2 Application | `git apply --check --verbose` accepted the exact
upstream diff at line 3893, with a 32-line offset. No backport edits are
required. |
| 6.3 Equivalent fix | Inspection of the allocator, `free_irte()`, and
common IRQ teardown confirms the entry has no later free on this path.
The scoped local history search found no equivalent repair. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** AMD-Vi interrupt remapping is a
platform-specific part of PCI interrupt setup. Its scope is narrower
than the generic IRQ core. |
| 7.2 Activity | The latest 20 local `drivers/iommu/amd/` commits
include interrupt handling, ACPI parsing, and device-table fixes. Blame
and the introducing diff independently establish the age of this
particular bug. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | x86-64 systems using the AMD IOMMU driver with
`CONFIG_IRQ_REMAP` and AMD interrupt remapping active. [AMD
Kconfig](/home/sasha/linux-cve/drivers/iommu/amd/Kconfig:3) · [IRQ
remapping Kconfig](/home/sasha/linux-cve/drivers/iommu/Kconfig:201) ·
[Runtime gate](/home/sasha/linux-cve/drivers/iommu/amd/init.c:2012) |
| 8.2 Trigger | At least one iteration must succeed before a later
iteration fails its IRQ-configuration check or either allocation. The
local guard accepts `nr_irqs > 1` only for `X86_IRQ_ALLOC_TYPE_PCI_MSI`.
A single-vector failure therefore leaks zero earlier entries. Production
frequency is unverified. [Request guard](/home/sasha/linux-
cve/drivers/iommu/amd/iommu.c:3803) · [Loop failure
branches](/home/sasha/linux-cve/drivers/iommu/amd/iommu.c:3862) |
| 8.3 Severity | **LOW per failed request.** The loss is one small
kernel allocation per completed vector and accumulates across qualifying
failures. There is no verified crash, system OOM, corruption, or
security impact. |
| 8.4 Trade-off | **Modest benefit, very low regression risk.** The
patch eliminates definite resource loss on partial failure. Its only new
free matches the allocation and the established teardown order. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is the demonstrated leak in
the target, verified device-setup path, matching normal teardown, clean
application, and passing cleanup-loop test. The limits are its narrow
trigger, small loss per vector, and lack of hardware or field
measurements.

**9.2 Record:** The six criteria evaluate as follows. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Ownership matches normal
teardown. The exact patched loop passed 64 mock cases covering zero
through seven completed vectors and the null guards. |
| Real bug affecting users | PASS | Failed multi-vector device setup
loses allocated kernel memory in this tree. |
| Important enough for stable | PASS | Repeated partial failures
accumulate unrecoverable kernel allocations. The verified impact is
resource loss. |
| Small and contained | PASS | One error-path hunk, +5/−2, in one
function. |
| No new feature or API | PASS | The diff changes only cleanup of
existing driver-private allocations. |
| Applies to this tree | PASS | The unmodified upstream diff passes `git
apply --check` on v7.3.6. |

**9.3 Record:** No exception category is needed. This qualifies as an
ordinary resource-leak fix.

**9.4 Record:** The local ownership bug and low-risk correction justify
backporting to v7.3.6.

### Verification

- **Phase 1:** Matched the supplied subject, body, and trailers against
  `git show` for `108657f24706d`. Confirmed the commit is an ancestor of
  the Torvalds `origin/master` ref.
- **Phase 2:** Inspected the upstream patch and numstat, then read the
  local allocation loop, error exits, table-slot release, and normal
  destructor. This established the allocation count, ownership, free
  order, and scope.
- **Phase 3:** Ran line-limited `git blame`, inspected the introducing
  diff, and checked ancestry against v4.8, v4.9-rc1, v4.9, and local
  `HEAD`. Ran path-limited file, function-name, and author history
  searches and checked `MAINTAINERS`.
- **Phase 4:** Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`. Read both
  archived messages. Direct web fetches failed, but b4 recovered the
  thread. An initial b4 library search failed to initialize and was
  retried. The direct stable-inbox subject query succeeded with zero
  matches. A broader stable query returned HTTP 404.
- **Phase 5:** Semcode was unavailable. Source searches and function-
  body inspection traced PCI MSI setup, vector-count propagation, IRQ-
  domain dispatch, AMD registration, and IRQ-data reset. Compared the
  adjacent AMD teardown.
- **Phase 6:** Checked the repository root, `HEAD`, release tag,
  Makefile, local file status, scoped history, and verbose patch dry
  run. Initial sandbox launches failed because `/tmp` had exhausted its
  inodes. The checkout checks succeeded on retry. The reviewed driver
  file had no local diff.
- **Phase 7:** Read the AMD IOMMU maintainer entry and the latest 20
  path-limited subsystem commits.
- **Phase 8:** Checked both Kconfig definitions, the runtime
  registration guard, the multi-vector type restriction, both IRTE
  formats, and each loop failure branch. Production frequency,
  unprivileged triggering, and downstream failures remain unverified.
- **Phase 9:** Read the checkout’s stable rules. Confirmed the local
  preimage of the cleanup loop matched upstream, then compiled and
  exercised the exact replacement loop with mock IRQ records and tracked
  frees. All 64 cases passed. This was an isolated cleanup test. A full
  kernel build and hardware fault-injection test were not performed.

**YES**

 drivers/iommu/amd/iommu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index b19496f8c1b0f..e0fe635bf7c3b 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -3893,8 +3893,11 @@ static int irq_remapping_alloc(struct irq_domain *domain, unsigned int virq,
 out_free_data:
 	for (i--; i >= 0; i--) {
 		irq_data = irq_domain_get_irq_data(domain, virq + i);
-		if (irq_data)
-			kfree(irq_data->chip_data);
+		if (irq_data && irq_data->chip_data) {
+			data = irq_data->chip_data;
+			kfree(data->entry);
+			kfree(data);
+		}
 	}
 	for (i = 0; i < nr_irqs; i++)
 		free_irte(iommu, devid, index + i);
-- 
2.53.0

