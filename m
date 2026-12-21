Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874245;
	b=0da6xehEqlssGsDHeTp2q9JO2v6Yk41VFOP1VEiO5d6fvFQNXaf1wxiL6GKmGB+VzID4
	 eyByT/DJU28TosIjTE8uzmZzzeafqvGgMeVqm/Av75t3KB4G6z33dDpEYTeP+w7+wMo92
	 Fidil59F7f/0Lxgc21+qvIBFq2znQdzfXFpskV3FdtwspHG27C1Wtdg0DV8vP+92v4Dvp
	 RLXfs2Man/uqduIOh0vlFxZPOuBUgmwY2CeIEzNV3YfxxXOEmDjxwqTH4oLgWcGQx15Bc
	 9UlFEQwH2wZ5dsIcMuP++tegcQQflfKuMkbkP1gxVd1HNNa16RnH+rbLs/FJJxUPdtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874245;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=3FGm6x8lu8vHei+3VTkidhIB+7GYiD3V8bpq7Ij8vZ8=;
	b=XHhCbeavOJLZgoiaDjgVn+hKaVNDZY/HgrD3R75Kdg6xUGHWt8eT9/9JwnUPDvaYEpgi
	 4TSMDBqZCZ7YDezEFQRiln9iMhLHHU9TePNwcgjXFtJBn7M4VuYfa5h59W7DqbCTyrfgH
	 tNMb0xf8eoPgGNy3lJS7t/8cmoG1wSR+J1974yxmXnliLGN5nAZmdnOrLSapj71nKxhA3
	 xuMFNG4S2YGL1TQmP8NBM9n3W/lDIvTqbAh8qUskZJsZhCiyK1OovcvtlrdqKS4q19RyB
	 ZP6JejhL9LzaT8YXXSnLF/FDOkGCsiIVGYUS+XNdKostik1zbzyzFWXR68nPtxDknrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gENG5vSf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52716607A09F;
	Mon, 21 Dec 2026 17:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gENG5vSf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29CE11F000DE;
	Mon, 21 Dec 2026 17:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874244;
	bh=3FGm6x8lu8vHei+3VTkidhIB+7GYiD3V8bpq7Ij8vZ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gENG5vSf0J2hZt6mU3X2r/bUc8ONfBY7X5U/xK8lK19PI6L0/eXni5Qp/v5qwkEDK
	 BGwIuWw2XwX+Yg25t/UANz6mrG8uWOImg/1Y/4HHR9A3l5IXGpiDYJ3IfiqwakeSVz
	 xYofpikHuP7E5I95+GsQpm0NCGVatfu+ruT6AWaAfr8T+oxgmGR/FgY7H2ZM1riUGf
	 rX05TustH6h0zgwnnfqD/M0F9a7ixYiJT5bl5OCn1couiUJ+Xils6xkBFHEwajraHs
	 uK4HJu3WrYIELwE1Xqqgqen9xvyv8+fwQ+GNxmI4kZDKuJQA+C0LauAsHYYVzdTGlg
	 nF9yRGso7xq/A==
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
Subject: [PATCH AUTOSEL 7.3] scsi: mpi3mr: Skip device shutdown during unload per controller configuration
Date: Mon, 21 Dec 2026 11:57:54 -0500
Message-ID: <20261221171316.1184659-559-sashal@kernel.org>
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

[ Upstream commit ab21857b2715ec3c7f53d16c9449370fbdebfc37 ]

The controller may be configured through Driver Page 1 to suppress device
shutdown requests during driver unload. Cache this setting and skip the
device shutdown request during IOC shutdown when unloading the driver.

Additionally, ensure the driver_pg1 fields are properly converted from
little-endian to CPU endianness using le32_to_cpu() and le16_to_cpu()
before evaluating the shutdown disable flag and allocating diag buffers.
This prevents failures and massive memory allocation errors on big-endian
architectures.

