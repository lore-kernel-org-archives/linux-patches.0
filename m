Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873237;
	b=2/GAHthJcm8c6ddxKVdbSg05g6/IJbGEA/9HHV6iZf8QN2eCIicVsqz3BRgmjHivhlXe
	 fgEjbo3H8xrQqy+bbc0zN4RuFyCcfutDqh79xlrMiLYAzER66i4cEtYUynmRvN//sFSp8
	 TnmP1WFsXZQczc+WbJYUj47VyWfo0196BKr1tlEGzeNDKV5P8Egn/qxJg66+E/0GX9bwH
	 Tc1Ah1cTsovRifNsUw9cLUvFU263LjkxB/Q2YYByTT744fpExj8mmyZlj3P1+EaLf4wSt
	 bmhKmo8PHpl7j+9xR337hqXSkuRz19oN4who5c43dzi6zygP6NuOwLLpbpF0e7dGpKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=UGUZcK6b1JnHeMVhIHpDlcvFGUepxEGfaLX16YrywsY=;
	b=Z99G53Ti8vo9C3/+vuxPz6CnlsAfCIsPQojm89ApJy1mtcI1VGsb1IXOXFlwZcl/wN4G
	 A9V2XjOp8FMweq0K4yhaSuBnYz1lBgjFRiYmtNqR1kBF5jsEZl2EUiTS4DvfzRtFCyUMm
	 hUlVeTFPV56x1H1PhijSPI708joz483VLqhqQlSO5uTH93MmWsvvqb62Ooej6q3uRgkfm
	 +33fLQXahjik85At67UDE/poKuzfqafMJ9QOty7SMJO8b6EqYKtzQJUgWPPFyiTplR01y
	 suPc7RMz4CuglBFGyRajcGGqjGo9hwUQgDjkFWaaYLbimUg2lOmBtFfDQhmNvna4ckw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lczgNs1W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495E160A2602;
	Mon, 21 Dec 2026 17:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lczgNs1W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1EAE1F000D9;
	Mon, 21 Dec 2026 17:13:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873236;
	bh=UGUZcK6b1JnHeMVhIHpDlcvFGUepxEGfaLX16YrywsY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lczgNs1WZuCpD1TGTbHfksE4wEd/qcKTNO/qLGsShkoDrODSje3Tu3LC347AzL2y1
	 xLsdaH3fiW/mxxCoAbVgV0nIME61+PwWnt+j8C8OIQ7BTASQv17yTxrq75ffh5DYS+
	 5XLYBissxZny3g52xcOh06P4T8GOYNocZNqrofdkjdjMYJTdAgpa2oMeG3qUsEQQwW
	 NYVC3ah0ba3FhZSrjMhYVFPey35Zlcc8whTBf0X1m19FgrOYYfhaB0AIl5qIi7KIRP
	 dm/2fJF7TnCJTPwENYT6wfwnC74wiWEMeWlNSbEa3HdzEqSvmQx/qAidb+ql/gnBof
	 BoIHzx5YMcJHA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Suyuan Wang <stevewong@hust.edu.cn>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	richard@nod.at,
	johannes@sipsolutions.net,
	linux-um@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] um: vector: Don't clean up NAPI that was never set up
Date: Mon, 21 Dec 2026 11:48:57 -0500
Message-ID: <20261221171316.1184659-22-sashal@kernel.org>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

[ Upstream commit 1d7d3e3129ac959233b7832f9374140752afa551 ]

vector_net_open() calls vector_net_close() on any failure once
vp->fds is set, and vector_net_close() then runs napi_disable() and
netif_napi_del() unconditionally. But the NAPI context is only added
and enabled after build_transport_data() and the header buffer
allocations, so a failure in any of those disables a NAPI context that
was never added. napi_disable() locks n->dev, which is still NULL:

  ip link set vec0 up   (vec0:transport=gre,...,rx_key=1, no tx_key)
  Kernel panic - not syncing: Kernel mode fault at addr 0x910
   napi_disable+0x4e/0x9e
   vector_net_close+0x2b9/0x87d
   vector_net_open+0x105d/0x106f
   __dev_open+0x244/0x334

Record in vp->napi_enabled whether vector_net_open() got as far as
enabling NAPI, and only disable and delete it in vector_net_close()
when it did. NAPI is still enabled only after the queues and buffers
that vector_poll() uses are set up.

