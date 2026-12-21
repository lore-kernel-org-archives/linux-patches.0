Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873927;
	b=dt/0+C5qw1nTkbAhCv9oU2uAvIaaAkQ7frhu+hXnPPyXq87huZKxcQpHHk1+VnWZ2lYm
	 EenrvHoSQB8sCgxZbCZmWr2k9sBvUMujD9Iy/9PQLxOsHhwLLWrgM728Dgauom7L5EYdU
	 QtdQpZ0E16pz5PJ/ay8L6l6IGHtlkx8LkFm6fEM9itEE3Du5dyggCHbtEO2HhUm2hvxNs
	 BhotWv7WN1sqXBt54aNtAzPAPLJrFNsnrGnqsE+3h566MCT3gO3b01LtzHb/cAAph+9Gm
	 XBaLPrQceiVqDXJOesxbM/abSDnEdD52/hpvZ+JLNo4xyi+dsfTfSVu/FBMPu1IAMsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873927;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=yzXRoW3hEZTZ2VFn5f5DxfWpP36ml4fW02y8wTTW0sk=;
	b=GhKSXA54PmjolPqdnyqCaJhX7X8j5vmODpR89X6PiTqTBNOkVambh6eD/Orz4xhn6TvK
	 j3+70NfIWxkTm19c3bkuAmR0S1dB7ZKV77F/2kbF1zeDHoYbS3yKZ/G0G23XuqSBv8HVo
	 QX6f9ImX4OYqVvzYc5HJHsGUMPbQ+Ua7UqjexMCT5U2g+Erjm0ogybXlmI9FPtqa62tDW
	 MplQQ6d+Wx2pxtXZDl0PkpJSJltmr24CxwFdZPZQO1cHAN1bMp5dfW0c7n6YAf6z7XGjK
	 S7AZTcWnq/DaEXZv53FM1Zha7OIia7/NbfIiQejgEKgWBsh9KqUo0DsTAjS8fQHSA2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOFvUpyf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5810606AB00;
	Mon, 21 Dec 2026 17:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOFvUpyf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 592FC1F000DE;
	Mon, 21 Dec 2026 17:25:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873927;
	bh=yzXRoW3hEZTZ2VFn5f5DxfWpP36ml4fW02y8wTTW0sk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aOFvUpyfuZdAV2Mi4d4DtYU9wtIppVlC51uXdIlJWN9HMkWC7ztTo7yrcli9qhzlo
	 iupHaxj1VWV3ZIT411pn7oi+7xaDG8gVfuBp/urn4BiKT+TqAe4bpkbQtmpdvF6ekb
	 IJwCuSD6Oi7ThnDYnMKFuFMViGqzZz9BXxpX3jkp81T4VLVRHl3A7Bu9MvgcZZs/i0
	 tuB4dLffCJvSi/rj/H/aVfAdV9sQmlxaTfctGjWwFm+0rZgUp2P7gerfJoJ+ciOhV0
	 lvBUvZNAkT2CB2JlH0JWbWJfgiSTNb0Y/tQACnQ4FNFOmrNE1m8WnWj9g8hPUom2wc
	 Vc/LxTY/8K2AQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Josef Bacik <josef@toxicpanda.com>,
	Ming Lei <tom.leiming@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>,
	ming.lei@redhat.com,
	corbet@lwn.net,
	linux-block@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ublk: refuse to go live after an io command was canceled
Date: Mon, 21 Dec 2026 11:55:08 -0500
Message-ID: <20261221171316.1184659-393-sashal@kernel.org>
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

From: Josef Bacik <josef@toxicpanda.com>

[ Upstream commit 7bf71ecab1c225d4f7d0717ec482638a03527be2 ]

Since commit "ublk: keep a canceled FETCH round canceling until the
server is gone", a device whose FETCH round saw a cancel keeps its
queues canceling until the server goes away, but START_DEV and
END_USER_RECOVERY still bring it up. Without UBLK_F_USER_RECOVERY, or
with UBLK_F_USER_RECOVERY_FAIL_IO, every request of the new disk fails.
With UBLK_F_USER_RECOVERY, requests are requeued and never kicked: after
START_DEV the partition scan hangs under disk->open_mutex, and after
END_USER_RECOVERY every read parks while the command returned 0. The
server cannot fetch the canceled commands again, so the device can't
serve I/O until it restarts anyway.

