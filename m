Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874406;
	b=SraWJn39yherdTRtFnNZedHEj5bQ8rl9Wx6pSSDXBfvyw8cFnyqehfvUXKG4456CdObB
	 4LHsW7szOuROtyS3bNasugQpfoNr2YV37uCcVvbksvuqug+EnpWasL2ukw6YsH4OQp7G+
	 o66nzJNOKlRSAekZbJ8X88p7jRAgvl0d0P+nUIx+ZywCECyBKSx9a/atNCcXOFvou3Z3p
	 lKzXEYrgVDPhWljggpdzVQWmu3xF3iWnf6m/OB4UEzzqYeVb0WdN/cmXhG9+4ADQki7KK
	 M0tAPPT1gywIUH7/nIJ+PJPVkQugaPFsBkpEIxvFHuDMbjufgKlyPBIo4trumbkKpsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=HZK/uRDVtVD281dO9UAAvYTngnXsyP0c+NZNGeigNr8=;
	b=rnDoZsuhINCFD5sPIzs+Pha74t6CtkhjYtNGvdc/7v6c/6zcvipa/M8/0zubmo/JzPxH
	 wiD0SpJvvsP4L6NnN65M8Okat4AOjRMzIZCF0RbKjQqCtHfCbTkCAEaHQ/dmMLanG0/D/
	 gfAU3gI92kkGtBnNqkch6/MuSkQVRpqJsiH1YP68Pl3C02dVhZahRQOwRtyNrbb329G68
	 v1wccw+SE2+PDEaXDAH1gBNxbk0ETYRWaWM3zgg2hBug7vIHxURVVqcbicJdalaCTVlqa
	 gwAO599iv4bFjFuWaH/Pe3o8mFzxttaBSwdN+k9dqhc5wKWMuEyH3GRSuYmQ0UrSJ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdDFv3pw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43571607C6B6;
	Mon, 21 Dec 2026 17:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdDFv3pw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A4FD1F000D9;
	Mon, 21 Dec 2026 17:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874405;
	bh=HZK/uRDVtVD281dO9UAAvYTngnXsyP0c+NZNGeigNr8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mdDFv3pwTqlAoM5rRbN7DF24K42EsyYsx0EKIn8ccKUosMGXOezglLsaSiD1jJLf6
	 Yc8uME1e2YOpt9kkvZLO2RIeqDkgyC0He7nPMIrdJ0U13vhG2o1GmPw3De2mG8ZBTw
	 eWMo9XoBkXjbu3d75lW96qJ/NB1K7GmgX0InnVQYoQUuufV3jB7aWEBjiYX/HiDT9W
	 xsdfyD8MJ5DarQKdHuM3no3NOPcvhoL1AT1Fnig37jH1BrQoPexImtLUc270J33pAd
	 MzXEAAg1s10DKhdJx0289dttAKEFUFLqwVpmcu0vSvRFhfif1wS8c0om/LcRPJktOU
	 xqrBkB1Y4/+ww==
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
Subject: [PATCH AUTOSEL 7.3-6.12] scsi: mpi3mr: Fix firmware event reference leak during cleanup
Date: Mon, 21 Dec 2026 11:59:18 -0500
Message-ID: <20261221171316.1184659-643-sashal@kernel.org>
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

[ Upstream commit 59f8c361872df3df9c47ad612a4562cd08441cc5 ]

During firmware event cleanup, when an event is currently executing or
pending at the SCSI mid-layer, the driver sets a discard flag and exits the
cleanup routine early. This early exit skips the normal cancel path,
resulting in the firmware event reference count not being decremented,
leading to a reference leak.

Additionally, resolve the following concurrency issues in the firmware
event handling paths:

 1. mpi3mr_cleanup_fwevt_list() read current_event locklessly. It is now
    acquired under fwevt_lock.

 2. mpi3mr_dequeue_fwevt() dropped the reference before returning it,
    risking a use-after-free. The drop is now moved into
    mpi3mr_cancel_work().

 3. mpi3mr_fwevt_bh() dropped fwevt_lock mid-move, racing with unload.  The
    move is now inlined under one continuous lock hold.

 4. pending_at_sml was read/written without a lock, risking an ABBA
    deadlock. It is now protected by fwevt_lock throughout.

 5. mpi3mr_suspend() could unmap PCI resources before the event worker
    finished. It now flushes the workqueue first.

 6. mpi3mr_report_tgtdev_to_host() and mpi3mr_remove_tgtdev_from_host()
    could still set pending_at_sml and block in the SCSI mid-layer after a
    stop or reset had already begun, deadlocking against the thread waiting
    on that flag. Both now bail out beforehand once stop_drv_processing or
    reset_in_progress is set.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260626114109.43685-1-ranjan.kumar@broadcom.com?part=7
