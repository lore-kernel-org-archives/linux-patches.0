Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873897;
	b=QNLgd3C6GLKbfGlhRiEzFJm5RAmTLpIhd0Nim9HxyufWmgnjdll5vtR242CkjKM3YSgy
	 Ja7s4WDBflyJgdhZokLsTTSl06IThxxO+0/fO3wkZHLofm0BrYIuolIrVSaWcYaZ6iwwP
	 vb4AjuMSdUJK6awTjgvalrYPtclkBsKi76S4u6QdjAOg3DzjUdYPcLqhTY46lx4dpQu/p
	 D8ziaW3HHdXOm6RYVQGK4drgDodhk04NXXaXcGCRQZZP4Sg9vb1anDH5b3NqfO8FOCbuB
	 sFFoHzMBXn/Jmg6ci66Q3mI80f6xreH5Odmeu6FnLRcnTWk9SKA9ACl1+E929kBLWeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873897;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=pbNJlYLp+CWGRZMEtHtKODUN2K1dWyVIyavZ58v4aZA=;
	b=Lh9x5VQaMtJ13EKuu5N6DNcouUNWNSdSa8/bz4BJ0F1NqdoF6HDTmsorxl4rrn+Ur2MA
	 KotKH85yqD46j8KIYsjHxHFx4gylr+kScjQ2iCflp2X2j1h3ulsxFe4rJd5uvUSPjvOPA
	 2NQIwH/qH/KrMrOyPE0JLaRA/PXf868cZw1LTQYnh+QzljGkKUNBKGaiK5CHs9H2JYFtC
	 VTWD8sSzmlu4SZIDdwLLZDfzm8dvU4eTny/BPz9Pg32N61a7qVBUwJgo1+tIvcmpZe1ra
	 4N0y46yF/b8+2LdO+4f+Q/hXFHTv814YKftr9JvpSSWUga4jx46dMRxTxdhSf8AuCzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=djCy93gO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 889DD6073516;
	Mon, 21 Dec 2026 17:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=djCy93gO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AAC71F000DB;
	Mon, 21 Dec 2026 17:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873897;
	bh=pbNJlYLp+CWGRZMEtHtKODUN2K1dWyVIyavZ58v4aZA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=djCy93gOnVxXciP/bqXlSG5GPJlv2inwsa/pbkX3qmZa+fXt7cx4HX/rs93U8OfXO
	 cxLtMY7GASfUZneQk9OwQIH1d+2kx2gwA8AFFPK05Xz3BPbnhR0yFZINhg1+uGt+r5
	 f6ZOo63eJ9w/ovGD/y5MsI4z53FlZ35htwFEpZnTew/oAhqnEuYi+3HfwSsCKOEMMF
	 N286eyoKwyDssNcF+exagfDKnTv1dxohIarSHBgtW2FASDj5YaQwOk4D7xoUU/b49u
	 lbmAJqXXAyGfNhOR28VBTKfLO5UFZYCAZGDr61NkOmaIltk9IroIu+4QMc7CO8Aq38
	 KUBIeYwcNOFig==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Niklas Cassel <cassel@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	damien.lemoal@opensource.wdc.com,
	linux-ide@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ata: libata-core: Fix the ata_host_register() kdoc
Date: Mon, 21 Dec 2026 11:54:54 -0500
Message-ID: <20261221171316.1184659-379-sashal@kernel.org>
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

From: Niklas Cassel <cassel@kernel.org>

[ Upstream commit 52d19459ca79fef362126e472b9e9a3bfc5020b8 ]

ata_host_register() does not start the ports of the host, it requires
them to have been started already:

	/* host must have been started */
	if (!(host->flags & ATA_HOST_STARTED)) {
		dev_err(host->dev, "BUG: trying to register unstarted host\n");
		WARN_ON(1);
		return -EINVAL;
	}

