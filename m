Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874452;
	b=0cTPCbXOw/2D7FLljUf4IL+ImO5VT88WibVMhndbEKMpY5MmPNEDGz8BYTDz2tJwWs39
	 NmyNMSdKccQ17svYnzVuf9Ugz5KI+doh+ibNJ9jcL6smXf7YJXNgqBGk/IXQqwibrRREN
	 RZVUaLoFTnB5MuS+LemF2Jvx7VO53U4fmp5D/BmV486jS9jBm7FLljjLCg6lIjU9a4Y67
	 1FIYngw1rqgZ1lxAXcWr5X36MDy8ywZCyo6Tteq45+EUquSgOZZKuWBqZvvoEQprrgWdn
	 rhXJ8zczOsPe6k1k1FwBWabX3gb0/UoEyex3Kc4oayq+PaA6/Fy4r1MwHBxQWLQXA/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874452;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=GCTlSe7pwgztKwzn/sVUqhmExyaFCLfWX3qg+adXKVk=;
	b=QOaYjy5vqqqPtzbaSxcaRIwr0GHJMceMD+ecT8y/pGHJGe2N7xomgBroFOCPCdh+ONvH
	 n8Kai0c3s4wYl0s6kg5gepa/Qj6x+l+CfY60fBbak3llv7O0gkpFPT0bUrr1/3kCjWp3M
	 fCWXoH1Pgqqeq2g6AOxM4X1yHT0eHvh1LBIczk3cM5HmY5BYNo0VE1o29bn6vRyRZlHSD
	 FSJr3p+DVQaaSNk+uLycCJlKphrwzMxR8Ad+auG/6ycIyIMcPaHqQTDI9mjCAfGJC+dcU
	 SYUPsEna7YZ1rFxmGVvHB3BJfTQtklLeA+6si/Fdiydf51Ffa3zynbwIFjXNWOX85kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3ECcJlM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CB8606F175;
	Mon, 21 Dec 2026 17:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3ECcJlM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB1B61F000DA;
	Mon, 21 Dec 2026 17:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874451;
	bh=GCTlSe7pwgztKwzn/sVUqhmExyaFCLfWX3qg+adXKVk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o3ECcJlMdP+l+N/Vo46eLEMBd9FJ0adFxZXAHJLlOuGmfZkpVE7TZFApO1tXipw3z
	 30Ht6Mk0/1mejyYOQ1cMpAHL+ZtpDlZWU3a+WQfc0eAqn2F0AqRVuGf6xj+/MhDu5W
	 nz/CfuC6Iik2cSWZX2BHw8iib15c4V3PBXovVAaAlYoGlgswrgkZ0B2v49Lyu37fqu
	 3wR+tfQIplnncIDTf+fWKhQ0OdfPnCEDAAX+am4gXJggl7R6Q1H82MF6qA5cbqBmxM
	 j5I5aQj64rJDsFBMTtrQyynKI/I8LYmZWGKTdoIRWbQIPSI+rkIpV/p/0shn6jYnVS
	 1RCX6xfxBA2Qw==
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
Subject: [PATCH AUTOSEL 7.3-6.1] dlm: require CAP_SYS_ADMIN for dlm-monitor device
Date: Mon, 21 Dec 2026 11:59:46 -0500
Message-ID: <20261221171316.1184659-671-sashal@kernel.org>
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

[ Upstream commit 8f812a2beac33671eeb68147f3d1cea47f3652f9 ]

monitor_device_open() in fs/dlm/user.c performs only
atomic_inc(&dlm_monitor_opened) and sets dlm_monitor_unused = 0; it
does no capability check.  monitor_device_close() does
atomic_dec_and_test(&dlm_monitor_opened) and, when the count reaches
zero, calls dlm_stop_lockspaces() — which stops every lockspace on
the node.  The miscdevice is also registered with no .mode field.

