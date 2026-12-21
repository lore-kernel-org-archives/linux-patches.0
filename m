Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874264;
	b=rYaHOGjoXNlI25cRxeL0cTMbZRtRTfXE0wLwXmDQLN8erz9zo+XvEqZkTfM2GuA1mvmt
	 /ZIaRb//DmWBq/WwNismypSKG61ce3kQANEPV6LgWRNSQTeR1Xj0ZZAYoHOWcgw1GW3dh
	 JC4jpHHIGvfzZzytw2125X00AqHi1leXW0L78HFIrzc+WxwmqS4Bv07tNVZT0WsWqsksT
	 FE6qQx2UBSOfSjYuTp56rBvOzD1wbyMYsbJjLlAmhq1hbyoAnVcv6DuCBrC8H+6x8LoTl
	 3Qe/XqorCQrbWsz48TS2QF0aIy+c8TNheeRnlYLtwNWjoqIzhP+/6BvuQN2OgVfY1FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874264;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=8uqZEh2v98pxqgR24sbd4JCtzA0jYdp7kJPWIFr6F8w=;
	b=3n6aoNdQd5dC/+P++7MPdQfn+RAQJUzGAwIi1eHG0lbMHFw8ewtWhBRDZ5sdChRgVz3f
	 UtSyMv1m3E4nF7M4VCQmlzviHIJ3YQkl9cL56tQi9q87X3glrHgyZcIKBSbNEdzU/xIPj
	 sxoO94g8imRsGtxSS+r4AG2JDntsfUzleYaz1g8VY+IVB6wA5zo2bYlYljgjzP+3snMYV
	 WDyl4llZR4BUioPRRGO4+w7+NKXncdnYcciZcfjjUtUQlakig5BErTsYox9LxAGPP9Apt
	 INezw4Qq9c76AEtLZuu5/kXP1YZlMwe+kXFA9j/JGR3Lj+6VAMokT8yEfZByoqN2UYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G/iRGC1G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1323760FF26F;
	Mon, 21 Dec 2026 17:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/iRGC1G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 067CB1F000D9;
	Mon, 21 Dec 2026 17:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874263;
	bh=8uqZEh2v98pxqgR24sbd4JCtzA0jYdp7kJPWIFr6F8w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G/iRGC1Gg7mnnpueyzaycfPXCM8A3mLnMtNr9QSQSynTf89GCxoEf/GeZBn+cYld6
	 8XLlE7Ido8Lwi1vxyT+ASfzCYBWz8n4zRh9Y6ikZeQGnaU+V1OtzNA6bHPx3cFfB9g
	 6yjuXhDRggMtZnfa+m6sf7cSp0+Sc0fp7m8dLzN+8GMeRNeN+cfQiQnpdncmhzt85b
	 mAIoC9jEEKRhNUzi44LS0k40udYtQSEaNwuxeLuqmm15Zl7hUnr7Rs2mhFpHO4Elq6
	 VR9Ypaq15V2/UOAkAzWdEhT9xUhLuIiGQ+ajWieA4AAoyy1R32s95Vvo9Y4rUTbWZN
	 VMU8WO8+kLGlA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ranjan Kumar <ranjan.kumar@broadcom.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Chandrakanth Patil <chandrakanth.patil@broadcom.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	sathya.prakash@broadcom.com,
	kashyap.desai@broadcom.com,
	sumit.saxena@broadcom.com,
	sreekanth.reddy@broadcom.com,
	jejb@linux.ibm.com,
	martin.petersen@oracle.com,
	mpi3mr-linuxdrv.pdl@broadcom.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] scsi: mpi3mr: Fix SAS PHY cleanup in host addition error paths
Date: Mon, 21 Dec 2026 11:58:04 -0500
Message-ID: <20261221171316.1184659-569-sashal@kernel.org>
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

From: Ranjan Kumar <ranjan.kumar@broadcom.com>

[ Upstream commit c90693e02d10e9318f2f7cc480e9b05430628738 ]

When adding a SAS host, the driver allocates a PHY array and subsequently
creates individual SAS PHYs. If a later step fails, the error path exits
without cleaning up previously allocated resources, resulting in leaks of
both the PHY array and any registered SAS PHYs.

