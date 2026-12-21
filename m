Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873476;
	b=2SZskkj8CRjCqIYlrzX5hMGXcn7ceBYg1Kyh9e8myOX8nHeTlzt9Kij52qK1zbE5YyqT
	 C6x72CZjL9UqInOR0rPiWN9uRaPYwG3KBubrGyRj8rnXHqAYCsJaio/BukEomRSuo3jGk
	 lkepVULUK7ktHBtVzGLaOXK6JkYITXDu1831SEWMI7X2sg5UOVE0ek1FPGzL4wWhn3DG2
	 aMRHJ3F+skuMnyH06iGdur1smhRSkkqtkAPekvEZwvByVMW/HHY7EE5P53xwOhQ15HLKm
	 g9G8XPTYE+atSbekWw8+VQrL3Co+KQy1rgEeVpRNPQ6s/oWwOPDWq1qt38lSWF0+2yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873476;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=9zKLZbrS0HT51QHed1EeYvIkyGdhRMdo/XqZH/O+bEk=;
	b=CVFa/h2RkygObccRbhE2s46TxzYs+WszbNSGIDbtxGecHu+MR1yTo5pWTDB6uxKHigSP
	 gnlsiSHfyzJSifZTk1ARdpzDkQKvKVQ/V8n2BZisOgpEVY4fBANGd+AkYA3gyDL0m5LIk
	 qIUzl/MDJhEKW+J6OMmamvAL4iencaeM+/mDbjHjMmkLuU7d9cYDR3USX08HpGfbyHlpd
	 rwrfWa2TaBXzoR/5u9PywRF+rNoTGPLJwn4EHVpInl6qgGZbQV5u/wivYhAbQgLfzbEXu
	 5n42pk09KXzn1JHcApji1RoLrjOBbR10Gdsm8z8T2eQ3c+Z6lxrMwivO+lqd/qKp+Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaM+4tS6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6720260839F8;
	Mon, 21 Dec 2026 17:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaM+4tS6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CC1A1F008B5;
	Mon, 21 Dec 2026 17:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873476;
	bh=9zKLZbrS0HT51QHed1EeYvIkyGdhRMdo/XqZH/O+bEk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aaM+4tS61hxNxMc5PCJOnmEtWfOkap6MEhanCdoVvVVpOJ7oI2d/iROuzXntL78b3
	 Baf6T8LuTxxLAO4M5phiySUEGERfKOMcv28KPQPmKZTn3K8f8GqBKCcgGostIOHSl3
	 E1QjEbo3tFj05p9aSDn3Q5WGtEG/tSEMBfDm9zdH7/cIfX1+RM9RIGIK/LsTHQE18J
	 vmN6oQnqfKyH24SsvCJiJxQ00JbbxKoJoDvrNZ/C5t6oJcM9KqFlEoWQGXx3zgzyKr
	 huSOAOdbFPF1VIDda8QUhxr4bkvjCGOxeogI2levuDzZJgLWDPgi+lkr0hw1qihOjk
	 nP8WDKLk0/sSw==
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
Subject: [PATCH AUTOSEL 7.3-6.1] scsi: mpi3mr: Fix NVMe page size caching for non-operational devices
Date: Mon, 21 Dec 2026 11:51:04 -0500
Message-ID: <20261221171316.1184659-149-sashal@kernel.org>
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

[ Upstream commit fb8b6139770a5dee8ace9e605b5c3d11861506c8 ]

For NVMe devices in an error state, the cached PCIe page size remains
unset. This causes management IOCTL validation to fail, preventing requests
from reaching firmware and returning incorrect errors to
userspace. Populate the page size attribute irrespective of device access
status so firmware can process IOCTLs and report appropriate errors.

Additionally, harden the device initialization path against invalid
firmware data for non-operational devices:

 1. Add bounds checking for page_size, falling back to 4096 bytes (shift
    exponent 12) to prevent undefined shift behavior and kernel panics.
    The minimum valid NVMe page size shift is 12 and maximum is 27.

 2. Initialize reset_to and abort_to timeouts with default values to
    prevent IOCTLs from failing instantly. To avoid race conditions where
    concurrent readers might observe these default timeouts before they are
    updated with firmware values, use local variables to compute the final
    values before writing them to the device structure.

 3. Read the firmware-provided page size once into a local variable before
    validating and using it, since it lives in memory the device can also
    write to. Using it directly in both the check and the assignment
    allowed the two to observe different values.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260626114109.43685-1-ranjan.kumar@broadcom.com?part=4