Found with a static analysis tool and checked by hand.

Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Acked-By: Anton Ivanov <anton.ivanov@cambridgegreys.com>
Link: https://patch.msgid.link/20261119-uml-vector-napi-v1-1-b3751cf4fa60@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The 7.3.6 tree still panics if a UML vector device is brought up and
`vector_net_open()` fails before NAPI is registered. The fix is a small,
tested guard around that cleanup and should be backported here.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [um: vector] [Don't] [clean up NAPI that was never
set up]. The subject is a bug fix: `vector_net_close()` tears down a
NAPI context `vector_net_open()` never registered.

**Step 1.2:** The committed message carries Co-developed-by and Signed-
off-by Kaixuan Li, Signed-off-by Suyuan Wang, Acked-by Anton Ivanov,
Link to the lore thread, and Signed-off-by Johannes Berg. The pipeline
Signed-off-by was ignored.

The original submission, recovered with `b4`, also had `Fixes:
b35507a4cfb2 ("um: Migrate vector drivers to NAPI")` and `Cc:
stable@vger.kernel.org`. Those lines are not in the committed message.
Below the patch delimiter the author reported a UML test.

**Step 1.3:** Record: Once `vp->fds` is set, any later failure in
`vector_net_open()` calls `vector_net_close()`. Close always runs
`napi_disable()` and `netif_napi_del()`, but NAPI is added only after
`build_transport_data()` and the header-buffer allocations.
`napi_disable()` then locks `n->dev`, which is still NULL. Symptom: `ip
link set vec0 up` on a GRE vector device with `rx_key` and no `tx_key`
panics: `Kernel mode fault at addr 0x910` in `napi_disable`, called from
`vector_net_close` from `vector_net_open` from `__dev_open`. Root cause
is cleanup of a NAPI context that was never added.

**Step 1.4:** Record: This is an explicit bug fix, not a disguised
cleanup. The new flag exists only so close can skip teardown that never
happened.

## Phase 2: Diff analysis

**Step 2.1:** Record: `arch/um/drivers/vector_kern.c` and
`arch/um/drivers/vector_kern.h`, +8/−2 in the submitted patch.
Functions: `vector_net_close()`, `vector_net_open()`, and `struct
vector_private`. Single-driver surgical fix.

**Step 2.2:** Record:
- Close used to call `napi_disable()` and `netif_napi_del()` whenever
  `vp->fds` was non-NULL. It now does that only when `vp->napi_enabled`
  is set, then clears the flag.
- Open sets `vp->napi_enabled = true` immediately after `napi_enable()`.
- The header gains a `bool napi_enabled` next to `opened`.

**Step 2.3:** Record: Logic / memory-safety fix. `napi_disable()` does
`netdev_lock(n->dev)`, which is `mutex_lock(&dev->lock)`.
`netif_napi_del()` does the same through `__netif_napi_del()`.
`napi->dev` is assigned only in `netif_napi_add_weight_locked()`. A NAPI
struct that was never added still has a NULL `dev`, so both calls fault.
The flag records that `napi_enable()` ran.

**Step 2.4:** Record: The change is obviously correct and minimal.
`alloc_netdev_mqs()` uses `kvzalloc_flex()`, and `kvzalloc()` sets
`__GFP_ZERO`, so the new bool starts false. There is one `napi_enable()`
site, and it is immediately followed by the flag set, before the IRQ
requests that can still `goto out_close`. A later successful close
clears the flag, so a repeated open starts clean. No new API, no locking
change, no public struct.

## Phase 3: Git history

**Step 3.1:** Record: In v7.3.6, `napi_disable(&vp->napi)` /
`netif_napi_del(&vp->napi)` come from `b35507a4cfb26` (`um: Migrate
vector drivers to NAPI`, 2022-03-11, `v5.17-rc6-7`). That commit is an
ancestor of v7.3.6. The NULL-pointer fault specifically needs
`413f0271f3966` (`net: protect NAPI enablement with netdev_lock()`,
2025-01-15, `v6.13-rc6-1128`), which is also an ancestor of v7.3.6.
v7.3.6's `napi_disable()` is `netdev_lock(n->dev)`.

