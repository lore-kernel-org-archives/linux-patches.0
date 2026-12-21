Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874603;
	b=x0nhNNUMXjFpNCMnhlkSbTo/qoa7P5bAu/Rc1j5D7Pmwk/1bM0qBDPjJAz1lCGadkrii
	 li6aIyOIyQ/jwS+lokCAms4jRU2gHBS5jtlEsL/yeq4VT7hRj7PeZKXMa09+U0PrUd1DI
	 nDmikclb4wplTBAGzW9PuW+IngTgDjmnTAjYUDpA1lhXkY3rpQUaiPcJ3jSlK/GNouqjr
	 oNAZtoWdbVT2F2fjm1a0d+bMGCbEWm5hyFi9G7uZITEcu6XUzCNXYZKczXoPtC+F1Bpx6
	 cDFQz798lK70IAHIFdy7ZMyenAQYuIq7IqBtHSRX+iCFx+kD1IzrA3KRgNZIn7ATgRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874603;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=6eQ6tcqhMiyJZu+JmnDjpUp9p0F4+KzxQk4nRkCAAcA=;
	b=fvubs4tcG+ddWL1HkQbrf+Sb+MynHtbyZhXWMT+uZdn+gADuSs1YXoUhy0SKScqqAbsv
	 e08E2usOBOQDLTxYSxiSAjk1gX9pVXxbFPoLVa1QHM05viiQnlryd3/mY8jsWUYxLTeRC
	 PXO6TjAprnmb8cDOhcwzym2b/wdgp8ZxSdLYsZjFauk7kyDXOisEbMkVbFIWI1dgbplqS
	 wclL1jTAkv/eR5M5+tiLuiJVuFNobhBjECpPJNwkneVFlBF5YDnlFQC6OCr7bB7fvz4+0
	 8Xo0UxVm9K0WSUVtnf9eXOvT+IRHD/6z9kTxqIfN8RcbdTDDUMNELqO0ILaacteLQjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSrx8hkF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE71D606A6AC;
	Mon, 21 Dec 2026 17:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSrx8hkF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A77591F00AE7;
	Mon, 21 Dec 2026 17:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874603;
	bh=6eQ6tcqhMiyJZu+JmnDjpUp9p0F4+KzxQk4nRkCAAcA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DSrx8hkFqeJ1d/mWqm1xcf6JPqOkTNqFcBCRddd5qBebGhYqjj8XXCFQ5By0Ia6zV
	 JKJi2Dk/0da2rCAWI/EZ/Yct3F5JloxSuMkOJM/zqX3sZ1pyrr/IgPvkB8tFNPR5X0
	 XE+yYM79r3p5INcTNYVo1GnkdZOZsd9ypk4vC9J7382tNg0FrkY0L54XprRHBKylyx
	 QXiMQOru85a/xQmPWaGwPaYWIddf3E1dTyL0nRinWwCvl6HogBXlqjheWs/jrRBIfj
	 iAU4YxS281Dmofo7d97vA3M4qX5Zd4JSJ8Yy2v/Rkka8ILh0DmMPoqc2elPLkoNAfZ
	 Ewxx27z/a6kIg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Nguyen Quang Le Kien <khiemtranzo532001@gmail.com>,
	syzbot+20fef510634faf733060@syzkaller.appspotmail.com,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	isely@pobox.com,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] media: pvrusb2: fix URB pending flag leak on invalid endpoint
Date: Mon, 21 Dec 2026 12:01:14 -0500
Message-ID: <20261221171316.1184659-759-sashal@kernel.org>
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

From: Nguyen Quang Le Kien <khiemtranzo532001@gmail.com>

[ Upstream commit 8a3435f98175aa611e6cb347738f85d7cd6df792 ]

In pvr2_send_request_ex(), when usb_urb_ep_type_check() fails for either
the write or read control endpoint, the code returned -EINVAL directly
without clearing the corresponding pending flags (ctl_write_pend_flag or
ctl_read_pend_flag) or going through the done: cleanup path.