Also harden the diagnostic buffer allocation retry loops against invalid
firmware-provided decrement sizes. The trace buffer loop already guarded
against a zero or oversized decrement size (infinite loop or unsigned
underflow). The firmware buffer loop had the same gap and now carries the
same guard.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260626114109.43685-1-ranjan.kumar@broadcom.com?part=1
Closes: https://sashiko.dev/#/patchset/20260708183305.244485-1-ranjan.kumar@broadcom.com?part=1
Closes: https://sashiko.dev/#/patchset/20260724102505.115136-1-ranjan.kumar@broadcom.com?part=1
Co-developed-by: Chandrakanth Patil <chandrakanth.patil@broadcom.com>
Signed-off-by: Chandrakanth Patil <chandrakanth.patil@broadcom.com>
Signed-off-by: Ranjan Kumar <ranjan.kumar@broadcom.com>
Link: https://patch.msgid.link/20260916082705.44712-2-ranjan.kumar@broadcom.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `ab21857b2715` to the checked-out v7.3.6 tree.** The
strongest reason is a controller-probe hang. Both diagnostic-buffer
retry loops in this tree can repeat indefinitely after a persistent
allocation failure with a zero decrement. Both can also wrap an unsigned
size when the decrement exceeds the remaining size. The patch fixes
those defects, corrects big-endian buffer sizing, and honors an existing
firmware setting during driver removal. It applies cleanly, and the
patched driver object builds.

For submission, I would split the diagnostic-buffer changes from the
unload-policy changes. With standard three-line diff context, the two
parts are 69 and 91 lines. The combined patch is 160 lines, over the
local stable rules’ 100-line limit. Neither part needs the rest of the
upstream series.

## Phase 1 — Commit message

| Step | Record: finding |
|---|---|
| 1.1 | **`scsi: mpi3mr:` · `Skip`.** The subject describes suppressing
the device-shutdown request during unload when the controller requests
that behavior. |
| 1.2 | `Reported-by: Sashiko <sashiko-bot@kernel.org>`. Three `Closes:`
trailers identify the [v1 report](https://sashiko.dev/#/patchset/2026062
6114109.43685-1-ranjan.kumar@broadcom.com?part=1), [v2 report](https://s
ashiko.dev/#/patchset/20260708183305.244485-1-
ranjan.kumar@broadcom.com?part=1), and [v3 report](https://sashiko.dev/#
/patchset/20260724102505.115136-1-ranjan.kumar@broadcom.com?part=1).
`Co-developed-by:` and `Signed-off-by:` Chandrakanth Patil
`<chandrakanth.patil@broadcom.com>`. Additional `Signed-off-by:`
trailers name Ranjan Kumar `<ranjan.kumar@broadcom.com>` and Martin K.
Petersen (Oracle) `<mkp@kernel.org>`. The `Link:` trailer identifies the
[v5 submission](https://patch.msgid.link/20260916082705.44712-2-
ranjan.kumar@broadcom.com). There are no `Fixes:`, `Tested-by:`,
`Reviewed-by:`, `Acked-by:`, or stable `Cc:` trailers. |
| 1.3 | The body describes an ignored controller setting, incorrect
allocation sizes on big-endian CPUs, and invalid retry arithmetic. It
gives no affected release, field reproduction, or crash trace. One
sentence is misleading: it says the trace loop already had a guard. Both
the candidate’s parent and local v7.3.6 lack that guard. The diff adds
both guards. |
| 1.4 | The subject understates the stable value. A storage-controller
probe that can stop making progress is a substantive fix independent of
the unload behavior. |

## Phase 2 — Diff analysis