**Step 3.2:** Record: The committed message has no `Fixes:` tag. The
mailing-list copy fixes `b35507a4cfb26`, which is in this tree. The
early `goto out_close` after `vp->fds` is assigned is also in v7.3.6.

**Step 3.3:** Record: Standalone. Recent vector commits after the v7.3.6
tag touch the same file, including `6d5e2ea6f6384`, which rewrote the
`netif_napi_add_weight()` call. That rewrite is context only. This fix
does not depend on it.

**Step 3.4:** Record: Suyuan Wang has this one vector change. Anton
Ivanov, author of the NAPI migration, Acked it. Johannes Berg committed
it upstream as `1d7d3e3129ac` on 2026-12-02. That upstream commit is not
an ancestor of v7.3.6 (tag date 2026-11-23).

**Step 3.5:** Record: No functional prerequisite.
`napi_enable(&vp->napi)` already exists in v7.3.6, and the bool is
private to this driver.

## Phase 4: Mailing list

**Step 4.1:** Record: `b4 dig` found a single v1:
https://patch.msgid.link/20261119-uml-vector-
napi-v1-1-b3751cf4fa60@gmail.com (Suyuan Wang, 2026-11-19). Lore HTML
returned 403; the full thread was read from the `b4` mbox. No NAK and no
later revision. Anton Ivanov replied the next day with `Acked-By`. The
author tested UML with `seccomp=on`: a GRE device missing `tx_key`
panics without the patch and returns `-EINVAL` with it, including a
repeated attempt. A raw vector device on the host's `lo` still goes up
and down twice.

**Step 4.2:** Record: To Anton Ivanov, Johannes Berg, and Richard
Weinberger; Cc `linux-um` and `linux-kernel`. The vector author Acked,
and the UML maintainer applied it.

**Step 4.3:** Record: The bug report is the patch itself, with a
concrete `ip link set` command and a panic trace. One reporter,
reproduced by the author. Trigger is an administrator configuration
error, not an unprivileged syscall.

**Step 4.4:** Record: Single patch, not a series.

**Step 4.5:** Record: A stable-list search returned 403, so a separate
stable-list thread was not verified. The submission itself is a stable
nomination via `Cc: stable@vger.kernel.org`.

## Phase 5: Code paths

**Step 5.1:** Record: `vector_net_close`, `vector_net_open`, and `struct
vector_private`.

**Step 5.2:** Record: `vector_netdev_ops.ndo_open` is `vector_net_open`;
`ndo_stop` is `vector_net_close`. `__dev_open()` calls `ndo_open`. The
IFF_UP change path calls `__dev_open()`, which is `ip link set up`. The
only other caller of close is the `out_close` label in open.

**Step 5.3:** Record: Close calls `napi_disable()` and
`netif_napi_del()`, both of which take `netdev_lock()` on `napi->dev`.
Open calls `build_transport_data()`, then queue or header allocation,
then `netif_napi_add_weight()` and `napi_enable()`.

**Step 5.4:** Record: Reachable from `ip link set vec0 up` as
root/CAP_NET_ADMIN inside a UML guest built with
`CONFIG_UML_NET_VECTOR`. `build_gre_transport_data()` returns `-EINVAL`
when `rx_key` is set and `tx_key` is not, after `vp->fds` is already set
and before NAPI setup. Header `kmalloc` failure takes the same
`out_close` path. If `vp->fds` itself is NULL, close returns before the
NAPI calls, so that particular failure does not panic.

**Step 5.5:** Record: One `napi_enable()` site and one teardown site. No
sibling copy of this bug in the driver.

## Phase 6: This tree

**Step 6.1:** Record: This checkout is Linux 7.3.6 (`git describe HEAD`
is `v7.3.6-9106-gd1461b6bd0c5b`; Makefile `VERSION/PATCHLEVEL/SUBLEVEL`
is 7.3.6). v7.3.6's `vector_net_close()` still calls `napi_disable()`
and `netif_napi_del()` unconditionally after the `vp->fds` check.
v7.3.6's `vector_net_open()` still `goto out_close` on
`build_transport_data()` failure and on header-buffer allocation failure
before `napi_enable()`. The bug is in this tree. Upstream `1d7d3e3129ac`
is not an ancestor of v7.3.6.