Fix the kdoc accordingly, and fix the grammar of the last sentence while
at it.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Link: https://lore.kernel.org/r/20260915084127.692494-14-cassel@kernel.org
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `52d19459ca79f` to the checked-out `v7.3.6` tree.** Its
published libata documentation tells driver authors that
`ata_host_register()` starts the ports. The implementation requires the
caller to start them first and returns `-EINVAL` if that prerequisite is
missing. The candidate corrects three comment lines, applies cleanly,
and passes a before-and-after kernel-doc rendering check. It qualifies
under the requested documentation-fix exception. [Local kernel-
doc](/home/sasha/linux-cve/drivers/ata/libata-core.c:6255) ·
[Registration guard](/home/sasha/linux-cve/drivers/ata/libata-
core.c:6278)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ata: libata-core`. Action `Fix`. The stated
intent is to correct the kernel-doc for `ata_host_register()`. |
| 1.2 Tags | `Reviewed-by: Damien Le Moal <dlemoal@kernel.org>` ·
`Signed-off-by: Niklas Cassel <cassel@kernel.org>` · `Link:` [original s
ubmission](https://lore.kernel.org/r/20260915084127.692494-14-
cassel@kernel.org). These are the complete trailers. |
| 1.3 Body | The author quotes the existing `ATA_HOST_STARTED` check. An
unstarted host produces a diagnostic, invokes `WARN_ON(1)`, and returns
`-EINVAL`. The message identifies the misleading comment and a
grammatical error. It gives no affected version, incident report, or
stack trace. |
| 1.4 Hidden fix | The defect is an explicit error in the documented
calling convention. The diff contains no executable change. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `drivers/ata/libata-core.c`, **+3/−3**,
entirely within the comment for `ata_host_register()`.
`async_port_probe()` appears in the hunk header only as surrounding
context. |
| 2.2 Before and after | The old text assigns port startup to
registration. The replacement gives the sequence: allocate the host,
initialize it in the low-level driver, start it with `ata_host_start()`,
then register it. It also corrects “probe” to “probes.” |
| 2.3 Mechanism | `ata_host_start()` invokes each available `port_start`
callback and sets `ATA_HOST_STARTED` on success. `ata_host_register()`
checks that flag before adding transport or SCSI hosts.
[Startup](/home/sasha/linux-cve/drivers/ata/libata-core.c:6113) ·
[Registration](/home/sasha/linux-cve/drivers/ata/libata-core.c:6278) |
| 2.4 Quality | The new wording agrees with both functions. The hunk
changes no declaration, statement, or error path. A rendering comparison
showed only the intended paragraph changed. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `f31871951b38d` introduced both the incorrect wording and
the already-started guard. Its original diff shows them together.
Ancestry checks put it after `v2.6.21`, in `v2.6.22-rc1`, and in local
`HEAD`. |
| 3.2 Fixes target | No `Fixes:` trailer. The introduction was
independently identified by blame and confirmed from the introducing
diff. |
| 3.3 File history | Local commit `1a27d5b8124ad` added the adjacent
paragraph about cleanup after registration failure. Its diff retains the
incorrect startup claim immediately above. |
| 3.4 Author | `MAINTAINERS` lists both Niklas Cassel and reviewer
Damien Le Moal as libata maintainers. Cassel’s local subsystem history
includes the related host-activation cleanup and multi-IRQ fixes.
[Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:14902) |
| 3.5 Prerequisites | The cleanup commit explains the surrounding hunk
context. That context exists locally, and the documentation patch
applies on its own. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` identified v5 6/6. The
archived v3 3/3, v4 5/5, and v5 6/6 messages all produce the same patch
ID, `9aaedfe2d1f5`. V5 was the latest match found. Damien Le Moal
supplied his review on v4, and v5 carries it. His reply requested no
changes. [Reviewer’s reply](https://lore-kernel.gnuweeb.org/linux-
ide/1897c1cc-7732-4aca-910a-b5bea41272e3@kernel.org/raw) |
| 4.2 Recipients | `b4 dig -w` and the archived headers identify Niklas
Cassel, Damien Le Moal, Brian Norris, and `linux-ide@vger.kernel.org`.
The review is attributable to Le Moal. |
| 4.3 Bug report | The `Link:` leads to the patch submission. Neither
the message nor the patch-specific review cites a user incident. The
number of affected users is unverified. |
| 4.4 Series | The v5 cover letter explicitly identifies patch 6 as an
independent documentation correction noticed while documenting the other
changes. The series’ resource-release failures belong to separate
patches. [Author’s cover letter and thread](https://kernelthread.org/t/2
0260915084127.692494-8-cassel%40kernel.org) |
| 4.5 Stable discussion | I found no patch-specific stable nomination,
objection, or exclusion rationale in the retrieved discussion. The
stable archive mirror’s function-name search returned 121 entries with
no `kdoc` match in the result listing. Direct and narrower searches
encountered HTTP errors, so this finding is limited to the material
retrieved. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `ata_host_register()` is the sole documented function
affected. No function body changes. |
| 5.2 Callers | A search of tracked C sources and headers found five
calls in four functions: `ata_host_activate()` has two paths, and
`ahci_host_activate_multi_irqs()`, `ata_pci_sff_activate_host()`, and
`cs5520_init_one()` each have one. All four functions call
`ata_host_start()` first. |
| 5.3 Callees | Registration calls `ata_tport_add()` and
`ata_scsi_add_hosts()`, then schedules `async_port_probe()` per port.
The callback calls `ata_port_probe()`, waits for error handling, and
calls `ata_scsi_scan_host()`. [Probe callback](/home/sasha/linux-
cve/drivers/ata/libata-core.c:6227) · [Probe
scheduling](/home/sasha/linux-cve/drivers/ata/libata-core.c:6325) |
| 5.4 Reachability | The CS5520 PCI `.probe` callback provides a
concrete path: `cs5520_init_one()` starts the host, checks success,
requests IRQs, then registers it. No unprivileged trigger for an
ordering violation was established. [Driver probe](/home/sasha/linux-
cve/drivers/ata/pata_cs5520.c:193) |
| 5.5 Similar patterns | The neighboring kernel-doc for
`ata_host_start()` assigns port startup to that helper. The
`ata_host_activate()` documentation also puts startup before IRQ setup
and registration. [Startup documentation](/home/sasha/linux-
cve/drivers/ata/libata-core.c:6066) · [Activation
documentation](/home/sasha/linux-cve/drivers/ata/libata-core.c:6343) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The top-level Makefile agrees. Both the erroneous
sentence and the guard are present. |
| 6.2 Application | `git apply --check --verbose` succeeded at line 6253
with a 16-line offset. Applying the same diff to a temporary copy of the
local file also succeeded. No manual adjustment is needed. |
| 6.3 Equivalent fix | Local history contains the adjacent cleanup
documentation. Inspection of `HEAD` and rendering its kernel-doc both
confirm that the startup sentence still needs correction. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** — libata is the shared Serial and
Parallel ATA driver subsystem. Its driver guide includes exported
kernel-doc from this file, so the error reaches the published API
reference. [libata driver guide source](/home/sasha/linux-
cve/Documentation/driver-api/libata.rst:587) |
| 7.2 Activity | The latest 20 local `drivers/ata/` commits include
host-activation, IRQ handling, device-quirk, SCSI translation, and
documentation changes. The subsystem is active. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | The direct beneficiaries are developers writing or
maintaining libata drivers against this stable tree. The executable
registration path is part of `CONFIG_ATA`. [Build
configuration](/home/sasha/linux-cve/drivers/ata/Makefile:5) |
| 8.2 Trigger | A driver would have to call registration without a
successfully started host to hit the quoted guard. All inspected in-tree
callers perform startup first. There is no verified occurrence rate or
user report attributable to the wording. |
| 8.3 Severity | **LOW** for the documentation defect. Violating the
prerequisite would cause a warning and failed registration. This commit
corrects the guidance and leaves that guard intact. |
| 8.4 Risk and benefit | The benefit is a correct calling convention in
the stable driver guide. Runtime regression risk is negligible because
the diff changes only a comment. The targeted render also verifies the
documentation output. |