This left the pending flags set while the URBs were never actually
submitted. On the next call to pvr2_send_request_ex(), the URBs would be
filled and submitted while the kernel still considered them active,
triggering the WARNING "URB submitted while active" in usb_submit_urb().

Fix this by:
- Clearing the pending flag before returning on invalid endpoint
- Using goto done instead of direct return to go through proper cleanup
- For the read endpoint case, unlinking the write URB if it was already
  submitted and waiting for its completion before returning

Reported-by: syzbot+20fef510634faf733060@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=20fef510634faf733060
Signed-off-by: Nguyen Quang Le Kien <khiemtranzo532001@gmail.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The read-endpoint failure path in `pvr2_send_request_ex()` is still
present on this 7.3.6 tree, and it is the path syzbot hits. The fix
should be backported here.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [media: pvrusb2] [fix] [URB pending-flag leak when
`usb_urb_ep_type_check()` fails in `pvr2_send_request_ex()`]

**Step 1.2**
Record:
- Reported-by: `syzbot+20fef510634faf733060@syzkaller.appspotmail.com`
- Closes: `https://syzkaller.appspot.com/bug?extid=20fef510634faf733060`
- Signed-off-by: Nguyen Quang Le Kien; Hans Verkuil (media maintainer)
- No Fixes: tag, no Cc: stable, no Reviewed-by/Acked-by/Tested-by in the
  committed message
- Upstream commit object `8a3435f98175` (2026-08-03 / committed
  2026-09-08). It is not an ancestor of this tree.

**Step 1.3**
Record: The message says both endpoint-check failures `return -EINVAL`
without clearing `ctl_write_pend_flag` / `ctl_read_pend_flag` and
without the `done:` path, so the next `pvr2_send_request_ex()` submits
an URB the USB core still considers active and hits `WARNING` in
`usb_submit_urb()`. The read-endpoint case also unlinks an already-
submitted write URB and waits.

That write-up is only half right. Both flags are cleared at the start of
every later call, so a stale driver flag alone cannot make
`usb_submit_urb()` warn. `WARN_ONCE` fires when `urb->hcpriv` is still
set, which happens only if `usb_submit_urb()` already succeeded. That is
the read-endpoint failure after a successful write submit. The syzbot
console line is `pvrusb2: Invalid read control endpoint` immediately
before `URB ... submitted while active` at `usb_submit_urb`
(`drivers/usb/core/urb.c:379`), called from `pvr2_send_request_ex` at
the write submit. The write-endpoint early return never submits, so it
does not cause that warning by itself. It does skip
`timer_destroy_on_stack()` and `pvr2_hdw_render_useless()`.

**Step 1.4**
Record: Not a hidden bugfix. The subject and body describe a real error-
path bug. The read-path half matches the crash.

## Phase 2: Diff analysis

**Step 2.1**
Record: `drivers/media/usb/pvrusb2/pvrusb2-hdw.c`, +10/−2. One function,
`pvr2_send_request_ex()`. Single-file surgical fix.

**Step 2.2**
Record:
- Write endpoint check: `return -EINVAL` becomes clear
  `ctl_write_pend_flag`, `status = -EINVAL`, `goto done`. The URB was
  filled but not submitted. `done:` destroys the on-stack timer and,
  when this is not a probe, marks the device inoperable.
- Read endpoint check: `return -EINVAL` becomes clear
  `ctl_read_pend_flag`, unlink `ctl_write_urb` if `ctl_write_pend_flag`
  is set, `wait_for_completion(&hdw->ctl_done)` once, `goto done`.

**Step 2.3**
Record: Error-path / URB lifetime bug. After a successful write submit,
a failing read endpoint check returns while that write URB is still
active. The next control transfer (I2C during subdev probe in the syzbot
trace) calls `usb_submit_urb()` again and hits `WARN_ONCE(..., "URB %p
submitted while active\n")` and `-EBUSY`. The completion callback can
also run later and clear flags or `complete()` a newer wait. The same
function already unlinks and waits on read `usb_submit_urb()` failure
(`a8333c8262aed`, already in this tree). This patch covers the adjacent
check that still returns early.