Closes: https://sashiko.dev/#/patchset/20260708183305.244485-1-ranjan.kumar@broadcom.com?part=4
Closes: https://sashiko.dev/#/patchset/20260724102505.115136-1-ranjan.kumar@broadcom.com?part=4
Closes: https://sashiko.dev/#/patchset/20260805110634.346670-1-ranjan.kumar@broadcom.com?part=4
Co-developed-by: Chandrakanth Patil <chandrakanth.patil@broadcom.com>
Signed-off-by: Chandrakanth Patil <chandrakanth.patil@broadcom.com>
Signed-off-by: Ranjan Kumar <ranjan.kumar@broadcom.com>
Link: https://patch.msgid.link/20260916082705.44712-5-ranjan.kumar@broadcom.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `fb8b6139770a` to the checked-out **Linux
v7.3.6** tree (`1a0388846138`). The strongest reason is error recovery.
A newly discovered PCIe target in an error state can retain a zero task-
management timeout. The driver uses that value for its completion wait
and can reset the controller before the target has had time to respond.
The patch also bounds a firmware value used in two kernel shifts. It
applies cleanly, the patched driver compiles, and an isolated test
passed all 16,777,216 cache-value cases exercised.

### Phase 1 — Commit message

- **1.1 Record:** `scsi: mpi3mr:` · `Fix` · Cache the NVMe page size
  correctly for non-operational devices.
- **1.2 Record:** `Reported-by: Sashiko <sashiko-bot@kernel.org>`. Four
  `Closes:` trailers identify automated reviews of successive revisions.
  [June 26 report](https://sashiko.dev/#/patchset/20260626114109.43685-
  1-ranjan.kumar@broadcom.com?part=4) · [July 8 report](https://sashiko.
  dev/#/patchset/20260708183305.244485-1-
  ranjan.kumar@broadcom.com?part=4) · [July 24 report](https://sashiko.d
  ev/#/patchset/20260724102505.115136-1-
  ranjan.kumar@broadcom.com?part=4) · [August 5 report](https://sashiko.
  dev/#/patchset/20260805110634.346670-1-
  ranjan.kumar@broadcom.com?part=4)
- **1.2 Record, remaining trailers:** `Co-developed-by:` and `Signed-
  off-by:` Chandrakanth Patil `<chandrakanth.patil@broadcom.com>`.
  Additional `Signed-off-by:` trailers name Ranjan Kumar
  `<ranjan.kumar@broadcom.com>` and Martin K. Petersen (Oracle)
  `<mkp@kernel.org>`. The sole `Link:` identifies the submission. No
  `Fixes:`, `Tested-by:`, `Reviewed-by:`, `Acked-by:`, or stable `Cc:`
  appears. [Original submission](https://patch.msgid.link/20260916082705
  .44712-5-ranjan.kumar@broadcom.com)
- **1.3 Record:** The author reports premature management IOCTL failure,
  invalid shifts, and immediate timeouts. One detail matters for this
  tree. The error-state branch **writes exponent 12**, so it can cache
  the wrong page size, but that assignment cannot itself trigger the PRP
  builder’s zero-size check. The operational branch accepts the firmware
  byte unchecked. The message gives no affected release, crash trace, or
  hardware reproduction. [Local cache assignments](/home/sasha/linux-
  cve/drivers/scsi/mpi3mr/mpi3mr_os.c:1373) · [PRP
  validation](/home/sasha/linux-
  cve/drivers/scsi/mpi3mr/mpi3mr_app.c:2079)
- **1.4 Record:** This is an explicit bug fix. The timeout correction
  has independent stable value even with the discrepancy in the page-
  size description.

### Phase 2 — Diff

- **2.1 Record:** `mpi3mr.h` adds one line. `mpi3mr_os.c` adds 16 and
  removes eight. Total **+17/−8**, confined to one driver and one
  function, `mpi3mr_update_tgtdev()`.
- **2.2 Record:** The header adds the maximum exponent, 27. The PCIe
  branch takes one `READ_ONCE()` sample for validation and assignment,
  accepts 12–27 for either access status, and otherwise uses 12. Both
  timeouts start at 60 seconds. For an operational target, each becomes
  the greater of 60 and its firmware value. The function then writes
  each final value once. The existing maximum-transfer-size policy is
  preserved.
