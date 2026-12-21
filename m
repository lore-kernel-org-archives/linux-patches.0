Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875101;
	b=Hb/+3ZCKYI1fEhlEiU3IkvKAN+6yi+9zaMHqiPF4AILbggiV7IFjZfVGYI9aKR/AjLQ1
	 ne0/5hERb5fBrDnoRC8sEAL+JJugVY5p07nEAxcN5jk8xRVe/Grsfe5zAl3peRKQ6BIXL
	 Ol7DEznXyaE8PE/6Tr9kod80Z6e60GCIOEFTszK99ZpvGkGp0ziYqJ00yRSiH/yT0Ulk/
	 JsDu+eLBXT8bwpGA45vZRsgNBggUEtAJgFuCWxmxRgguij2ZPRvVq8J3gQ8aJQhE6k8yk
	 QB4rTXQEKmQkG6RR1L5fdXm9O0p6m+PNhfWLzC7pjJiDzsBPKOJv9w4rmSLo9I2/BPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875101;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=S+wgS5SS0xukD/OBcya4SBfUUhSMP9XTPOCe+xyo3NA=;
	b=UUEBuqrKO/ROBHWdP1/1CwssmJauulQNzY0bY8MirbLNZmKlyleFL/EznNLzzpLXZfjf
	 Vvr2sWl2JCSzksqD44Nn6Bov1tLCfh3XEOwVwXOFGlH+5p+PuGjKebRgki4aI9Smy8fbz
	 X1h3Q/m7ParKzRwxVFATp1/MVEuO6/trTZoBL5vZoPDjxItynzsOqZ2CX8d+ONZuNUbpt
	 f6DTtkrVgAe9BoahQmDofUR1qKMcZEzAZCuDMShKfcPP6e4bL32jPTV5XK+rLDHUhPPQ8
	 wy00RNU6OoD2DDvOjj6JSK3AphqZLifrxV35WEQvdDyRbye/yK27TP+a8dt7DBOLPbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FrkURquG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4862360CC089;
	Mon, 21 Dec 2026 17:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FrkURquG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B520E1F000D9;
	Mon, 21 Dec 2026 17:44:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875101;
	bh=S+wgS5SS0xukD/OBcya4SBfUUhSMP9XTPOCe+xyo3NA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FrkURquGHi9eti5nNY7wJcT5MMJZuatIk8yBv2NuxCMwe0qTNWsuXOyISXjGeNU8c
	 zKbcKnCFxFgI5+QMfKsLQWgzXUTq787biZe+tu0UPfXxSLaqk4c76qKV/fH3Iq3XGj
	 d3YM8qh1NTgVbx9WEJ7r1RQRqw6tC3QJmjLyhMAAyLoGmJ4CAIRK8WM4UTfiMEpHkz
	 fkTNaaOIyMYBH+pV6OOjD/czHyxaF9Sg9eQo7jh9m4RyKAcA7GhVDgBHIIEATVdVKR
	 TX5B4DVeCHq/dMJUMtsNDDyeWeKRIpudb8qEWqx0wQTSvd4wBU5MdXnMZt2EiidT/N
	 tFBjnfW54xDhA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Laurence Oberman <loberman@redhat.com>,
	=?UTF-8?q?Kai=20M=C3=A4kisara?= <Kai.Makisara@kolumbus.fi>,
	=?UTF-8?q?Kai=20M=C3=A4kisara?= <kai.makisara@kolumbus.fi>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	jejb@linux.ibm.com,
	martin.petersen@oracle.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] scsi: st: Restore the drive buffering mode after reset
Date: Mon, 21 Dec 2026 12:05:56 -0500
Message-ID: <20261221171316.1184659-1041-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Laurence Oberman <loberman@redhat.com>

[ Upstream commit 614f374472127b8e279fc14bb6c45a23319f6b96 ]

A device reset also returns the drive's buffered mode to its default.
check_tape() reads the buffered mode with MODE SENSE on every open, so st
follows the drive and a mode set by the user with MTSETDRVBUFFER is lost
without any indication.  The value is also written back by every later MODE
SELECT, including the one that restores a changed block size.