| Step | Record: finding |
|---|---|
| 2.1 | All changes are under `drivers/scsi/mpi3mr/`. `mpi3mr.h`
**+3/−0**, `mpi3mr_app.c` **+27/−17**, `mpi3mr_fw.c` **+26/−9**,
`mpi3mr_os.c` **+2/−0**. Total **+58/−26** across one private structure
and six functions, counting the renamed helper once. |
| 2.2 | **Structure and removal:** two per-controller booleans record
removal and the firmware preference. `mpi3mr_remove()` sets the removal
flag. **Allocator success path:** six raw Page 1 values now pass through
`le16_to_cpu()` before size calculations and logging. **Trace failure:**
an invalid decrement advances to the firmware buffer. **Firmware-buffer
failure:** an invalid decrement ends retries. **Page reader:** the
former timestamp helper also decodes the `__le32` flags and defaults to
sending the request if reading fails. **Init and reinit:** both call the
renamed helper. **Shutdown:** normal IOC shutdown is still requested.
The driver adds the device-request bit unless both booleans are set. The
fault-retry path reuses that same action. |
| 2.3 | The allocation defects are endian and arithmetic errors. With a
zero decrement, the retry has the same size and eligibility conditions.
With an oversized decrement, unsigned subtraction wraps. The new guards
admit only strictly decreasing, non-wrapping retries. The unload change
corrects the driver’s unconditional addition of the device-request bit.
|
| 2.4 | The guards preserve ordinary smaller-size retries, and an
unavailable trace buffer does not prevent trying the firmware buffer.
The existing posting loop skips unallocated buffers. One hardware
qualification remains: shutdown ORs the action into a register readback.
Omitting the bit does not clear a bit already set in that readback. I
could verify the register operation, but not a controller retaining that
bit after reset. [Local allocator and posting code](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_app.c:121) · [Local shutdown and retry
code](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_fw.c:5093) |

## Phase 3 — Git history

| Step | Record: finding |
|---|---|
| 3.1 | Blame traces all six raw size reads and both subtractions to
`fc4444941140`, first present in v6.11. Unconditional device shutdown
goes back to base driver `824a156633df` in v5.14. The disable flag
became available in header update `d0654335d900`, first present in v7.0.
`02ff1d2bcf2d` later factored the shutdown bits into a reusable action.
|
| 3.2 | There is no `Fixes:` target to follow. Ancestry checks
independently confirmed the allocator introduction, disable-flag
definition, and shutdown-retry change are all in this checkout. |
| 3.3 | `8c6b808c8c2a` added allocation-order checks and `339a7b32a371`
added segmented trace buffers. Neither validates the decrement. The
candidate is patch 1 of 10. Header revision 41 and the timestamp
enhancement follow it. |
| 3.4 | Ranjan Kumar wrote the original diagnostic-buffer allocator and
the later shutdown-retry change. His path-limited history shows repeated
driver contributions. The local `MAINTAINERS` entry lists him as neither
of the SCSI subsystem maintainers nor one of the four MPI3 driver
maintainers. Martin K. Petersen is a listed SCSI maintainer and signed
the commit. |
| 3.5 | The flag definition, Page 1 reader, endian helpers, and retry
paths needed by the candidate exist locally. The patch builds
independently of patches 2–10. |

## Phase 4 — Mailing list and reports

| Step | Record: finding |
|---|---|
| 4.1 | `b4 dig` matched the commit to **v5 01/10** by patch ID. I
verified v1 through v5 against their individual messages because `b4 dig
-a` also grouped unrelated older series. V4 and v5 have identical patch
IDs for this patch. I found no NAK or stable nomination in the examined
patch replies. [V5 submission](https://patch.msgid.link/20260916082705.4
4712-2-ranjan.kumar@broadcom.com) |
| 4.2 | `b4 dig -w` identified `linux-scsi`, Martin Petersen, listed
MPI3 maintainer Sathya Prakash, Chandrakanth Patil, the Google
recipients `vishakhavc` and `ipylypiv`, Ranjan Kumar, and Sashiko. The
recipient list establishes who received it. Petersen’s sign-off
independently establishes maintainer involvement. |
| 4.3 | Sashiko flagged the 32-bit flag conversion in v1, the existing
16-bit size bugs in v2, and the missed trace minimum plus unsafe retry
arithmetic in v3. V4 review also identified separate, pre-existing
segmented-buffer rounding and sub-page concerns. The local allocator
rounds the segment count down while its caller records the original
size. Field incidence and hardware consequences of that separate issue
are unverified. These are automated code-review reports, with no count
of affected users. [V4 review](https://patch.msgid.link/20260805113322.9
93BA1F000E9@smtp.kernel.org) |
| 4.4 | The cover letter records the endian and retry changes across
revisions. The other series members concern headers, timestamp
synchronization, NVMe, IRQ polling, cleanup, and the driver version.
None is an earlier prerequisite. [Series cover letter](https://patch.msg
id.link/20260916082705.44712-1-ranjan.kumar@broadcom.com) |
| 4.5 | The stable-list mirror returned no results for the exact subject
or for an MPI3MR subject search on decrement size and device shutdown. A
broader search found a distinct diagnostic-buffer **status-memory** fix.
I found no stable-specific technical objection or endorsement for this
change. |