- **2.3 Record:** Three defects are visible in the old code. An error-
  state target loses a valid non-default page size. An operational
  target can supply an out-of-range shift count. A newly allocated
  error-state target can retain zero reset and abort timeouts because
  allocation zeroes the structure and that branch skips both
  assignments. [Target allocation](/home/sasha/linux-
  cve/drivers/scsi/mpi3mr/mpi3mr_os.c:676) · [PCIe
  initialization](/home/sasha/linux-
  cve/drivers/scsi/mpi3mr/mpi3mr_os.c:1363)
- **2.4 Record:** The bounds agree with the kernel’s four-bit NVMe page-
  size encoding and base exponent of 12. The change adds no lock,
  allocation, or ABI. One behavior change merits attention: when a
  previously operational target enters an error state, a cached timeout
  above 60 seconds becomes 60 seconds. [NVMe capability
  fields](/home/sasha/linux-cve/include/linux/nvme.h:170) · [NVMe
  exponent calculation](/home/sasha/linux-
  cve/drivers/nvme/host/core.c:2792)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the fixed exponent, unchecked
  firmware assignment, and status-gated timeout writes to
  `8e653455547a`, “Add support for PCIe device event handling.” It first
  appeared in **v5.14**. `4f08b9637f63` subsequently introduced the
  60-second minimum inside the successful-status branch. The PRP
  consumer dates to `7dbd0dd8cde3`, first present in **v5.19**. All
  three are ancestors of local `HEAD`.
- **3.2 Record:** There is no `Fixes:` target. The introducing commits
  above were identified from the affected lines and checked by ancestry.
- **3.3 Record:** Recent local history includes target-refresh lifetime
  fix `139f57343b3d` and event-data bounds fix `08224d19be87`. The
  candidate was patch 4 of 10. The preceding patches concern shutdown,
  MPI header updates, and timestamp synchronization.
- **3.4 Record:** Ranjan Kumar is a regular contributor to this driver.
  The local author history includes controller reset handling, queue-
  full tracking, and firmware fault reporting. The driver’s maintainer
  entry lists Sathya Prakash Veerichetty, Kashyap Desai, Sumit Saxena,
  and Sreekanth Reddy. [Maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:5514)