**Step 2.4**
Record: The change matches the existing failure path and is limited to
the error path normal devices do not take (`usb_urb_ep_type_check()`
fails only when the endpoint is missing or not bulk). One difference:
the read-check path waits once, while the submit-failure path uses
`while (ctl_write_pend_flag) wait_for_completion()`. The write callback
clears `ctl_write_pend_flag` before it looks at `ctl_read_pend_flag`,
and this patch clears the read flag first, so a single wait is enough on
the path syzbot hits. No API or locking change. Regression risk on valid
Hauppauge hardware is none; that path is unchanged.

## Phase 3: Git history

**Step 3.1**
Record: The early `return -EINVAL` lines were added by `72c27a68a2a3`
(“media: pvrusb2: properly check endpoint types”, Andrey Konovalov,
committed 2017-12-11), which is an ancestor of this tree. That commit
stopped a different syzbot warning (“BOGUS urb xfer”) by returning
before submit, and left this leak. `timer_setup_on_stack()` at this site
is from `8da0edf2f90b6` (Kees Cook, 2017). The driver control path
itself dates to `d855497edbfb` (Mike Isely, 2006).

**Step 3.2**
Record: No Fixes: tag. The introducing commit is `72c27a68a2a3`, and it
is in this tree. No later commit in this tree’s history of the file
repairs these two returns.

**Step 3.3**
Record: Related commit already here: `a8333c8262aed` (“media: pvrusb2:
fix URB leak in pvr2_send_request_ex”, Szymon Wilczek, 2025-12-20), same
warning, different site (read `usb_submit_urb()` failure). This patch is
standalone, not “patch X/Y”. Its git parent `6e30287eaf3e` is not in
7.3.6; the pre-change source at the hunk still matches this tree,
including that while-loop.

**Step 3.4**
Record: Author is not the subsystem maintainer. Hans Verkuil committed
it. Mike Isely was the original To:. Recent pvrusb2 history in this tree
is mostly treewide timer/allocator churn plus the earlier URB-leak fix.

**Step 3.5**
Record: No prerequisite commit. `usb_urb_ep_type_check()`,
`usb_unlink_urb()`, `wait_for_completion()`, and the `done:` label are
all present. The patch applies on top of `a8333c8262aed`, which is
already here. `git merge-base --is-ancestor 8a3435f98175 HEAD` is false.

## Phase 4: Mailing list and bug report

**Step 4.1**
Record: `b4 dig -c 8a3435f98175` found one revision, v1, `https://patch.
msgid.link/20260803104008.2605452-1-khiemtranzo532001@gmail.com`
(2026-08-03). The saved mbox has that message only. No NAK, no review
comment, no Cc: stable in the thread. The committed diff matches v1.
Syzbot lists the fix as `8a3435f98175` and shows upstream repros struck
through after it landed.

**Step 4.2**
Record: To Mike Isely (`isely@pobox.com`). Cc Mauro Carvalho Chehab,
`linux-media@vger.kernel.org`, `linux-kernel@vger.kernel.org`, and the
syzbot address. Hans Verkuil’s sign-off is the maintainer acceptance; it
is not in the original header.

**Step 4.3**
Record: Syzbot bug “WARNING in pvr2_send_request_ex/usb_submit_urb”,
label `prio:high`, subsystems usb and pvrusb2. First crash 2021-09-06, C
repro, 35 crashes, still reproduced in 2026 (latest sample 2026-03-11 on
upstream). Sample log: `Invalid read control endpoint`, then `WARNING`
at `drivers/usb/core/urb.c:379`, stack `pvr2_send_request_ex` ←
`pvr2_send_request` ← `pvr2_i2c_read` ← `saa711x_probe` ←
`pvr2_hdw_setup_low` ← `pvr2_context_thread_func`. Syzbot’s own
assessment tags: peripheral trigger, not unprivileged, not marked
exploitable. Cause bisection failed; fix bisection of this patch was
reported OK.