**Step 6.2:** Record: Minor context adjustment. Against the v7.3.6
files, the close hunk applies at an offset and the header hunk applies.
The open hunk does not apply as a blob because its context includes the
`NAPI_POLL_WEIGHT` branch added by `6d5e2ea6f6384`, which is not in
v7.3.6. The resolution is to set `vp->napi_enabled = true` on the
existing line after `napi_enable(&vp->napi)`. No other edit is required.

**Step 6.3:** Record: v7.3.6 has no `napi_enabled` field and no other
guard on this teardown.

## Phase 7: Subsystem

**Step 7.1:** Record: `arch/um` vector network driver,
`CONFIG_UML_NET_VECTOR`. Criticality: PERIPHERAL. It affects UML guests
that use the vector tap/raw/GRE/L2TPv3 transports, not every Linux
system.

**Step 7.2:** Record: The driver has been in tree since 2017 and is
still receiving fixes. The faulty teardown has been there since the 2022
NAPI conversion; the NULL-lock panic has been there since
`netdev_lock()` was added in the 6.14 cycle. Both are in 7.3.6.

## Phase 8: Impact and risk

**Step 8.1:** Record: Platform-specific and config-specific. UML guests
with `CONFIG_UML_NET_VECTOR`.

**Step 8.2:** Record: Trigger is bringing the device up when open fails
after the file descriptors exist and before NAPI is enabled. The
practical case is GRE with `rx_key` and no `tx_key`. Header allocation
failure is the same path under memory pressure. An administrator runs
the command. It is not an unprivileged userspace trigger.

**Step 8.3:** Record: Kernel panic of the UML guest. Severity: CRITICAL
for that guest. Without the fix, the error path never reaches the later
`kfree`s; the fault happens first.

**Step 8.4:** Record: Benefit is high for the users who hit it: a one-
command panic becomes `-EINVAL`, and a normal raw device still opens and
closes. Risk is very low: two files, a zeroed private bool, and no
behavior change on the successful open/stop path. The author tested both
the failing GRE case (including a repeat) and a working raw device
up/down twice.

## Phase 9: Synthesis

**Step 9.1:** For backporting: reproduced UML panic, code path confirmed
in 7.3.6, `napi_disable()` and `netif_napi_del()` both lock `napi->dev`,
that pointer is NULL until `netif_napi_add_weight_locked()`, the private
struct is zeroed, the fix is eight lines, the vector author Acked it,
the UML maintainer applied it, and the author nominated it for stable
against a commit that is in this tree.

Against: UML-only, and the usual trigger is an administrator
configuration error rather than an unprivileged attack. The open hunk
needs a one-line context adjustment because of an unrelated NAPI-weight
change that is not in v7.3.6.

Unresolved: the stable-list archive search returned 403, and the exact
fault address `0x910` was not recomputed as an offset of `struct
net_device`. The NULL `mutex_lock` is verified.

**Step 9.2:**
1. Obviously correct and tested? PASS. Author UML test plus Ack from the
   driver author. The flag is set only after `napi_enable()` and cleared
   on teardown.
2. Fixes a real bug that affects users? PASS. `ip link set vec0 up`
   panics a UML guest.
3. Important issue? PASS. Kernel panic. CRITICAL for
   `CONFIG_UML_NET_VECTOR` guests.
4. Small and contained? PASS. Two files, one driver, about eight lines.
5. No new features or APIs? PASS. Internal bool only.
6. Can apply to this tree? PASS. Close and header hunks apply to v7.3.6.
   The open hunk is the same one-line assignment after the existing
   `napi_enable()`.

**Step 9.3:** Record: Not a device-ID, quirk, DT, build, or
documentation exception. It qualifies as an ordinary crash fix.

**Step 9.4:** Backport it to this 7.3.6 tree. The guest panics on a
normal device-up error path, the repair is local and already tested, and
it does not need any other commit that is absent here.

Verification:
- [Phase 1] Commit message and diff match upstream `1d7d3e3129ac`;
  pipeline tags ignored.
- [Phase 1] `b4` mbox shows `Fixes: b35507a4cfb2`, `Cc:
  stable@vger.kernel.org`, and the UML test note.
- [Phase 2] v7.3.6 close calls `napi_disable`/`netif_napi_del`
  unconditionally; open `goto out_close` happens before `napi_enable` on
  transport and header-buffer failure.
