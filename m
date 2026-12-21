Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873699;
	b=aTG3ytB46epLwbEFxPqxLJHazSSasjtWmlJhU0mu05XPSxcT3sFYT29+He5XlBbfYEZx
	 oHkmLy1POyMYpT6RK9r+3NHQ9utBPHnd+CtdZf32QsHG+oJsHZ5wSlvcwujqyoEYjmGn/
	 lExnp0aJUZh2ViPali6RnUmhSkSClXvZI05+x/5bPdf5e834vjxej6QjGGz/ZjIC5GbD3
	 hvbR3Rya2R1O9p+fhl8AEgfTJ/GEG/ui9Ux9wVPwZvQR2tfYjwFBlH+QkZUPlGv+zw8c1
	 WfVxDHebK0lKUSUkQfzs/aSx9stMzUzTq51tasyJs4DnboL+adHQMDGXkcYE5O7BS7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873699;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=PlsYN+rkpTbzrIFVqZ0He1w/AjmWyvfBr6n/kin7yVM=;
	b=Gtv1pyau8EkH7QWgnM1g+KeH8Vy8MjuMPZnjYEhtRrY3zNpP8auVK+tAVbhCX2PkTw/N
	 T3+sAC0OUGNO0/GZA6EGkVmcMHvuqCRqQRc2LII7Vbf/fBAlt9njH91NDAhK9AdE3lahI
	 bItjCna6Vs6EgRpT16Lxv+52LNjM/axKPQCtvPQFhZxhmh2T7WdTkUF71qxBRejLJtevv
	 ggKYvS9ep7KKHsqcfXK65jDpBFy22MfjvbIZYgjAiEhnMDbuzTXFdANJIGvjRK3q+u4kQ
	 DAgBCndiF1ZYl+H40YCS1jZ74IMLHZoxzG4xPbRqAwvbHIdUYwrSXGP/OE+moGMvY6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ViM6/vp/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8C1606F3AE;
	Mon, 21 Dec 2026 17:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViM6/vp/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD2121F000D9;
	Mon, 21 Dec 2026 17:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873699;
	bh=PlsYN+rkpTbzrIFVqZ0He1w/AjmWyvfBr6n/kin7yVM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ViM6/vp/wL4lD0CRzonX2Dj9d74rx6+U6Prgf7PfE1lZtXDQwp0Of503Nl0tjh+aF
	 AyLBBvPiUEUoMtWg7zGNqWVUDDhnC1lP+lur/fG2Kq5R1DgdQ7MsMXwoftfdwLph/L
	 o9jF85rAglZBTI3akVBhWzPLUZ3Rquck0FflKJ8+7aRPgh2vtE9qi5O/rx5V22OJWH
	 wcPnqhzMa66oBEvFvuu6ME2zWotGM2/MZQOFQ0eMdUhidGZhRwk/j0lHBl0WRTnPpb
	 6Rd0i5aMRCIG4IBd9w+rCe2It+EvmQundnt6+BYPY1iGW8idMV5PZFWaSahI26/JJh
	 T2S7ljXeFeF1g==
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
Subject: [PATCH AUTOSEL 7.3-6.12] scsi: mpi3mr: Fix performance regression caused by extended IRQ poll sleep
Date: Mon, 21 Dec 2026 11:53:07 -0500
Message-ID: <20261221171316.1184659-272-sashal@kernel.org>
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

[ Upstream commit 7342b9f0e3065c086605f075a204972d270b267b ]

Commit 24d7071d9645 ("scsi: mpi3mr: A performance fix") increased the
threaded IRQ poll sleep range from 2-20 us to 20-21 us to work around a
timer slack issue.

On kernels unaffected by the timer slack issue, the longer sleep interval
reduces reply queue processing efficiency and causes an approximately 7%
throughput regression on NVMe direct-attached RAID10 configurations.

Restore the IRQ poll sleep base to 2 us (widening the usleep_range() upper
bound to 10x the base instead of a fixed +1 us) to recover the lost
throughput, and skip the sleep entirely once pend_ios reaches 0 so the poll
loop exits immediately at the tail of a completion burst.