**Step 4.4**
Record: Single patch, not a series. The earlier URB-leak fix is a
separate syzbot bug (`extid 405dcd13121ff75a9e16`) and is already in
this tree.

**Step 4.5**
Record: No stable-list discussion in the lore thread b4 saved. Absence
of a stable nomination is expected for this review and is not a reason
to skip the fix.

## Phase 5: Code paths

**Step 5.1**
Record: `pvr2_send_request_ex()` only.

**Step 5.2**
Record: Static function. Callers in this tree:
`pvr2_hdw_check_firmware()` (probe flag set, init),
`pvr2_send_request()` (timeout `HZ*4`, probe flag clear).
`pvr2_send_request()` is used from I2C (`pvr2_i2c_read` /
`pvr2_i2c_write` / `pvr2_i2c_basic_op`), encoder upload, register
read/write, and simple FX2 commands. The crashing path holds `ctl_lock`
via `LOCK_TAKE` and runs in the `pvrusb2-context` kthread during device
setup, not in interrupt context. `usb_submit_urb()` uses `GFP_KERNEL`.

**Step 5.3**
Record: `usb_fill_bulk_urb`, `usb_urb_ep_type_check` →
`usb_pipe_type_check` (missing endpoint or pipe type ≠ endpoint type
returns `-EINVAL`), `usb_submit_urb`, `usb_unlink_urb`,
`wait_for_completion`, `timer_setup_on_stack` / `add_timer` /
`timer_destroy_on_stack`, `pvr2_hdw_render_useless` on `done:` when
`status < 0` and the call is not a probe.

**Step 5.4**
Record: Reachable from USB device init when the device matches
`pvr2_device_table` and endpoint `0x81` is not bulk after endpoint
`0x01` was accepted. Syzbot does this with a crafted descriptor during
`saa711x` I2C probe. A genuine Hauppauge PVR USB2 whose endpoints are
bulk never takes the branch. Not a random unprivileged syscall; it needs
a bound USB device (physical, gadget, or syzkaller).

**Step 5.5**
Record: The read `usb_submit_urb()` failure a few lines below already
unlinks and waits. The endpoint-check returns were the remaining hole.
The same check exists only in this driver under `drivers/media`.

## Phase 6: This tree

**Step 6.1**
Record: This checkout is Linux 7.3.6 (`VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`, `git describe` → `v7.3.6`). Both buggy returns are still
here:

```3667:3702:drivers/media/usb/pvrusb2/pvrusb2-hdw.c
                hdw->ctl_write_pend_flag = !0;
                if (usb_urb_ep_type_check(hdw->ctl_write_urb)) {
                        pvr2_trace(
                                PVR2_TRACE_ERROR_LEGS,
                                "Invalid write control endpoint");
                        return -EINVAL;
                }
                // ...
                hdw->ctl_read_pend_flag = !0;
                if (usb_urb_ep_type_check(hdw->ctl_read_urb)) {
                        pvr2_trace(
                                PVR2_TRACE_ERROR_LEGS,
                                "Invalid read control endpoint");
                        return -EINVAL;
                }
```

`usb_submit_urb()` still warns at line 379 when `urb->hcpriv` is set.
The bug has been in this lineage since the 2017 endpoint check.

**Step 6.2**
Record: Clean apply. Hunk context, including the while-loop added by
`a8333c8262aed`, matches the file. No rework expected.

**Step 6.3**
Record: No commit in this tree’s `pvrusb2-hdw.c` history mentions this
endpoint-check leak. `a8333c8262aed` fixes only the submit-failure site.
`8a3435f98175` is not in HEAD.

## Phase 7: Subsystem

