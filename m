Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874638;
	b=F7UnzaCIi7ZcJWyJ2ldnoWUZcZT7xlMTG9s9XGhi1VWA/mxGgAvx/9PPhoUGE0FI7Ih0
	 exGzlTSl8KG6RlmhG+wnyJHBqJGnghPaSwjr/p2JcvIzAhpjhc48AqrMCnR6/zYPZ2f5M
	 zTzBeeWa3xB2TOf1+C0xTOiWiy6LXrFdA/u5I737decxVhukzADLxEORE44zALTDc1UJI
	 0vmZTB1pGe0uy+5wXdvu8Yh+QzDNIOnHd+Xj0ZY+DvdlKo7798y37ME4AHOFYjvrT7sLU
	 bq6ItKBdlMPqAh+gIaIIC2FF4AhgAhqWuqZ9/i3VsGmHVBtK7Rl6qUmCr9+Le/kfBeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874638;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=l1CeVdCmT1eRNH+ZMKaJKViS25/yv3PZXWAGtaAmZBY=;
	b=uasNVo6s6YeXN5yOSyD6KPbczWqXV0wZyn6xZGV9nMHRJYxNhD4M6WA/b9JS57AhcmcL
	 S26jNldULnmvqkd81Lqg2ZRfrS9OIVRVrthl86qwSFYqdNnc3k8+rZ+xC42ZJQZ8Z5Hgl
	 VxvUfnWvzPdHF29wArgTi0hbtnLpHZwVXD0xamLrfpsV9Sc0qnF0CXP5L0dZdiQNNBMqq
	 xax9Mh2XmLEP65E7pmzm4vP1LUCA5phrJEB1L6+ef/+AR4paoYgH96x/652gMER1gj+4Y
	 f8Er/9wXTlruKAqFQKdfeZtkKYQg69ks7L3N+sjgaoUE/4V0tQOQDUwP9WR/zbBMOPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSiTbq12;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 353C96135D11;
	Mon, 21 Dec 2026 17:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSiTbq12
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 325051F00AE9;
	Mon, 21 Dec 2026 17:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874638;
	bh=l1CeVdCmT1eRNH+ZMKaJKViS25/yv3PZXWAGtaAmZBY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VSiTbq12CGcogZorMhPlvM3KILgt8YiOs1iBrdjfg/WV0LP5+m3P8tzU1aZ09nHxc
	 v7KCsiWI76qFcZ5ORnPlzG1XsBb2wLWIAHismB61vornqnEkg3iJUw0KPFpFp5BRCl
	 462dvypnC1hqcWDoCHbb98LxmUD2pFVJH3uk7ZbIsXmOL1XX6nSXYDn2CdCXjvPIrR
	 a3icxESerEEwD0TUCza+7p+fyMwR8WGXpDv1ZWcBM+DmGg3BJGDkw7koMr9wUD54Ee
	 lYRRJYAy2KwLN+Mczt2Ez/IDxSSIdKolR0WeXpoIzyWQNVOWdkpqlg9q99h04+8/Cz
	 IzNWf7RUzkKqg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Yuho Choi <oss.patchbox@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	jasowang@redhat.com,
	virtualization@lists.linux-foundation.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] vdpa/mlx5: Don't free QP buffers if destroying the QP fails
Date: Mon, 21 Dec 2026 12:01:33 -0500
Message-ID: <20261221171316.1184659-778-sashal@kernel.org>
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

From: Yuho Choi <oss.patchbox@gmail.com>

[ Upstream commit c099643a5d7cf83927b95333fa591fa96232e504 ]

qp_destroy() frees the RQ buffer and doorbell record of a driver-owned
QP even when DESTROY_QP fails. The QP then still exists in firmware and
can read WQEs and the doorbell record from freed memory.