Attack chain (when the device node is reachable by an unprivileged
opener — see mitigation note below):

  1. attacker open("/dev/dlm-monitor") with no cap check; the
     global counter goes 0 -> 1
  2. attacker close(fd); atomic_dec_and_test reaches zero again
     and dlm_stop_lockspaces() runs -> every DLM lockspace on the
     local node is stopped.  Other cluster members then observe
     the node losing its lockspaces (membership / recovery side
     effects), so the impact is not strictly local to GFS2 /
     OCFS2 / lvmlockd / cluster-md workloads on this node.
  variant: attacker holds the fd open indefinitely to suppress
     the intended stop when dlm_controld later closes its own fd
     (inverse abuse — recovery / shutdown stalls)

Mitigation: devtmpfs creates /dev/dlm-monitor as 0600 root:root on
a stock kernel, so unprivileged open is blocked by the node mode,
not by a kernel cap check.  The gap is real wherever the node is
reachable (udev MODE=0666, container bind-mount, fd via SCM_RIGHTS,
or any setup where dlm_controld shares its monitor fd).

Reproduction (kernel 7.2.0-rc3, dlm loaded, no live lockspace):

  # ./exploit_h3   # as root
  [*] lockspace devices present: 0
  [!!!] AUTH BYPASS: opened /dev/dlm-monitor, no cap check (fd=3)
  [VULNERABLE] monitor open auth bypass demonstrated

  $ setpriv --reuid 65534 --regid 65534 ./exploit_h3
  [OK ] open denied: Permission denied   # node 0600, not cap check

The destructive close path is opt-in in the PoX
(--i-know-it-stops-lockspaces); we did not drive it here.  Driving
the close path on a node with active lockspaces would stop them;
on this throw-away node there are none, but we keep the opt-in gate
so the same PoX is safe to re-run on production-like clusters.

Fix: gate monitor_device_open() on capable(CAP_SYS_ADMIN) and set
.mode = 0600 on monitor_device, matching the dlm_controld-only
intended usage.

Acked-by: Alexander Aring <aahringo@redhat.com>
Signed-off-by: Haofeng Li <lihaofeng@kylinos.cn>
Signed-off-by: Alexander Aring <aahringo@redhat.com>
Signed-off-by: David Teigland <teigland@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checkout is Linux 7.3.6. The monitor-device open path here still has
no capability check, and closing the last reference stops every DLM
lockspace on the node. That is a local denial-of-service against
clustered filesystems, and the fix should be backported.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [dlm] [require] CAP_SYS_ADMIN to open the `dlm-
monitor` misc device, and publish that node as mode 0600.

**Step 1.2:** Record:
- Acked-by: Alexander Aring `<aahringo@redhat.com>` (DLM maintainer)
- Signed-off-by: Haofeng Li `<lihaofeng@kylinos.cn>` (author)
- Signed-off-by: Alexander Aring `<aahringo@redhat.com>`
- Signed-off-by: David Teigland `<teigland@redhat.com>` (DLM maintainer)
- No Fixes:, Reported-by:, Tested-by:, Link:, or Cc: stable tag. Absence
  of those tags is expected for this review.

**Step 1.3:** Record: `monitor_device_open()` only increments
`dlm_monitor_opened` and clears `dlm_monitor_unused`. The matching
release calls `dlm_stop_lockspaces()` when the count hits zero, which
stops every lockspace on the node. A second abuse is holding the fd so
that count never hits zero when `dlm_controld` exits, so the intended
stop never runs. The author notes that devtmpfs alone creates the node
as 0600, and that the hole is the cases where the node is still openable
(udev `MODE=0666`, a bind-mount, or a passed fd). The published
reproduction on 7.2.0-rc3 only showed that root can open the device and
that uid 65534 is denied by the 0600 mode. The close path that actually
stops lockspaces was not executed.

**Step 1.4:** Record: This is an explicit authorization fix, not a
cleanup disguised as a fix.

## Phase 2: Diff analysis

**Step 2.1:** Record: One file, `fs/dlm/user.c`. About six lines added:
`#include <linux/capability.h>`, a `capable(CAP_SYS_ADMIN)` check in
`monitor_device_open()`, and `.mode = 0600` on `monitor_device`.
Functions touched: `monitor_device_open()` and the `monitor_device`
initializer. Single-file surgical change.