**Step 7.1**
Record: `drivers/media/usb/pvrusb2`. Peripheral: Hauppauge WinTV PVR
USB2 and related devices. The failure mode is a USB-core warning, so the
blast radius of the warning code is core USB, but only this driver’s
control URBs hit it.

**Step 7.2**
Record: The driver is old and quiet. Recent commits on the file are
treewide timer/allocator conversions plus two real fixes (URB leak,
trace message). Not an actively redesigned subsystem.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific, and only when the control endpoint type is
wrong. Normal PVR USB2 devices are unaffected. Syzkaller and a device
with a hostile or broken descriptor are affected. Config:
`CONFIG_VIDEO_PVRUSB2`.

**Step 8.2**
Record: Trigger is device setup once the read control endpoint fails
`usb_urb_ep_type_check()` after the write URB was submitted. The next
I2C/control transfer warns. Not an unprivileged userspace trigger; a
local USB device (or a VM host exposing one) is enough. Syzbot has a C
repro and has hit it for years.

**Step 8.3**
Record: `WARN_ONCE` plus `-EBUSY` from `usb_submit_urb()`, and an in-
flight write URB whose completion races with the next transfer. That can
strand the `pvrusb2-context` thread’s control state. It is not, on the
evidence, a panic or a privilege escalation. Severity HIGH for a
reproducible kernel warning and leaked active URB, not CRITICAL system-
wide crash. Early return also skips `timer_destroy_on_stack()` after
`timer_setup_on_stack()`. With `CONFIG_DEBUG_OBJECTS_TIMERS` that leaks
a debug object; without that option `timer_destroy_on_stack()` is empty.
The timer is not armed yet (`add_timer` is later), so this is not a
firing-timer use-after-free.

**Step 8.4**
Record: Benefit is real for anyone who hits the warning (syzbot
`prio:high`, C repro, same class of bug already fixed next to it). Risk
is low: 12 lines, error path only, same cleanup the driver already uses,
maintainer committed, upstream repros stopped. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1**
For: syzbot C repro and `WARN_ONCE` in `usb_submit_urb`; bug still in
7.3.6 at the same call; fix is the missing twin of `a8333c8262aed`;
small; no new API; `goto done` also pairs `timer_setup_on_stack()` with
`timer_destroy_on_stack()`; Hans Verkuil committed it; upstream marked
the repro fixed.
Against: peripheral driver; valid hardware does not take the branch;
commit text overstates the write-only path; single
`wait_for_completion()` is slightly less defensive than the while-loop
beside it; no stable nomination and no in-thread review.
Unresolved: no follow-up commit after `8a3435f98175` was searched across
every ref (that would require a full-history walk). The file history
ending at that commit, and syzbot striking the upstream repro, show no
known revert.

**Step 9.2**
1. Obviously correct and tested? PASS. Same cleanup as the in-tree
   submit-failure path; syzbot fix bisection OK; upstream repros
   stopped.
2. Fixes a real bug that affects users? PASS. Reproducible since 2021 on
   this code, still present in 7.3.6.
3. Important? PASS. Kernel warning and an active URB left in flight. Not
   a universal oops.
4. Small and contained? PASS. +10/−2, one function.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. Buggy returns and hunk context are in
   v7.3.6.

**Step 9.3**
Record: Not a device-id, quirk, DT, build, or documentation exception.
It qualifies as a normal bugfix.

**Step 9.4**
Backport it to this tree. The read-endpoint early return is a real,
syzbot-reproduced `WARN_ONCE` with a live URB, the code is unchanged
here, and the fix is a small error-path cleanup the driver already uses
a few lines later.

Verification:
- [Phase 1] Parsed subject and tags from the commit object
  `8a3435f98175`: syzbot Reported-by, Closes URL, Hans Verkuil Signed-
  off-by. No Fixes: and no Cc: stable.
- [Phase 2] Read `pvr2_send_request_ex()` through `done:` (lines
  3576–3814). Flags are zeroed at entry (3645–3646). Write check returns
  at 3672 before submit. Read check returns at 3702 after a successful
  write submit. `done:` calls `pvr2_hdw_render_useless()` and
  `timer_destroy_on_stack()`.