## Phase 5 — Code semantics

| Step | Record: finding |
|---|---|
| 5.1 | The functions are `mpi3mr_alloc_diag_bufs()`,
`mpi3mr_read_tsu_interval()` renamed to `mpi3mr_read_driver_page1()`,
`mpi3mr_init_ioc()`, `mpi3mr_reinit_ioc()`,
`mpi3mr_issue_ioc_shutdown()`, and `mpi3mr_remove()`. |
| 5.2 | PCI probe calls `mpi3mr_init_ioc()`, which reads Page 1 and
calls the allocator. Resume and soft-reset recovery call
`mpi3mr_reinit_ioc()`, which refreshes Page 1. `mpi3mr_cleanup_ioc()` is
the shutdown helper’s direct caller. PCI remove, shutdown, suspend, and
probe-error cleanup can reach that cleanup routine. |
| 5.3 | The Page 1 reader uses `mpi3mr_cfg_get_driver_pg1()`, whose
configuration-request path copies firmware bytes. The allocator uses
`mpi3mr_alloc_trace_buffer()` and coherent DMA allocation. Shutdown uses
`readl()` and `writel()` and can retry after a controller fault. The
SCSI host allocation zero-initializes the private controller state. |
| 5.4 | The hang is reachable during ordinary PCI probe, before
controller initialization completes. The `.remove` callback also runs on
PCI driver unbind, so the new unload policy applies to unbind as well as
module removal. System shutdown uses a distinct callback. Module removal
checks `CAP_SYS_MODULE`, and the sysfs bind/unbind attributes have mode
`0200`. I found no direct unprivileged trigger. [PCI
callbacks](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_os.c:6165) |
| 5.5 | Both adjacent buffer loops have the same unchecked-subtraction
pattern. Nearby IOC Facts parsing already converts firmware flags and
diagnostic sizes to CPU endianness. The candidate follows that
established convention. [Page 1 field types](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi/mpi30_cnfg.h:1391) |

## Phase 6 — Local applicability

| Step | Record: finding |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, commit `1a0388846138`.
The raw field reads, both unchecked subtractions, and unconditional
shutdown action are present. [Size reads](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_app.c:144) · [Trace
retry](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_app.c:182) ·
[Firmware retry](/home/sasha/linux-
cve/drivers/scsi/mpi3mr/mpi3mr_app.c:214) · [Shutdown
action](/home/sasha/linux-cve/drivers/scsi/mpi3mr/mpi3mr_fw.c:5112) |
| 6.2 | `git apply --check --verbose` passed for all four files. Only
the remove hunk moved, by 25 lines. I applied the patch to a disposable
copy of the local driver and built the combined `mpi3mr.o` with the
checkout’s x86-64 Kbuild configuration. |
| 6.3 | Path-limited history and direct inspection found no equivalent
local fix. The existing order checks constrain individual allocation
attempts but leave the retry arithmetic unchecked. |

## Phase 7 — Subsystem