Additionally, resolve the following issues in the reply queue processing
and polling logic:

 1. Add missing dma_rmb() memory barriers in the admin and operational
    reply queue processing loops. This ensures that the descriptor payload
    is only read after the phase bit check is complete, preventing weakly
    ordered architectures from speculatively processing stale data.

 2. Add bounds checking for `request_queue_id` in
    mpi3mr_process_op_reply_q(). An out-of-range id is now logged and the
    descriptor is retired (consumer index advanced, phase toggled on
    wraparound) rather than aborting the loop in place, which previously
    left the same corrupted descriptor at the head of the ring forever and
    stalled polling indefinitely. It is not counted toward pend_ios, since
    no real completion was processed for it.

 3. Recheck for a late-arriving descriptor via dma_rmb() while still
    holding op_reply_q->in_use, instead of releasing it and reclaiming it
    afterward, which could race and reprocess a descriptor with stale
    indices or double-decrement in_use.

 4. Replace a direct panic() call with a safe ioc_err() log and abort in
    mpi3mr_process_op_reply_desc() when mpi3mr_get_reply_virt_addr()
    returns NULL. This prevents a single malformed DMA reply address from
    crashing the entire host OS. The reply_dma output parameter is also
    cleared before returning, since it was already populated with the
    unvalidated address before the NULL check. Leaving it set would make
    the caller repost that unvalidated address back to the hardware.

Note: The unbounded busy-wait loop (usleep_range) in mpi3mr_isr_poll()
flagged by automated review is intentionally retained. This short sleep
polling mechanism is critical for batching completions and achieving the
target throughput on high-performance NVMe configurations.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260626114109.43685-1-ranjan.kumar@broadcom.com?part=5
Closes: https://sashiko.dev/#/patchset/20260708183305.244485-1-ranjan.kumar@broadcom.com?part=5
Closes: https://sashiko.dev/#/patchset/20260724102505.115136-1-ranjan.kumar@broadcom.com?part=5
Closes: https://sashiko.dev/#/patchset/20260805110634.346670-1-ranjan.kumar@broadcom.com?part=5
Co-developed-by: Chandrakanth Patil <chandrakanth.patil@broadcom.com>
Signed-off-by: Chandrakanth Patil <chandrakanth.patil@broadcom.com>
Signed-off-by: Ranjan Kumar <ranjan.kumar@broadcom.com>
Link: https://patch.msgid.link/20260916082705.44712-6-ranjan.kumar@broadcom.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `7342b9f0e306` to the checked-out **v7.3.6**
tree. Its `mpi3mr` driver uses a firmware-supplied queue ID for an
unchecked array write and explicitly panics when an operational reply-
frame address fails validation. The candidate fixes both paths. The
timing change also fits this tree: its timer implementation honors the
requested sleep range, so the original reason for enforcing a 20 µs
minimum no longer applies. The patch applies without edits, builds, and
passes a focused polling test. The reported 7% throughput loss was not
independently measured in this review. [Local queue
processing](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_fw.c:591) ·
[Local panic path](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_os.c:3510) · [Local timer
implementation](/home/sasha/linux-cve/kernel/time/sleep_timeout.c:189)

## Verification

### Phase 1 — Commit message

**1.1 Record:** `git describe HEAD` returned `v7.3.6`, HEAD was
`1a0388846138`, and the Makefile reported 7.3.6. A path-limited subject
search identified the candidate as `7342b9f0e306`. Its subsystem is
`scsi: mpi3mr`, its action is **Fix**, and its stated purpose is to
recover throughput lost to extended threaded-IRQ sleeps.

**1.2 Record:** `git show` gave the following complete trailer
inventory. The four `Closes` entries refer to successive reviews by the
same automated reviewer. The final commit has no `Fixes`, `Tested-by`,
`Reviewed-by`, `Acked-by`, or stable `Cc` trailer.

| Trailer | Value |
|---|---|
| Reported-by | Sashiko `<sashiko-bot@kernel.org>` |
| Closes | [June 26 review](https://sashiko.dev/#/patchset/2026062611410
9.43685-1-ranjan.kumar@broadcom.com?part=5) |
| Closes | [July 8 review](https://sashiko.dev/#/patchset/20260708183305
.244485-1-ranjan.kumar@broadcom.com?part=5) |
| Closes | [July 24 review](https://sashiko.dev/#/patchset/2026072410250
5.115136-1-ranjan.kumar@broadcom.com?part=5) |
| Closes | [August 5 review](https://sashiko.dev/#/patchset/202608051106
34.346670-1-ranjan.kumar@broadcom.com?part=5) |
| Co-developed-by | Chandrakanth Patil
`<chandrakanth.patil@broadcom.com>` |
| Signed-off-by | Chandrakanth Patil `<chandrakanth.patil@broadcom.com>`
|
| Signed-off-by | Ranjan Kumar `<ranjan.kumar@broadcom.com>` |
| Link | [September 16 submission](https://patch.msgid.link/202609160827
05.44712-6-ranjan.kumar@broadcom.com) |
| Signed-off-by | Martin K. Petersen (Oracle) `<mkp@kernel.org>` |