Closes: https://sashiko.dev/#/patchset/20260708183305.244485-1-ranjan.kumar@broadcom.com?part=7
Closes: https://sashiko.dev/#/patchset/20260724102505.115136-1-ranjan.kumar@broadcom.com?part=7
Co-developed-by: Chandrakanth Patil <chandrakanth.patil@broadcom.com>
Signed-off-by: Chandrakanth Patil <chandrakanth.patil@broadcom.com>
Signed-off-by: Ranjan Kumar <ranjan.kumar@broadcom.com>
Link: https://patch.msgid.link/20260916082705.44712-8-ranjan.kumar@broadcom.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `59f8c361872d` to the checked-out **Linux v7.3.6** tree. The
decisive finding is a use-after-free risk in firmware-event cleanup.
Cleanup can pass an event to `cancel_work_sync()` after surrendering its
reference, while the worker can release the remaining references. The
patch keeps the event alive through cancellation. It applies cleanly,
and the patched driver compiled and linked into `mpi3mr.o`. [Local
dequeue path](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_os.c:320)
· [Local worker](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_os.c:2304)

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `scsi: mpi3mr`, action **Fix**. The stated
intent is to correct firmware-event reference handling during cleanup. |
| 1.2 Tags | `Reported-by` Sashiko `<sashiko-bot@kernel.org>`. Three
`Closes` entries identify the [v1 report](https://sashiko.dev/#/patchset
/20260626114109.43685-1-ranjan.kumar@broadcom.com?part=7), [v2 report](h
ttps://sashiko.dev/#/patchset/20260708183305.244485-1-
ranjan.kumar@broadcom.com?part=7), and [v3 report](https://sashiko.dev/#
/patchset/20260724102505.115136-1-ranjan.kumar@broadcom.com?part=7).
`Co-developed-by` and first `Signed-off-by` Chandrakanth Patil
`<chandrakanth.patil@broadcom.com>`. Further `Signed-off-by` entries are
Ranjan Kumar `<ranjan.kumar@broadcom.com>` and Martin K. Petersen
(Oracle) `<mkp@kernel.org>`. No `Fixes`, `Tested-by`, `Reviewed-by`,
`Acked-by`, or `Cc: stable` trailer. The `Link` identifies the [v5 submi
ssion](https://patch.msgid.link/20260916082705.44712-8-
ranjan.kumar@broadcom.com). |
| 1.3 Body | The author describes a leak on discard, unsafe event lookup
and dequeue, a gap between list removal and publication of the running
event, a reset/worker deadlock, and suspend proceeding before the worker
finishes. The message supplies no affected release, crash trace,
reproducer, or hardware test result. |
| 1.4 Underlying fix | The original discard branch takes no cleanup-
owned reference. The worker still releases the allocation and workqueue
references when it finishes. I could verify the lifetime race, but could
not establish a leak from that early return alone. In the patched
branch, the new `put` balances the **new** cleanup `get`. This
distinction also came up in the [v1 review](https://lore.kernel.org/r/20
260626120304.EC29F1F000E9@smtp.kernel.org). |

## Phase 2 — Diff and ownership

**2.1 Record:** `mpi3mr_os.c` changes by +93/−46 and
`mpi3mr_transport.c` by +16/−4, totaling **+109/−50 across 18 hunks**.
The change stays within one driver. It removes one helper and changes
eight functions.

| 2.2 Record: affected function | Before → after |
|---|---|
| `mpi3mr_fwevt_del_from_list`, `mpi3mr_fwevt_bh` | The worker removed
the event under the lock and published `current_event` afterward. It now
performs both operations under one lock hold. On exit it clears
`current_event` under that lock before dropping the allocation
reference. |
| `mpi3mr_dequeue_fwevt`, `mpi3mr_cancel_work` | Dequeue used to drop
the list reference before returning the pointer. It now transfers that
reference to cancellation. Cancellation drops the caller’s reference
after `cancel_work_sync()` returns. If it canceled pending work, it also
releases the two references the worker would have consumed. |
| `mpi3mr_cleanup_fwevt_list` | Cleanup now checks the list and running-
event state under `fwevt_lock`, takes a reference while looking up
`current_event`, and reads `pending_at_sml` under the lock. The discard
and cancellation exits both release the acquired reference. |
| `mpi3mr_remove_tgtdev_from_host`, `mpi3mr_report_tgtdev_to_host` | The
direct SCSI paths now check stop/reset before marking the event pending.
They protect the pending-state transitions and release the lock before
calling `scsi_remove_target()` or `scsi_scan_target()`. The report path
rolls back `host_exposed` if it backs out. |
| `mpi3mr_sas_port_add`, `mpi3mr_sas_port_remove` | Both protect the
pending-state updates and snapshot `discard` under the event lock. SAS
operations and diagnostic printing run outside it. Patch 7 adds no
stop/reset guard before `sas_rphy_add()`. |
| `mpi3mr_suspend` | After event cleanup, suspend now flushes the event
workqueue before controller and PCI resource teardown. |