| Step | Record: finding |
|---|---|
| 7.1 | **IMPORTANT, driver-specific.** `CONFIG_SCSI_MPI3MR` is the
Broadcom MPI3 Storage & RAID controller driver and depends on PCI and
SCSI. A stalled probe affects storage served by that controller.
[Kconfig](/home/sasha/linux-cve/drivers/scsi/mpi3mr/Kconfig:3) |
| 7.2 | The driver is actively maintained. The latest 20 path-limited
commits include PCI recovery, firmware-event lifetime, diagnostic
status, and bounds fixes. The allocator’s provenance establishes that
this particular defect predates that recent activity. |

## Phase 8 — Impact and risk

| Step | Record: finding |
|---|---|
| 8.1 | Affected users run MPI3MR hardware. The field-decoding defect
affects big-endian hosts. Invalid retry decrements matter on either byte
order. The unload-policy change matters on controllers configured to
suppress device shutdown. |
| 8.2 | The retry defect requires an eligible buffer size and a failed
or order-rejected allocation. A persistent failure with a zero decrement
prevents progress. An oversized decrement wraps on the first
subtraction. Neither condition requires a race. The frequency of such
firmware settings in deployed controllers is unknown. |
| 8.3 | **HIGH** for a storage-controller probe that can fail to
complete. Incorrect big-endian sizing can also request the wrong amount
of DMA memory or skip a diagnostic buffer. I found no verified whole-
system panic, data loss, or security incident attributable to this
patch’s defects. |
| 8.4 | **High benefit for affected controllers, low software regression
risk, with hardware validation outstanding.** The retry guards preserve
valid fallback behavior. The unload change is gated by removal state and
firmware configuration. The broader `.remove` semantics and register-
readback qualification are the main residual concerns. |

## Phase 9 — Stable decision

**9.1 Record:** The case for backporting rests on reachable non-progress
during probe, verifiably wrong endian handling, existing local
prerequisites, clean application, and successful build and logic checks.
The concerns are the combined patch size, the inclusion of an unload
behavior change, and the absence of physical-controller testing. The
separate segmented-buffer issue remains open.

**9.2 Record:** [Local stable-kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:6)

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | **PASS** | The retry invariant is
directly checkable. The patched object built, and isolated tests of the
actual patched functions passed on both simulated byte orders. |
| 2. Fixes a real user-affecting bug | **PASS** | The unchecked retry is
on the PCI probe path. Persistent failure can prevent initialization of
the controller. |
| 3. Important issue | **PASS** | A storage-controller initialization
hang meets the documented hang criterion. |
| 4. Small and contained | **FAIL as packaged** | One driver and 84
changed lines, but 160 lines with standard context. The diagnostic-
buffer part is 69 lines and the unload-policy part is 91 lines with
context. |
| 5. No new feature or public API | **PASS** | The behavioral addition
honors an existing controller-defined disable flag. The new state is
private to the driver. |
| 6. Applies to this local tree | **PASS** | Clean apply and successful
patched-driver object build on v7.3.6. |

**9.3 Record:** No device-ID, device-tree, build, or documentation
exception is needed. The existing probe hang qualifies on its own
merits.

**9.4 Record:** Backport both functional parts to this tree. Splitting
them meets the documented size limit and lets the allocation fix be
reviewed independently of controller teardown policy.

## Verification

- **Phase 1:** Checked `git describe HEAD`, the Makefile version, and
  the full upstream commit message. The initial sandbox launch failed
  because `/tmp` had exhausted its inodes. The authorized retry
  succeeded. No matching project-memory directory was present.
- **Phase 2:** Inspected the parent-to-commit diff, `--numstat`, and
  every changed hunk. Counted additions, removals, and context per file.
  Compared the commit body’s trace-guard claim with both the parent and
  local source.
- **Phase 3:** Used line-limited blame on all four files and the flag
  definition, path-limited commit and author histories, original commit
  diffs, and `merge-base --is-ancestor` checks against release tags and
  local `HEAD`. Checked series order and mainline ancestry.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the archived
  messages, cover letter, and the three Sashiko reports. Compared v3–v5
  patch IDs. Direct Lore web fetches were denied, but `b4` recovered the
  threads. After initializing the `b4` library configuration, archive
  queries also worked. A stable-list mirror independently confirmed the
  two empty subject searches.