Return -EBUSY from START_DEV and END_USER_RECOVERY while ub->canceling
is set. In ublk_ctrl_start_dev() check it and publish ub->ub_disk in one
cancel_mutex section, and have ublk_start_cancel() read the disk in its
cancel_mutex section. Today ublk_start_cancel() samples the disk before
taking the mutex, so a server dying during its own START_DEV can mark
the queues without quiescing a disk START_DEV published in between, with
its first I/O past the canceling check. Now either START_DEV sees the
cancel, or the cancel sees the disk and quiesces it before marking. The
END_USER_RECOVERY check is best effort: the disk exists there, and a
cancel after it is the ordinary death of the new server, which
ublk_start_cancel() handles by quiescing and marking.

Assisted-by: LLM
Reviewed-by: Ming Lei <tom.leiming@gmail.com>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/20261011063555.1142277-9-tom.leiming@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport review: "ublk: refuse to go live after an io command was
canceled" for v7.3.6

**Recommendation: backport.** It is the missing patch from a series
whose other driver fixes are already in this tree. The tree is v7.3.6
(Makefile 7.3.6, HEAD `1a0388846138e`). The commit is upstream as
`7bf71ecab1c22`, merged through `for-7.4/block-20261021`.

## Phase 1: Commit message

**1.1 Subject.**
- Subsystem: `ublk:` (drivers/block/ublk_drv.c and
  Documentation/block/ublk.rst).
- Verb: "refuse".
- Claimed intent: don't let START_DEV or END_USER_RECOVERY bring a
  device up after one of its io commands was canceled.

**1.2 Tags.**
- `Assisted-by: LLM`
- `Reviewed-by: Ming Lei` (the ublk maintainer, per MAINTAINERS)
- `Signed-off-by`: Josef Bacik, Ming Lei, Jens Axboe
- `Link:` msgid `...-9-tom.leiming@gmail.com`
- No Fixes:, Cc: stable, Reported-by or Tested-by on this commit. The
  series cover letter records Josef's Tested-by in v2.

**1.3 Body.**
- Since "keep a canceled FETCH round canceling until the server is
  gone", a device whose FETCH round saw a cancel keeps its queues
  canceling. START_DEV and END_USER_RECOVERY still bring it up anyway.
- Without USER_RECOVERY, or with RECOVERY_FAIL_IO, every request fails.
- With USER_RECOVERY, requests are requeued and never kicked:
  - after START_DEV, the partition scan hangs under `disk->open_mutex`;
  - after END_USER_RECOVERY, every read parks while the command returned
    0.
- It also fixes a race: `ublk_start_cancel()` samples the disk before
  taking `cancel_mutex`. A server dying during START_DEV can then mark
  the queues without quiescing, and the first I/O slips past the
  canceling check.

**1.4 Hidden fix?** No, it is an explicit fix. It finishes the job of
the earlier series patch, which on its own turned an oops into a hang or
a dead device.

## Phase 2: Diff

**2.1 Scope.** In ublk_drv.c, about 34 lines added and 2 removed. The
rest is 8 lines of documentation. Three functions change:
`ublk_start_cancel()`, `ublk_ctrl_start_dev()` and
`ublk_ctrl_end_recovery()`. It is a single-driver, surgical change.

**2.2 Hunk by hunk.**
- **`ublk_start_cancel()`:** `ublk_get_disk()` moves inside
  `cancel_mutex`.
- **`ublk_ctrl_start_dev()`:** under `cancel_mutex` it reads
  `ub->canceling`.
  - If it is set: `put_disk()` and return -EBUSY.
  - If not: publish `ub->ub_disk` atomically with that check.
- **`ublk_ctrl_end_recovery()`:** returns -EBUSY if `ub->canceling` is
  set.

**2.3 Bug mechanism.**
- Primary: a logic/state error that produces a hang (requeue forever,
  partition scan stuck under `open_mutex`) or a dead device.
- Secondary: a race where `ublk_queue_rq` passes the canceling check
  (`ublk_prep_req`) while `ublk_cancel_cmd` sees the request not yet
  started and takes `io->cmd`.
  - `ublk_queue_cmd()` (local line 2096) then calls
    `ublk_get_uring_cmd_pdu(NULL)` and writes `pdu->req`, which is a
    NULL-based oops.

**2.4 Quality.**
- The lock order `ub->mutex` → `cancel_mutex` already exists in this
  tree:
  - `ublk_ctrl_quiesce_dev()` (local ~5389/5403);
  - `ublk_queue_reset_io_flags()` under `__must_hold(ub->mutex)`.
- `ublk_get_disk()` only takes the `ub->lock` spinlock, so calling it
  under `cancel_mutex` is safe.