**2.3 Record:** The verified defect is a reference-ownership race.
Allocation starts with one reference, list insertion adds one, and
queueing adds one. In v7.3.6, dequeue can give up the list reference
while cleanup still needs the embedded `work_struct`. The worker can
finish and drop the other two. The candidate maintains one cleanup-owned
reference across that interval. [Allocation and
queueing](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_os.c:210) ·
[Cancellation semantics](/home/sasha/linux-cve/kernel/workqueue.c:4552)

**2.4 Record:** The reference accounting checks out for pending,
running, and discarded events. The lock covers the handoff without
spanning synchronous cancellation or SCSI calls. Residual concerns are
the breadth of the change, a `discard` write still outside `fwevt_lock`,
and incomplete SAS reset coverage in this commit alone. I found no
evidence that those residual issues invalidate the ownership correction.

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `13ef29ea4aa0` introduced the dequeue-time `put` in the
v5.14 development cycle. `2f9c4d520aa6` introduced the suspend cleanup
sequence in that cycle. `580e6742205e` introduced the present
pending/discard handling in the v5.18 cycle. `42fc9fee116f` introduced
the SAS port pending-state accesses in the v6.1 cycle. All four are
ancestors of this checkout. |
| 3.2 Introducing fix | There is no `Fixes` trailer to follow. Blame
independently identified `580e6742205e`, whose author reported an
**observed deadlock** between controller reset and SCSI device
addition/removal. That is evidence for the underlying failure class.
[Original deadlock report](https://lore.kernel.org/r/20220210095817.2282
8-2-sreekanth.reddy@broadcom.com) |
| 3.3 File history | Local `ea349c98f520` protects the workqueue pointer
during enqueue. `139f57343b3d6` protects a SCSI target during refresh,
and `419d129f970a` fixes a target-device reference in SAS port addition.
Each addresses a different object or reference. |
| 3.4 Author | Ranjan Kumar is a recurring mpi3mr contributor. The
scoped author log includes controller-reset, queue, and firmware
changes. Local `MAINTAINERS` lists other Broadcom developers as driver
maintainers and names final signatory Martin K. Petersen as a SCSI
maintainer. [Driver maintainers](/home/sasha/linux-cve/MAINTAINERS:5515)
· [SCSI maintainers](/home/sasha/linux-cve/MAINTAINERS:24586) |
| 3.5 Dependencies | The lock, kref helpers, pending flag, and ordered
workqueue exist locally. The candidate applies and builds independently
of the preceding six series patches. The following commit,
`29e3f0856e85`, adds the complementary stop/reset guard on SAS port
registration. |

## Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig -c 59f8c361872d` matched v5
07/10 by exact patch ID. `b4 dig -a` also grouped unrelated older series
under the generic cover title. Exact-subject archive results and the
cover letter verified the actual progression from v1 through v5. V5 was
the latest matching revision found.
[Patch](https://lore.kernel.org/linux-
scsi/20260916082705.44712-8-ranjan.kumar@broadcom.com/) · [Revision
history](https://lore.kernel.org/linux-
scsi/20260916082705.44712-1-ranjan.kumar@broadcom.com/) |
| 4.2 Recipients | `b4 dig -w` listed linux-scsi, Martin Petersen,
driver maintainer Sathya Prakash, Chandrakanth Patil, Ranjan Kumar,
`vishakhavc@google.com`, `ipylypiv@google.com`, and Sashiko. The v5
thread yielded no independent test report, formal review, NAK, or stable
nomination. |
| 4.3 Reports | Sashiko flagged the unbalanced extra `put` in v1,
incomplete worker-side locking and unsafe dequeue in v2, and the reset
and suspend hazards in v3. These were automated code-review findings. I
found no sanitizer trace or affected-user count for this candidate. [v1
review](https://lore.kernel.org/r/20260626120304.EC29F1F000E9@smtp.kerne
l.org) · [v2 review](https://lore.kernel.org/r/20260708195940.792641F000
E9@smtp.kernel.org) · [v3 review](https://lore.kernel.org/r/202607241102
25.E344D1F01830@smtp.kernel.org) |
| 4.4 Series context | The v4 discussion distinguishes a separate leak
when enqueue finds no workqueue and identifies the SAS deadlock concern.
Inspection of final patch 8 confirms the additional guard in
`mpi3mr_sas_port_add()`. Its final diff does not add a corresponding
removal guard. Patch 7 provides the event-lifetime fix on its own.
[Author’s reply](https://lore.kernel.org/r/CAMFBP8MS97afjKPdmGOGECnMsXww
yAWvbyawyFrzxyQqk8ZSfQ@mail.gmail.com) · [Final patch 8](https://patch.m
sgid.link/20260916082705.44712-9-ranjan.kumar@broadcom.com) |
| 4.5 Stable discussion | The stable-list search recovered discussion of
the earlier cancellation-deadlock fix. I could not verify a candidate-
specific nomination or objection. Neither is a basis for the verdict.
[Earlier stable-list posting](https://lore.kernel.org/stable/20220412062
953.265790600@linuxfoundation.org/) |