- **3.5 Record:** No companion patch is required. The fields, timeout
  constant, and read primitive are available locally. Applying and
  compiling patch 4 alone verified that conclusion. A function-name
  history search also found `62e528b80d6b`, which changes a SCSI-host
  guard elsewhere in the function.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig -c fb8b6139770a` matched **v5 04/10** by exact
  patch ID. Its `-a` search mixed in unrelated older series with similar
  subjects, so I verified v1 through v5 against the dated thread mboxes.
  The patch-specific feedback progressed from unchecked shifts in v1, to
  zero timeouts in v2, to intermediate timeout writes and an
  insufficient lower bound in v3, to a double fetch in v4. The committed
  v5 addresses all four reviews. It was the latest revision found. The
  retrieved v5 thread contained no NAK or stable nomination. [v5
  patch](https://lore.kernel.org/linux-
  scsi/20260916082705.44712-5-ranjan.kumar@broadcom.com/) · [Series
  revision history](https://lore.kernel.org/linux-
  scsi/20260916082705.44712-1-ranjan.kumar@broadcom.com/)
- **4.2 Record:** `b4 dig -w` identified `linux-scsi`, SCSI maintainer
  Martin Petersen, MPI3 maintainer Sathya Prakash, Chandrakanth Patil,
  Ranjan Kumar, `vishakhavc@google.com`, `ipylypiv@google.com`, and
  Sashiko. Petersen signed off the commit. The recipient list
  establishes who received it, while the four Sashiko replies document
  the substantive review.
- **4.3 Record:** Sashiko reported a possible divide-by-zero panic and
  unnecessary controller reset during code review. The four links
  concern revisions of the same patch. They establish neither four
  affected users nor a hardware incident. I found no field-failure
  count. [Page-size review](https://lore.kernel.org/linux-
  scsi/20260626120727.3CD5B1F000E9@smtp.kernel.org/) · [Timeout
  review](https://lore.kernel.org/linux-
  scsi/20260708191824.5C5AC1F00A3A@smtp.kernel.org/)
- **4.4 Record:** The cover letter identifies the other nine patches and
  records patch 4’s revisions separately. Its position in the series
  introduces no build or application dependency. [Cover
  letter](https://lore.kernel.org/linux-
  scsi/20260916082705.44712-1-ranjan.kumar@broadcom.com/)
- **4.5 Record:** No stable-specific discussion was found. Direct lore
  stable searches returned HTTP 403, and a secondary stable-list archive
  returned no title match. Stable-list history therefore remains
  incomplete and carries no weight in the verdict.

### Phase 5 — Code semantics

- **5.1 Record:** `mpi3mr_update_tgtdev()` is the only modified
  function. Only its PCIe device-form branch changes.
- **5.2 Record:** There are three local call sites in two functions.
  `mpi3mr_create_tgtdev()` updates either an existing target or a new
  target during the device-added event top half.
  `mpi3mr_devinfochg_evt_bh()` updates an existing target from the
  firmware-event worker. The add path reads the firmware reply directly.
  The information-change worker reads copied event data. [Creation
  paths](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_os.c:2346) ·
  [Change-event path](/home/sasha/linux-
  cve/drivers/scsi/mpi3mr/mpi3mr_os.c:1550) · [Event-data
  copy](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_os.c:3279)
- **5.3 Record:** The changed block computes and stores target
  attributes. Downstream, `mpi3mr_configure_nvme_dev()` shifts by `pgsz`
  for the queue boundary mask. `mpi3mr_build_nvme_prp()` shifts by it
  for page sizing, checks the result against the driver’s 8 KiB IOCTL
  segment size, and uses it for alignment and PRP entries. A PRP
  construction failure becomes `-ENOMEM` before firmware submission.
  **Even after the fix, a page larger than 8 KiB fails that existing PRP
  limit.** [Queue limits](/home/sasha/linux-
  cve/drivers/scsi/mpi3mr/mpi3mr_os.c:1037) · [PRP size
  checks](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_app.c:2087) ·
  [BSG error mapping](/home/sasha/linux-
  cve/drivers/scsi/mpi3mr/mpi3mr_app.c:2705)
- **5.4 Record:** A management `SG_IO` request reaches
  `mpi3mr_bsg_request()` → `mpi3mr_bsg_process_mpt_cmds()` → the PRP
  builder for PRP-formatted NVMe requests. Transport BSG requires
  `CAP_SYS_RAWIO`. Separately, SCSI error handlers and BSG timeout
  recovery call `mpi3mr_issue_tm()`. That function posts the task-
  management request, waits `timeout * HZ`, and can call
  `mpi3mr_soft_reset_handler()` if completion is still pending. This
  verifies the consequence of a zero cached timeout. The original BSG
  command has its own timeout. [BSG permission check](/home/sasha/linux-
  cve/block/bsg-lib.c:43) · [BSG recovery](/home/sasha/linux-
  cve/drivers/scsi/mpi3mr/mpi3mr_app.c:2822) · [Task-management wait and
  reset](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_os.c:4115)
- **5.5 Record:** The sibling virtual-disk branch already floors both
  timeouts at the internal command timeout. The NVMe queue-limit
  consumer substitutes exponent 12 for zero, but has no upper-bound
  check. Validating the cached value protects both shift consumers.
  [Virtual-disk initialization](/home/sasha/linux-
  cve/drivers/scsi/mpi3mr/mpi3mr_os.c:1420)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`; the Makefile
  independently reports 7.3.6. Both original defects are present in the
  checked-out source. [Local Makefile](/home/sasha/linux-cve/Makefile:2)
- **6.2 Record:** `git apply --check --verbose` accepted both hunks, at
  offsets −1 and +14. No edit was needed. A temporary patched copy built
  successfully as the combined `mpi3mr.o` against the checkout’s
  prepared kernel headers.
- **6.3 Record:** The local source still has the original assignments.
  Path-limited history searches found no equivalent page-size or timeout
  fix. The driver files matched `HEAD` before and after verification.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT, driver-specific.** `CONFIG_SCSI_MPI3MR`
  selects the Broadcom MPI3 storage/RAID controller driver and depends
  on PCI and SCSI. The checkout’s saved `.config` disables it. The
  compile check explicitly enabled it as a module for the temporary
  build. [Driver Kconfig](/home/sasha/linux-
  cve/drivers/scsi/mpi3mr/Kconfig:3)