- **Phase 5:** Semcode was unavailable. Used `git grep`, `rg`, and
  function-body inspection to trace the PCI callbacks, init/reinit,
  allocator, DMA calls, posting, reset, and shutdown. Checked SCSI
  private-state initialization, PCI unbind, module-removal permissions,
  and neighboring endian conversions.
- **Phase 6:** Ran the clean-apply and whitespace checks. The first
  disposable build attempt exhausted `/tmp` while applying the patch.
  Redirecting temporary files into the disposable build directory
  allowed patching and Kbuild to complete. The reviewed driver files
  remained clean.
- **Phase 7:** Checked the MPI3 and SCSI `MAINTAINERS` entries, driver
  Kconfig, and 20 recent driver commits.
- **Phase 8:** Compiled and executed the patched allocator, Page 1
  helper, and shutdown routine with mocked firmware, DMA, and register
  access. After correcting three missing header constants in the
  harness, **20 failed-allocation sequences, two successful fallback
  sequences, and 16 configuration/shutdown combinations passed** across
  simulated little- and big-endian operation. The shutdown tests started
  with the device-request bit clear.
- **Phase 9 / unverified:** Compared the evidence and diff counts with
  the local stable rules. Physical-controller behavior, post-reset
  register contents on hardware, field incidence, and a real big-endian
  hardware run remain unverified. The recommendation rests on the local
  source, reachable control flow, and scoped tests.

**YES**

 drivers/scsi/mpi3mr/mpi3mr.h     |  3 +++
 drivers/scsi/mpi3mr/mpi3mr_app.c | 44 ++++++++++++++++++++------------
 drivers/scsi/mpi3mr/mpi3mr_fw.c  | 35 ++++++++++++++++++-------
 drivers/scsi/mpi3mr/mpi3mr_os.c  |  2 ++
 4 files changed, 58 insertions(+), 26 deletions(-)

diff --git a/drivers/scsi/mpi3mr/mpi3mr.h b/drivers/scsi/mpi3mr/mpi3mr.h
index 5207378ef0d56..29c1f137e2fe6 100644
--- a/drivers/scsi/mpi3mr/mpi3mr.h
+++ b/drivers/scsi/mpi3mr/mpi3mr.h
@@ -1412,6 +1412,9 @@ struct mpi3mr_ioc {
 	struct dma_pool *trace_buf_pool;
 	struct segments *trace_buf;
 	u8 invalid_io_comp;
+	bool is_unload;
+	bool skip_dev_shutdown_on_unload;
+
 
 };
 