**1.3 Record:** The author reports approximately 7% lower throughput on
direct-attached NVMe RAID10 with the 20–21 µs sleep. The message gives
the configuration and the earlier driver commit, but no benchmark
output, exact tested kernel release, crash trace, or count of affected
users. It separately describes DMA ordering, queue-ID validation, an
ownership recheck, and invalid-address handling. [Original performance r
eport](https://lore.kernel.org/r/20260626114109.43685-6-
ranjan.kumar@broadcom.com)

**1.4 Record:** The subject understates the correctness fixes. Two
statements in the body need qualification for this checkout. The local
invalid-ID path indexes the array and writes through it. The local
empty-ring path drops `in_use` and returns. The stalled-index and
release/reclaim defects described in the message were findings against
**v3** of the patch. I excluded both from the evidence of existing local
failures. [Local operational loop](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_fw.c:574) · [v3 review](https://lore.kern
el.org/r/20260724105000.F135F1F000E9@smtp.kernel.org)

### Phase 2 — Diff and fix quality

**2.1 Record:** `git show --numstat` reported **56 insertions and 8
deletions** across three files. The change stays inside one driver.

| File | Added/deleted | Modified code |
|---|---:|---|
| `mpi3mr.h` | +1/−1 | `MPI3MR_IRQ_POLL_SLEEP` |
| `mpi3mr_fw.c` | +49/−5 | `mpi3mr_process_admin_reply_q()`,
`mpi3mr_process_op_reply_q()`, `mpi3mr_isr_poll()` |
| `mpi3mr_os.c` | +6/−2 | `mpi3mr_process_op_reply_desc()` |

**2.2 Record:** I compared every hunk with the local function and
checked the surrounding accounting and return paths.

| Path | Before | After |
|---|---|---|
| Admin ring, first and subsequent descriptors | A matching phase bit
leads directly to payload reads. | Both successful phase checks order
payload reads with `dma_rmb()`. |
| Operational ring, first and subsequent descriptors | A phase mismatch
returns or ends the drain. A match leads directly to payload access. | A
mismatch gets one recheck while `in_use` is held. A successful check is
followed by `dma_rmb()` before consuming the payload. |
| Operational request-queue lookup | `request_queue_id - 1` indexes
`req_qinfo`, then the driver writes the request consumer index. | An
out-of-range index logs an error and skips that write. The driver
advances the reply ring and toggles phase on wrap. |
| Operational accounting | Each processed entry increments both the
returned descriptor count and the count subtracted from `pend_ios`. | An
invalid queue ID increments only the returned descriptor count. It
contributes nothing to the `pend_ios` subtraction. |
| Threaded IRQ polling | The thread requests 20–21 µs of sleep before
checking whether the queue drained. | The thread checks `pend_ios`
first. If work remains, it requests 2–20 µs. |
| Operational address reply | A failed address lookup calls `panic()`. |
The driver logs the error, clears `*reply_dma`, and exits the handler.
The caller’s existing nonzero check suppresses reposting. |

**2.3 Record:** The verified bug classes are an unchecked firmware-
derived array index, missing DMA read ordering, a host panic on a
rejected reply address, and a polling delay after the last completion.
The local request-queue allocation and `num_op_req_q` assignment support
the new bound. The kernel’s DMA documentation describes this ownership-
check-then-barrier pattern for coherent descriptors. [Queue
allocation](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_fw.c:2500)
· [DMA ordering documentation](/home/sasha/linux-
cve/Documentation/memory-barriers.txt:1927)

**2.4 Record:** The bounds check precedes the first indexed write. The
ring still advances on the error path, and the output address is cleared
before control returns to the reposting caller. Two limits remain. A
malformed operational address exits before `scsi_done()`, and the
polling loop still has no elapsed-time limit if pending work makes no
progress. The patch improves host survivability without establishing
recovery of the affected command. [Completion and exit
paths](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_os.c:3727) ·
[Submitted polling change](https://lore.kernel.org/r/20260916082705.4471
2-6-ranjan.kumar@broadcom.com)