- **7.2 Record:** The last 20 driver commits show active maintenance
  across PCI recovery, firmware events, BSG, and target-device lifetime.
  Blame establishes that the assignments at issue predate that recent
  activity.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected systems use the MPI3 driver with PCIe
  targets. The page-size impact concerns NVMe queue configuration and
  PRP passthrough. The timeout correction applies to PCIe task
  management.
- **8.2 Record:** A new target discovered with non-success access status
  can start with zero timeouts. An error-state target reporting a valid
  non-default page size gets the wrong cached geometry. An operational
  target supplying a malformed exponent reaches unchecked shift
  consumers. Discovery and recovery are kernel-driven. Direct BSG access
  requires `CAP_SYS_RAWIO`. Trigger frequency in deployed systems is
  unverified.
- **8.3 Record:** **HIGH** for a premature controller reset during
  recovery. The local code also establishes undefined shift behavior for
  an oversized exponent. A kernel panic was raised in review but was not
  observed in this investigation. The recommendation does not depend on
  a panic.
- **8.4 Record:** **High benefit for affected systems, low regression
  risk.** Valid operational values retain their existing behavior. The
  principal trade-offs are the 60-second fallback on an error-state
  refresh and enforcement of the existing PRP limit using the actual
  reported geometry.

### Phase 9 — Synthesis

- **9.1 Record:** The case for backporting rests on the reachable zero-
  timeout reset path, two consumers of an unchecked shift count, clean
  application, and successful focused testing. The caveats are the
  inaccurate “unset” description, the 8 KiB PRP limit, and the lack of
  hardware testing or field-incidence data.
- **9.2 Record:** The six requested criteria are assessed below.

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Patched driver compiled. An
isolated test of the extracted assignment block passed 16,777,216 cases
covering every byte value for page size and access status, with paired
timeout inputs spanning 0–255. |
| Fixes a real user-affecting bug | **PASS** | The driver can use a
zero-second completion wait and can construct PRPs with incorrect page
geometry. |
| Important issue | **PASS** | A still-pending task-management request
can escalate to a controller reset. |
| Small and contained | **PASS** | +17/−8 in one driver, one function,
and one private constant. |
| No new feature or API | **PASS** | The change corrects cached
attributes used by existing interfaces. |
| Applies to the local tree | **PASS** | Both hunks applied without
edits, and the patched driver object linked. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  driver correctness and recovery fix.
- **9.4 Record:** Backport the candidate as written to the checked-out
  tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the checkout and candidate using `git rev-parse`, `git
describe`, the Makefile, and a path-limited subject search. Read the
complete commit with `git show`. The matching project directory had no
memory subdirectory. Initial sandbox launches exhausted `/tmp` inodes,
so the checks were rerun successfully outside that launcher. |
| 2 | Read both hunks and `git show --numstat`. Checked the driver’s
constants, field types, timeout policy, and the NVMe capability encoding
against local headers. |
| 3 | Ran range-limited blame on the header, writer, and PRP reader.
Checked release boundaries and local ancestry with `git merge-base --is-
ancestor`. Inspected the recent file, subsystem, author, and function
histories and the maintainer entries. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. Cross-checked the noisy revision
search against five thread mboxes, the v5 cover letter, four patch-
specific review replies, and the four linked Sashiko records. Direct web
and initial thread requests failed for some URLs; list-specific mboxes
supplied the discussions. A later Sashiko lookup was rate-limited.
Stable archive results are qualified in 4.5. |
| 5 | Semcode was unavailable. Searched local symbols and read the event
dispatch, allocation, handle lookup, queue configuration, PRP builder,
BSG registration and permission gate, SCSI error handlers, completion
wait, and controller-reset branch. |
| 6 | Compared the working driver against `HEAD`, checked both hunks,
searched for equivalent fixes, and built `mpi3mr.o` from a temporary
patched copy. The first temporary patch attempt hit `/tmp` inode
exhaustion. The retry used a workspace temporary directory and
succeeded. |
| 7 | Read driver Kconfig, Makefile, saved configuration, `MAINTAINERS`,
and the last 20 driver commits. |
| 8 | Checked severity and privilege against the local call paths. Ran
the isolated cache-value test successfully. **Unverified:** physical-
controller behavior, an observed panic, field frequency, and the number
of affected users. |
| 9 | Compared the findings with the checkout’s stable rules and the six
requested criteria. Confirmed the tracked driver files still matched
`HEAD` after testing. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:6) |

