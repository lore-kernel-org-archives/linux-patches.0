Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874014;
	b=Kfw57dak79LkMyymXMa2epp4uer3tFenKjyrUXfUKHwCeQk+vbvzSlHpDkYHKDqgBHg4
	 /kriKXWxCdQPdq1FaNOaQEDMB3x5tijJnGNzLT4pDhWW+sxzL7ywrfpPZSWHnBxcb5ktO
	 OUFcdUKmuq4AagvcoOlezoEAb6wiHxZR4WXcD8vItkEmJ0MN1O4MROX3G2M8fGx28Awj0
	 rDnD7PECBIuwxicMCUf7p4Dj1cPCHEdr3Y5bCImuRQJuU89B3D09pKCBW8OdRNehjLrZC
	 smzVkeJ7zYOQIOzC9LaqFmzk8rFOMHe9WI7GvmNQ53+1dXln4PRu5gWC1kZf0phWvgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874014;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Oh82og+gnQAWOeyNHuSaeF/khW2aViEMlkPXHpvc5Cg=;
	b=VbotRowwaSqTtckprX6zJSc1UEa2x7wYd/6lL5JOqFDaXwEog3b/6R8XRHzC7falZM3X
	 +4EYk9j7V2vBVcUT7GhXTR7VRr6AZRQOicRIbHBLeWNRbN/kQ0N1qjdg8wakZMWqC3SHN
	 NJ4Ai3faFnWtpvpR/TJUZoc2DpEQ5nQzW48YI54hwzXrgiEeRZfFu9tDimo1H0FwqVYnB
	 EEqAItAFyEcN7R/QTBj+3GV+j1oCqRBXbM5LLIBlmrZ73zR/KJ3iuajBBFu23i52FjvVr
	 p91oI/XXEUmBCwmgQlwizJsTPo+MOMZSMjE5IrZZszzqaYXuvRkVEhLxSAHIa/P8j/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kl91nT3e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E706075AC5;
	Mon, 21 Dec 2026 17:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kl91nT3e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 037EA1F000E7;
	Mon, 21 Dec 2026 17:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874014;
	bh=Oh82og+gnQAWOeyNHuSaeF/khW2aViEMlkPXHpvc5Cg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kl91nT3ePkr5gmX8oCzPOjIVzL7vor6NDUZVQtx0tGvFgmrFrp37BPpxyzrcfZZ5n
	 gdefchVSrycaPoKJmAdFW7/f3bXkecMYkrRtqNzgpMX+0evjo7XFDrStBn51AsnCVC
	 2/nntAofwJkg7n9HenECgvHvFvFCcElddXue5+eFktUFzCX3WNaKGmFdoBK6xCfBI2
	 a7nEhqzbDUx1uX2QpqAJf4FyIZJBvebot/4lv5EbQsIU4M9iEJzvmKT8iHsLrBLKMy
	 p1uewhD704bkzqfEc7IBLQz9ui+K67Cv3/EeDwPsqYfBpGhczdJKQa0wStW9bkV8gP
	 g++hQ7lZEZ8wQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Niklas Cassel <cassel@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	jejb@linux.ibm.com,
	martin.petersen@oracle.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] scsi: scsi_debug: Refuse a zoned device with a non-zero lowest aligned LBA
Date: Mon, 21 Dec 2026 11:55:47 -0500
Message-ID: <20261221171316.1184659-432-sashal@kernel.org>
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

[ Upstream commit 45ce384be0cd83116f8440378beef138b9e92a2b ]

scsi_debug reports the lowest_aligned module parameter in the LOWEST
ALIGNED LOGICAL BLOCK ADDRESS field, see SBC-6 r02 (T10/BSR INCITS 587),
5.20.2, but nothing else in the driver acts on it.

On a zoned device a non-zero value puts the start of every zone in the
middle of a physical block. ZBC requires a write to a sequential write
required zone to end on a physical block boundary, so a host writing in
units of the reported zone write granularity could never write such a zone
at all.

Refuse the combination rather than emulate a device that cannot be used.