### Phase 3 — Git history and prerequisites

**3.1 Record:** Range-limited `git blame`, commit inspection, and
release-tag ancestry checks traced the admin phase checks to
`824a156633df`, the operational index and panic to `023ab2a9b4ed`, and
the threaded poller to `463429f8dd5c`. All three first appear in the
v5.14 mainline release. The 20 µs minimum traces to `24d7071d9645`,
first in v6.12. These are introduction points for the code present in
this checkout.

**3.2 Record:** The final candidate has no `Fixes` trailer. I followed
`24d7071d9645` from the body and confirmed that v1 explicitly named it
in `Fixes`. `git merge-base --is-ancestor` confirmed it is in HEAD. Its
author reported about a 30% loss in certain tests when RT timer handling
reduced the sleep to 2 µs. That earlier result makes the local timer
check important. [Original workaround discussion](https://lore.kernel.or
g/r/20240903144729.37218-1-thenzl@redhat.com) · [Candidate v1](https://l
ore.kernel.org/r/20260626114109.43685-6-ranjan.kumar@broadcom.com)

**3.3 Record:** Path-limited file history identified two relevant
intervening fixes. `d5a68ed207f5` strengthened reply-frame bounds and
alignment validation. `31693fbbfa21` initiates recovery when a
completion cannot be associated with a SCSI command. The invalid-address
panic occurs before that command lookup. Neither intervening change
fixes the candidate’s queue-ID or panic path. [Local address
validator](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_fw.c:124) ·
[Local command lookup](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_os.c:3548)

**3.4 Record:** The author-filtered driver log shows Ranjan Kumar also
implemented queue-full tracking, invalid-completion recovery, and
shutdown handling. He is a regular driver contributor. Local
`MAINTAINERS` lists Sathya Prakash Veerichetty among the driver
maintainers and Martin K. Petersen as a SCSI subsystem maintainer.
[Driver maintainers](/home/sasha/linux-cve/MAINTAINERS:5514) · [SCSI
maintainers](/home/sasha/linux-cve/MAINTAINERS:24586)

**3.5 Record:** I checked both timer commits and the live call path.
`0c52310f2600` introduced the RT override that motivated the workaround.
`ed4fb6d7ef68`, also an ancestor of HEAD, removed that override. Here
`usleep_range_state()` computes `max - min`, and
`schedule_hrtimeout_range_clock()` passes it to the hrtimer. The local
source already supplies the queue fields, helpers, and accounting used
by the patch. No sibling series patch was needed to apply or compile it.
[Sleep-range calculation](/home/sasha/linux-
cve/kernel/time/sleep_timeout.c:362) · [Timer setup](/home/sasha/linux-
cve/kernel/time/sleep_timeout.c:210)

### Phase 4 — Mailing-list and report investigation