**Step 2.2:** Record:
- `monitor_device_open()`: before, every successful `open()` bumped the
  global counter and cleared `dlm_monitor_unused`. After, a caller
  without `CAP_SYS_ADMIN` in the initial user namespace gets `-EPERM`
  before either update.
- `monitor_device`: before, `mode` was 0, so devtmpfs fell back to 0600
  and the uevent carried no `DEVMODE`. After, the misc class exports
  mode 0600 explicitly. `monitor_device_close()` is unchanged.

**Step 2.3:** Record: Missing privilege check on a userspace control
device. The same file already requires `capable(CAP_SYS_ADMIN)` in
`device_create_lockspace()` and `device_remove_lockspace()`. The monitor
device, whose last close is more destructive than either of those, did
not. The mode field matches the devtmpfs default. It does not override a
later udev `MODE=` rule.

**Step 2.4:** Record: The check matches the existing pattern in this
file and runs in process context on the open path. `dlm_controld`
already has to hold `CAP_SYS_ADMIN` to create and remove lockspaces, so
the new check does not add a requirement the daemon can fail. No new
lock, no API, no data-structure change. Residual:
`monitor_device_close()` still does not check credentials, so an fd that
a privileged process deliberately passes onward can still drop the
counter.

## Phase 3: Git history

**Step 3.1:** Record: `monitor_device_open()`, `monitor_device_close()`,
and the `monitor_device` registration come from `dc68c7ed362a` ("dlm:
detect available userspace daemon", 2008-08-28). `git merge-base --is-
ancestor dc68c7ed362a00 HEAD` succeeds. The `CAP_SYS_ADMIN` checks on
lockspace create/remove come from `597d0cae0f99f` ("[DLM] dlm: user
locks", 2006).

**Step 3.2:** Record: No Fixes: tag. The introducing commit is
`dc68c7ed362a`, and it is in this tree. `git log --grep='dlm-monitor' --
fs/dlm/` and `--grep='CAP_SYS_ADMIN' -- fs/dlm/` show no later fix.

**Step 3.3:** Record: Recent history of `fs/dlm/user.c` is unrelated
(LVB copy, user-lock refcounting, callback queue). This change does not
depend on those. On the list it was patch 2/2 of "dlm: restrict
userspace control devices to CAP_SYS_ADMIN". Patch 1/2 changes
`fs/dlm/plock.c` only. This patch stands alone.

**Step 3.4:** Record: Haofeng Li has no other commits under `fs/dlm/` in
this tree. Both DLM maintainers signed off. `MAINTAINERS` lists
Alexander Aring and David Teigland for `fs/dlm/`.

**Step 3.5:** Record: The patch uses `capable()`, `miscdevice.mode`, and
`linux/capability.h`, all present in this tree. `capable()` is already
called from this file, so the new include is the direct header for a
symbol the file already uses. No prerequisite commit.

## Phase 4: Mailing list

**Step 4.1:** Record: Submitted 2026-07-16 as
`https://lists.openwall.net/linux-kernel/2026/07/16/503` (Message-Id
`20260716072152.326803-3-lihaofeng@kylinos.cn`), cover letter `.../505`.
Alexander Aring replied the same day with Acked-by and no changes
(`.../1958`). No v2, no NAK. David Teigland included it in the dlm-7.4
pull on 2026-10-19; pr-tracker recorded the merge into mainline on
2026-10-21 as merge `72a16bcff25e`. The maintainer described that pull
as fixes unlikely to show up in normal usage. That sentence covers the
whole tag. The code here shows a concrete open/close trigger.

**Step 4.2:** Record: To: both DLM maintainers. Cc:
`gfs2@lists.linux.dev`, `linux-kernel@vger.kernel.org`. The subsystem
maintainer acked it.