Assisted-by: LLM
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Link: https://patch.msgid.link/20260929082456.857423-16-cassel@kernel.org
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `45ce384be0cd` to the checked-out v7.3.6 tree.** Its
`scsi_debug` driver already enforces physical-block boundaries on
sequential writes, but it measures those boundaries from LBA zero even
when READ CAPACITY(16) advertises a different alignment. That can make
the emulator accept a write that violates its reported geometry or
reject one that satisfies it. The five-line guard closes that gap,
applies unchanged, and passed a local object build. [Local write
check](/home/sasha/linux-cve/drivers/scsi/scsi_debug.c:3898) · [Capacity
response](/home/sasha/linux-cve/drivers/scsi/scsi_debug.c:2318)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `scsi: scsi_debug`. Action `Refuse`. Reject
zoned emulation when `lowest_aligned` is nonzero. |
| 1.2 Tags | `Assisted-by: LLM` · `Reviewed-by: Damien Le Moal
<dlemoal@kernel.org>` · `Signed-off-by: Niklas Cassel
<cassel@kernel.org>` · `Link:
https://patch.msgid.link/20260929082456.857423-16-cassel@kernel.org` ·
`Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>`. No
`Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or `Cc` trailer. |
| 1.3 Body | The author explains that the driver advertises the offset
but ignores it when laying out zones. A host writing whole physical
blocks from an empty sequential-write-required zone cannot satisfy the
advertised end alignment when the zone starts partway through a physical
block. The message names no affected kernel release and reports no
crash. |
| 1.4 Hidden fix | This is an explicit configuration correctness fix.
The error is observable in the geometry returned to an initiator and in
the driver's write-validation result. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `drivers/scsi/scsi_debug.c`, **+5/−0**, one hunk in
`scsi_debug_init()`. |
| 2.2 Before and after | Previously, initialization continued after
selecting a zoned model. The new branch checks `sdeb_zbc_in_use &&
sdebug_lowest_aligned`, logs the unsupported combination, and returns
`-EINVAL` before allocating the store or registering the device. |
| 2.3 Mechanism | Missing validation between two existing parameters.
For example, with eight logical blocks per physical block and
`lowest_aligned=1`, advertised boundaries are at LBAs 1, 9, 17, and so
on. An eight-LBA write starting at LBA 16384 ends immediately before
16392. The local check accepts that end, although 16392 is off the
advertised boundary. |
| 2.4 Quality and risk | The guard uses the resolved zoned model, so it
covers both `zbc=` and the host-managed `ptype=0x14` route. Its
compatibility cost is specific: host-aware configurations with a nonzero
offset also stop loading, although their sequential-write-*preferred*
zones do not use the strict write-end check. [Model
selection](/home/sasha/linux-cve/drivers/scsi/scsi_debug.c:8584) · [Zone
type selection](/home/sasha/linux-cve/drivers/scsi/scsi_debug.c:6520) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | `ea61fca58c13` introduced alignment reporting
in v2.6.31. `f0d1cf9378bd` introduced host-managed zone emulation in
v5.8, making the inconsistent combination possible. `7da15a0a9d92`
introduced the zero-origin write-end check present in this checkout. |
| 3.2 `Fixes` target | No target appears in the candidate. Blame, commit
contents, and ancestry establish the relevant history independently. |
| 3.3 Related changes | Recent local history includes physical-block
enforcement (`7da15a0a9d92`), write-pointer advancement
(`dd6324c275d9`), and `physblk_exp` validation (`23b4d2211d2c`). The
first is the direct companion to this guard. |
| 3.4 Author | Niklas Cassel authored those three local changes and
other SCSI fixes. `MAINTAINERS` lists him as a libata co-maintainer.
Damien Le Moal, who reviewed this candidate, maintains the zoned block
layer. |
| 3.5 Prerequisites | Both variables and the necessary initialization
ordering exist locally. The guard is the first patch in its submitted
series and can be applied independently. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` identified a series spanning
v1–v11. During v3 review, Sashiko identified the missing offset in the
proposed write-end calculation. Cassel added this guard in v4, and Le
Moal reviewed it directly. The guard's patch ID stayed identical from v4
through the committed v11. I found no objection to the guard or newer
revision in the exact-subject search. [v3 finding](https://lore.kernel.o
rg/r/20260917130949.1136F1F000FF@smtp.kernel.org) · [v4
review](https://lore.kernel.org/r/1071f4a1-eb73-45cc-
ac71-e1f195432b63@kernel.org) |
| 4.2 Recipients | `b4 dig -w` and the message headers identify SCSI
maintainers James Bottomley and Martin K. Petersen, `linux-scsi`, Damien
Le Moal, John Garry, and the author. Le Moal supplied the patch-specific
review. |
| 4.3 Report and testing | The v11 submission records four module-load
tests. Managed and aware devices with `lowest_aligned=8` returned
`-EINVAL`. Managed with zero and non-zoned with eight loaded
successfully. The issue search found the review finding but no
independent end-user incident or affected-user count. [Original
submission and test notes](https://lore.kernel.org/r/20260929082456.8574
23-16-cassel@kernel.org) |
| 4.4 Series | The candidate was **v11 01/13**. The cover letter
explains that later write-validation patches rely on excluding
unsupported configurations. Patch 08/13 is the physical-block check
already in the local code. The choice of upstream integration branch
addressed a `mk_sense_buffer()` conflict elsewhere in the series.
[Series cover and discussion](https://kernelthread.org/t/20260929082456.
857423-15-cassel%40kernel.org) |
| 4.5 Stable discussion | The exact-subject stable archive query
returned no results. A broader `scsi_debug lowest_aligned` query
returned five unrelated messages. I found no stable-specific nomination
or objection in those results. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `scsi_debug_init()` is the only modified
function. |
| 5.2 Callers | `device_initcall(scsi_debug_init)` registers it for
built-in initialization and maps to `module_init` for a module build.
The new guard runs at initialization, outside the I/O path.
[Registration](/home/sasha/linux-cve/drivers/scsi/scsi_debug.c:8729) |
| 5.3 Callees | Initialization parses `zbc=` with
`sdeb_zbc_model_str()`. The new branch only logs and returns. Store
allocation, bus registration, and host creation occur later. |
| 5.4 Reachability | The SCSI command table dispatches disk writes to
`resp_write_dt0()`, which calls `check_device_access_params()` and then
`check_zbc_access_params()` for a zoned device. On the host side,
`read_capacity_16()` decodes the offset, while `sd_zbc_read_zones()`
sets host-managed zone write granularity to the physical block size.
[Write dispatch](/home/sasha/linux-cve/drivers/scsi/scsi_debug.c:4959) ·
[Offset decoding](/home/sasha/linux-cve/drivers/scsi/sd.c:2795) · [Zone
granularity](/home/sasha/linux-cve/drivers/scsi/sd_zbc.c:606) |
| 5.5 Similar checks | Initialization already rejects an out-of-range
physical-block exponent and a `lowest_aligned` value above `0x3fff`.
Neither check catches an in-range offset of one on a zoned device.
[Existing checks](/home/sasha/linux-cve/drivers/scsi/scsi_debug.c:8532)
|

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected tree | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The relevant reporting, zone layout, and write check are
present. Initialization accepts the conflicting settings. |
| 6.2 Backport difficulty | `git apply --check --verbose` succeeded with
a line offset of −127 and no edit to the patch. I applied it to a
temporary copy and built `scsi_debug.o` against this checkout. |
| 6.3 Equivalent fix | Inspection of every local `sdebug_lowest_aligned`
reference and a path-limited history search found no equivalent guard.
The existing end-alignment check still ignores the offset. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **Peripheral.** `CONFIG_SCSI_DEBUG` enables a SCSI
host and device simulator primarily used for testing. The change is
confined to that driver. [Kconfig](/home/sasha/linux-
cve/drivers/scsi/Kconfig:1228) |
| 7.2 Activity | The last 20 local SCSI changes include several
`scsi_debug` write-validation, write-pointer, and locking fixes. The
offset mismatch is directly relevant to that recent work. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users testing zoned storage with `scsi_debug` and an
explicitly configured nonzero `lowest_aligned`. The parameter defaults
to zero. |
| 8.2 Trigger | The configuration is selected at boot or module load.
The module parameters are read-only after loading, and loading a module
requires `CAP_SYS_MODULE`. Ordinary I/O can encounter the resulting
geometry once the simulator exists. [Module
parameters](/home/sasha/linux-cve/drivers/scsi/scsi_debug.c:7363) ·
[Module-load permission](/home/sasha/linux-
cve/kernel/module/main.c:3223) |
| 8.3 Severity | **Medium.** The emulator can give the wrong pass/fail
result for a sequential write, undermining tests of host behavior. A
crash, security impact, or physical-media data loss was not established.
|
| 8.4 Trade-off | **Moderate benefit, low regression risk.** The
backport makes the local alignment enforcement consistent with what the
driver advertises. The cost is loss of an explicitly requested
simulation configuration, including the host-aware case. The default
configuration and ordinary non-zoned alignment testing remain available.
|

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** verified local mismatch, directly related
enforcement already present, published load tests, zoned-maintainer
review, clean application, and successful object build. **Against:**
limited test-driver audience and a guard broader than the host-managed
write rule. **Unresolved:** actual usage frequency and independent end-
user impact. |
| 9.2 Stable rules | **1. Correct and tested — PASS** · four published
load cases and a local build. **2. Real bug — PASS** · advertised and
enforced boundaries disagree. **3. Important issue — PASS** · incorrect
I/O validation defeats the purpose of this test configuration and fits
the local rules’ functional-correctness criterion. **4. Small and
contained — PASS** · five lines, one initializer. **5. No new feature or
API — PASS. 6. Applies locally — PASS** · exact upstream diff. [Local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10) |
| 9.3 Exception | None needed. This is a functional fix to an existing
driver. |
| 9.4 Decision basis | The decisive evidence is `7da15a0a9d92` and the
code it added to this tree. Rejecting the unsupported geometry restores
an assumption that v7.3.6 already uses to decide whether a write is
valid. |