Unlike density and block size, the buffered mode has no "changed" state
that could be used to restore it.  Record the value set with MTSETDRVBUFFER
and restore it after a reset together with density and block size: when
MTREW, MTSEEK or MTEOM clear the reset condition, and after MTLOAD and
MTRETEN.  It is restored first, so that the MODE SELECTs for density and
block size carry the right value.

The buffered mode is a drive setting, not a property of the medium, so it
is not cleared when a new session starts.

Suggested-by: Kai Mäkisara <Kai.Makisara@kolumbus.fi>
Assisted-by: Claude sashiko
Signed-off-by: Laurence Oberman <loberman@redhat.com>
Reviewed-by: Kai Mäkisara <kai.makisara@kolumbus.fi>
Link: https://patch.msgid.link/20260929192821.997675-4-loberman@redhat.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `614f37447212` to the checked-out Linux v7.3.6 tree.** On an
IBM LTO-5 drive, the author measured an explicit request for unbuffered
mode being silently lost after reset. That changes when the drive may
report a write as successful. The required recovery code exists in this
checkout, the patch applies cleanly, and I compiled the patched driver
object. [Hardware test and review thread](https://kernelthread.org/t/202
60929192821.997675-1-loberman@redhat.com) · [Drive write-completion
semantics](https://man7.org/linux/man-pages/man4/st.4.html)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `scsi: st`, verb **Restore**. Preserve the
drive buffering mode selected before a device reset. |
| 1.2 Tags | `Suggested-by: Kai Mäkisara <Kai.Makisara@kolumbus.fi>` ·
`Assisted-by: Claude sashiko` · `Signed-off-by: Laurence Oberman
<loberman@redhat.com>` · `Reviewed-by: Kai Mäkisara
<kai.makisara@kolumbus.fi>` · `Link:
https://patch.msgid.link/20260929192821.997675-4-loberman@redhat.com` ·
`Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>`. No
`Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc` trailer.
|
| 1.3 Body | A reset can return the drive to its default. On open,
`check_tape()` reads the current mode with MODE SENSE. The driver has no
separate record of the requested buffering mode, and subsequent density
or block-size MODE SELECT commands carry the value read from the drive.
The message identifies silent configuration loss and gives no affected-
version range or crash trace. |
| 1.4 Hidden fix | This is an explicit recovery fix. The existing ioctl
succeeds before reset, but its setting can disappear during recovery. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | `drivers/scsi/st.c` adds 28 lines and removes 15.
`drivers/scsi/st.h` adds two. The changes affect `st_int_ioctl()`,
`st_restore_changed_settings()`, `st_ioctl()`, `st_probe()`, and private
`struct scsi_tape`. |
| 2.2 Hunk behavior | **Set mode:** `st_int_ioctl()` now records the low
three bits of the request and marks them valid. **Restore helper:** it
attempts buffering first, retries once on failure, then proceeds with
density and block size. **Ioctl entry:** a `-1` sentinel distinguishes
an absent request from valid mode 0. **Rewind, seek and end-of-media:**
the reset branch attempts buffering before the other settings. **Load
and retension:** the branch snapshots the request before the operation.
A successful, ready load passes it to the helper. Successful non-
immediate retension also runs the readiness check when buffering is the
only saved setting. **Probe and header:** two per-drive fields hold the
flag and value, and probe initializes the flag to zero. |
| 2.3 Mechanism | This fixes lost configuration state. A successful
buffering MODE SELECT updates `STp->drv_buffer`. Restoring it first
makes subsequent density and block-size commands carry the intended
bits. The saved request survives the new-session flag clearing. |
| 2.4 Quality and risk | The ordering, mode-zero handling, and readiness
gates are correct for the reported case. One limitation is that the
patch remembers an *attempted* setting before the drive acknowledges it.
A rejected request can therefore be retried at a later reset. Internal
applications of a configured drive default also pass through the same
setter. Recovery remains best-effort. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | The MODE SENSE assignment, MODE SELECT buffering bits, and
current-mode field trace to `1da177e4c3f41`, the v2.6.12-rc2 Git import.
That is the earliest verified presence. `7081dc75df79` later added
recovery of density and block size and is present by v6.15-rc1. |
| 3.2 `Fixes` target | No target is named. I inspected `7081dc75df79` as
the origin of the adjacent recovery logic. Its omission of buffering is
visible in the local code. |
| 3.3 File history | Local commit `0bb62dc4316d` introduced the
load/retension restore helper. `0663d3ff1848` corrected tape position
after load. Both are ancestors of this checkout. Upstream history
identifies the candidate as the third patch of the series. |
| 3.4 Author | Laurence Oberman also authored the local load-recovery,
load-position, and partition fixes. Local `MAINTAINERS` marks the tape
driver **Orphan**. Kai Mäkisara is credited in the driver and authored
the earlier recovery logic. Martin K. Petersen is a listed SCSI
maintainer. |
| 3.5 Dependencies | The candidate requires the restore helper and its
call sites, all present here. The position patch changes
`do_load_unload()` bookkeeping. The later door-lock patch changes reset
detection. Neither supplies a missing buffering dependency. |

### Phase 4 — Mailing list and hardware evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the patch ID to **v4
3/4**. The series went through v1–v4. Mäkisara suggested the buffering
fix, it entered in v3, and the v4 cover letter records it as unchanged.
Mäkisara reviewed the whole v4 series. The retrieved thread contains no
NAK or stable nomination. [Original patch](https://patch.msgid.link/2026
0929192821.997675-4-loberman@redhat.com) · [Revision history and replies
](https://kernelthread.org/t/20260929192821.997675-1-
loberman@redhat.com) |
| 4.2 Recipients | `b4 dig -w` identified linux-scsi, SCSI maintainers
Petersen and James Bottomley, Mäkisara, John Meneghini, Laurence
Oberman, `emilne@redhat.com`, and `bgurney@redhat.com`. Mäkisara
supplied the review. |
| 4.3 Bug evidence | In test **R15**, Oberman set mode 0 and read the
actual drive setting through the SCSI generic device. With patches 1–2,
the IBM ULTRIUM-TD5 returned to mode 1 after reset and recovery. With
patch 3, mode 0 was restored for `MTREW`, `MTLOAD`, and `MTRETEN`. The
report identifies one tested drive model for this issue. `scsi_debug`
does not implement this mode. [R15 results](https://kernelthread.org/t/2
0260929192821.997675-1-loberman@redhat.com) |
| 4.4 Series context | Patch 1 supplied the helper this candidate
extends. Patch 2 corrected position and partition state. Patch 4
addressed door locking. R15 compared against patches 1–2 already
applied, isolating the buffering change. |
| 4.5 Stable discussion | Searches of the stable archive mirror by exact
subject and by `MTSETDRVBUFFER` plus `reset` returned no results. Direct
lore access failed. I found no stable-specific objection or nomination
and used neither as decision evidence. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `st_int_ioctl()`, `st_restore_changed_settings()`,
`st_ioctl()`, and `st_probe()`. The hunk following `st_common_ioctl()`
changes the restore helper. |
| 5.2 Callers | `st_ioctl()` is the tape character device’s
`unlocked_ioctl` and is reached by the compat handler. It is the sole
caller of the restore helper. `st_int_ioctl()` is called by
`st_ioctl()`, the helper, `check_tape()`, `st_set_options()`,
`set_mode_densblk()`, `flush_buffer()`, `st_flush()`, `read_tape()`, and
itself. `st_probe()` is the SCSI driver’s probe callback. |
| 5.3 Callees | `st_int_ioctl()` constructs MODE SELECT, calls
`st_do_scsi()`, checks the result, and updates the current mode on
success. The helper calls `st_int_ioctl()`. The relevant `st_ioctl()`
paths call `reset_state()`, `do_load_unload()`, `check_tape()`, and the
restore operations under the tape mutex. Probe allocates and initializes
the per-drive state. |
| 5.4 Reachability | A process with tape-device access reaches
`st_ioctl()` through `MTIOCTOP`. Setting `MTSETDRVBUFFER` requires
`CAP_SYS_ADMIN`. After reset detection marks the position unknown, a
permitted recovery ioctl reaches the affected branch. Opening the tape
reaches `check_tape()` through `st_open()`. [Ioctl entry and permission
check](/home/sasha/linux-cve/drivers/scsi/st.c:3685) |
| 5.5 Similar patterns | Density and block size already have separate
requested values and changed flags. Their setters also record an attempt
before command completion. The local buffering setter only retains the
current mode. [Mode-setting code](/home/sasha/linux-
cve/drivers/scsi/st.c:2946) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The checkout reads the drive’s current buffering mode
and restores only density and block size in the affected branches. [MODE
SENSE](/home/sasha/linux-cve/drivers/scsi/st.c:1190) · [Reset
recovery](/home/sasha/linux-cve/drivers/scsi/st.c:3775) |
| 6.2 Application | `git apply --check --verbose` accepted every hunk.
Several `st.c` hunks moved by six lines. I applied the patch to
temporary copies of the local sources and compiled `st.o` against the
checkout’s x86-64 build headers. No backport edits were necessary. |
| 6.3 Equivalent fix | Source inspection and path-limited history found
the related density, block-size, and position fixes. The two buffering
fields and buffering restore calls are absent at `HEAD`. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL**, specific to SCSI tape drives handled
by `st`. The changed setting controls write completion on that hardware.
|
| 7.2 Activity | The latest 20 local SCSI commits include active tape
recovery work. The tape-file history also contains partition, ioctl, and
device-lifetime fixes. The buffering behavior itself predates those
changes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using `CONFIG_CHR_DEV_ST` and a tape drive
whose reset default differs from the requested mode. The local `.config`
disables the driver, so I built the object explicitly. The checked-out
source supports it as a module or built-in. |
| 8.2 Trigger | A privileged caller selects a mode, the drive resets,
and tape recovery follows. A process with device access can encounter
the changed behavior after an administrator configured the drive. Field
frequency is unknown. |
| 8.3 Severity | **HIGH for affected workloads.** In mode 0, the drive
acknowledges a SCSI WRITE after recording the data on the medium. In
mode 1, it may acknowledge once the data reaches its internal buffer.
R15 established the silent mode change. It did not report data loss from
this bug. [Drive buffering modes](https://man7.org/linux/man-
pages/man4/st.4.html) |
| 8.4 Trade-off | **High benefit for affected users, low regression
risk.** The patch restores an explicitly selected write-completion
policy through existing commands. Residual risks are replay of a
rejected request and ignored restore errors. Immediate retension and a
load that returns before the drive is ready remain outside the restore
path. |

### Phase 9 — Synthesis

**9.1 Record:** Evidence for backporting includes direct hardware
readback, a documented change in write-completion semantics, driver-
expert review, prerequisites present in v7.3.6, clean application, and a
successful object build. Evidence against is limited to best-effort
error handling, remembering attempted values, and the ordinary diff’s
context-inclusive length. I did not independently run the hardware test.
R15 does not independently establish buffering restoration for `MTSEEK`
or `MTEOM`, although both use the inspected rewind branch.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Buffering is restored before the
commands that reuse it. R15 confirmed the drive’s resulting mode. |
| Fixes a real user-visible bug | PASS | The drive silently switched
from selected mode 0 to mode 1. |
| Important issue | PASS | The change affects when the drive may
acknowledge a write. |
| Small and contained | PASS | 30 insertions and 15 deletions in one
driver. The standard three-line-context diff is 112 lines, above the
documented 100-line limit. I verified that a 92-line, two-line-context
diff applies cleanly and produces byte-identical patched sources. |
| No new feature or API | PASS | The ioctl, its arguments, and the SCSI
commands already exist. Both new fields are driver-private. |
| Applies to this checkout | PASS | Clean application and successful
compilation of the patched `st.o`. |

**9.3 Record:** Ordinary driver correctness fix. No device-ID, quirk,
device-tree, build, or documentation exception is needed.

**9.4 Record:** Backport the candidate to v7.3.6. The demonstrated loss
of the selected write-completion policy outweighs the limited recovery-
path risks.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked `git describe HEAD`, the Makefile version, and `git show`
for the exact subject, body, author, and trailers. Matched the supplied
before/after blob IDs for both files. |
| 2 | Read every candidate hunk and the surrounding setter, success
path, default-setting paths, and restore branches. `git show --numstat`
reported `+28/−15` and `+2/−0`. |
| 3 | Ran line-limited `git blame` on both files, inspected the
historical commits, and checked ancestry with `git merge-base --is-
ancestor`. Examined path-limited file, author, and function histories
and the local maintainer entries. These identify the original code
boundary, local prerequisites, and series relationships. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read the eight-message
mbox. An initial revision lookup returned HTTP 503 and succeeded on
retry. Direct lore and MARC web requests failed. The mbox, archived
thread, and upstream merge message `bdb20c40e22f` supplied the revision
notes, recipients, review, and R15 results. The stable mirror returned
explicit empty search results. |
| 5 | No semcode tool was available. Used `git grep` and source reads to
trace file operations, probe registration, ioctl dispatch, capability
checks, mode commands, and every restore-helper call. |
| 6 | Compared candidate-parent blobs with `HEAD`, checked recent file
history, ran `git apply --check`, and built the patched object from
temporary sources. `file` and `nm` confirmed an x86-64 object containing
all four affected functions. The tracked driver files remained
unchanged. |
| 7 | Read SCSI and tape entries in `MAINTAINERS`, the driver’s Kconfig
and Makefile entries, and the latest 20 local SCSI commits. |
| 8 | Cross-checked R15 against the driver documentation, the `st(4)`
buffering-mode definitions, and the actual reset, readiness, privilege,
and error branches. Production incidence, actual data loss, and hardware
coverage beyond the reported R15 cases remain unverified. |
| 9 | Compared the patch against the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8). `checkpatch.pl` reported zero errors and warnings over 112
lines. Independently applied the 92-line rendering and compared both
resulting source files byte for byte. |