Return without freeing them in that case, as cq_destroy() does, and
include the QP type and the error in the warning.

Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261102204734.443140-2-oss.patchbox@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The 7.3.6 tree still frees a driver-owned mlx5 vDPA queue-pair's buffers
when `DESTROY_QP` fails, so firmware can DMA into freed memory. The
mainline fix is small, matches `cq_destroy()`, and applies to this tree.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [vdpa/mlx5] [Don't free] Stop freeing QP buffers when destroying
the QP fails.

**Step 1.2**
Record: Tags present on the submitted patch: `Signed-off-by: Yuho Choi`,
`Signed-off-by: Michael S. Tsirkin`, `Message-ID:
<20261102204734.443140-2-oss.patchbox@gmail.com>`. No `Fixes:`,
`Reported-by:`, `Tested-by:`, `Reviewed-by:`, `Acked-by:`, `Link:`, or
`Cc: stable` on the committed text. v1 had `Fixes: 1a86b377aa21` and
`Cc: stable@vger.kernel.org`; the mlx5 vDPA maintainer asked for those
tags to be removed. The author stated the issue came from static
analysis and was not reproduced on hardware.

**Step 1.3**
Record: `qp_destroy()` frees the receive-queue buffer and doorbell even
when `DESTROY_QP` fails. Firmware still owns that QP and can read work-
queue entries and the doorbell from freed memory. The fix returns
without freeing, as `cq_destroy()` already does, and logs the QP type
and errno. v1 adds that this runs from `teardown_vq()` even after
`destroy_virtqueue()` fails, and that an internal-error device is
unaffected because mlx5 reports `DESTROY_QP` success in that state.

**Step 1.4**
Record: Not a hidden bug fix. The subject and body describe a use-after-
free by the device.

## Phase 2: Diff analysis

**Step 2.1**
Record: `drivers/vdpa/mlx5/net/mlx5_vnet.c`, +8/−2. Function modified:
`qp_destroy()`. Single-file surgical change.

**Step 2.2**
Record: Before, a failed `mlx5_cmd_exec_in(..., destroy_qp, ...)` only
printed a warning, then driver-owned QPs (`!vqp->fw`) still called
`mlx5_db_free()` and `rq_buf_free()`. After, failure logs `"destroy %s
qp 0x%x failed: %d"` and returns. The success path is unchanged.
Firmware QPs never freed those buffers; only the warning text changes
for them.

**Step 2.3**
Record: Memory safety. A failed destroy leaves the QP alive in firmware,
so freeing its DMA buffer and doorbell is a device use-after-free. The
failure path now leaks those two allocations instead, which is the same
tradeoff `cq_destroy()` has used since the driver was added.

**Step 2.4**
Record: Obviously correct and minimal. No new API, lock, or success-path
change. Regression risk is a bounded leak only when destroy fails. A
successful destroy still frees the buffers.

## Phase 3: Git history

**Step 3.1**
Record: The free-on-failure sequence comes from `1a86b377aa21`
("vdpa/mlx5: Add VDPA driver for supported mlx5 devices", 2020-08-05).
`cq_destroy()`'s early return on destroy failure is from that same
commit.

**Step 3.2**
Record: The committed message has no `Fixes:` tag. v1 named
`1a86b377aa21`, which is in this tree. No intermediate change to this
`qp_destroy()` failure path shows up between that commit and v7.3.6.

**Step 3.3**
Record: Standalone patch. `b4` lists it as v1 then v2 of one patch, not
patch 2 of a series. Nearby mainline commits (`acbf36deb53d`,
`a26b96820b36`) do not change `qp_destroy()` and are not required for
this hunk. `git diff v7.3.6 <fix>^ -- drivers/vdpa/mlx5/net/mlx5_vnet.c`
does not touch `qp_destroy()`.

**Step 3.4**
Record: Yuho Choi has no other commits on `drivers/vdpa/mlx5/` in this
history. Michael Tsirkin (vhost/virtio maintainer) committed it
upstream. Dragos Tatulea maintains `MELLANOX MLX5 VDPA DRIVER` and
reviewed v1.

**Step 3.5**
Record: No prerequisite. It uses `mlx5_cmd_exec_in()`, `vqp->fw`,
`mlx5_db_free()`, `rq_buf_free()`, and `mlx5_vdpa_warn()`, all already
present. It can be applied alone.

## Phase 4: Mailing list

**Step 4.1**
Record: v1
https://patch.msgid.link/20260926215632.1343807-1-oss.patchbox@gmail.com
(2026-09-26). RESEND discussion reviewed by Dragos Tatulea on
2026-10-16: "Nothing against the change. But it does not deserve a fixes
tag," plus a request to shorten the message and print QP type and the
error. v2
https://patch.msgid.link/20261102204734.443140-2-oss.patchbox@gmail.com
(2026-11-02) is what was merged. No NAK. Author: compile-tested with
`W=1`, not reproduced on hardware, found by static analysis.

**Step 4.2**
Record: Recipients were Dragos Tatulea, Michael Tsirkin, Jason Wang,
Eugenio Pérez, Xuan Zhuo, `virtualization@lists.linux.dev`, and `linux-
kernel@vger.kernel.org`. The subsystem maintainer reviewed it.

**Step 4.3**
Record: No syzbot, bugzilla, or user report. The author said it was not
reproduced on hardware.

**Step 4.4**
Record: Not a multi-patch series. v2 is the applied revision.

**Step 4.5**
Record: The RESEND was sent to `stable@vger.kernel.org`. Dragos objected
to the `Fixes:` tag, and the author dropped both `Fixes:` and `Cc:
stable` in v2. No later stable-list rejection was found. Upstream
`c099643a5d7c` is in v7.4 and is not an ancestor of v7.3.6 through
v7.3.10.

## Phase 5: Call chain

**Step 5.1**
Record: Only `qp_destroy()` is modified.

**Step 5.2**
Record: Callers in this tree are `setup_vq()` (error path, lines 1553
and 1555) and `teardown_vq()` (lines 1738–1739). `setup_virtqueues()`
calls `teardown_vq()` while unwinding. `teardown_virtqueues()` calls
`teardown_vq()` and is used from `teardown_vq_resources()` on device
setup failure and virtio status changes (`mlx5_vdpa_set_status()`).

**Step 5.3**
Record: `qp_destroy()` calls `mlx5_cmd_exec_in()` for `DESTROY_QP`, then
`mlx5_db_free()` and `rq_buf_free()` → `mlx5_frag_buf_free()`. Those
buffers are the DMA receive queue and doorbell allocated in
`qp_create()` / `rq_buf_alloc()`.

**Step 5.4**
Record: Reachable from vDPA device setup, teardown, and guest driver-
status changes on `CONFIG`-built `mlx5_vdpa`. `teardown_vq()` always
continues into `qp_destroy()` after `destroy_virtqueue()`; a failed
virtqueue destroy only warns and returns. Not a per-packet path.
Privileged vDPA management (host orchestration), not an unprivileged
syscall.

**Step 5.5**
Record: `cq_destroy()` already returns before `cq_frag_buf_free()` /
`mlx5_db_free()` when `mlx5_core_destroy_cq()` fails. No other
`qp_destroy()` copy exists in this driver.

Internal-error behavior, checked in this tree: `mlx5_cmd_exec()` →
`mlx5_cmd_check()` turns `-ENXIO` into `mlx5_internal_err_ret_value()`,
and `MLX5_CMD_OP_DESTROY_QP` returns success there. PCI-down / internal-
error teardown still frees the buffers. The new early return runs only
for a real command failure while the command interface is up.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6-9106-gd1461b6bd0c5b`. Makefile is
`VERSION=7`, `PATCHLEVEL=3`, `SUBLEVEL=6`. At tag `v7.3.6`,
`qp_destroy()` is the buggy version: warn, then free. The bug dates from
2020 and is in this release. Upstream `c099643a5d7c` (committed
2026-11-19, contained in `v7.4-rc6` and `v7.4`) is not an ancestor of
`v7.3.6` or `v7.3.10`.

**Step 6.2**
Record: Clean apply. The v7.3.6 function matches the patch context,
including `vqp->fw` and the same free calls.

**Step 6.3**
Record: No other fix for this failure path is in v7.3.6. `git log
--grep` was not used tree-wide. History of this file between v7.3.6 and
the fix does not change `qp_destroy()`.

## Phase 7: Subsystem

**Step 7.1**
Record: mlx5 vDPA net driver (`drivers/vdpa/mlx5/`). Important for hosts
using ConnectX vDPA, not core kernel code.

**Step 7.2**
Record: Active. Several mlx5 vDPA fixes landed between v7.3.6 and v7.4,
including this one. The buggy function itself had been stable since
2020.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific. Users of the mlx5 vDPA net driver.

**Step 8.2**
Record: Trigger is `DESTROY_QP` failing while the device is still
accepting commands (firmware error, QP still referenced after a failed
virtqueue destroy, bad QP state). Normal teardown and internal-error
teardown do not take this path. Not shown to be hit in the field. Not an
unprivileged userspace trigger.

**Step 8.3**
Record: If it triggers, the device can read freed RQ and doorbell
memory. That is memory corruption / device use-after-free. Severity
HIGH. The replacement behavior is a leak of those two allocations for
the lifetime of the leaked firmware QP.

**Step 8.4**
Record: Benefit is high when the error happens (stops DMA into freed
memory) and low in frequency. Risk is very low: about ten lines, success
path unchanged, same pattern as `cq_destroy()`.

## Phase 9: Synthesis

**Step 9.1**
For: deterministic device use-after-free; same pattern already used for
CQs; tiny and obviously correct; bug present in this 7.3.6 tree since
the driver was introduced; merged by the vhost maintainer; subsystem
maintainer said "Nothing against the change"; applies cleanly; internal-
error path still frees.

Against: static analysis only, never reproduced on hardware, no user
reports; maintainer said it does not deserve a `Fixes:` tag; error path
only; deliberate leak on failure.

Unresolved: the exact firmware syndrome when a virtqueue still
references the QP was not checked against the PRM. The code order in
`teardown_vq()` and the command return path were checked.

**Step 9.2**
1. Obviously correct and tested? PASS for correctness by inspection and
   maintainer acceptance. Runtime testing was not reported; compile-
   tested only.
2. Fixes a real bug that affects users? PASS. The failure path frees
   memory firmware still owns. It is not known to have been hit in
   production.
3. Important? PASS. Device use-after-free / memory corruption, severity
   HIGH, on an error path.
4. Small and contained? PASS. One function, +8/−2.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. v7.3.6 has the pre-fix code verbatim.

**Step 9.3**
Record: No device-ID, quirk, devicetree, build, or documentation
exception. It is a straight bug fix.

**Step 9.4**
This should be backported to this 7.3.6 tree. A failed `DESTROY_QP`
leaves the queue pair alive; freeing its DMA buffer is wrong, and
`cq_destroy()` already refuses to do that. The success path and the
internal-error path (where mlx5 pretends destroy succeeded) stay as they
are. The leak is only on the failure path the patch is fixing.

Verification:
- [Phase 1] Parsed the committed message: Yuho Choi and Michael Tsirkin
  sign-offs, Message-ID `20261102204734.443140-2`. No `Fixes:` or `Cc:
  stable` on the merged text.
- [Phase 1] v2 changelog and maintainer mail: Dragos asked to drop
  `Fixes:`/`Cc: stable`, shorten the message, and print QP type plus
  errno. Author: static analysis, not reproduced on hardware.
- [Phase 2] Diff is `qp_destroy()` only: save `mlx5_cmd_exec_in()`'s
  errno, return before `mlx5_db_free()` / `rq_buf_free()` on failure.
- [Phase 3] `git blame` on the current function: free calls from
  `1a86b377aa21` (2020-08-05); `cq_destroy()` early return from the same
  commit.
- [Phase 3] `git show v7.3.6:drivers/vdpa/mlx5/net/mlx5_vnet.c`: pre-fix
  `qp_destroy()` matches the patch context.
- [Phase 3] `git diff v7.3.6 c099643a5d7c^ --
  drivers/vdpa/mlx5/net/mlx5_vnet.c` does not change `qp_destroy()`.
  `a26b96820b36` does not touch it.
- [Phase 4] `b4 dig -c c099643a5d7c`: v1 `20260926215632.1343807-1`, v2
  `20261102204734.443140-2`. `b4 dig -w`: Dragos Tatulea, Michael
  Tsirkin, Jason Wang, Eugenio Pérez, virtualization list.
- [Phase 4] Dragos review (2026-10-16): "Nothing against the change. But
  it does not deserve a fixes tag."
- [Phase 5] Callers: `setup_vq()` error labels and `teardown_vq()`;
  `teardown_vq()` calls `qp_destroy()` even when `destroy_virtqueue()`
  failed.
- [Phase 5] `mlx5_internal_err_ret_value()` returns `MLX5_CMD_STAT_OK`
  for `MLX5_CMD_OP_DESTROY_QP`, and `mlx5_cmd_check()` returns 0 on
  `-ENXIO` in that case.
- [Phase 6] `make kernelversion` / Makefile: 7.3.6. `git describe HEAD`:
  `v7.3.6-9106-gd1461b6bd0c5b`. `git merge-base --is-ancestor
  c099643a5d7c v7.3.6` and the same for v7.3.7–v7.3.10: not present.
  `git name-rev`: `v7.4-rc6~46^2~14`; ancestor of `v7.4`.
- [Phase 7] MAINTAINERS: `MELLANOX MLX5 VDPA DRIVER`, Dragos Tatulea;
  vhost maintainer Michael Tsirkin.
- [Phase 8] Failure mode: firmware DMA into freed RQ/doorbell memory if
  `DESTROY_QP` fails while the command channel is up. Severity HIGH. No
  in-field repro found.
- UNVERIFIED: exact firmware syndrome when a virtqueue object still
  references the QP. Not required for the verdict; any non-success
  `DESTROY_QP` leaves the success-path free incorrect.

**YES**

 drivers/vdpa/mlx5/net/mlx5_vnet.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/vdpa/mlx5/net/mlx5_vnet.c b/drivers/vdpa/mlx5/net/mlx5_vnet.c
index 0fcb18b5f30ac..6830a80e85430 100644
--- a/drivers/vdpa/mlx5/net/mlx5_vnet.c
+++ b/drivers/vdpa/mlx5/net/mlx5_vnet.c
@@ -479,12 +479,18 @@ static int qp_create(struct mlx5_vdpa_net *ndev, struct mlx5_vdpa_virtqueue *mvq
 static void qp_destroy(struct mlx5_vdpa_net *ndev, struct mlx5_vdpa_qp *vqp)
 {
 	u32 in[MLX5_ST_SZ_DW(destroy_qp_in)] = {};
+	int err;
 
 	MLX5_SET(destroy_qp_in, in, opcode, MLX5_CMD_OP_DESTROY_QP);
 	MLX5_SET(destroy_qp_in, in, qpn, vqp->mqp.qpn);
 	MLX5_SET(destroy_qp_in, in, uid, ndev->mvdev.res.uid);
-	if (mlx5_cmd_exec_in(ndev->mvdev.mdev, destroy_qp, in))
-		mlx5_vdpa_warn(&ndev->mvdev, "destroy qp 0x%x\n", vqp->mqp.qpn);
+	err = mlx5_cmd_exec_in(ndev->mvdev.mdev, destroy_qp, in);
+	if (err) {
+		/* The QP still owns its buffers */
+		mlx5_vdpa_warn(&ndev->mvdev, "destroy %s qp 0x%x failed: %d\n",
+			       vqp->fw ? "fw" : "sw", vqp->mqp.qpn, err);
+		return;
+	}
 	if (!vqp->fw) {
 		mlx5_db_free(ndev->mvdev.mdev, &vqp->db);
 		rq_buf_free(ndev, vqp);
-- 
2.53.0