### Verification

- **Phase 1.** Located the commit by a path-limited subject search and
  read its full message with `git show`. The subject, body, and trailers
  match the supplied candidate.
- **Phase 2.** Compared the supplied before/after blobs and the commit
  diff. Both show one five-line insertion. Read the surrounding
  initialization and evaluated the eight-LBA example against both
  alignment origins.
- **Phase 3.** Ran targeted `git blame`, `git show`, file and author
  history searches, and `git merge-base --is-ancestor` checks against
  `HEAD` and historical release tags. These distinguish the original
  alignment field, the introduction of zoning, and the newer local write
  check.
- **Phase 4.** Ran `b4 dig`, `-a`, and `-w`. Initial time-limited
  lookups and some direct archive requests timed out or returned HTTP
  403/503. The completed revision and recipient lookups, downloaded lore
  mboxes, and exact patch-ID comparisons verified the review history.
  Read the author's test notes and searched both the general and stable
  archives.
- **Phase 5.** Semcode was unavailable. Used `git grep`, opcode tables,
  function bodies, initcall definitions, and the SCSI disk-driver
  sources to verify initialization, write dispatch, and host
  interpretation of the geometry.
- **Phase 6.** Checked `HEAD` and the Makefile version, confirmed the
  target source matched `HEAD`, dry-ran the patch, and compiled the
  patched temporary copy. The working-tree driver file remained clean.