**YES**

 drivers/scsi/st.c | 43 ++++++++++++++++++++++++++++---------------
 drivers/scsi/st.h |  2 ++
 2 files changed, 30 insertions(+), 15 deletions(-)

diff --git a/drivers/scsi/st.c b/drivers/scsi/st.c
index f7d9c67aaf87a..6868abf99edd1 100644
--- a/drivers/scsi/st.c
+++ b/drivers/scsi/st.c
@@ -2963,9 +2963,11 @@ static int st_int_ioctl(struct scsi_tape *STp, unsigned int cmd_in, unsigned lon
 		direction = DMA_TO_DEVICE;
 
 		memset((STp->buffer)->b_data, 0, 12);
-		if (cmd_in == MTSETDRVBUFFER)
+		if (cmd_in == MTSETDRVBUFFER) {
 			(STp->buffer)->b_data[2] = (arg & 7) << 4;
-		else
+			STp->drv_buffer_changed = 1;	/* At least we tried ;-) */
+			STp->changed_drv_buffer = arg & 7;
+		} else
 			(STp->buffer)->b_data[2] =
 			    STp->drv_buffer << 4;
 		(STp->buffer)->b_data[3] = 8;	/* block descriptor length */
@@ -3617,16 +3619,19 @@ static long st_common_ioctl(struct scsi_tape *STp, struct st_modedef *STm,
 }
 
 /*
- * Re-apply a density and block size that were changed by the user before a
- * device reset (a negative value means "not changed").  A unit attention
- * still pending after the operation (e.g. new medium after a load) fails the
- * first MODE SELECT, so retry each once.  As in the other post-reset restore
- * path, errors are ignored and one setting failing does not prevent
- * restoring the other.
+ * Re-apply a drive buffering mode, density and block size that were changed
+ * by the user before a device reset (a negative value means "not changed").
+ * The buffering mode goes first: the other MODE SELECTs send the current
+ * STp->drv_buffer.  A unit attention still pending after the operation
+ * (e.g. new medium after a load) fails the first MODE SELECT, so retry each
+ * once.  As in the other post-reset restore path, errors are ignored and one
+ * setting failing does not prevent restoring the others.
  */
-static void st_restore_changed_settings(struct scsi_tape *STp, int density,
-					int blksize)
+static void st_restore_changed_settings(struct scsi_tape *STp, int drv_buffer,
+					int density, int blksize)
 {
+	if (drv_buffer >= 0 && st_int_ioctl(STp, MTSETDRVBUFFER, drv_buffer))
+		st_int_ioctl(STp, MTSETDRVBUFFER, drv_buffer);
 	if (density >= 0 && st_int_ioctl(STp, MTSETDENSITY, density))
 		st_int_ioctl(STp, MTSETDENSITY, density);
 	if (blksize >= 0 && st_int_ioctl(STp, MTSETBLK, blksize))
@@ -3641,7 +3646,7 @@ static long st_ioctl(struct file *file, unsigned int cmd_in, unsigned long arg)
 	int retval = 0;
 	unsigned int blk;
 	bool cmd_mtiocget;
-	int restore_density = -1, restore_blksize = -1;
+	int restore_drv_buffer = -1, restore_density = -1, restore_blksize = -1;
 	struct scsi_tape *STp = file->private_data;
 	struct st_modedef *STm;
 	struct st_partstat *STps;
@@ -3784,6 +3789,9 @@ static long st_ioctl(struct file *file, unsigned int cmd_in, unsigned long arg)
 					STp->partition = 0;
 					switch_partition(STp);
 				}
+				if (STp->drv_buffer_changed)
+					st_int_ioctl(STp, MTSETDRVBUFFER,
+						     STp->changed_drv_buffer);
 				if (STp->density_changed)
 					st_int_ioctl(STp, MTSETDENSITY, STp->changed_density);
 				if (STp->blksize_changed)
@@ -3795,6 +3803,8 @@ static long st_ioctl(struct file *file, unsigned int cmd_in, unsigned long arg)
 				 * new session, which clears the "changed" flags:
 				 * save the values and restore them afterwards.
 				 */
+				if (STp->drv_buffer_changed)
+					restore_drv_buffer = STp->changed_drv_buffer;
 				if (STp->density_changed)
 					restore_density = STp->changed_density;
 				if (STp->blksize_changed)
@@ -3884,7 +3894,8 @@ static long st_ioctl(struct file *file, unsigned int cmd_in, unsigned long arg)
 			 * does not wait and the drive may still be loading.
 			 */
 			if (!retval && STp->ready == ST_READY)
-				st_restore_changed_settings(STp, restore_density,
+				st_restore_changed_settings(STp, restore_drv_buffer,
+							    restore_density,
 							    restore_blksize);
 			goto out;
 		}
@@ -3905,7 +3916,8 @@ static long st_ioctl(struct file *file, unsigned int cmd_in, unsigned long arg)
 		else
 			retval = st_int_ioctl(STp, mtc.mt_op, mtc.mt_count);
 		if (!retval && mtc.mt_op == MTRETEN && !STp->immediate &&
-		    (restore_density >= 0 || restore_blksize >= 0)) {
+		    (restore_drv_buffer >= 0 || restore_density >= 0 ||
+		     restore_blksize >= 0)) {
 			/*
 			 * Retension reloads the medium and the drive may
 			 * report a new medium.  Let check_tape() start the new
@@ -3915,7 +3927,8 @@ static long st_ioctl(struct file *file, unsigned int cmd_in, unsigned long arg)
 			 */
 			if (check_tape(STp, file) >= 0 &&
 			    STp->ready == ST_READY)
-				st_restore_changed_settings(STp, restore_density,
+				st_restore_changed_settings(STp, restore_drv_buffer,
+							    restore_density,
 							    restore_blksize);
 		}
 		goto out;
@@ -4523,7 +4536,7 @@ static int st_probe(struct scsi_device *SDp)
 	tpnt->modes[0].defined = 1;
 
 	tpnt->density_changed = tpnt->compression_changed =
-	    tpnt->blksize_changed = 0;
+	    tpnt->blksize_changed = tpnt->drv_buffer_changed = 0;
 	mutex_init(&tpnt->lock);
 
 	idr_preload(GFP_KERNEL);
diff --git a/drivers/scsi/st.h b/drivers/scsi/st.h
index 0d7c4b8c2c8a8..c580024880c31 100644
--- a/drivers/scsi/st.h
+++ b/drivers/scsi/st.h
@@ -162,10 +162,12 @@ struct scsi_tape {
 	unsigned char in_use;
 	unsigned char blksize_changed;
 	unsigned char density_changed;
+	unsigned char drv_buffer_changed;
 	unsigned char compression_changed;
 	unsigned char drv_buffer;
 	unsigned char density;
 	unsigned char changed_density;
+	unsigned char changed_drv_buffer;
 	unsigned char door_locked;
 	unsigned char autorew_dev;   /* auto-rewind device */
 	unsigned char rew_at_close;  /* rewind necessary at close */
-- 
2.53.0