**4.1 Record:** `b4 dig -c 7342b9f0e306` found an exact patch-ID match
for **v5 05/10**. `b4 dig -a` conflated unrelated, similarly titled
older series. I resolved the revision history using the v5 cover letter,
the message IDs in the four `Closes` links, and the archived review
replies. They establish v1 through v5. The v5 thread retrieved by `b4
dig -m` contained the cover letter and ten patches. I found no later
revision, v5 NAK, or patch-specific stable nomination in the retrieved
material. [v5 patch](https://lore.kernel.org/r/20260916082705.44712-6-
ranjan.kumar@broadcom.com) · [v5 cover letter and revision history](http
s://lore.kernel.org/r/20260916082705.44712-1-ranjan.kumar@broadcom.com)

**4.2 Record:** `b4 dig -w` listed `linux-scsi`, Martin Petersen, Sathya
Prakash, Chandrakanth Patil, Ranjan Kumar, `vishakhavc@google.com`,
`ipylypiv@google.com`, and Sashiko. The appropriate subsystem and driver
maintainers received the submission. Petersen signed the commit. I found
no independent hardware-test endorsement in the retrieved thread.
[Original submission](https://lore.kernel.org/r/20260916082705.44712-6-
ranjan.kumar@broadcom.com)

**4.3 Record:** I checked the four Sashiko records and read their
archived review emails. The v1 review identified DMA ordering. The v2
review flagged queue-ID validation, invalid-address panic, and polling
concerns. The v3 review identified errors in the proposed retry and
invalid-descriptor handling. The v4 review flagged incorrect pending-I/O
accounting and raised separate concerns about the admin reply address
and queue unlock ordering. These are automated code-review findings. The
throughput figure comes from the author. I found no sanitizer trace,
field crash count, or independent RAID10 benchmark. [v1 review](https://
lore.kernel.org/r/20260626120254.B17191F000E9@smtp.kernel.org) · [v2 rev
iew](https://lore.kernel.org/r/20260708193030.5E7511F000E9@smtp.kernel.o
rg) · [v3 review](https://lore.kernel.org/r/20260724105000.F135F1F000E9@
smtp.kernel.org) · [v4 review](https://lore.kernel.org/r/20260805113238.
427781F00A3E@smtp.kernel.org)

**4.4 Record:** The cover letter identifies the neighboring patches as
shutdown policy, MPI headers, timestamp synchronization, NVMe page-size
handling, resource cleanup, and a driver-version update. It specifically
identifies excluding corrupt queue IDs from `pend_ios` accounting as the
v5 change to patch 5. The isolated apply and compile checks confirmed
patch 5 can stand alone here. [Series cover letter](https://lore.kernel.
org/r/20260916082705.44712-1-ranjan.kumar@broadcom.com)

**4.5 Record:** Direct lore web requests returned HTTP 403, and the
stable-list query through `b4` returned an error. I repeated the exact-
subject and `mpi3mr`/`timer slack` searches against a public-inbox
mirror. Both returned “No results found.” I found no stable-specific
technical objection or nomination in those searches. [Stable archive
search](https://lore-
kernel.gnuweeb.org/stable/?q=%22extended+IRQ+poll+sleep%22)

### Phase 5 — Code semantics and reachability

**5.1 Record:** Semcode was unavailable. I used the diff hunk headers,
`git grep`, and local function bodies to identify the four modified
functions listed in Phase 2.

**5.2 Record:** The direct callers establish the execution contexts.

| Modified function | Verified callers or registration |
|---|---|
| `mpi3mr_process_admin_reply_q()` | Primary ISR, threaded poller,
watchdog work, and task-management completion handling |
| `mpi3mr_process_op_reply_q()` | Primary ISR, threaded poller, block
multiqueue poll callback, request submission when the queue is full, and
the pending-I/O drain helper |
| `mpi3mr_isr_poll()` | Registered as the secondary IRQ handler on
non-`PREEMPT_RT` builds |
| `mpi3mr_process_op_reply_desc()` | Called by
`mpi3mr_process_op_reply_q()` |

**5.3 Record:** The queue drain reads descriptors, invokes the
descriptor handler, conditionally reposts a reply buffer, writes the
hardware consumer index, and accounts for pending I/O. The normal
operational descriptor path resolves a SCSI command and calls
`scsi_done()`. The poller drains queues, conditionally sleeps, and re-
enables the IRQ. These uses explain why ring progress, command
completion, and pending-I/O accounting must be examined separately.
[Operational drain](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_fw.c:561) · [IRQ
registration](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_fw.c:798)
· [SCSI completion](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_os.c:3734)

**5.4 Record:** I traced normal I/O from `scsi_queue_rq()` through
`scsi_dispatch_cmd()`, the host template’s `mpi3mr_qcmd()`, and
`mpi3mr_op_request_post()`. Completion returns through the IRQ handlers
or the SCSI multiqueue poll callback. Ordinary I/O on a device using
this driver therefore exercises the affected code. I found no evidence
that an unprivileged process controls the firmware reply fields. [SCSI
dispatch](/home/sasha/linux-cve/drivers/scsi/scsi_lib.c:1929) · [Driver
host template](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_os.c:5410) · [Block poll
callback](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_fw.c:653)

**5.5 Record:** The NVMe PCI completion loop uses `dma_rmb()` between
its phase test and completion processing, providing a local comparison
for the ordering fix. I also checked the sibling `mpi3mr` admin
descriptor handler. On a failed lookup it can return with a nonzero
`reply_dma` still set. The candidate’s address-clearing fix covers
operational replies only. [NVMe completion ordering](/home/sasha/linux-
cve/drivers/nvme/host/pci.c:1628) · [Admin address
handling](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_fw.c:402)

### Phase 6 — Applicability to v7.3.6

**6.1 Record:** All three files exist and matched HEAD before the check.
Direct inspection found the 20 µs constant, the sleep before the
pending-count check, the unchecked queue lookup, phase checks without
DMA barriers, and the explicit panic. [Sleep
constant](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr.h:180) ·
[Local poll loop](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_fw.c:751)

**6.2 Record:** `git apply --check --verbose` passed. The header hunk
moved by −2 lines and the OS hunk by +17 lines. I applied the patch with
zero fuzz to a temporary driver copy and compiled it against this
checkout’s prepared 7.3.6 headers, enabling the driver for that build.
Both changed translation units compiled, and Kbuild linked `mpi3mr.o`.

I also exercised the patched `mpi3mr_isr_poll()` body with simulated
normal completions. One completion produced zero sleeps. Two successive
completions produced one sleep request with arguments `(2, 20)`. Both
cases drained the queue and re-enabled the IRQ exactly once. This
verifies the polling control flow. Hardware timing, DMA behavior, and
RAID throughput were not exercised. The initial sandbox and patch-tool
attempts failed because `/tmp` had exhausted its inodes. The retries
completed using temporary workspace storage. The tracked driver sources
were unchanged.

**6.3 Record:** Path-limited history searches and direct code comparison
found no equivalent local fix. The reply-frame validator already rejects
malformed addresses, which makes the still-present operational `panic()`
particularly relevant to this tree. [Validator](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_fw.c:124) · [Caller](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_os.c:3510)

### Phase 7 — Subsystem context

**7.1 Record:** **IMPORTANT, driver-specific.** Kconfig identifies
`CONFIG_SCSI_MPI3MR` as the Broadcom MPI3 storage and RAID controller
driver and requires PCI and SCSI. The sampled local build configuration
had the driver disabled, so I enabled it for the isolated compile check.
The verdict concerns the checked-out kernel source available to users
who enable that driver. [Driver Kconfig](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/Kconfig:3)

**7.2 Record:** The latest 20 path-limited driver and SCSI history
entries show active maintenance, including fixes to reply-frame access,
sense-buffer access, PCI error recovery, and firmware-event lifetime.
Blame establishes that the specific unchecked write and panic predate
this recent work.

### Phase 8 — Impact and risk

**8.1 Record:** The completion fixes affect systems using an MPI3
controller with `CONFIG_SCSI_MPI3MR` enabled. The sleep change has
narrower scope: the dedicated poll handler is registered on
non-`PREEMPT_RT` builds, and the ISR checks `threaded_isr_poll`, which
defaults to true. The reported throughput impact is specific to the
author’s direct-attached NVMe RAID10 configuration. [Polling
switch](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_fw.c:25) · [IRQ
selection](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_fw.c:798)

**8.2 Record:** Normal I/O can activate threaded polling when the driver
requests it and work is pending. The unchecked write and panic
additionally require an invalid firmware reply field. Their production
frequency and unprivileged triggerability are unverified. [Poll
activation](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_fw.c:716) ·
[Submission-side pending count](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_fw.c:2649)

**8.3 Record:** **CRITICAL conditional failure severity.** A rejected
operational address reaches an explicit host panic. An invalid queue ID
can direct a write outside the request-queue array. Those consequences
follow from the local code. The approximately 7% throughput regression
is a separate, author-reported performance impact. [Unchecked
write](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_fw.c:591) ·
[Panic](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_os.c:3512)

**8.4 Record:** **High benefit, moderate regression risk.** The patch
removes two severe failure paths and restores a sleep range compatible
with this tree’s timers. Risk comes from changing a storage completion
hot path, adding DMA barriers, and altering poll timing. The clean build
and normal-path test reduce implementation uncertainty. CPU cost, real-
device throughput, and recovery of the individual malformed completion
remain unmeasured.

### Phase 9 — Stable decision

**9.1 Record:** The strongest evidence for backporting is the locally
verified unchecked write and panic, supported by the DMA ordering check,
timer history, clean application, and successful build. The evidence
against is the breadth of behavior changed in one hot path, the retained
unbounded polling condition, and the lack of independent hardware
testing. I did not give decision weight to a claimed local double-
decrement, a claimed existing stuck-descriptor loop, a specific field
failure rate, or an unverified 7% improvement on v7.3.6.

**9.2 Record:** I checked the six requested criteria against the local
stable rules. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:6)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS, with limited test coverage |
Verified the bounds, ordering, counter split, and error exit by
inspection. The patched driver built and the normal poll-exit test
passed. Hardware behavior remains unverified. |
| Fixes a real user-affecting bug | PASS | A rejected operational reply
address currently panics the host. The author also identifies a concrete
storage configuration with a throughput loss. |
| Important issue | PASS | Host panic and potential out-of-bounds kernel
write. |
| Small and contained | PASS on functional scope | +56/−8 in one driver.
The local document’s 100-line size guideline is a caveat: the default
diff has 125 hunk lines including context, or 88 with one context line.
|
| No new features or APIs | PASS | The changes are internal to existing
queue processing and IRQ polling. |
| Applies to this checkout | PASS | Clean `git apply --check`, zero-fuzz
application, successful compilation and object link. |