**Step 4.3:** Record: No separate bugzilla or syzbot report. The
reproduction in the patch is the report. It did not exercise
`dlm_stop_lockspaces()`. The effect of that call is visible in this
tree: `dlm_stop_lockspaces()` invokes `dlm_ls_stop()` on every running
lockspace, which clears `LSFL_RUNNING`, aborts recovery, and runs the
recover-prep callback. The 2008 commit message states that other nodes
then recover as if this node had died.

**Step 4.4:** Record: Sibling patch gates `/dev/dlm_plock`. This tree
still has `plock_dev_misc` with no mode and no open capability check.
That is a separate bug. This monitor patch does not need it.

**Step 4.5:** Record: No stable-list discussion found. The patch was not
marked Cc: stable. That is not a reason to reject it.

Distribution udev rules make the default-0600 mitigation incomplete.
Current Debian `libdlm` rules (`https://salsa.debian.org/ha-
team/dlm/-/raw/master/libdlm/51-dlm.rules`) are:

```
KERNEL=="dlm-monitor", MODE="0666", SYMLINK+="misc/dlm-monitor"
```

The same `MODE="0666"` line has been in the userspace rules since David
Teigland's 2008 `dlm_controld` commit and was still in Ubuntu's `dlm`
package in 2020 (Launchpad 1866392). On a node with that package
installed, any local user can open the monitor device. An explicit udev
`MODE=` overrides the kernel `DEVMODE`, so `.mode = 0600` does not close
that deployment. `capable(CAP_SYS_ADMIN)` does.

## Phase 5: Code semantics

**Step 5.1:** Record: `monitor_device_open()` modified. `monitor_device`
initializer modified. `monitor_device_close()`, `dlm_stop_lockspaces()`,
and `dlm_ls_stop()` are the affected callees and are unchanged.

**Step 5.2:** Record: `monitor_device_open()` is static and is reached
only as `monitor_device_fops.open`. `misc_open()` calls
`file->f_op->open`. The path is the `open()` syscall on the misc device
registered as `dlm-monitor`. `dlm_user_daemon_available()` reads the
same counter and is called from `new_lockspace()` and
`release_lockspace()`.

**Step 5.3:** Record: Open updates `dlm_monitor_opened` and
`dlm_monitor_unused`. Last close calls `dlm_stop_lockspaces()` →
`dlm_ls_stop()`, which stops locking and recovery for that lockspace.

**Step 5.4:** Record: Reachable from a local `open()`/`close()` whenever
`CONFIG_DLM` is built and the module is loaded. With the distro udev
rule, the caller need not be privileged. Holding the fd across
`dlm_controld` exit keeps the counter above zero, so the fail-safe stop
never runs. Opening when the counter is already zero, then closing, runs
`dlm_stop_lockspaces()` directly. That includes the compatibility path
where `dlm_monitor_unused` is still 1 because an older daemon never
opened the device: the first open clears that flag, and the matching
close stops every lockspace.

