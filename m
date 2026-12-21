Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873782;
	b=XlvVCoZrrN3Kl7qPsqB9I7WJkKEirx6N9jvJDj6iOhAHCwkR3+yJGb7fopNnQ5CrTBfN
	 8pqNpyS84B7j1K2yNIhS01BWdfrviyXm/MCr0NMHSbyPvgVEzGTQD9V3AXn0j2YpmAPZ9
	 MrSb8hifsD7Hd4sORunuiCabG2nPdTuOg5ZfUnBtmwZ1LvhV7GzcXXXAki+UzEKF9kFOh
	 nNbJwDpmsjIvoMjG7T+ooJEKxjQeKaGYmmyT+EUlMIumK9bR7FRcuCvfTM//h3BD88JSN
	 b3zX52CS2G1kpWfPNJd0Te8xX2Xm6L82CdFTy6CHp3Uuo3squK5zR94tz4j/EbGcMXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873782;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=75dfa+C+wdZa7DV/GffVbSRubbIfHHOomTOLwdHA2hU=;
	b=3QGL+UHuTnbrwYuDvWuQoxLQ06XHEGr5h3AxP5BhQngoIsUSEZ9E/3nmyNMPz7cgSO45
	 yAL92cEmFQgaACYZlhn9JVN4nkjkJ5t8WOH96fCztzi//QSWjyCwLikZ0TokTEQX62CQA
	 2ZJoBS6Rbw4I4Qiw6W+PIIgJuTNxRsmSmzi09ID5BB27q7IO2uD3p643BlwxvwD9c4yKm
	 IyH0/j8NAO3uinOcjdp9yqLxu+/1yq6E3v4OhfXz4WjfkK2NvKs4mDEZlq19JHIhcDrvB
	 T5RRnb4YujnuU0HooiEbcqRJIn1BdXHV6SJOlw/sAezqBs8xCwojhUpKg+sNhMlUPDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQQY2Mz7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A80D96071CB3;
	Mon, 21 Dec 2026 17:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQQY2Mz7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 352F11F000DD;
	Mon, 21 Dec 2026 17:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873782;
	bh=75dfa+C+wdZa7DV/GffVbSRubbIfHHOomTOLwdHA2hU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WQQY2Mz7vPJmY0/qbKpcQ60oEZakOr+2M/GQt5moE4q/x4XFYuTnw6M0dVgm3PTQV
	 AUCOfOsOwqzRRxxVvzG+tHGJTMmQx3/eX/sQdJpKF0U9UM+ahs6e1eWHa3AvRtf6Qq
	 +sqk5NIwHPuzJqweIhVjmFzqw4rVT1Kci6otW9VQAGunu4ln++ri6Ktnd3wrgSqXf1
	 HzvMUmzutu8+RO7OL0Eextmig77N7eyVzBjrNczmUy7XQyosdnkRbDtpgaS5FJdpZV
	 lPTjUhyWoyCXuoZ3DGVL8Dl1QUVyyrard8vl+MMC1ZY++dZYdTZg7kJhjJfCEziGHU
	 mKCOYnqPj8GAw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Haofeng Li <lihaofeng@kylinos.cn>,
	Alexander Aring <aahringo@redhat.com>,
	David Teigland <teigland@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	ccaulfie@redhat.com,
	cluster-devel@redhat.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] dlm: gate dlm_plock device on CAP_SYS_ADMIN
Date: Mon, 21 Dec 2026 11:53:54 -0500
Message-ID: <20261221171316.1184659-319-sashal@kernel.org>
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

From: Haofeng Li <lihaofeng@kylinos.cn>

[ Upstream commit f53374bd432b51d7c7f0a879f0229c7c56e1dd7c ]

fs/dlm/plock.c registers /dev/dlm_plock via a miscdevice whose
file_operations has no .open callback and whose .mode field is unset.
The kernel therefore performs no capability check on open, and any
process that can open the node becomes an unprivileged plock daemon
with full read+write access to the pending-plock queue.