**9.3 Record:** No device-ID, hardware-quirk, device-tree, build-fix, or
documentation exception is needed. This qualifies on storage-driver
correctness.

**9.4 Record:** Backport the commit to **v7.3.6**. The locally verified
prevention of a host panic and an unchecked kernel write justifies the
change even without relying on the reported throughput percentage.

**YES**

 drivers/scsi/mpi3mr/mpi3mr.h    |  2 +-
 drivers/scsi/mpi3mr/mpi3mr_fw.c | 54 ++++++++++++++++++++++++++++++---
 drivers/scsi/mpi3mr/mpi3mr_os.c |  8 +++--
 3 files changed, 56 insertions(+), 8 deletions(-)

diff --git a/drivers/scsi/mpi3mr/mpi3mr.h b/drivers/scsi/mpi3mr/mpi3mr.h
index 29c1f137e2fe6..f4d604c36ebc6 100644
--- a/drivers/scsi/mpi3mr/mpi3mr.h
+++ b/drivers/scsi/mpi3mr/mpi3mr.h
@@ -179,7 +179,7 @@ extern atomic64_t event_counter;
 #define MPI3MR_DEFAULT_SDEV_QD	32
 
 /* Definitions for Threaded IRQ poll*/
-#define MPI3MR_IRQ_POLL_SLEEP			20
+#define MPI3MR_IRQ_POLL_SLEEP			2
 #define MPI3MR_IRQ_POLL_TRIGGER_IOCOUNT		8
 
 /* Definitions for the controller security status*/