diff --git a/drivers/scsi/mpi3mr/mpi3mr_app.c b/drivers/scsi/mpi3mr/mpi3mr_app.c
index 3751b30efea3a..eadad89bfcfbe 100644
--- a/drivers/scsi/mpi3mr/mpi3mr_app.c
+++ b/drivers/scsi/mpi3mr/mpi3mr_app.c
@@ -141,25 +141,27 @@ void mpi3mr_alloc_diag_bufs(struct mpi3mr_ioc *mrioc)
 		trace_min_size = fw_min_size = MPI3MR_DEFAULT_HDB_MIN_SZ;
 
 	} else {
-		trace_size = driver_pg1.host_diag_trace_max_size * 1024;
-		trace_dec_size = driver_pg1.host_diag_trace_decrement_size
+		trace_size = le16_to_cpu(driver_pg1.host_diag_trace_max_size) * 1024;
+		trace_dec_size = le16_to_cpu(driver_pg1.host_diag_trace_decrement_size)
 			 * 1024;
-		trace_min_size = driver_pg1.host_diag_trace_min_size * 1024;
-		fw_size = driver_pg1.host_diag_fw_max_size * 1024;
-		fw_dec_size = driver_pg1.host_diag_fw_decrement_size * 1024;
-		fw_min_size = driver_pg1.host_diag_fw_min_size * 1024;
+		trace_min_size = le16_to_cpu(driver_pg1.host_diag_trace_min_size) * 1024;
+		fw_size = le16_to_cpu(driver_pg1.host_diag_fw_max_size) * 1024;
+		fw_dec_size = le16_to_cpu(driver_pg1.host_diag_fw_decrement_size) * 1024;
+		fw_min_size = le16_to_cpu(driver_pg1.host_diag_fw_min_size) * 1024;
 		dprint_init(mrioc,
 		    "%s:trace diag buffer sizes read from driver\n"
 		    "page1: maximum size = %dKB, decrement size = %dKB\n"
-		    ", minimum size = %dKB\n", __func__, driver_pg1.host_diag_trace_max_size,
-		    driver_pg1.host_diag_trace_decrement_size,
-		    driver_pg1.host_diag_trace_min_size);
+		    ", minimum size = %dKB\n", __func__,
+		    le16_to_cpu(driver_pg1.host_diag_trace_max_size),
+		    le16_to_cpu(driver_pg1.host_diag_trace_decrement_size),
+		    le16_to_cpu(driver_pg1.host_diag_trace_min_size));
 		dprint_init(mrioc,
 		    "%s:firmware diag buffer sizes read from driver\n"
 		    "page1: maximum size = %dKB, decrement size = %dKB\n"
-		    ", minimum size = %dKB\n", __func__, driver_pg1.host_diag_fw_max_size,
-		    driver_pg1.host_diag_fw_decrement_size,
-		    driver_pg1.host_diag_fw_min_size);
+		    ", minimum size = %dKB\n", __func__,
+		    le16_to_cpu(driver_pg1.host_diag_fw_max_size),
+		    le16_to_cpu(driver_pg1.host_diag_fw_decrement_size),
+		    le16_to_cpu(driver_pg1.host_diag_fw_min_size));
 		if ((trace_size == 0) && (fw_size == 0))
 			return;
 	}
@@ -179,6 +181,12 @@ void mpi3mr_alloc_diag_bufs(struct mpi3mr_ioc *mrioc)
 		    mpi3mr_alloc_trace_buffer(mrioc, trace_size)) {
 
 			retry = true;
+
+			if (!trace_dec_size || trace_dec_size > trace_size) {
+				retry = false;
+				goto retry_fw;
+			}
+
 			trace_size -= trace_dec_size;
 			dprint_init(mrioc, "trace diag buffer allocation failed\n"
 			"retrying smaller size %dKB\n", trace_size / 1024);
@@ -211,11 +219,13 @@ void mpi3mr_alloc_diag_bufs(struct mpi3mr_ioc *mrioc)
 			diag_buffer->size = fw_size;
 		} else {
 			retry = true;
-			fw_size -= fw_dec_size;
-			dprint_init(mrioc, "%s:trace diag buffer allocation failed,\n"
-					"retrying smaller size %dKB\n",
-					__func__, fw_size / 1024);
-			goto retry_fw;
+			if (fw_dec_size && fw_dec_size <= fw_size) {
+				fw_size -= fw_dec_size;
+				dprint_init(mrioc, "%s:trace diag buffer allocation failed,\n"
+						"retrying smaller size %dKB\n",
+						__func__, fw_size / 1024);
+				goto retry_fw;
+			}
 		}
 	}
 }
diff --git a/drivers/scsi/mpi3mr/mpi3mr_fw.c b/drivers/scsi/mpi3mr/mpi3mr_fw.c
index a4ae434f7ed75..3fb2a797ed766 100644
--- a/drivers/scsi/mpi3mr/mpi3mr_fw.c
+++ b/drivers/scsi/mpi3mr/mpi3mr_fw.c
@@ -4145,26 +4145,35 @@ static int mpi3mr_repost_diag_bufs(struct mpi3mr_ioc *mrioc)
 }
 
 /**
- * mpi3mr_read_tsu_interval - Update time stamp interval
+ * mpi3mr_read_driver_page1 - Read Driver Page 1 parameters
  * @mrioc: Adapter instance reference
  *
- * Update time stamp interval if its defined in driver page 1,
- * otherwise use default value.
+ * Reads and caches Driver Page 1 parameters such as
+ * timestamp update interval and driver behavior flags.
  *
  * Return: Nothing
  */
 static void