Attack chain (when the device node is reachable by an unprivileged
opener — see mitigation note below):

  1. attacker open("/dev/dlm_plock") succeeds with no cap check
  2. dev_read() drains pending plock requests straight to user
     space, leaking dlm_plock_info fields: fsid, number (resource
     id / inode), start, end, owner, pid, ex, wait
  3. dev_write() matches an attacker-supplied dlm_plock_info
     against a pending op on recv_list (matched on fsid+number+
     owner+pid+start+end+ex+wait) and memcpy()'s it into the
     in-kernel op, including a forged .rv == 0
  4. when a matched op exists, the forged result is then applied:
     for async ops (op->data != NULL), dlm_plock_callback() runs
     posix_lock_file(); for sync ops, the requester wakes and
     proceeds as if the cluster had granted the lock.  Either way
     the requester ends up holding a POSIX lock without a real DLM
     grant, or sees attacker-chosen rv that breaks lock correctness.
     With no pending op on recv_list, dev_write() still returns
     sizeof(info) but does nothing beyond a pr_debug ("dlm dev_write
     no op ...") — so a syntactically accepted write does not by
     itself prove an applied grant.

Mitigation: on a stock kernel, devtmpfs creates /dev/dlm_plock as
0600 root:root, so steps 1-4 are only reachable where the node is
exposed to a less privileged principal — e.g. udev MODE=0666,
container bind-mount of the node, or an fd passed via SCM_RIGHTS.
The in-kernel capability gap is real regardless of node mode.

Reproduction (kernel 7.2.0-rc3, dlm loaded):

  # ./exploit_h2   # as root
  [*] node /dev/dlm_plock mode=0600 uid=0 gid=0
  [!!!] AUTH BYPASS: opened with no capability check (fd=3)
  [!!!] FORGE ACCEPTED: kernel accepted forged plock result (rv=0);
       pending ops are grant-forgeable
  [VULNERABLE] open + read-leak + grant-forge demonstrated

  The "FORGE ACCEPTED" line means dev_write() returned sizeof(info),
  i.e. the write path is reachable and the version check passed; it
  does not by itself mean a grant was applied.  Demonstrating an
  actual forged grant requires a concurrent plock op on recv_list to
  match against.

  $ setpriv --reuid 65534 --regid 65534 ./exploit_h2
  [OK ] open denied: Permission denied   # devtmpfs 0600,
                                         not a kernel cap check

Fix: add a .open callback that requires CAP_SYS_ADMIN, and set
.mode = 0600 on the miscdevice so the explicit expectation matches
the devtmpfs default and survives future defaults.

Acked-by: Alexander Aring <aahringo@redhat.com>
Signed-off-by: Haofeng Li <lihaofeng@kylinos.cn>
Signed-off-by: Alexander Aring <aahringo@redhat.com>
Signed-off-by: David Teigland <teigland@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checked-out tree is Linux 7.3.6. `/dev/dlm_plock` is still
registered with no `.open` callback and no device mode, so this
capability fix is not present. It should be backported here.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [dlm] [gate] Require `CAP_SYS_ADMIN` to open the
`/dev/dlm_plock` misc device, and set its mode to 0600.

**Step 1.2**
Record: Tags present:
- Acked-by: Alexander Aring `<aahringo@redhat.com>` (DLM maintainer)
- Signed-off-by: Haofeng Li `<lihaofeng@kylinos.cn>` (author)
- Signed-off-by: Alexander Aring `<aahringo@redhat.com>`
- Signed-off-by: David Teigland `<teigland@redhat.com>` (DLM maintainer)
- No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Link:, or Cc:
  stable. Absence of Fixes: and Cc: stable is expected for this review.

**Step 1.3**
Record: `/dev/dlm_plock` has no capability check on open. Anyone who can
open the node can read pending plock requests (`fsid`, resource id,
range, owner, pid, exclusive/wait flags) and write a `dlm_plock_info`
that is copied onto a matching in-kernel op, including `rv`. A matched
result wakes the requester or runs `dlm_plock_callback()`, which applies
a local POSIX lock when `rv == 0`. A write with no matching op still
returns success and only logs a debug line. devtmpfs creates the node as
0600 root:root, so a stock node is not world-accessible. The author
reproduced open and a version-accepted write on 7.2.0-rc3 as root, and
showed that uid 65534 is denied by the file mode.

**Step 1.4**
Record: This is an explicit access-control fix, not a disguised cleanup.
The `.mode = 0600` assignment records the existing devtmpfs default.

## Phase 2: Diff analysis

**Step 2.1**
Record: One file, `fs/dlm/plock.c`, +13/−1. Functions touched: new
static `dev_open()`; `dev_fops` and `plock_dev_misc` gain `.open` and
`.mode`. Single-file, surgical.

**Step 2.2**
Record:
- Include hunk: adds `#include <linux/capability.h>`.
- New `dev_open()`: `capable(CAP_SYS_ADMIN)` or return `-EPERM`. This
  runs from `misc_open()` on the open syscall.
- `dev_fops.open = dev_open`. Before, `misc_open()` skipped any driver
  open callback.
- `plock_dev_misc.mode = 0600`. Before, `mode` was zero, and devtmpfs
  substituted 0600 itself.

**Step 2.3**
Record: Missing authorization on a privileged control device.
`dev_read()` (`fs/dlm/plock.c` around lines 490–515) moves an op from
`send_list` to `recv_list` and `copy_to_user()`s `struct
dlm_plock_info`. `dev_write()` (lines 544–583) finds an op, `memcpy()`s
the user buffer over `op->info`, and either calls `dlm_plock_callback()`
or sets `op->done` and wakes `recv_wq`. On `rv == 0`, `dlm_posix_lock()`
calls `locks_lock_file_wait()` (lines 222–228) and the async path calls
`posix_lock_file()` (lines 260–262). For `wait == 0` the match is only
“first non-waiting op with the same `fsid`” (lines 548–554), so a forged
result is easier to land than the commit’s full field list, which
matches `plock_lookup_waiter()` for waiting ops (lines 51–59).

**Step 2.4**
Record: The check matches the existing `CAP_SYS_ADMIN` gates on DLM
lockspace create/remove (`fs/dlm/user.c` lines 411 and 441) and configfs
stores (`fs/dlm/config.c` lines 166 and 190). `capable()` is valid in
the open syscall. Setting `.mode = 0600` does not change today’s
devtmpfs node. Regression risk is low: the userspace plock daemon
already has to be privileged to run the rest of DLM. No API or structure
change.

## Phase 3: Git history

**Step 3.1**
Record: `dev_fops` and `misc_register()` come from `869d81df53ad28`
(David Teigland, 2006-01-17, `[GFS2] An update of the GFS2 lock
modules`). That commit is an ancestor of HEAD. The device has never had
an open capability check in this tree. `dev_read`’s copy-out and
`dev_write`’s memcpy-and-wake path are the same long-standing code, with
later maintenance (list move, tracepoints) that does not add an open
check.

**Step 3.2**
Record: No Fixes: tag. Not applicable. The behavior dates from the
original 2006 device registration, which is in this tree.

**Step 3.3**
Record: Recent `fs/dlm/plock.c` history is lock-API adaptation and
earlier plock correctness fixes (`57e2c2f2d94cf` result mismatch,
`7c53e847ff5e9` multi-lockspace lookup, `c78a87d0a1fc8` UAF). None adds
an open check. The mailing-list series is two independent patches; this
one only edits `plock.c`. The sibling, “dlm: require CAP_SYS_ADMIN for
dlm-monitor device”, is not a prerequisite. `monitor_device_open()` in
this tree still only bumps a refcount.

**Step 3.4**
Record: Haofeng Li has no commits under `fs/dlm/` in this tree.
Alexander Aring and David Teigland are the active DLM maintainers here
(many recent `fs/dlm/` commits) and both signed this off after Aring
acked it on the list.

**Step 3.5**
Record: No prerequisite commit. `capable()`, `struct miscdevice.mode`,
and `linux/capability.h` all exist. The patch’s base, `a13c140cc289`
(Linux 7.2-rc3, 2026-07-12), is an ancestor of HEAD. `git apply --check`
succeeds against this tree.

## Phase 4: Mailing list and external research

**Step 4.1**
Record: Submitted as `[PATCH 1/2]` on 2026-07-16, message id
`20260716072152.326803-2-lihaofeng@kylinos.cn`, cover letter
`20260716072152.326803-1-lihaofeng@kylinos.cn`. Archive copies:
https://lkml.iu.edu/2607.2/00259.html and
https://lists.openwall.net/linux-kernel/2026/07/16/505. One public
reply: Alexander Aring, Acked-by, no changes requested
(https://lkml.iu.edu/2607.2/01719.html). No NAK. No v2. David Teigland
included the unchanged patch in the dlm-7.4 pull, merged as tag
`dlm-7.4` in `72a16bcff25e`. lore.kernel.org returned 403, so the thread
was read from those archives. `b4 dig` was not run: the commit is not in
this checkout, so there is no local SHA.

**Step 4.2**
Record: To: Alexander Aring and David Teigland. Cc:
`gfs2@lists.linux.dev`, `linux-kernel@vger.kernel.org`. Both DLM
maintainers subsequently signed off.

**Step 4.3**
Record: No external bug tracker or syzbot report. The author reproduced
on 7.2.0-rc3, which is this tree’s ancestor `v7.2-rc3`. The root run
shows that open and `dev_write()` are reachable with no capability
check. The nobody run shows devtmpfs 0600 denies a non-owner. The commit
itself says a successful write does not prove a grant was applied.

**Step 4.4**
Record: Series of two independent device checks. This patch stands
alone. The 7.4 pull also contains unrelated DLM fixes; none is required
for this change.

**Step 4.5**
Record: No stable-list discussion found. Teigland’s pull describes the
7.4 DLM batch as fixes for invalid input found by review, fuzzing, and
static analysis, and says they are unlikely in normal usage. That
sentence covers the whole pull, not a rejection of this patch.

## Phase 5: Code semantic analysis

**Step 5.1**
Record: `dev_open` (added), `dev_fops`, `plock_dev_misc`. The vulnerable
operations are the existing `dev_read` and `dev_write`.

**Step 5.2**
Record: `misc_open()` calls `f_op->open` only when it is set
(`drivers/char/misc.c` lines 162–163). `dlm_plock_init()` registers the
misc device from `init_dlm()` (`fs/dlm/main.c` line 51) whenever DLM
loads. Pending ops are queued by `dlm_posix_lock()`,
`dlm_posix_unlock()`, `dlm_posix_get()`, and `dlm_posix_cancel()`.
Callers:
- GFS2 `fcntl`: `gfs2_lock()` via `.lock` (`fs/gfs2/file.c` lines
  1465–1473 and 1601) calls `dlm_posix_lock()` when
  `CONFIG_GFS2_FS_LOCKING_DLM` is on.
- OCFS2 userspace stack: `user_plock()` (`fs/ocfs2/stack_user.c` lines
  718–739) demuxes to the same helpers and documents that a userspace
  daemon reads and writes the misc device.

**Step 5.3**
Record: `dev_open` calls `capable()`. `dev_read` / `dev_write` use
`ops_lock`, `copy_to_user` / `copy_from_user`, `dlm_plock_callback()`,
and `wake_up(&recv_wq)`. The callback calls `posix_lock_file()`. The
sync path calls `locks_lock_file_wait()` when `rv == 0`.

**Step 5.4**
Record: A local `fcntl` on a GFS2 or OCFS2-user-stack file queues a
plock and waits for the daemon. The bug is reached by opening
`/dev/dlm_plock`, which any task that passes the inode mode check can do
today. `capable()` tests `CAP_SYS_ADMIN` in `init_user_ns`
(`kernel/capability.c` lines 413–416), so a user-namespace root does not
pass.

**Step 5.5**
Record: The same subsystem already requires `CAP_SYS_ADMIN` for
lockspace create/remove and configfs updates. `dlm-monitor` still has
the sibling hole; that is a separate patch and does not share this
function.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`). `fs/dlm/plock.c` has the unguarded `dev_fops` and
`plock_dev_misc`. The bug has been in the tree since 2006.

**Step 6.2**
Record: Clean apply. `git apply --check` of the submitted hunks against
this file succeeded. Context (`dev_read` comment, `dev_fops`,
`plock_dev_misc`) matches.

**Step 6.3**
Record: No existing capability gate or `.mode` on this device. `git log
--grep=plock -- fs/dlm/plock.c` shows older functional fixes only.

## Phase 7: Subsystem

**Step 7.1**
Record: DLM, `fs/dlm/`. Cluster locking for GFS2 and OCFS2. Criticality:
IMPORTANT for cluster nodes, not universal. `CONFIG_DLM` is a tristate
that depends on `INET`, `SYSFS`, and `CONFIGFS_FS`. The device appears
when the module loads.

**Step 7.2**
Record: Actively maintained through 7.3 (Aring and Teigland commits on
`fs/dlm/`). The plock device itself is old and stable.

## Phase 8: Impact and risk

**Step 8.1**
Record: Config-specific and deployment-specific. Affected systems are
those that load DLM (typical GFS2/OCFS2 clusters). On a stock devtmpfs
node the opener must pass mode 0600 root:root. That still includes euid
0 with `CAP_SYS_ADMIN` dropped, a udev mode wider than 0600, or a bind-
mounted node whose DAC check succeeds for a task that is not admin in
the initial user namespace.

**Step 8.2**
Record: Trigger is open plus read/write of `/dev/dlm_plock` while a
plock op is queued. Queued ops are normal `fcntl` traffic on a clustered
filesystem. The author’s nobody test confirms a stock 0600 node blocks
non-root. An opener who lacks `CAP_SYS_ADMIN` but passes DAC is the case
this closes. An fd already opened by a capable task and passed with
`SCM_RIGHTS` is not rechecked; the new `.open` hook does not close that
path.

**Step 8.3**
Record: When an unauthorized opener hits a queued op, they can drain
`send_list` so the real daemon never sees the request, and they can
install an attacker-chosen `rv`. `rv == 0` takes the local POSIX lock
without a cluster grant. That is clustered lock corruption, plus a leak
of lock metadata. Severity HIGH for anyone who can open the node. It is
not a default-config world-reachable bug.

**Step 8.4**
Record: Benefit is high on DLM clusters where the node is reachable
without `CAP_SYS_ADMIN`: it closes a control channel that forges POSIX
lock results. Risk is low: about 13 lines, the same check DLM already
uses elsewhere, maintainer-acked, and `.mode = 0600` matches the current
devtmpfs fallback (`drivers/base/devtmpfs.c` lines 194–195;
`misc_devnode()` only overrides when `mode` is non-zero). The supported
daemon already needs `CAP_SYS_ADMIN` for lockspace and configfs
operations in this tree.

## Phase 9: Synthesis

**Step 9.1**
For: real missing privilege check; read leak and forged `rv` are present
in this file; forged `rv == 0` takes a local POSIX lock; both DLM
maintainers acked and merged it; patch applies cleanly; same pattern as
existing DLM checks; bug present since 2006 and still in 7.3.6.
Against: stock devtmpfs 0600 already stops non-root; the published repro
does not show a forged grant, only a successful write; `SCM_RIGHTS` of
an already-open fd is unchanged; Teigland described the 7.4 batch as
unlikely in normal use.
Unresolved: no CVE or stable-list thread was found; the userspace unit
file for `dlm_controld` was not in this tree. Kernel-side, the daemon’s
other control paths already require `CAP_SYS_ADMIN`.

**Step 9.2**
1. Obviously correct and tested? PASS. Straight `capable()` check,
   maintainer ack, author repro of the open path, applies cleanly.
2. Fixes a real bug that affects users? PASS. Open of the plock device
   is the authorization for consuming and completing cluster POSIX
   locks. DAC on the node is not that check.
3. Important issue? PASS. Unauthorized completion of plock ops corrupts
   clustered file-lock results. Exposure on a default node is limited to
   principals who already pass mode 0600, which is still a capability-
   boundary hole.
4. Small and contained? PASS. One file, +13/−1.
5. No new features or APIs? PASS. Restricts an existing device.
6. Applies to this tree? PASS. `git apply --check` succeeded;
   dependencies exist.

**Step 9.3**
Record: Not a device-id, quirk, DT, build, or documentation exception.
It qualifies as a security bugfix.

**Step 9.4**
This tree has the unguarded device. The fix is the same `CAP_SYS_ADMIN`
policy the rest of DLM already enforces, it is tiny, and both
maintainers took it. Default 0600 limits who can hit the bug; it does
not remove the bug for a cap-dropped root, a loosened node, or a bind
mount that still passes DAC. That is enough for 7.3.6.

Verification:
- [Phase 1] Parsed the supplied message: Acked-by Aring; SOBs Li, Aring,
  Teigland; no Fixes/Reported-by/Cc stable.
- [Phase 2] Read `fs/dlm/plock.c`
  `dev_read`/`dev_write`/`dlm_posix_lock`/`dlm_plock_callback` and
  `include/uapi/linux/dlm_plock.h`. Confirmed leak fields, memcpy of
  user `rv`, and `locks_lock_file_wait`/`posix_lock_file` on `rv == 0`.
  Non-wait match is fsid-only.
- [Phase 2] `misc_open()` calls `f_op->open` only if set
  (`drivers/char/misc.c`). `capable()` checks `init_user_ns`
  (`kernel/capability.c`). devtmpfs uses 0600 when mode is 0
  (`drivers/base/devtmpfs.c`).
- [Phase 3] `git blame` of the fops: introduced by `869d81df53ad28`
  (2006-01-17), ancestor of HEAD. No `.open` or `.mode` in the current
  file.
- [Phase 3] `git merge-base --is-ancestor a13c140cc289 HEAD` succeeded;
  that commit is `v7.2-rc3`. `git apply --check` of the patch returned
  success.
- [Phase 4] Cover letter and patch read from openwall and lkml.iu.edu.
  Aring’s reply is Acked-by only. Pull request lists this patch in
  dlm-7.4, merge `72a16bcff25e`. lore fetch returned 403. `b4 dig` not
  run (no local SHA).
- [Phase 4] Stable-list search returned no discussion of this patch.
- [Phase 5] Callers: `gfs2_lock` via `.lock`, `user_plock` in
  `fs/ocfs2/stack_user.c`. Registration from `init_dlm()`.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Buggy device code present.
  No prior fix in `git log --grep=plock -- fs/dlm/plock.c`.
- [Phase 7] `fs/dlm/Kconfig`: DLM tristate, not built-in by default.
  `user.c` and `config.c` already call `capable(CAP_SYS_ADMIN)`.
- [Phase 8] Failure mode verified in code: stolen plock op and attacker-
  chosen `rv` applied as the cluster result. Default 0600 mitigation
  verified in devtmpfs and in the author’s nobody repro, which was not
  re-executed here.
- UNVERIFIED: userspace `dlm_controld` service capability set is not in
  this tree. UNVERIFIED: no CVE id was found. UNVERIFIED: an actual
  forged grant was not executed; the commit states the published write
  did not demonstrate one.

**YES**

 fs/dlm/plock.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/fs/dlm/plock.c b/fs/dlm/plock.c
index e9598b3fe5d09..711e8bc3a46a6 100644
--- a/fs/dlm/plock.c
+++ b/fs/dlm/plock.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/fs.h>
+#include <linux/capability.h>
 #include <linux/filelock.h>
 #include <linux/miscdevice.h>
 #include <linux/poll.h>
@@ -477,6 +478,15 @@ int dlm_posix_get(dlm_lockspace_t *lockspace, u64 number, struct file *file,
 }
 EXPORT_SYMBOL_GPL(dlm_posix_get);
 
+static int dev_open(struct inode *inode, struct file *file)
+{
+	/* Userspace plock daemon is a privileged cluster component. */
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	return 0;
+}
+
 /* a read copies out one plock request from the send list */
 static ssize_t dev_read(struct file *file, char __user *u, size_t count,
 			loff_t *ppos)
@@ -598,6 +608,7 @@ static __poll_t dev_poll(struct file *file, poll_table *wait)
 }
 
 static const struct file_operations dev_fops = {
+	.open    = dev_open,
 	.read    = dev_read,
 	.write   = dev_write,
 	.poll    = dev_poll,
@@ -608,7 +619,8 @@ static const struct file_operations dev_fops = {
 static struct miscdevice plock_dev_misc = {
 	.minor = MISC_DYNAMIC_MINOR,
 	.name = DLM_PLOCK_MISC_NAME,
-	.fops = &dev_fops
+	.fops = &dev_fops,
+	.mode = 0600,
 };
 
 int dlm_plock_init(void)
-- 
2.53.0