- The error path frees the not-yet-published disk correctly: no
  `get_device`, state not LIVE.
- False -EBUSY is not possible: `ub->canceling` is cleared only in
  `ublk_reset_ch_dev()`, when the server releases. The flag can only be
  set by the current server's own cancel. QUIESCE_DEV is not a concern,
  because it requires the LIVE state.
- Regression risk is low.

## Phase 3: Git history

**3.1 Blame.**
- The disk sampled before the mutex comes from `82a8a30c581bb` (v6.15)
  and `2fa9c93035e17` (v6.17, cancel_mutex).
- The END_USER_RECOVERY path dates from 2022.

**3.2 Fixes:** not present. The logical predecessor is upstream
`4c454b5b2634d`, which is in this tree as `1f866a06b65ec`. It shipped in
7.3.4 (and 6.18.64).

**3.3 Series state in this tree.** Every other driver patch of the
series is already in 7.3.6:

| Series patch | Local commit |
|---|---|
| 01/12 | `1f866a06b65ec` |
| 02/12 | `9a735ee97f7f3` |
| 03/12 | `de0967c9aa6bb` |
| 04/12 | `30638a05c1639` |
| 05/12 | `f6dca20655bf1` |
| 06/12 | `dc13a3396e505` |
| 07/12 | `301e34ccf9a63` |
| 12/12 | `829563900c2f7` |

Only 08/12 (this patch) and the selftests (09–11) are missing.

**3.4 Authors.** Josef Bacik is an established block/btrfs developer and
reported the original bugs. Ming Lei is the ublk maintainer; he reviewed
this patch and carried it in his series.

**3.5 Dependencies.** All of them are present. `git apply --check`
succeeds on 7.3.6, with line offsets of +3 and -2 only. The
documentation hunk's STOP_DEV context from patch 07 is already in the
tree.

## Phase 4: Mailing list

**4.1 Thread.** b4 dig finds "[PATCH v3 00/12] ublk: don't dispatch to
canceled io commands". Revisions: Josef's standalone v1 and v2 on
2026-10-05, then Ming's series v2 and v3. The applied version is the
latest.

The cover letter says:
- Josef reported three paths that oops on NULL `io->cmd` in
  `ublk_queue_cmd()`.
- Patch 8 makes routes 2 (partial FETCH) and 3 (user recovery) return
  -EBUSY "instead of a live device failing every request".
- Patch 8 is also why Josef's "point 4" (release work deciding "no disk"
  before `ub->mutex`) gets no separate fix. The series relies on this
  patch to close that hole.
- The series was tested with all ublk selftests under lockdep; v1 was
  also tested under KASAN.

**4.2 Review.** Recipients were linux-block, Jens, Caleb Sander Mateos,
Josef and Li RongQing. Jens replied "Applied, thanks!" to all 12. There
were no NAKs or objections.

**4.3 Bug report.** Josef's report is referenced in the cover letter
(oopses). I did not fetch it separately.

**4.4 Siblings.** Patches 01–07 carry Fixes: tags and most carry Cc:
stable. 06/12 has a Fixes: tag but no Cc: stable. This patch has
neither.

**4.5 Stable list.** `~/stable-queue` has only patch 01 in
releases/7.3.4 and 6.18.64. lore.kernel.org returned 403 and `lei` timed
out, so I could not check the stable list itself.

## Phase 5: Semantics

- **Changed functions:** `ublk_start_cancel()` is reached from
  `ublk_uring_cmd_cancel_fn()` and `ublk_batch_cancel_fn()`, which are
  io_uring cancel callbacks on server ring teardown or exit. The other
  two functions are control commands issued via `/dev/ublk-control`.
- **Reachability:** userspace can trigger this with a ublk server whose
  task exits partway through a FETCH round, or a recovery where one
  queue's task dies before all queues are ready. With
  `UBLK_F_UNPRIVILEGED_DEV`, an unprivileged server can do it.
- **Related pattern:** the same check-and-mark-under-`cancel_mutex`
  pattern already exists in `ublk_queue_reset_io_flags()` (from series
  patch 01).

## Phase 6: Local tree

- **6.1** All the affected code is present. The local
  `ublk_start_cancel()` still samples the disk outside the mutex (local
  line 2765). START_DEV publishes `ub_disk` without any canceling check
  (local 4671–4672). END_USER_RECOVERY kicks the requeue list
  unconditionally.
- **6.2** The patch applies cleanly.
- **6.3** No other fix for this problem is in the tree.

## Phase 7: Subsystem

- ublk is block-driver infrastructure used by userspace block servers.
  It is under active development.