**YES**

 drivers/scsi/mpi3mr/mpi3mr.h    |  1 +
 drivers/scsi/mpi3mr/mpi3mr_os.c | 24 ++++++++++++++++--------
 2 files changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/scsi/mpi3mr/mpi3mr.h b/drivers/scsi/mpi3mr/mpi3mr.h
index eb8ec5fa1a41a..5207378ef0d56 100644
--- a/drivers/scsi/mpi3mr/mpi3mr.h
+++ b/drivers/scsi/mpi3mr/mpi3mr.h
@@ -169,6 +169,7 @@ extern atomic64_t event_counter;
 
 #define MPI3MR_DEFAULT_MDTS	(128 * 1024)
 #define MPI3MR_DEFAULT_PGSZEXP         (12)
+#define MPI3MR_MAX_PGSZEXP             (27)
 
 /* Command retry count definitions */
 #define MPI3MR_DEV_RMHS_RETRY_COUNT 3
diff --git a/drivers/scsi/mpi3mr/mpi3mr_os.c b/drivers/scsi/mpi3mr/mpi3mr_os.c
index 991e29a8d382f..b2bcf27b83cb7 100644
--- a/drivers/scsi/mpi3mr/mpi3mr_os.c
+++ b/drivers/scsi/mpi3mr/mpi3mr_os.c
@@ -1364,24 +1364,32 @@ static void mpi3mr_update_tgtdev(struct mpi3mr_ioc *mrioc,
 		struct mpi3_device0_pcie_format *pcieinf =
 		    &dev_pg0->device_specific.pcie_format;
 		u16 dev_info = le16_to_cpu(pcieinf->device_info);
+		u8 pgsz = MPI3MR_DEFAULT_PGSZEXP;
+		u8 reset_to = MPI3MR_INTADMCMD_TIMEOUT;
+		u8 abort_to = MPI3MR_INTADMCMD_TIMEOUT;
+		u8 fw_pgsz = READ_ONCE(pcieinf->page_size);
 
 		tgtdev->dev_spec.pcie_inf.dev_info = dev_info;
 		tgtdev->dev_spec.pcie_inf.capb =
 		    le32_to_cpu(pcieinf->capabilities);
 		tgtdev->dev_spec.pcie_inf.mdts = MPI3MR_DEFAULT_MDTS;
-		/* 2^12 = 4096 */
-		tgtdev->dev_spec.pcie_inf.pgsz = 12;
+		/* Validate firmware page size to prevent undefined shift behavior */
+		if (fw_pgsz >= MPI3MR_DEFAULT_PGSZEXP && fw_pgsz <= MPI3MR_MAX_PGSZEXP)
+			pgsz = fw_pgsz;
+
 		if (dev_pg0->access_status == MPI3_DEVICE0_ASTATUS_NO_ERRORS) {
 			tgtdev->dev_spec.pcie_inf.mdts =
 			    le32_to_cpu(pcieinf->maximum_data_transfer_size);
-			tgtdev->dev_spec.pcie_inf.pgsz = pcieinf->page_size;
-			tgtdev->dev_spec.pcie_inf.reset_to =
-			    max_t(u8, pcieinf->controller_reset_to,
-			     MPI3MR_INTADMCMD_TIMEOUT);
-			tgtdev->dev_spec.pcie_inf.abort_to =
-			    max_t(u8, pcieinf->nvme_abort_to,
+			reset_to = max_t(u8, pcieinf->controller_reset_to,
+			    MPI3MR_INTADMCMD_TIMEOUT);
+			abort_to = max_t(u8, pcieinf->nvme_abort_to,
 			    MPI3MR_INTADMCMD_TIMEOUT);
 		}
+
+		tgtdev->dev_spec.pcie_inf.pgsz = pgsz;
+		tgtdev->dev_spec.pcie_inf.reset_to = reset_to;
+		tgtdev->dev_spec.pcie_inf.abort_to = abort_to;
+
 		if (tgtdev->dev_spec.pcie_inf.mdts > (1024 * 1024))
 			tgtdev->dev_spec.pcie_inf.mdts = (1024 * 1024);
 		if (((dev_info & MPI3_DEVICE0_PCIE_DEVICE_INFO_TYPE_MASK) !=
-- 
2.53.0