## Phase 5 — Call paths

| Step | Record: |
|---|---|
| 5.1 Functions | The nine affected function names, including the
removed helper, are recorded in Phase 2. No public API is added. |
| 5.2 Callers | `mpi3mr_cleanup_fwevt_list()` uses both dequeue and
cancel. Its callers are PCI remove, shutdown, suspend, and
`mpi3mr_soft_reset_handler()`. The ordered worker calls
`mpi3mr_fwevt_bh()`, formerly the caller of the deleted helper. Target
reporting runs from the event dispatcher, target refresh, and device-
status/info handlers. Removal also runs from SAS/PCIe topology handling,
SAS-address removal, and driver teardown. SAS port helpers serve target
and expander management. PCI PM registers the suspend callback. |
| 5.3 Callees | The relevant operations are kref get/put and final
`kfree`, `cancel_work_sync()`, SCSI scan/removal, SAS
registration/removal, `flush_workqueue()`, and PCI cleanup. The latter
unmaps `sysif_regs`. [PCI cleanup](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_fw.c:4221) |
| 5.4 Reachability | Firmware notification → `mpi3mr_handle_events()` →
`mpi3mr_os_handle_events()` → queued work → `mpi3mr_fwevt_worker()` →
bottom half. Independently, the registered SCSI error-handler host reset
calls `mpi3mr_soft_reset_handler()`, which invokes cleanup. System
suspend and driver unbind also reach cleanup through registered
callbacks. [Host reset](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_os.c:4439) · [Reset
cleanup](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_fw.c:5696) ·
[PCI callbacks](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_os.c:6165) |
| 5.5 Similar patterns | The direct SCSI and SAS paths both manipulate
`pending_at_sml`. The sibling `mpt3sas` driver also has list removal,
current-event tracking, and synchronous cancellation. That comparison
establishes a similar pattern only. [Sibling dequeue](/home/sasha/linux-
cve/drivers/scsi/mpt3sas/mpt3sas_scsih.c:3768) |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The Makefile agrees. The checkout contains the dequeue-
time `put`, unpinned `current_event` lookup, split worker handoff, and
suspend cleanup without the flush. [Local cleanup](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_os.c:380) · [Local
suspend](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_os.c:5874) |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` accepted every hunk with line offsets only. I applied the
patch to a disposable copy and built the complete x86-64 `mpi3mr.o`
against the checkout’s generated headers. The local `.config` disables
mpi3mr, so the isolated Kbuild invocation explicitly selected it as a
module. |
| 6.3 Equivalent fix | The candidate is outside `HEAD` ancestry. More
importantly, direct source inspection confirms that the unsafe ownership
sequence persists despite the related workqueue-pointer fix. |

## Phase 7 — Subsystem

**7.1 Record:** **IMPORTANT, driver-specific.** `CONFIG_SCSI_MPI3MR`
controls the Broadcom MPI3 Storage and RAID controller driver and
depends on PCI and SCSI. [Driver Kconfig](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/Kconfig:3)

**7.2 Record:** The latest 20 driver commits show active maintenance,
including fixes for PCI recovery, firmware-event enqueue, topology
handling, and target references. Blame establishes that the ownership
issue predates this recent activity.

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using a supported controller with mpi3mr
enabled. The suspend change additionally concerns systems using that PM
path. |
| 8.2 Trigger | Event processing must overlap cleanup during reset,
removal, shutdown, or suspend. Error recovery supplies a kernel-driven
path, and suspend or unbind supplies an administrative path. Trigger
frequency and a direct unprivileged trigger are unverified. |
| 8.3 Severity | **HIGH** for the event use-after-free. A reset/worker
deadlock can also prevent controller recovery. The earlier commit
records an observed deadlock. No crash or hang was reproduced on v7.3.6
during this review. |
| 8.4 Balance | **High benefit, medium regression risk.** The patch
closes a concrete lifetime hole in storage recovery and teardown. Its
locking changes span both transport paths, and suspend gains a
synchronous wait. The clean application, successful build, and balanced
references on each exit favor inclusion. |

## Phase 9 — Stable criteria and decision

**9.1 Record:** The strongest evidence for inclusion is the local
unowned event pointer, its independently executing worker, and a fix
that keeps the object alive through cancellation. The main reservations
are the patch size, lack of hardware runtime verification, and remaining
SAS and `discard` synchronization concerns. The claimed original
discard-path leak is unnecessary to the decision.

| 9.2 Record: stable criterion | Result |
|---|---|
| Obviously correct and tested | **FAIL** on the full criterion.
Reference accounting was verified and compilation passed. Runtime
testing of the concurrency and suspend changes remains unverified. |
| Fixes a real bug affecting users | **PASS.** Registered storage-
recovery and teardown paths use an event whose lifetime cleanup does not
own. |
| Important issue | **PASS.** The verified defect is kernel use-after-
free risk on a storage controller. |
| Small and contained | **FAIL** on size. The change is confined to one
driver, but +109/−50 exceeds the local rule of 100 lines including
context. [Stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8) |
| No new features or APIs | **PASS.** The changes govern existing event
ownership, synchronization, and teardown. |
| Applies to this tree | **PASS.** Clean application and successful
driver-object build on v7.3.6. |

**9.3 Record:** No device-ID, quirk, device-tree, build-fix, or
documentation exception applies.

**9.4 Record:** The verified memory-lifetime defect warrants backporting
this commit to v7.3.6. Its ownership fix stands independently of the
separate SAS registration guard.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the exact subject on the named upstream ref. Read `git
show` for the author, body, and every trailer. The matching project
directory had no memory index. |
| 2 | Read the full diff, `--numstat`, all 18 hunks, and the local
allocation, enqueue, dequeue, cancellation, bottom-half, and worker
bodies. Traced references through completion, cancellation, and discard.
|
| 3 | Ran targeted blame on both files, inspected the introducing and
related commits, checked release boundaries with `merge-base --is-
ancestor`, and read path-limited file, author, and function-name
history. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. Read the v5 thread, cover letter,
earlier review replies, and final patch 8. Direct archive requests
returned HTTP 403 on several searches, Sashiko rate-limited follow-up
API reads, and initial b4 library queries failed during initialization.
The initialized b4 client recovered the revision and review evidence.
Candidate-specific stable-list discussion remains unverified. |
| 5 | Used `git grep`, `rg`, and function bodies because semcode was
unavailable. Checked the worker, reset, SCSI, SAS, PM and unbind paths,
the sibling driver, and `cancel_work_sync()` semantics. |
| 6 | Verified the tag, SHA, Makefile version, ancestry, original
source, and clean patch application. `/tmp` inode exhaustion initially
blocked the sandbox and first scratch build. Retried in a workspace
temporary directory, built the patched driver object, and confirmed the
tracked driver files matched `HEAD` afterward. |
| 7–8 | Checked Kconfig, `MAINTAINERS`, 20 path-limited driver commits,
PCI callback registration, the SCSI host-reset callback, suspend
ordering, and PCI unmapping. Hardware behavior, field incidence, and
unprivileged triggering were not verified. |
| 9 | Compared the verified behavior and patch size with the checkout’s
stable rules. The decision rests on the locally demonstrated ownership
error and independently applicable fix. |

**YES**

 drivers/scsi/mpi3mr/mpi3mr_os.c        | 139 +++++++++++++++++--------
 drivers/scsi/mpi3mr/mpi3mr_transport.c |  20 +++-
 2 files changed, 109 insertions(+), 50 deletions(-)

diff --git a/drivers/scsi/mpi3mr/mpi3mr_os.c b/drivers/scsi/mpi3mr/mpi3mr_os.c
index bdb11f4b45f97..36102e12489ac 100644
--- a/drivers/scsi/mpi3mr/mpi3mr_os.c
+++ b/drivers/scsi/mpi3mr/mpi3mr_os.c
@@ -283,32 +283,6 @@ void mpi3mr_hdb_trigger_data_event(struct mpi3mr_ioc *mrioc,
 	mpi3mr_fwevt_add_to_list(mrioc, fwevt);
 }
 
-/**
- * mpi3mr_fwevt_del_from_list - Delete firmware event from list
- * @mrioc: Adapter instance reference
- * @fwevt: Firmware event reference
- *
- * Delete the given firmware event from the firmware event list.
- *
- * Return: Nothing.
- */
-static void mpi3mr_fwevt_del_from_list(struct mpi3mr_ioc *mrioc,
-	struct mpi3mr_fwevt *fwevt)
-{
-	unsigned long flags;
-
-	spin_lock_irqsave(&mrioc->fwevt_lock, flags);
-	if (!list_empty(&fwevt->list)) {
-		list_del_init(&fwevt->list);
-		/*
-		 * Put fwevt reference count after
-		 * removing it from fwevt_list
-		 */
-		mpi3mr_fwevt_put(fwevt);
-	}
-	spin_unlock_irqrestore(&mrioc->fwevt_lock, flags);
-}
-
 /**
  * mpi3mr_dequeue_fwevt - Dequeue firmware event from the list
  * @mrioc: Adapter instance reference
@@ -328,11 +302,7 @@ static struct mpi3mr_fwevt *mpi3mr_dequeue_fwevt(
 		fwevt = list_first_entry(&mrioc->fwevt_list,
 		    struct mpi3mr_fwevt, list);
 		list_del_init(&fwevt->list);
-		/*
-		 * Put fwevt reference count after
-		 * removing it from fwevt_list
-		 */
-		mpi3mr_fwevt_put(fwevt);
+
 	}
 	spin_unlock_irqrestore(&mrioc->fwevt_lock, flags);
 
@@ -366,6 +336,11 @@ static void mpi3mr_cancel_work(struct mpi3mr_fwevt *fwevt)
 		 */
 		mpi3mr_fwevt_put(fwevt);
 	}
+
+	/*
+	 * Drop the reference count that was acquired by the caller.
+	 */
+	mpi3mr_fwevt_put(fwevt);
 }
 
 /**
@@ -380,17 +355,44 @@ static void mpi3mr_cancel_work(struct mpi3mr_fwevt *fwevt)
 void mpi3mr_cleanup_fwevt_list(struct mpi3mr_ioc *mrioc)
 {
 	struct mpi3mr_fwevt *fwevt = NULL;
+	unsigned long flags;
 
+	/*
+	 * Safely read current_event under lock to prevent TOCTOU race
+	 * with the firmware event worker thread.
+	 */
+	spin_lock_irqsave(&mrioc->fwevt_lock, flags);
 	if ((list_empty(&mrioc->fwevt_list) && !mrioc->current_event) ||
-	    !mrioc->fwevt_worker_thread)
+	    !mrioc->fwevt_worker_thread) {
+		spin_unlock_irqrestore(&mrioc->fwevt_lock, flags);
 		return;
+	}
+	spin_unlock_irqrestore(&mrioc->fwevt_lock, flags);
 
 	while ((fwevt = mpi3mr_dequeue_fwevt(mrioc)))
 		mpi3mr_cancel_work(fwevt);
 
-	if (mrioc->current_event) {
-		fwevt = mrioc->current_event;
+	/*
+	 * Safely read current_event under lock to prevent TOCTOU race
+	 * with the firmware event worker thread.
+	 */
+	spin_lock_irqsave(&mrioc->fwevt_lock, flags);
+	fwevt = mrioc->current_event;
+	if (fwevt) {
+		/*
+		 * Take a reference to ensure the event is not freed by the
+		 * worker thread while we are evaluating or cancelling it.
+		 */
+		mpi3mr_fwevt_get(fwevt);
+	}
+	spin_unlock_irqrestore(&mrioc->fwevt_lock, flags);
+
+	if (fwevt) {
+		bool pending_at_sml;
+
 		/*
+		 * Read pending_at_sml under lock to avoid a stale value.
+		 *
 		 * Don't call cancel_work_sync() API for the
 		 * fwevt work if the controller reset is
 		 * get called as part of processing the
@@ -398,8 +400,13 @@ void mpi3mr_cleanup_fwevt_list(struct mpi3mr_ioc *mrioc)
 		 * waiting for device add/remove APIs to complete.
 		 * Otherwise we will see deadlock.
 		 */
-		if (current_work() == &fwevt->work || fwevt->pending_at_sml) {
+		spin_lock_irqsave(&mrioc->fwevt_lock, flags);
+		pending_at_sml = fwevt->pending_at_sml;
+		spin_unlock_irqrestore(&mrioc->fwevt_lock, flags);
+
+		if (current_work() == &fwevt->work || pending_at_sml) {
 			fwevt->discard = 1;
+			mpi3mr_fwevt_put(fwevt);
 			return;
 		}
 
@@ -913,6 +920,8 @@ void mpi3mr_remove_tgtdev_from_host(struct mpi3mr_ioc *mrioc,
 	struct mpi3mr_tgt_dev *tgtdev)
 {
 	struct mpi3mr_stgt_priv_data *tgt_priv;
+	unsigned long flags;
+	bool discard = false;
 
 	ioc_info(mrioc, "%s :Removing handle(0x%04x), wwid(0x%016llx)\n",
 	    __func__, tgtdev->dev_handle, (unsigned long long)tgtdev->wwid);
@@ -925,17 +934,27 @@ void mpi3mr_remove_tgtdev_from_host(struct mpi3mr_ioc *mrioc,
 	if (!mrioc->sas_transport_enabled || (tgtdev->dev_type !=
 	    MPI3_DEVICE_DEVFORM_SAS_SATA) || tgtdev->non_stl) {
 		if (tgtdev->starget) {
+			spin_lock_irqsave(&mrioc->fwevt_lock, flags);
+			if (mrioc->stop_drv_processing ||
+			    mrioc->reset_in_progress) {
+				spin_unlock_irqrestore(&mrioc->fwevt_lock, flags);
+				return;
+			}
 			if (mrioc->current_event)
 				mrioc->current_event->pending_at_sml = 1;
+			spin_unlock_irqrestore(&mrioc->fwevt_lock, flags);
 			scsi_remove_target(&tgtdev->starget->dev);
 			tgtdev->host_exposed = 0;
+			spin_lock_irqsave(&mrioc->fwevt_lock, flags);
 			if (mrioc->current_event) {
 				mrioc->current_event->pending_at_sml = 0;
-				if (mrioc->current_event->discard) {
-					mpi3mr_print_device_event_notice(mrioc,
-					    false);
-					return;
-				}
+				discard = mrioc->current_event->discard;
+			}
+			spin_unlock_irqrestore(&mrioc->fwevt_lock, flags);
+			if (discard) {
+				mpi3mr_print_device_event_notice(mrioc,
+				    false);
+				return;
 			}
 		}
 	} else
@@ -963,6 +982,8 @@ static int mpi3mr_report_tgtdev_to_host(struct mpi3mr_ioc *mrioc,
 {
 	int retval = 0;
 	struct mpi3mr_tgt_dev *tgtdev;
+	unsigned long flags;
+	bool discard = false;
 
 	if (mrioc->reset_in_progress || mrioc->pci_err_recovery)
 		return -1;
@@ -979,19 +1000,29 @@ static int mpi3mr_report_tgtdev_to_host(struct mpi3mr_ioc *mrioc,
 	if (!mrioc->sas_transport_enabled || (tgtdev->dev_type !=
 	    MPI3_DEVICE_DEVFORM_SAS_SATA) || tgtdev->non_stl){
 		tgtdev->host_exposed = 1;
+		spin_lock_irqsave(&mrioc->fwevt_lock, flags);
+		if (mrioc->stop_drv_processing || mrioc->reset_in_progress) {
+			spin_unlock_irqrestore(&mrioc->fwevt_lock, flags);
+			tgtdev->host_exposed = 0;
+			goto out;
+		}
 		if (mrioc->current_event)
 			mrioc->current_event->pending_at_sml = 1;
+		spin_unlock_irqrestore(&mrioc->fwevt_lock, flags);
 		scsi_scan_target(&mrioc->shost->shost_gendev,
 		    mrioc->scsi_device_channel, tgtdev->perst_id,
 		    SCAN_WILD_CARD, SCSI_SCAN_INITIAL);
 		if (!tgtdev->starget)
 			tgtdev->host_exposed = 0;
+		spin_lock_irqsave(&mrioc->fwevt_lock, flags);
 		if (mrioc->current_event) {
 			mrioc->current_event->pending_at_sml = 0;
-			if (mrioc->current_event->discard) {
-				mpi3mr_print_device_event_notice(mrioc, true);
-				goto out;
-			}
+			discard = mrioc->current_event->discard;
+		}
+		spin_unlock_irqrestore(&mrioc->fwevt_lock, flags);
+		if (discard) {
+			mpi3mr_print_device_event_notice(mrioc, true);
+			goto out;
 		}
 		dprint_event_bh(mrioc,
 		    "exposed target device with handle(0x%04x), perst_id(%d)\n",
@@ -2159,9 +2190,19 @@ static void mpi3mr_fwevt_bh(struct mpi3mr_ioc *mrioc,
 	u16 perst_id, handle, dev_info;
 	struct mpi3_device0_sas_sata_format *sasinf = NULL;
 	unsigned int timeout;
+	unsigned long flags;
 
-	mpi3mr_fwevt_del_from_list(mrioc, fwevt);
+	spin_lock_irqsave(&mrioc->fwevt_lock, flags);
+	if (!list_empty(&fwevt->list)) {
+		list_del_init(&fwevt->list);
+		/*
+		 * Put fwevt reference count after
+		 * removing it from fwevt_list
+		 */
+		mpi3mr_fwevt_put(fwevt);
+	}
 	mrioc->current_event = fwevt;
+	spin_unlock_irqrestore(&mrioc->fwevt_lock, flags);
 
 	if (mrioc->stop_drv_processing || mrioc->pci_err_recovery) {
 		dprint_event_bh(mrioc,
@@ -2296,9 +2337,12 @@ static void mpi3mr_fwevt_bh(struct mpi3mr_ioc *mrioc,
 		mpi3mr_process_event_ack(mrioc, fwevt->event_id,
 		    fwevt->evt_ctx);
 out:
+	spin_lock_irqsave(&mrioc->fwevt_lock, flags);
+	mrioc->current_event = NULL;
+	spin_unlock_irqrestore(&mrioc->fwevt_lock, flags);
+
 	/* Put fwevt reference count to neutralize kref_init increment */
 	mpi3mr_fwevt_put(fwevt);
-	mrioc->current_event = NULL;
 }
 
 /**
@@ -5895,6 +5939,9 @@ mpi3mr_suspend(struct device *dev)
 		ssleep(1);
 	mrioc->stop_drv_processing = 1;
 	mpi3mr_cleanup_fwevt_list(mrioc);
+	/* Flush any pending discarded event before unmapping PCI resources below. */
+	if (mrioc->fwevt_worker_thread)
+		flush_workqueue(mrioc->fwevt_worker_thread);
 	scsi_block_requests(shost);
 	mpi3mr_stop_watchdog(mrioc);
 	mpi3mr_cleanup_ioc(mrioc);
diff --git a/drivers/scsi/mpi3mr/mpi3mr_transport.c b/drivers/scsi/mpi3mr/mpi3mr_transport.c
index 29013d0fea547..e8d4fcb458bf9 100644
--- a/drivers/scsi/mpi3mr/mpi3mr_transport.c
+++ b/drivers/scsi/mpi3mr/mpi3mr_transport.c
@@ -1337,6 +1337,7 @@ static struct mpi3mr_sas_port *mpi3mr_sas_port_add(struct mpi3mr_ioc *mrioc,
 	struct mpi3mr_sas_phy *mr_sas_phy, *next;
 	struct mpi3mr_sas_port *mr_sas_port;
 	unsigned long flags;
+	bool discard = false;
 	struct mpi3mr_sas_node *mr_sas_node;
 	struct sas_rphy *rphy;
 	struct mpi3mr_tgt_dev *tgtdev = NULL;
@@ -1470,8 +1471,10 @@ static struct mpi3mr_sas_port *mpi3mr_sas_port_add(struct mpi3mr_ioc *mrioc,
 	}
 	rphy->identify = mr_sas_port->remote_identify;
 
+	spin_lock_irqsave(&mrioc->fwevt_lock, flags);
 	if (mrioc->current_event)
 		mrioc->current_event->pending_at_sml = 1;
+	spin_unlock_irqrestore(&mrioc->fwevt_lock, flags);
 
 	if ((sas_rphy_add(rphy))) {
 		ioc_err(mrioc, "failure at %s:%d/%s()!\n",
@@ -1493,11 +1496,14 @@ static struct mpi3mr_sas_port *mpi3mr_sas_port_add(struct mpi3mr_ioc *mrioc,
 	list_add_tail(&mr_sas_port->port_list, &mr_sas_node->sas_port_list);
 	spin_unlock_irqrestore(&mrioc->sas_node_lock, flags);
 
+	spin_lock_irqsave(&mrioc->fwevt_lock, flags);
 	if (mrioc->current_event) {
 		mrioc->current_event->pending_at_sml = 0;
-		if (mrioc->current_event->discard)
-			mpi3mr_print_device_event_notice(mrioc, true);
+		discard = mrioc->current_event->discard;
 	}
+	spin_unlock_irqrestore(&mrioc->fwevt_lock, flags);
+	if (discard)
+		mpi3mr_print_device_event_notice(mrioc, true);
 
 	/* fill in report manufacture */
 	if (mr_sas_port->remote_identify.device_type ==
@@ -1537,6 +1543,7 @@ static void mpi3mr_sas_port_remove(struct mpi3mr_ioc *mrioc, u64 sas_address,
 {
 	int i;
 	unsigned long flags;
+	bool discard = false;
 	struct mpi3mr_sas_port *mr_sas_port, *next;
 	struct mpi3mr_sas_node *mr_sas_node;
 	u8 found = 0;
@@ -1593,8 +1600,10 @@ static void mpi3mr_sas_port_remove(struct mpi3mr_ioc *mrioc, u64 sas_address,
 
 	spin_unlock_irqrestore(&mrioc->sas_node_lock, flags);
 
+	spin_lock_irqsave(&mrioc->fwevt_lock, flags);
 	if (mrioc->current_event)
 		mrioc->current_event->pending_at_sml = 1;
+	spin_unlock_irqrestore(&mrioc->fwevt_lock, flags);
 
 	list_for_each_entry_safe(mr_sas_phy, next_phy,
 	    &mr_sas_port->phy_list, port_siblings) {
@@ -1616,11 +1625,14 @@ static void mpi3mr_sas_port_remove(struct mpi3mr_ioc *mrioc, u64 sas_address,
 	ioc_info(mrioc, "%s: removed sas_address(0x%016llx)\n",
 	    __func__, (unsigned long long)sas_address);
 
+	spin_lock_irqsave(&mrioc->fwevt_lock, flags);
 	if (mrioc->current_event) {
 		mrioc->current_event->pending_at_sml = 0;
-		if (mrioc->current_event->discard)
-			mpi3mr_print_device_event_notice(mrioc, false);
+		discard = mrioc->current_event->discard;
 	}
+	spin_unlock_irqrestore(&mrioc->fwevt_lock, flags);
+	if (discard)
+		mpi3mr_print_device_event_notice(mrioc, false);
 
 	kfree(mr_sas_port);
 }
-- 
2.53.0