**Step 5.5:** Record: `device_create_lockspace()` and
`device_remove_lockspace()` already return `-EPERM` without
`CAP_SYS_ADMIN`. `fs/dlm/plock.c` has the same missing-check pattern and
is the other patch in the series.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`). `monitor_device_open()` at
`fs/dlm/user.c:911` is still the unchecked increment. The bug has been
in the tree since 2008. The fix landed in mainline for 7.4 and is not in
7.3.6.

**Step 6.2:** Record: The preimage matches this file, including the
include block and the `monitor_device` initializer. `struct miscdevice`
has `umode_t mode`. Expected apply: clean.

**Step 6.3:** Record: No other fix for this check is present.

## Phase 7: Subsystem

**Step 7.1:** Record: DLM, `fs/dlm/`. Important for GFS2, OCFS2,
`lvmlockd`, and clustered MD. Config-specific (`CONFIG_DLM`, depends on
`INET`, `SYSFS`, `CONFIGFS_FS`), not a path every machine hits.

**Step 7.2:** Record: `fs/dlm/user.c` is still maintained (user-lock
refcounting, LVB, callback fixes on this tree). The monitor device
itself has been stable since 2008.

## Phase 8: Impact and risk

**Step 8.1:** Record: Users of DLM on this kernel. A node with the
distro udev rule exposes the device to every local user. Other cluster
members see the node drop its lockspaces.

**Step 8.2:** Record: Trigger is `open()` plus `close()`, or `open()`
and holding the fd, on `/dev/dlm-monitor` or the `misc/dlm-monitor`
symlink. With `MODE=0666`, an unprivileged local user can do it. The
author's 0600-only reproduction did not cover that deployment. The
daemon itself is unaffected: it runs as root and already needs
`CAP_SYS_ADMIN` for the control device.

**Step 8.3:** Record: Failure mode is cluster lockspace stop or
suppression of that stop. `dlm_ls_stop()` halts locking and forces
recovery. Severity is high: cluster denial of service and filesystem
stall/recovery, not a cosmetic error.

**Step 8.4:** Record: Benefit is high on real DLM installs because the
userspace rules make the node world-accessible and the kernel does not
enforce the same capability the rest of this interface already requires.
Risk is low: one predicate, one mode field, same capability the control
ioctls already use. `.mode = 0600` does not fight an explicit udev
`MODE=0666`; the capability check is what changes behavior there.

## Phase 9: Synthesis

**Step 9.1:** Record:
- For: Missing check on an operation that stops every local lockspace;
  same file already gates lockspace create/remove with `CAP_SYS_ADMIN`;
  distro udev still sets mode 0666, so local users can open the device;
  both maintainers signed off; six lines; code and types exist in 7.3.6;
  present since 2008; merged to mainline for 7.4.
- Against: The author's own non-root reproduction was denied by devtmpfs
  0600, and they did not run the destructive close. Close of a passed fd
  is still unchecked. The 7.4 pull text groups this with bugs "unlikely
  to be seen in normal usage."
- The 0666 udev rule is why the devtmpfs mitigation does not hold on
  cluster nodes. The maintainer pull comment does not contradict the
  open/close path in this tree.

**Step 9.2:** Record:
1. Obviously correct and tested? PASS. The predicate matches the
   existing checks. Maintainer ack. The destructive close was not
   executed in the published PoC; the callee chain is direct in this
   tree.
2. Fixes a real bug that affects users? PASS. On distro installs the
   node is mode 0666, so a local user can take or hold the monitor
   reference.
3. Important issue? PASS. Cluster-wide lockspace stop / failure of the
   daemon-death fail-safe. Security and availability, not a warning-only
   fix.
4. Small and contained? PASS. One file, well under 100 lines.
5. No new features or APIs? PASS. Restricts an existing device.
6. Applies to this tree? PASS. Preimage matches 7.3.6.

**Step 9.3:** Record: Not a device-ID, quirk, DT, build, or
documentation exception. It qualifies as a security fix under the
ordinary stable rules.

**Step 9.4:** Backport it to this 7.3.6 tree. The monitor fd is the
kernel's signal that `dlm_controld` is alive. Taking or holding that fd
is enough to stop every lockspace or to keep them running after the
daemon is gone, and current DLM udev rules allow any local user to open
the node. The patch is the same `CAP_SYS_ADMIN` gate this file already
uses for creating and removing lockspaces.

Verification:
- [Phase 1] Parsed subject and tags from the supplied commit. Tags
  present: Acked-by Alexander Aring; Signed-off-by Haofeng Li, Alexander
  Aring, David Teigland. No Fixes:, Reported-by:, Cc: stable, or Link:.
- [Phase 2] Read `fs/dlm/user.c` `monitor_device_open()` (lines 911–916)
  and `monitor_device_close()` (lines 918–923). Open only increments;
  last close calls `dlm_stop_lockspaces()`. Lines 411 and 441 already
  use `capable(CAP_SYS_ADMIN)`.
- [Phase 2] `drivers/base/devtmpfs.c` lines 194–195: mode 0 becomes
  0600. `drivers/char/misc.c` `misc_devnode()` sets mode only when
  `c->mode` is non-zero. `drivers/base/core.c` emits `DEVMODE` only when
  mode is non-zero. `include/linux/miscdevice.h` has `umode_t mode`.
- [Phase 3] `git blame` on `fs/dlm/user.c`: monitor device from
  `dc68c7ed362a` (2008-08-28). `git merge-base --is-ancestor
  dc68c7ed362a00 HEAD` is true. `git log -S capable(CAP_SYS_ADMIN) --
  fs/dlm/user.c` points at `597d0cae0f99f`. Path-limited `--grep` found
  no existing monitor cap fix.
- [Phase 4] Cover letter and patch 2/2 retrieved from lists.openwall.net
  (2026-07-16). Ack from Alexander Aring the same day, no code changes
  requested. dlm-7.4 pull (2026-10-19) lists this commit; pr-tracker
  reports merge `72a16bcff25e` on 2026-10-21. lore.kernel.org message-id
  fetch returned 403. `b4 dig` was not run: the commit object is not in
  this clone, so there is no local SHA to pass.
- [Phase 4] Debian `libdlm/51-dlm.rules` on salsa master is
  `KERNEL=="dlm-monitor", MODE="0666"`. Same mode is in the 2008
  cluster-cvs commit and in Ubuntu bug 1866392 (2020).
- [Phase 5] `misc_open()` calls `f_op->open`. `dlm_stop_lockspaces()` in
  `fs/dlm/lockspace.c` walks `lslist` and calls `dlm_ls_stop()`.
  `dlm_ls_stop()` in `fs/dlm/member.c` clears `LSFL_RUNNING` and wakes
  recovery. `dlm_user_daemon_available()` is called from
  `new_lockspace()` and `release_lockspace()`.
- [Phase 6] `git describe HEAD` is `v7.3.6`. Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` is 7.3.6. The unchecked open and the
  `monitor_device` initializer without `.mode` are present.
  `fs/dlm/plock.c` `plock_dev_misc` still has no capability check and no
  mode.