- [Phase 2] `napi_disable()` and `__netif_napi_del()` in v7.3.6 both
  call `netdev_lock(n->dev)`; `napi->dev` is set in
  `netif_napi_add_weight_locked()`.
- [Phase 2] `alloc_netdev_mqs()` uses `kvzalloc_flex()` → `kvzalloc()`
  with `__GFP_ZERO`.
- [Phase 3] `git blame v7.3.6`: NAPI teardown from `b35507a4cfb26`
  (v5.17); `netdev_lock` in `napi_disable` from `413f0271f3966` (v6.14).
  Both `merge-base --is-ancestor` of v7.3.6.
- [Phase 3] `git log -S napi_disable -- arch/um/drivers/vector_kern.c`
  shows only the NAPI migration.
- [Phase 3] Upstream `1d7d3e3129ac` is not an ancestor of v7.3.6 or of
  this branch; local cherry-pick is `20d921ac13a8f`.
- [Phase 4] `b4 dig -c 1d7d3e3129ac` and `-a`/`-w`: v1 only; To Anton
  Ivanov, Johannes Berg, Richard Weinberger; Cc linux-um. Anton Acked.
  Lore WebFetch and stable-list curl returned 403.
- [Phase 5] `ndo_open`/`ndo_stop` wired to these functions; `__dev_open`
  called from the IFF_UP path. GRE `rx_key` without `tx_key` returns
  `-EINVAL` from `build_gre_transport_data()`.
- [Phase 6] `git describe HEAD`: `v7.3.6-9106-gd1461b6bd0c5b`. Makefile
  7.3.6. `git apply --check` of the commit onto v7.3.6 files: close and
  header hunks apply; open hunk fails on `NAPI_POLL_WEIGHT` context from
  `6d5e2ea6f6384`, which `git log v7.3.6..HEAD` shows is not in v7.3.6.
- [Phase 7] `CONFIG_UML_NET_VECTOR` in `arch/um/drivers/Kconfig`, built
  from `vector_kern.o`.
- [Phase 8] Failure mode is a UML kernel fault in `napi_disable` during
  device open. Exact address `0x910` is the author's report; the NULL
  lock is verified in this tree.
- UNVERIFIED: separate stable-list discussion (HTTP 403). UNVERIFIED:
  numeric fault address `0x910` as `offsetof(struct net_device, lock)`.

**YES**

 arch/um/drivers/vector_kern.c | 9 +++++++--
 arch/um/drivers/vector_kern.h | 1 +
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/arch/um/drivers/vector_kern.c b/arch/um/drivers/vector_kern.c
index c36858dac417a..b0f452bcfeaa5 100644
--- a/arch/um/drivers/vector_kern.c
+++ b/arch/um/drivers/vector_kern.c
@@ -1137,8 +1137,12 @@ static int vector_net_close(struct net_device *dev)
 		um_free_irq(vp->tx_irq, dev);
 		vp->tx_irq = 0;
 	}
-	napi_disable(&vp->napi);
-	netif_napi_del(&vp->napi);
+	/* vector_net_open() may fail before setting up NAPI */
+	if (vp->napi_enabled) {
+		napi_disable(&vp->napi);
+		netif_napi_del(&vp->napi);
+		vp->napi_enabled = false;
+	}
 	if (vp->fds->rx_fd > 0) {
 		if (vp->bpf)
 			uml_vector_detach_bpf(vp->fds->rx_fd, vp->bpf);
@@ -1256,6 +1260,7 @@ static int vector_net_open(struct net_device *dev)
 	netif_napi_add_weight(vp->dev, &vp->napi, vector_poll,
 			      get_depth(vp->parsed));
 	napi_enable(&vp->napi);
+	vp->napi_enabled = true;
 
 	/* READ IRQ */
 	err = um_request_irq(
diff --git a/arch/um/drivers/vector_kern.h b/arch/um/drivers/vector_kern.h
index 417834793658f..bdbaeb86817db 100644
--- a/arch/um/drivers/vector_kern.h
+++ b/arch/um/drivers/vector_kern.h
@@ -120,6 +120,7 @@ struct vector_private {
 
 	bool rexmit_scheduled;
 	bool opened;
+	bool napi_enabled;
 	bool in_write_poll;
 	bool in_error;
 
-- 
2.53.0