- Importance: IMPORTANT, a commonly deployed driver rather than core.

## Phase 8: Impact

- **Who:** ublk users, especially those with USER_RECOVERY enabled.
- **Trigger:** a server task exits during a FETCH round or before all
  queues are ready. That is a crash or restart scenario, exactly what
  recovery mode exists for.
- **Severity:**
  - On 7.3.6 without this patch: a hung partition scan holding
    `disk->open_mutex`, reads parked forever after a "successful"
    END_USER_RECOVERY, or a disk that fails every I/O. That is HIGH.
  - The narrow START_DEV/death race can oops on NULL `io->cmd`. That is
    CRITICAL but rare.
- **Benefit:** high, because it completes a fix series that is already
  partly in the tree.
- **Risk:** low. The change is small, uses an existing lock order, and
  returns -EBUSY only in states that are already broken.

## Phase 9: Synthesis

**For:**
- It completes the in-tree series. Patch 01, shipped in 7.3.4, is what
  causes the hang described here.
- It closes a NULL-deref race.
- The upstream series' design relies on it (Josef's point 4).
- Reviewed by the maintainer, tested with selftests under lockdep,
  applies cleanly, small.

**Against:**
- It adds an -EBUSY return from two control commands, which is a
  userspace-visible change. Those states never produced a working device
  anyway, so this is a corrected error, not a new API.

**Stable rules:**

| Rule | Result |
|---|---|
| 1. Obviously correct and tested | PASS (maintainer review, selftests,
lockdep) |
| 2. Fixes a real bug | PASS |
| 3. Important issue | PASS (hang or dead device, plus a NULL-deref
race) |
| 4. Small and contained | PASS (~34 code lines) |
| 5. No new features or APIs | PASS |
| 6. Applies to this tree | PASS |

No exception category applies.

## Verification

- [Phase 1] Read the commit message of `7bf71ecab1c22` in linux-
  next/master. It has no Fixes:, Cc: stable or Reported-by tags.
- [Phase 2] Read the local `ublk_start_cancel` (2763),
  `ublk_ctrl_start_dev` (4583–4723) and `ublk_ctrl_end_recovery`
  (~5243–5276) to confirm the pre-patch behavior.
- [Phase 2] Read `__ublk_abort_rq` (1661): it requeues with RECOVERY and
  no FAIL_IO, otherwise it fails the request.
- [Phase 2] Read `ublk_queue_cmd` (2096): it dereferences `io->cmd`
  without a NULL check.
- [Phase 2] Read `ublk_cancel_cmd` (2792): it skips tags whose requests
  are started, otherwise it takes `io->cmd`.
- [Phase 2] Lock order `ub->mutex` → `cancel_mutex` confirmed in
  `ublk_ctrl_quiesce_dev` and `ublk_queue_reset_io_flags`.
- [Phase 3] Series patches 01–07 and 12 are present in 7.3.6, confirmed
  by searching for their subjects.
- [Phase 3] `~/stable-queue/releases/7.3.4/` contains patch 01.
- [Phase 3] Blame: `82a8a30c581bb` (block-6.15) and `2fa9c93035e17`
  (for-6.17).
- [Phase 3] `git apply --check` on 7.3.6 succeeds with offsets only.
- [Phase 4] `b4 dig -a` and `-m`: v3 00/12 thread, cover-letter
  rationale, Jens applied all 12, no objections in the thread.
- [Phase 5] Callers of `ublk_start_cancel`: `ublk_uring_cmd_cancel_fn`
  and `ublk_batch_cancel_fn`.
- [Phase 6] `ublk_reset_ch_dev` clears `ub->canceling`; QUIESCE_DEV
  requires LIVE.
- **UNVERIFIED:** stable-list discussion (lore returned 403, lei timed
  out).
- **UNVERIFIED:** I did not compile the patched tree. Every symbol it
  uses was confirmed to exist locally.
- **UNVERIFIED:** I did not reproduce the hang or the race. The NULL-
  deref claim comes from reading the code plus the cover letter's
  report.

**YES**

 Documentation/block/ublk.rst | 10 ++++++++--
 drivers/block/ublk_drv.c     | 38 ++++++++++++++++++++++++++++++++++--
 2 files changed, 44 insertions(+), 4 deletions(-)

diff --git a/Documentation/block/ublk.rst b/Documentation/block/ublk.rst
index ed3285e361ad5..f07611b0d4895 100644
--- a/Documentation/block/ublk.rst
+++ b/Documentation/block/ublk.rst
@@ -118,7 +118,11 @@ managing and controlling ublk devices with help of several control commands:
   After the server prepares userspace resources (such as creating I/O handler
   threads & io_uring for handling ublk IO), this command is sent to the
   driver for allocating & exposing ``/dev/ublkb*``. Parameters set via