diff --git a/drivers/scsi/mpi3mr/mpi3mr_fw.c b/drivers/scsi/mpi3mr/mpi3mr_fw.c
index 3fb2a797ed766..80603d84a8f47 100644
--- a/drivers/scsi/mpi3mr/mpi3mr_fw.c
+++ b/drivers/scsi/mpi3mr/mpi3mr_fw.c
@@ -489,6 +489,12 @@ int mpi3mr_process_admin_reply_q(struct mpi3mr_ioc *mrioc)
 		return 0;
 	}
 
+	/*
+	 * Ensure that the descriptor payload is read only after
+	 * the phase bit check is complete.
+	 */
+	dma_rmb();
+
 	do {
 		if (mrioc->unrecoverable || mrioc->io_admin_reset_sync)
 			break;
@@ -509,6 +515,13 @@ int mpi3mr_process_admin_reply_q(struct mpi3mr_ioc *mrioc)
 		if ((le16_to_cpu(reply_desc->reply_flags) &
 		    MPI3_REPLY_DESCRIPT_FLAGS_PHASE_MASK) != exp_phase)
 			break;
+
+		/*
+		 * Ensure that the descriptor payload is read only after
+		 * the phase bit check is complete.
+		 */
+		dma_rmb();
+
 		if (threshold_comps == MPI3MR_THRESHOLD_REPLY_COUNT) {
 			writel(admin_reply_ci,
 			    &mrioc->sysif_regs->admin_reply_queue_ci);
@@ -580,15 +593,33 @@ int mpi3mr_process_op_reply_q(struct mpi3mr_ioc *mrioc,
 	reply_desc = mpi3mr_get_reply_desc(op_reply_q, reply_ci);
 	if ((le16_to_cpu(reply_desc->reply_flags) &
 	    MPI3_REPLY_DESCRIPT_FLAGS_PHASE_MASK) != exp_phase) {
+		/* Recheck under in_use before releasing, to avoid a reclaim race */
+		dma_rmb();
+		if ((le16_to_cpu(reply_desc->reply_flags) &
+		    MPI3_REPLY_DESCRIPT_FLAGS_PHASE_MASK) == exp_phase)
+			goto process_desc;
 		atomic_dec(&op_reply_q->in_use);
 		return 0;
 	}
+process_desc:
+	/*
+	 * Ensure that the descriptor payload is read only after
+	 * the phase bit check is complete.
+	 */
+	dma_rmb();
 
 	do {
 		if (mrioc->unrecoverable || mrioc->io_admin_reset_sync)
 			break;
 
 		req_q_idx = le16_to_cpu(reply_desc->request_queue_id) - 1;
+
+		if (unlikely(req_q_idx >= mrioc->num_op_req_q)) {
+			ioc_err(mrioc, "Invalid request queue id %d, skipping reply\n",
+			    req_q_idx + 1);
+			goto next_reply;
+		}
+
 		op_req_q = &mrioc->req_qinfo[req_q_idx];
 
 		WRITE_ONCE(op_req_q->ci, le16_to_cpu(reply_desc->request_queue_ci));
@@ -597,8 +628,9 @@ int mpi3mr_process_op_reply_q(struct mpi3mr_ioc *mrioc,
 
 		if (reply_dma)
 			mpi3mr_repost_reply_buf(mrioc, reply_dma);
-		num_op_reply++;
 		threshold_comps++;
+next_reply:
+		num_op_reply++;
 
 		if (++reply_ci == op_reply_q->num_replies) {
 			reply_ci = 0;
@@ -608,8 +640,19 @@ int mpi3mr_process_op_reply_q(struct mpi3mr_ioc *mrioc,
 		reply_desc = mpi3mr_get_reply_desc(op_reply_q, reply_ci);
 
 		if ((le16_to_cpu(reply_desc->reply_flags) &
-		    MPI3_REPLY_DESCRIPT_FLAGS_PHASE_MASK) != exp_phase)
+		    MPI3_REPLY_DESCRIPT_FLAGS_PHASE_MASK) != exp_phase) {
+			dma_rmb();
+			if ((le16_to_cpu(reply_desc->reply_flags) &
+			    MPI3_REPLY_DESCRIPT_FLAGS_PHASE_MASK) == exp_phase)
+				goto reply_ready;
 			break;
+		}
+reply_ready:
+		/*
+		 * Ensure that the descriptor payload is read only after
+		 * the phase bit check is complete.
+		 */
+		dma_rmb();
 #ifndef CONFIG_PREEMPT_RT
 		/*
 		 * Exit completion loop to avoid CPU lockup
@@ -759,11 +802,12 @@ static irqreturn_t mpi3mr_isr_poll(int irq, void *privdata)
 			num_op_reply +=
 			    mpi3mr_process_op_reply_q(mrioc,
 				intr_info->op_reply_q);
+		if (!atomic_read(&intr_info->op_reply_q->pend_ios))
+			break;
 
-		usleep_range(MPI3MR_IRQ_POLL_SLEEP, MPI3MR_IRQ_POLL_SLEEP + 1);
+		usleep_range(MPI3MR_IRQ_POLL_SLEEP, 10 * MPI3MR_IRQ_POLL_SLEEP);
 
-	} while (atomic_read(&intr_info->op_reply_q->pend_ios) &&
-	    (num_op_reply < mrioc->max_host_ios));
+	} while (num_op_reply < mrioc->max_host_ios);
 
 	intr_info->op_reply_q->enable_irq_poll = false;
 	enable_irq(intr_info->os_irq);
diff --git a/drivers/scsi/mpi3mr/mpi3mr_os.c b/drivers/scsi/mpi3mr/mpi3mr_os.c
index 36102e12489ac..eefd7cf48dcc6 100644
--- a/drivers/scsi/mpi3mr/mpi3mr_os.c
+++ b/drivers/scsi/mpi3mr/mpi3mr_os.c
@@ -3562,8 +3562,12 @@ void mpi3mr_process_op_reply_desc(struct mpi3mr_ioc *mrioc,
 		scsi_reply = mpi3mr_get_reply_virt_addr(mrioc,
 		    *reply_dma);
 		if (!scsi_reply) {
-			panic("%s: scsi_reply is NULL, this shouldn't happen\n",
-			    mrioc->name);
+			ioc_err(mrioc, "scsi_reply is NULL, invalid reply_frame_address\n");
+			/*
+			 * Do not let the caller repost an address that
+			 * failed virt-addr lookup back to the hardware.
+			 */
+			*reply_dma = 0;
 			goto out;
 		}
 		host_tag = le16_to_cpu(scsi_reply->host_tag);
-- 
2.53.0