- **Phase 7.** Read `Kconfig`, `MAINTAINERS`, and the last 20 path-
  limited SCSI commits to verify driver purpose, maintainer roles, and
  subsystem activity.
- **Phase 8.** Checked parameter defaults and permissions, zone-type
  selection, write-end arithmetic, and the module-load capability check.
  The local `.config` disables `SCSI_DEBUG` and `BLK_DEV_ZONED`. The
  four runtime results are the author's tests; I did not load a patched
  v7.3.6 kernel. The T10 download endpoints returned access forms, so
  the standards wording was not independently verified.
- **Phase 9.** Compared the verified behavior, patch size, tests, and
  compatibility cost against the checked-out stable rules. The decision
  rests on the demonstrated local geometry mismatch.

**YES**

 drivers/scsi/scsi_debug.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
index 2b8d83e598cc8..9ddc194660b9b 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -8645,6 +8645,11 @@ static int __init scsi_debug_init(void)
 			sdebug_dev_size_mb = DEF_ZBC_DEV_SIZE_MB;
 	}
 
+	if (sdeb_zbc_in_use && sdebug_lowest_aligned) {
+		pr_err("lowest_aligned is not supported by a zoned device\n");
+		return -EINVAL;
+	}
+
 	if (sdebug_dev_size_mb == DEF_DEV_SIZE_PRE_INIT)
 		sdebug_dev_size_mb = DEF_DEV_SIZE_MB;
 	if (sdebug_dev_size_mb < 1)
-- 
2.53.0