Additionally, the return value of mpi3mr_add_host_phy() was being ignored.
If it failed, mr_sas_phy->phy would be left as NULL, which could later lead
to a NULL pointer dereference in mpi3mr_sas_port_add() when the attached
device triggers a device addition event.

Add a dedicated cleanup path that deletes any successfully created SAS PHYs
and frees the PHY array before returning from initialization failure
paths. Also, check the return value of mpi3mr_add_host_phy() and jump to
the cleanup path on failure.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260626114109.43685-1-ranjan.kumar@broadcom.com?part=9
Co-developed-by: Chandrakanth Patil <chandrakanth.patil@broadcom.com>
Signed-off-by: Chandrakanth Patil <chandrakanth.patil@broadcom.com>
Signed-off-by: Ranjan Kumar <ranjan.kumar@broadcom.com>
Link: https://patch.msgid.link/20260916082705.44712-10-ranjan.kumar@broadcom.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `c90693e02d10` to the checked-out **v7.3.6** tree. A failed PHY
registration can leave the driver with a matching SAS address and a NULL
PHY pointer. Device discovery can then pass that pointer to
`sas_port_add_phy()`, which dereferences it. The patch applies cleanly,
the patched transport object compiles, and the cleanup passed isolated
tests at 19 failure positions. [Local host-add code](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_transport.c:1203) · [SAS transport
dereference](/home/sasha/linux-
cve/drivers/scsi/scsi_transport_sas.c:1131)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `scsi: mpi3mr`. Action `Fix`. The stated intent is to
unwind partially initialized SAS host PHYs. |
| 1.2 | `Reported-by` Sashiko `<sashiko-bot@kernel.org>`. `Co-developed-
by` Chandrakanth Patil `<chandrakanth.patil@broadcom.com>`. `Signed-off-
by` Chandrakanth Patil `<chandrakanth.patil@broadcom.com>`, Ranjan Kumar
`<ranjan.kumar@broadcom.com>`, and Martin K. Petersen (Oracle)
`<mkp@kernel.org>`. The remaining trailers are the [Closes report](https
://sashiko.dev/#/patchset/20260626114109.43685-1-
ranjan.kumar@broadcom.com?part=9) and [Link submission](https://patch.ms
gid.link/20260916082705.44712-10-ranjan.kumar@broadcom.com). No `Fixes`,
`Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc` appears. |
| 1.3 | The author describes two failures. Initialization errors retain
the array and previously registered PHYs. Ignoring an individual
registration failure also allows discovery to consume an incomplete
entry. The message supplies no affected version, crash trace, or
observed incident count. |
| 1.4 | This is an explicit bug fix. The cleanup also restores retry
behavior because both host-add callers use `num_phys == 0` to decide
whether initialization is needed. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 | One file, `drivers/scsi/mpi3mr/mpi3mr_transport.c`. One
function, `mpi3mr_sas_host_add()`. The Git diff has five hunks, with 23
insertions and 10 deletions. |
| 2.2 | **Hunk 1** clears the temporary page pointer after its first
free, so PHY-array allocation failure can safely use the common exit.
**Hunk 2** unwinds the array if allocating or reading the full I/O-unit
page fails. **Hunk 3** also unwinds on a PHY-page read error or
unsuccessful firmware status. **Hunk 4** covers HBA-port allocation
failure, checks the previously ignored PHY-add result, and unwinds on
either device-page failure. **Hunk 5** sends success past the rollback
and gives failure one path to delete registered PHYs, free the array,
clear its pointer, and zero the count. |
| 2.3 | The bug combines incomplete initialization rollback with an
unchecked return value. `mpi3mr_add_host_phy()` can populate the remote
identity before `sas_phy_add()` fails. It stores `mr_sas_phy->phy` only
after registration succeeds. [PHY registration
helper](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_transport.c:881) |
| 2.4 | The cleanup respects ownership. The array is zero-initialized,
so skipped or failed entries have no PHY to delete. The helper frees its
own unregistered PHY on error. The new loop uses `sas_phy_delete()` only
for successfully registered PHYs, before this discovery path attaches
them to a port. [SAS PHY ownership functions](/home/sasha/linux-
cve/drivers/scsi/scsi_transport_sas.c:776) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame and the introducing diff identify `42fc9fee116f`, “scsi:
mpi3mr: Add helper functions to manage device's port.” It introduced
both the unchecked call and the incomplete exit. Ancestry places it
after v6.0 and in v6.1-rc1, v6.1, and local `HEAD`. Its first mainline
release was v6.1. |
| 3.2 | There is no `Fixes` trailer to follow. I verified the blame-
derived origin directly with `git show` and ancestry checks. |
| 3.3 | The preceding series commit, `29e3f0856e85`, changes port
allocation and registration in `mpi3mr_sas_port_add()`. It does not
change host addition. Recent local fixes cover port allocation, target
references, and link-update bounds. |
| 3.4 | Ranjan Kumar is a recurring contributor. The ten path-limited
author entries include `31693fbbfa21` on invalid I/O completion and
`c273c14b0294` on SAS link rate. The driver’s `MAINTAINERS` entry lists
other maintainers. SCSI maintainer Martin K. Petersen signed and
committed this change. [Driver maintainers](/home/sasha/linux-
cve/MAINTAINERS:5515) · [SCSI maintainers](/home/sasha/linux-
cve/MAINTAINERS:24586) |
| 3.5 | No prerequisite backport was identified. The complete local
host-add function matches the candidate parent’s function byte for byte,
and the required SAS transport helpers exist locally. |