- [Phase 2] `usb_submit_urb()` at `drivers/usb/core/urb.c:378-380` warns
  and returns `-EBUSY` when `urb->hcpriv` is set.
  `usb_urb_ep_type_check()` fails when the endpoint is missing or the
  pipe type does not match.
- [Phase 3] `git blame -L 3647,3720`: early returns from `72c27a68a2a3`;
  submit-failure unlink from `a8333c8262aed`. Both are ancestors of
  HEAD.
- [Phase 3] `git show 72c27a68a2a3`: 2017 syzbot “BOGUS urb xfer” fix
  that added the early returns. `git merge-base --is-ancestor` confirms
  it and `a8333c8262aed` are in HEAD; `8a3435f98175` and its parent
  `6e30287eaf3e` are not.
- [Phase 3] `git log --oneline -30 --
  drivers/media/usb/pvrusb2/pvrusb2-hdw.c` and `--grep` for this fix: no
  copy of this change in the tree.
- [Phase 4] `b4 dig -c 8a3435f98175`, `-a`, `-w`, and `-m`: one v1
  posting, recipients Isely, Chehab, linux-media, syzbot. Mbox has no
  replies.
- [Phase 4] Syzbot report `extid=20fef510634faf733060`: prio high, C
  repro, sample stack matches `pvr2_i2c_read` → write `usb_submit_urb`
  after “Invalid read control endpoint”. Fix commit recorded as
  `8a3435f98175`.
- [Phase 5] Callers: `pvr2_hdw_check_firmware`, `pvr2_send_request`,
  I2C, encoder, register helpers. Lock is `LOCK_TAKE(hdw->ctl_lock)` →
  `ctl_lock_mutex`. Endpoints are `0x01` and `0x81`.
- [Phase 6] `git describe HEAD` and Makefile: v7.3.6. Buggy `return
  -EINVAL` still at lines 3672 and 3702. Warning still at `urb.c:379`.
- [Phase 8] Failure mode verified as `WARN_ONCE` plus an in-flight write
  URB, not a speculative oops.
- UNVERIFIED: no reply text beyond the single lore posting (b4 stored
  one message). No search of descendant commits after `8a3435f98175`
  outside this checkout.

**YES**

 drivers/media/usb/pvrusb2/pvrusb2-hdw.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/media/usb/pvrusb2/pvrusb2-hdw.c b/drivers/media/usb/pvrusb2/pvrusb2-hdw.c
index 3c270ef007526..3a857e95bc0c0 100644
--- a/drivers/media/usb/pvrusb2/pvrusb2-hdw.c
+++ b/drivers/media/usb/pvrusb2/pvrusb2-hdw.c
@@ -3669,7 +3669,9 @@ static int pvr2_send_request_ex(struct pvr2_hdw *hdw,
 			pvr2_trace(
 				PVR2_TRACE_ERROR_LEGS,
 				"Invalid write control endpoint");
-			return -EINVAL;
+			hdw->ctl_write_pend_flag = 0;
+			status = -EINVAL;
+			goto done;
 		}
 		status = usb_submit_urb(hdw->ctl_write_urb,GFP_KERNEL);
 		if (status < 0) {
@@ -3699,7 +3701,13 @@ status);
 			pvr2_trace(
 				PVR2_TRACE_ERROR_LEGS,
 				"Invalid read control endpoint");
-			return -EINVAL;
+			hdw->ctl_read_pend_flag = 0;
+			status = -EINVAL;
+			if (hdw->ctl_write_pend_flag) {
+				usb_unlink_urb(hdw->ctl_write_urb);
+				wait_for_completion(&hdw->ctl_done);
+			}
+			goto done;
 		}
 		status = usb_submit_urb(hdw->ctl_read_urb,GFP_KERNEL);
 		if (status < 0) {
-- 
2.53.0