- [Phase 7] `MAINTAINERS` DLM entry: Alexander Aring, David Teigland,
  `fs/dlm/`. `fs/dlm/Kconfig`: `CONFIG_DLM` depends on `INET`, `SYSFS`,
  `CONFIGFS_FS`.
- [Phase 8] Failure path verified by reading `dlm_stop_lockspaces()` and
  `dlm_ls_stop()`, not by running the exploit. The author's PoC did not
  execute the close path.
- UNVERIFIED: The individual mainline SHA inside merge `72a16bcff25e`
  was not checked out here. Fedora's current `51-dlm.rules` was not
  retrieved (src.fedoraproject.org returned 403). Debian salsa master
  was retrieved and still sets 0666. `dlm_controld`'s runtime capability
  set was not read from current userspace source; the kernel control
  ioctls it must use already require `CAP_SYS_ADMIN`.

**YES**

 fs/dlm/user.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/dlm/user.c b/fs/dlm/user.c
index 205364329ce3f..0b0a7e1bd1095 100644
--- a/fs/dlm/user.c
+++ b/fs/dlm/user.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/miscdevice.h>
+#include <linux/capability.h>
 #include <linux/init.h>
 #include <linux/wait.h>
 #include <linux/file.h>
@@ -927,6 +928,10 @@ static int ctl_device_close(struct inode *inode, struct file *file)
 
 static int monitor_device_open(struct inode *inode, struct file *file)
 {
+	/* dlm_controld is the only expected opener; last close stops LS. */
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
 	atomic_inc(&dlm_monitor_opened);
 	dlm_monitor_unused = 0;
 	return 0;
@@ -975,6 +980,7 @@ static struct miscdevice monitor_device = {
 	.name  = "dlm-monitor",
 	.fops  = &monitor_device_fops,
 	.minor = MISC_DYNAMIC_MINOR,
+	.mode  = 0600,
 };
 
 int __init dlm_user_init(void)
-- 
2.53.0