### Phase 9 — Synthesis

**9.1 Record:** The local guide gives an instruction contradicted by the
implementation and every direct caller. A libata maintainer reviewed the
correction, the exact patch applies, and the rendered result was tested.
The limiting factor is its narrow impact: no runtime incident was
verified. Complete stable-list discussion history remains unverified and
does not drive the decision.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The implementation and callers
establish the ordering. Kernel-doc rendered the patched entry with
`-Werror`. |
| Fixes a real bug affecting users | PASS | Readers of the generated
libata API reference receive an incorrect startup contract today. |
| Fixes an important runtime issue | FAIL | Severity is low. No crash,
corruption, deadlock, or security fix is attributable to this hunk. |
| Small and contained | PASS | Three comment lines replaced in one file.
|
| No new feature or API | PASS | The function signature and executable
code are unchanged. |
| Applies to the local tree | PASS | Both the applicability check and
temporary application succeeded. |

**9.3 Record:** The requested **documentation-fix exception** applies.
The local stable rules exclude trivial edits without user benefit.
Correcting which function the driver must call before registration
provides a concrete benefit beyond the accompanying grammar correction.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:15)

**9.4 Record:** Backport the standalone documentation correction to
`v7.3.6` as written.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the candidate by path-limited subject search and read
its commit object. The subject, body, author, and three trailers match
the supplied candidate. |
| 2 | Inspected `git show --numstat --patch` and both local function
bodies. Confirmed one comment hunk, +3/−3, and the flag setter and
guard. |
| 3 | Ran line-limited blame, inspected the introducing diff, and tested
ancestry against the release tags and `HEAD`. Checked file history,
author history, function-name history, the adjacent cleanup diff, and
`MAINTAINERS`. |
| 4 | Ran `b4 dig` in match, revision, recipient, and mbox modes. Direct
lore requests returned HTTP 403/503 and the b4 mbox export failed.
Retrieved the three revision threads from the lore mirror, compared
their patch IDs, read the review reply and cover letter, and searched
the stable archive. An exhaustive stable-list result remains unverified.
|
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source reads
to enumerate direct callers, trace the PCI probe and async scan, and
compare sibling documentation. Two sandbox reads initially failed at
launch and succeeded on retry. |
| 6 | Checked `git describe`, `HEAD`, the Makefile, and the target file
against `HEAD`. Ran `git apply --check`, applied the patch to a
temporary copy, and compared kernel-doc output before and after with
warnings treated as errors. The rendered diff contains only the three-
line correction. |
| 7 | Read the libata maintainer entry, driver-guide inclusion
directive, and 20 path-limited subsystem history entries. |
| 8 | Checked the `CONFIG_ATA` build mapping, all direct registration
call sites, and the failure return. These support the low-severity
assessment. No hardware or runtime test was run. |
| 9 | Compared those results with the local stable rules and the
requested documentation exception. The positive decision rests on
verified documentation accuracy and clean applicability. |

**YES**

 drivers/ata/libata-core.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/ata/libata-core.c b/drivers/ata/libata-core.c
index 8ad22ec2c4419..cf574da88c7dc 100644
--- a/drivers/ata/libata-core.c
+++ b/drivers/ata/libata-core.c
@@ -6257,9 +6257,9 @@ static void async_port_probe(void *data, async_cookie_t cookie)
  *	@sht: template for SCSI host
  *
  *	Register initialized ATA host.  @host is allocated using
- *	ata_host_alloc() and fully initialized by LLD.  This function
- *	starts ports, registers @host with ATA and SCSI layers and
- *	probe registered devices.
+ *	ata_host_alloc(), fully initialized by the LLD and started using
+ *	ata_host_start().  This function registers @host with the ATA and
+ *	SCSI layers and probes the registered devices.
  *
  *	On failure, the host remains started, i.e. the devres action
  *	registered by ata_host_start() is kept, so ->host_stop() is called by
-- 
2.53.0