-mpi3mr_read_tsu_interval(struct mpi3mr_ioc *mrioc)
+mpi3mr_read_driver_page1(struct mpi3mr_ioc *mrioc)
 {
 	struct mpi3_driver_page1 driver_pg1;
 	u16 pg_sz = sizeof(driver_pg1);
 	int retval = 0;
 
 	mrioc->ts_update_interval = MPI3MR_TSUPDATE_INTERVAL;
+	mrioc->skip_dev_shutdown_on_unload = 0;
 
 	retval = mpi3mr_cfg_get_driver_pg1(mrioc, &driver_pg1, pg_sz);
-	if (!retval && driver_pg1.time_stamp_update)
+
+	if (retval)
+		return;
+
+	if (driver_pg1.time_stamp_update)
 		mrioc->ts_update_interval = (driver_pg1.time_stamp_update * 60);
+
+	mrioc->skip_dev_shutdown_on_unload =
+		(le32_to_cpu(driver_pg1.flags) &
+		 MPI3_DRIVER1_FLAGS_DEVICE_SHUTDOWN_ON_UNLOAD_DISABLE) ? 1 : 0;
 }
 
 /**
@@ -4470,7 +4479,7 @@ int mpi3mr_init_ioc(struct mpi3mr_ioc *mrioc)
 		goto out_failed_noretry;
 	}
 
-	mpi3mr_read_tsu_interval(mrioc);
+	mpi3mr_read_driver_page1(mrioc);
 	mpi3mr_print_ioc_info(mrioc);
 
 	dprint_init(mrioc, "allocating host diag buffers\n");
@@ -4642,7 +4651,7 @@ int mpi3mr_reinit_ioc(struct mpi3mr_ioc *mrioc, u8 is_resume)
 		goto out_failed_noretry;
 	}
 
-	mpi3mr_read_tsu_interval(mrioc);
+	mpi3mr_read_driver_page1(mrioc);
 	mpi3mr_print_ioc_info(mrioc);
 
 	if (is_resume) {
@@ -5127,8 +5136,16 @@ static void mpi3mr_issue_ioc_shutdown(struct mpi3mr_ioc *mrioc)
 		return;
 	}
 
-	shutdown_action = MPI3_SYSIF_IOC_CONFIG_SHUTDOWN_NORMAL |
-	    MPI3_SYSIF_IOC_CONFIG_DEVICE_SHUTDOWN_SEND_REQ;
+	shutdown_action = MPI3_SYSIF_IOC_CONFIG_SHUTDOWN_NORMAL;
+
+	if (!(mrioc->is_unload && mrioc->skip_dev_shutdown_on_unload))
+		shutdown_action |=
+			MPI3_SYSIF_IOC_CONFIG_DEVICE_SHUTDOWN_SEND_REQ;
+	else
+		ioc_info(mrioc,
+		    "The shutdown request is issued without the device shutdown bit set\n"
+		    "as indicated by the controller configuration\n");
+
 	ioc_config = readl(&mrioc->sysif_regs->ioc_configuration);
 	ioc_config |= shutdown_action;
 
diff --git a/drivers/scsi/mpi3mr/mpi3mr_os.c b/drivers/scsi/mpi3mr/mpi3mr_os.c
index b2bcf27b83cb7..bdb11f4b45f97 100644
--- a/drivers/scsi/mpi3mr/mpi3mr_os.c
+++ b/drivers/scsi/mpi3mr/mpi3mr_os.c
@@ -5761,6 +5761,8 @@ static void mpi3mr_remove(struct pci_dev *pdev)
 		return;
 
 	mrioc = shost_priv(shost);
+	mrioc->is_unload = true;
+
 	while (mrioc->reset_in_progress || mrioc->is_driver_loading)
 		ssleep(1);
 
-- 
2.53.0