### Phase 4 — Mailing list and reporter

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the upstream diff to v5 patch 09/10. The
archive contains v1 through v5. In v1, Sashiko flagged the ignored
helper return. V2 added the check. V2 through v5 have the same patch ID.
V5 was the latest matching submission found. I found no patch-specific
NAK or stable nomination in the retrieved discussion. [Review
reply](https://lore.kernel.org/linux-
scsi/20260626121614.319A51F000E9@smtp.kernel.org/) · [V5 submission](htt
ps://patch.msgid.link/20260916082705.44712-10-ranjan.kumar@broadcom.com)
|
| 4.2 | `b4 dig -w` lists `linux-scsi`, Martin Petersen, driver
maintainer Sathya Prakash, Chandrakanth Patil, Ranjan Kumar, two Google
recipients, and Sashiko. Petersen’s sign-off is verified. The commit
contains no formal review or testing trailer. |
| 4.3 | Sashiko rated the unchecked return **High** and explained how a
matching address survives failed registration. This was an automated
code review. No hardware crash trace or affected-user count was
verified. [Reporter’s analysis](https://sashiko.dev/#/patchset/202606261
14109.43685-1-ranjan.kumar@broadcom.com?part=9) |
| 4.4 | The v5 cover letter records the PHY return check as a change
since v1. Patch 08 concerns port registration, and patch 10 updates the
driver version. Neither is needed to apply or compile patch 09 here.
[Series cover letter](https://lore.kernel.org/linux-
scsi/20260916082705.44712-1-ranjan.kumar@broadcom.com/) |
| 4.5 | Stable-list archive searches for the subject and
`mpi3mr_add_host_phy` returned no matching discussion. No stable-
specific objection or endorsement was verified. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | The only modified function is `mpi3mr_sas_host_add()`. |
| 5.2 | It has two direct callers. `mpi3mr_fwevt_bh()` calls it during
SAS device-added event handling.
`mpi3mr_report_tgtdev_to_sas_transport()` calls it while exposing a
SAS/SATA target. Both choose host addition when the PHY count is zero.
[Firmware event caller](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_os.c:2181) · [Target-reporting
caller](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_transport.c:2373) |
| 5.3 | Host addition reads firmware configuration pages, looks up or
allocates HBA ports, and calls `mpi3mr_add_host_phy()`. The latter
allocates, identifies, and registers each transport PHY. HBA-port
entries have a separate adapter-owned list and teardown, so rolling back
the PHY array preserves that ownership. [HBA-port
allocation](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_transport.c:1021) · [Adapter
teardown](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_os.c:5804) |
| 5.4 | The verified path runs from the firmware event worker through
target reporting to `mpi3mr_sas_port_add()`. That function selects a PHY
by remote SAS address and HBA port, then passes its stored pointer to
`sas_port_add_phy()`. The transport reads `phy->port_siblings`. A failed
registration can therefore cause a kernel NULL dereference during
ordinary device discovery. Direct unprivileged syscall reachability was
not established. [Port matching](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_transport.c:1391) · [Pointer passed to
transport](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_transport.c:1458) |
| 5.5 | The sibling expander-add path already checks
`mpi3mr_add_expander_phy()` and aborts on failure. It provides a local
precedent for treating an individual PHY-add failure as initialization
failure. [Expander path](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_transport.c:2175) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6`, at `1a0388846138`. The
unchecked registration and incomplete cleanup are present. The old code
leaves `num_phys` nonzero after several failure exits, so subsequent
discovery chooses refresh even though initialization failed. [Local
failure paths](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_transport.c:1230) |
| 6.2 | `git apply --check --verbose` passed. I applied the exact diff
to a temporary copy of the local file and compiled `mpi3mr_transport.o`
against this checkout’s prepared headers. No adjustment was required. |
| 6.3 | `dba9e2181ca5` checks the **port** allocation result,
`419d129f970a` balances a target reference, and `8547adf82802` bounds-
checks the PHY index on link updates. All three address distinct
conditions. None checks host PHY registration or rolls back host
initialization. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT, driver-specific.** The code serves Broadcom MPI3
storage controllers. `CONFIG_SCSI_MPI3MR` depends on PCI and SCSI and
selects SAS transport attributes. The checked-out `.config` disables the
driver. The source-tree fix applies to configurations that enable it.
[Driver Kconfig](/home/sasha/linux-cve/drivers/scsi/mpi3mr/Kconfig:3) |
| 7.2 | The last 20 local driver history entries show active
maintenance, including firmware-event lifetime, PCI recovery, target-
reference, and PHY bounds fixes. Blame establishes that this particular
defect predates that recent work. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users run `mpi3mr` with SAS transport enabled and
encounter SAS host discovery. |
| 8.2 | The trigger is a failed allocation, firmware query, firmware
status, or PHY registration during host initialization. The NULL-
dereference path additionally requires discovery to match the incomplete
entry. Trigger frequency and direct unprivileged control are unverified.
|
| 8.3 | **CRITICAL potential failure** under the requested scale: a
kernel oops during storage discovery. The lesser failure is retained
resources and an incomplete host treated as initialized. Normal adapter
removal has cleanup for both SAS children and the array, so the evidence
supports retention after failed initialization without requiring a
permanent leak across unload. [Host teardown](/home/sasha/linux-
cve/drivers/scsi/scsi_transport_sas.c:344) · [Array
teardown](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_os.c:5813) |
| 8.4 | **High benefit for affected systems, low backport risk.** The
patch prevents discovery from using a failed PHY and permits a later
initialization attempt. The change is confined to host setup. An
isolated test of the exact patched function verified rollback and
successful retry at all 19 tested failure positions, as well as normal
success and both optional enclosure-query failures. |

### Phase 9 — Synthesis and stable rules

| Step | Record: |
|---|---|
| 9.1 | **For backporting:** verified local defect, concrete NULL
dereference, correct ownership pairing, restored retry behavior, clean
application, successful compilation, and passing cleanup tests.
**Limitations:** hardware-specific error path, with field incidence and
physical-controller testing unverified. |
| 9.2 | The six requested criteria are assessed below against the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8). |
| 9.3 | No exception category is needed. This qualifies as an ordinary
driver correctness and crash fix. |
| 9.4 | The verified discovery failure and the tested, self-contained
rollback support backporting the candidate as written to v7.3.6. |

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | Ownership verified in both
driver and transport. Patched object compiled. Exact function passed
isolated cleanup and retry tests with mocked firmware and PHY
operations. |
| 2. Fixes a real bug affecting users | PASS | Failed registration can
leave a discoverable entry with a NULL transport PHY. |
| 3. Important issue | PASS | The storage discovery path can dereference
NULL in kernel context. |
| 4. Small and contained | PASS | One function, +23/−10, 92 source lines
including normal diff context. |
| 5. No new feature or API | PASS | The function signature and
interfaces are unchanged. The change handles initialization failures. |
| 6. Applies to the local tree | PASS | Clean dry-run and successful
build of the patched local source. |

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the checkout with `git rev-parse`, `git describe HEAD`,
and the Makefile version fields. The matching project directory had no
`memory/` index. Read the upstream commit with `git show
--format=fuller` and checked all trailers against the supplied message.
|
| 2 | Inspected the five Git hunks and `--numstat`. Read the local host-
add function, registration helper, zero-allocation macro, and SAS
add/free/delete implementations. Counted 92 changed and context lines. |
| 3 | Blamed lines 1215–1318, inspected `42fc9fee116f`, and tested its
release and local ancestry with `git merge-base --is-ancestor`. Reviewed
path-limited file and author histories, `MAINTAINERS`, the preceding
series diff, and the subsequent merge correction. The candidate is in
the local upstream `origin/master` history. |
| 4 | Ran `b4 dig -c`, `-w`, `-a`, and `-m`. The broad `-a` lookup timed
out amid duplicate-series matches. Recovered all five revisions with an
exact-subject archive query and compared their patch IDs. Read the
11-message v5 mailbox, cover letter, v1 review reply, and Sashiko’s
report data. Direct lore web requests failed; b4 supplied the mail.
Supplementary Sashiko requests were rate-limited. Both stable-list
archive queries returned no matches. |
| 5 | Semcode was unavailable. Used `git grep` and direct source reads
to trace both callers, the ordered firmware-event worker, registration,
port matching, the transport dereference, adapter removal, and the
expander analogue. |
| 6 | Compared the whole local host-add function with the upstream
parent, dry-ran the exact diff, and inspected all three similarly named
local fixes. Compiled the patched local transport object and verified
that it defines `mpi3mr_sas_host_add`. The sandbox and first temporary
patch attempt encountered exhausted `/tmp` inodes; the isolated
workspace build succeeded. |
| 7 | Read driver Kconfig, the local `.config`, driver and SCSI
maintainer entries, and 20 path-limited driver history entries. |
| 8 | Ran the exact fixed function in an
AddressSanitizer/UndefinedBehaviorSanitizer harness. It checked resource
counts, deletion of registered PHYs, skipped host/virtual entries,
cleared pointer and count after failure, and a subsequent successful
retry. All 19 mandatory failure positions, normal success, and both
optional enclosure errors passed. |
| 9 | Compared those results with the checkout’s stable rules and
confirmed the temporary test artifacts were removed. **Unverified:**
physical-controller behavior, field crash frequency, and direct
unprivileged reachability. The verdict relies on the local code path,
build, and isolated tests. |

**YES**

 drivers/scsi/mpi3mr/mpi3mr_transport.c | 33 ++++++++++++++++++--------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/drivers/scsi/mpi3mr/mpi3mr_transport.c b/drivers/scsi/mpi3mr/mpi3mr_transport.c
index e8d4fcb458bf9..b52eac84c69f6 100644
--- a/drivers/scsi/mpi3mr/mpi3mr_transport.c
+++ b/drivers/scsi/mpi3mr/mpi3mr_transport.c
@@ -1223,13 +1223,14 @@ void mpi3mr_sas_host_add(struct mpi3mr_ioc *mrioc)
 	}
 	num_phys = sas_io_unit_pg0->num_phys;
 	kfree(sas_io_unit_pg0);
+	sas_io_unit_pg0 = NULL;
 
 	mrioc->sas_hba.host_node = 1;
 	INIT_LIST_HEAD(&mrioc->sas_hba.sas_port_list);
 	mrioc->sas_hba.parent_dev = &mrioc->shost->shost_gendev;
 	mrioc->sas_hba.phy = kzalloc_objs(struct mpi3mr_sas_phy, num_phys);
 	if (!mrioc->sas_hba.phy)
-		return;
+		goto out;
 
 	mrioc->sas_hba.num_phys = num_phys;
 
@@ -1237,12 +1238,12 @@ void mpi3mr_sas_host_add(struct mpi3mr_ioc *mrioc)
 	    (num_phys * sizeof(struct mpi3_sas_io_unit0_phy_data));
 	sas_io_unit_pg0 = kzalloc(sz, GFP_KERNEL);
 	if (!sas_io_unit_pg0)
-		return;
+		goto out_free_phy;
 
 	if (mpi3mr_cfg_get_sas_io_unit_pg0(mrioc, sas_io_unit_pg0, sz)) {
 		ioc_err(mrioc, "failure at %s:%d/%s()!\n",
 		    __FILE__, __LINE__, __func__);
-		goto out;
+		goto out_free_phy;
 	}
 
 	mrioc->sas_hba.handle = 0;
@@ -1256,12 +1257,12 @@ void mpi3mr_sas_host_add(struct mpi3mr_ioc *mrioc)
 		    MPI3_SAS_PHY_PGAD_FORM_PHY_NUMBER, i)) {
 			ioc_err(mrioc, "failure at %s:%d/%s()!\n",
 			    __FILE__, __LINE__, __func__);
-			goto out;
+			goto out_free_phy;
 		}
 		if (ioc_status != MPI3_IOCSTATUS_SUCCESS) {
 			ioc_err(mrioc, "failure at %s:%d/%s()!\n",
 			    __FILE__, __LINE__, __func__);
-			goto out;
+			goto out_free_phy;
 		}
 
 		if (!mrioc->sas_hba.handle)
@@ -1271,26 +1272,27 @@ void mpi3mr_sas_host_add(struct mpi3mr_ioc *mrioc)
 
 		if (!(mpi3mr_get_hba_port_by_id(mrioc, port_id)))
 			if (!mpi3mr_alloc_hba_port(mrioc, port_id))
-				goto out;
+				goto out_free_phy;
 
 		mrioc->sas_hba.phy[i].handle = mrioc->sas_hba.handle;
 		mrioc->sas_hba.phy[i].phy_id = i;
 		mrioc->sas_hba.phy[i].hba_port =
 		    mpi3mr_get_hba_port_by_id(mrioc, port_id);
-		mpi3mr_add_host_phy(mrioc, &mrioc->sas_hba.phy[i],
-		    phy_pg0, mrioc->sas_hba.parent_dev);
+		if (mpi3mr_add_host_phy(mrioc, &mrioc->sas_hba.phy[i],
+		    phy_pg0, mrioc->sas_hba.parent_dev))
+			goto out_free_phy;
 	}
 	if ((mpi3mr_cfg_get_dev_pg0(mrioc, &ioc_status, &dev_pg0,
 	    sizeof(dev_pg0), MPI3_DEVICE_PGAD_FORM_HANDLE,
 	    mrioc->sas_hba.handle))) {
 		ioc_err(mrioc, "%s: device page0 read failed\n", __func__);
-		goto out;
+		goto out_free_phy;
 	}
 	if (ioc_status != MPI3_IOCSTATUS_SUCCESS) {
 		ioc_err(mrioc, "device page read failed for handle(0x%04x), with ioc_status(0x%04x) failure at %s:%d/%s()!\n",
 		    mrioc->sas_hba.handle, ioc_status, __FILE__, __LINE__,
 		    __func__);
-		goto out;
+		goto out_free_phy;
 	}
 	mrioc->sas_hba.enclosure_handle =
 	    le16_to_cpu(dev_pg0.enclosure_handle);
@@ -1313,6 +1315,17 @@ void mpi3mr_sas_host_add(struct mpi3mr_ioc *mrioc)
 				le64_to_cpu(encl_pg0.enclosure_logical_id);
 	}
 
+	goto out;
+
+out_free_phy:
+	for (i = 0; i < mrioc->sas_hba.num_phys; i++) {
+		if (mrioc->sas_hba.phy[i].phy)
+			sas_phy_delete(mrioc->sas_hba.phy[i].phy);
+	}
+	kfree(mrioc->sas_hba.phy);
+	mrioc->sas_hba.phy = NULL;
+	mrioc->sas_hba.num_phys = 0;
+
 out:
 	kfree(sas_io_unit_pg0);
 }
-- 
2.53.0