-  ``UBLK_CMD_SET_PARAMS`` are applied for creating the device.
+  ``UBLK_CMD_SET_PARAMS`` are applied for creating the device. The command
+  fails with ``-EBUSY`` if an I/O command fetched by the current server
+  was canceled, because its io_uring is gone. The server can't fetch it
+  again, and the device can be started again once the server has closed
+  ``/dev/ublkc*``.
 
 - ``UBLK_CMD_STOP_DEV``
 
@@ -202,7 +206,9 @@ managing and controlling ublk devices with help of several control commands:
   command is accepted after ublk device is quiesced and a new process has
   opened ``/dev/ublkc*`` and get all ublk queues be ready. When this command
   returns, ublk device is unquiesced and new I/O requests are passed to the
-  new process.
+  new process. It fails with ``-EBUSY`` if an I/O command of the new
+  process was canceled already. The recovery can be started over once the
+  new process has closed ``/dev/ublkc*``.
 
 - user recovery feature description
 
diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 9a9b701e32ccb..b2a79735bd310 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -2773,9 +2773,11 @@ static void ublk_abort_queue(struct ublk_device *ub, struct ublk_queue *ubq)
 
 static void ublk_start_cancel(struct ublk_device *ub)
 {
-	struct gendisk *disk = ublk_get_disk(ub);
+	struct gendisk *disk;
 
+	/* sync with ublk_ctrl_start_dev() publishing the disk */
 	mutex_lock(&ub->cancel_mutex);
+	disk = ublk_get_disk(ub);
 	if (ub->canceling)
 		goto out;
 
@@ -4606,6 +4608,7 @@ static int ublk_ctrl_start_dev(struct ublk_device *ub,
 		.dma_alignment		= 3,
 	};
 	struct gendisk *disk;
+	bool canceled;
 	int ret = -EINVAL;
 
 	if (ublksrv_pid <= 0)
@@ -4696,8 +4699,24 @@ static int ublk_ctrl_start_dev(struct ublk_device *ub,
 	disk->fops = &ub_fops;
 	disk->private_data = ub;
 
+	/*
+	 * A command of this FETCH round was canceled and can't be fetched
+	 * again, don't bring up a disk over it.  Check and publish the disk
+	 * in one cancel_mutex section: either this sees ub->canceling, or
+	 * ublk_start_cancel() sees the disk and quiesces it before marking
+	 * the queues.
+	 */
+	mutex_lock(&ub->cancel_mutex);
+	canceled = ub->canceling;
+	if (!canceled)
+		ub->ub_disk = disk;
+	mutex_unlock(&ub->cancel_mutex);
+	if (canceled) {
+		put_disk(disk);
+		ret = -EBUSY;
+		goto out_unlock;
+	}
 	ub->dev_info.ublksrv_pid = ub->ublksrv_tgid;
-	ub->ub_disk = disk;
 
 	ublk_apply_params(ub);
 
@@ -5271,6 +5290,7 @@ static int ublk_ctrl_end_recovery(struct ublk_device *ub,
 		const struct ublksrv_ctrl_cmd *header)
 {
 	int ublksrv_pid = (int)header->data[0];
+	bool canceled;
 	int ret = -EINVAL;
 
 	pr_devel("%s: Waiting for all FETCH_REQs, dev id %d...\n", __func__,
@@ -5294,6 +5314,20 @@ static int ublk_ctrl_end_recovery(struct ublk_device *ub,
 		ret = -EBUSY;
 		goto out_unlock;
 	}
+
+	/*
+	 * As in ublk_ctrl_start_dev(), a canceled command can't be fetched
+	 * again.  Best effort: the disk exists here, and a cancel after this
+	 * check is the ordinary death of the new server, which
+	 * ublk_start_cancel() handles by quiescing and marking.
+	 */
+	mutex_lock(&ub->cancel_mutex);
+	canceled = ub->canceling;
+	mutex_unlock(&ub->cancel_mutex);
+	if (canceled) {
+		ret = -EBUSY;
+		goto out_unlock;
+	}
 	ub->dev_info.ublksrv_pid = ub->ublksrv_tgid;
 	ub->dev_info.state = UBLK_S_DEV_LIVE;
 	pr_devel("%s: new ublksrv_pid %d, dev id %d\n",
-- 
2.53.0

