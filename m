Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873382;
	b=QIecm1d9rxcAAZ07F1/sw1ZALscWEdAPHUVD1/McjIEbyF/dZH+GafXJc02mmfplBfhu
	 UIMv6OunQFPmP98rj5Guia76T+WLDwZxZ778mupcbRUPDIsMDsGPzKQDEgyvvY7vaRmQR
	 CRtRSx3IpYrH/PoNjOXZWMUY8s1UOfWakrh5CIWC0ZLTZ59sz+WP/T1pyiCmTyoCHdafK
	 BLzj1oPlWvvQRiVHQ/RbebjDY/rRKevRTTHX24eopg3MbGscl31LM9xMCVs8lQJZ2qjmT
	 kCiQ1HFYbMbsjXMMBrk3UxFW86Ccih/YJ5n0sIvS+x7UgDiATSHnZP88M65JJpD/1Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873382;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=b1Sn7N3JSsAUps8zsevA8YeZXifpAARP44GgBiezq0Y=;
	b=HkOveV0vEdj76QIYDV6hHhxqvZmomplSLKZS+ArdAlNwuTNsFAulZfasBL04C37L+zz0
	 8YLxqLTh8KRa3lCh6lIOHgFFG6jl4uSGUE6RuOcwpRAL7/qFFbRvMDca7BhCvvMeTRDea
	 zsl/1ii1JDsHeND79D1nU9yfmc54H05wgB1vnZ30kAm3kDgvki2azjRRkhCSiKVsSp+hy
	 cFApmjGYVR81+5WjqqG5mVYuz+qbdh+/FLYLggjKcyzwcNj80ovq0S3hhQOyVGS8kZPjv
	 i3msg/IJvI+JLrGsJxnLWO5fRPHTJsAKLTt6YJUQvaq3M8jVJWVXHCnJ1BFy/xGF+ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1WV+uwN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65FA0606BA5A;
	Mon, 21 Dec 2026 17:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1WV+uwN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2794B1F000D9;
	Mon, 21 Dec 2026 17:16:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873382;
	bh=b1Sn7N3JSsAUps8zsevA8YeZXifpAARP44GgBiezq0Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o1WV+uwNbZZGw/EUg42dx8P2qh6C1ZwbOBFQxLWdMSbYib1dHoSLPGCcMlXYUDL+T
	 E/fdxiBfB+Y920ZQ36V4CYtBAtz0Z00UVJCuQoxGHz1Y/NCz8B4qwXuXlgpcDPaxoC
	 Z0cxyWl1xTipT+NzDxSoGD9Do/LNitwG/L/UD+3n6OEN8lfYyRZNND88XgjermcfdU
	 JbRMHNbXupAoL8qNYQS474Rox6hCM44+3Zk3Gb6bA0sdKEVjOtRrTNVjEeS8k31HzM
	 6Abe9l8WjYgp5Kq8s/3yzEZio0x0hMCqwztC89KVeDbC9qBuLM3q5kk1CBpxIz+BEs
	 PHgbzKvxsiSyw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Kyle Smith <kyles@hpe.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	axboe@fb.com,
	sagi@grimberg.me,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] nvme: Fix potential gendisk leak in nvme_alloc_ns
Date: Mon, 21 Dec 2026 11:50:16 -0500
Message-ID: <20261221171316.1184659-101-sashal@kernel.org>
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

From: Kyle Smith <kyles@hpe.com>

[ Upstream commit 1e1d36e7610fc2c2c425ea246caf8ea0380d5fd6 ]

Multiple BUGs were seen after the following sequence:
1) ctrl A in subsys A allocs ns nvmeAcAn1 and ns_head nvmeAn1 and sets
   both as live
2) ctrl B in subsys A allocs ns nvmeAcBn1 under ns_head nvmeAn1, but is
   interrupted or stalled between nvme_init_ns_head and healthy return
3) the namespace is removed from subsystem, triggering rescan
4) nvmeAcAn1 completes nvme_ns_remove
5) nvmeAcBn1 allocation returns through an error pathway in nvme_alloc_ns

In this sequence, when nvmeAcBn1 returns, it is the last path and has the
responsibility of shutting down the live ns_head, but does not call
nvme_mpath_shutdown_disk. Failure to call nvme_mpath_shutdown_disk leaves
the gendisk active in sysfs/devfs while components around it are freed.
The result is that a new nvme_ns_head with the same namespace number
cannot be created in sysfs and freed memory can be accessed through
remaining userspace files. Most observed panics were seen from paths
utilizing nvme_find_path, such as nuse_show or blkdev_ioctl, though
occasionally corruption of the dpm list was detected as well.

Fix here is to simply keep ns_head cleanup the same as nvme_ns_remove.
This ensures we don't break delayed removal and that we clean up the
gendisk when appropriate.

Signed-off-by: Kyle Smith <kyles@hpe.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `1e1d36e7610f` to the checked-out Linux `v7.3.6` tree
(`1a0388846138`).** When a failed namespace allocation removes the last
path to a live NVMe multipath disk, this tree drops the namespace-head
reference without unregistering the disk. The author observed kernel
panics and failed namespace recreation. The patch uses the same teardown
helper as normal removal, applies without edits, and passed focused
local checks. [Allocation error path](/home/sasha/linux-
cve/drivers/nvme/host/core.c:4363) · [Normal removal](/home/sasha/linux-
cve/drivers/nvme/host/core.c:4413) · [Author’s
report](https://lists.openwall.net/linux-kernel/2026/11/05/4075)

### Phase 1 — Commit message

| Step | Record |
|---|---|
| 1.1 Subject | Record: `nvme` · `Fix` · Correct last-path gendisk
cleanup in `nvme_alloc_ns()`. |
| 1.2 Tags | Record: `Signed-off-by: Kyle Smith <kyles@hpe.com>`,
`Reviewed-by: Christoph Hellwig <hch@lst.de>`, `Signed-off-by: Keith
Busch <kbusch@kernel.org>`. These are the complete trailers. |
| 1.3 Body | Record: One controller had made the shared head live. A
second controller attached a path but failed to finish allocation.
Removing the first path left the second controller’s error handler
responsible for teardown. Smith reported a stale disk, failure to
recreate the same namespace number, panics in path lookup, and
occasional device power-management list corruption. The message gives no
affected version or stack trace. |
| 1.4 Hidden fix | Record: The fix is explicit. “Leak” understates the
impact because the surviving disk registration exposes callbacks after
teardown has begun. |

### Phase 2 — Diff

| Step | Record |
|---|---|
| 2.1 Inventory | Record: One file, `drivers/nvme/host/core.c`, one
function, `nvme_alloc_ns()`, **4 additions and 12 deletions**. |
| 2.2 Before and after | Record: At `out_unlink_ns`, the old code always
unlinked an empty head from the subsystem and marked it as the last path
only if it had a disk. The patch honors the existing queue-if-no-path
policy before unlinking and records every last path. After the existing
SRCU grace period, it replaces the extra `nvme_put_ns_head()` with
`nvme_mpath_remove_disk()`. The namespace still drops its own head
reference. |
| 2.3 Mechanism | Record: This is a disk-registration lifetime bug.
`device_add_disk()` publishes the head disk. A reference drop alone
skips its matching `del_gendisk()`. The removal helper handles immediate
or delayed teardown and drops the disk’s head reference when removal
completes. [Disk registration contract](/home/sasha/linux-
cve/block/genhd.c:795) |
| 2.4 Quality | Record: The helper runs after the subsystem mutex is
released. It handles a missing disk, rechecks the path list under the
mutex, and uses the live flag to decide whether to unregister the disk.
This preserves the existing delayed-removal policy and the single
reference drop for diskless heads. Regression risk is low. [Removal
helper](/home/sasha/linux-cve/drivers/nvme/host/multipath.c:1383) ·
[Final teardown](/home/sasha/linux-
cve/drivers/nvme/host/multipath.c:694) |

### Phase 3 — Git history

| Step | Record |
|---|---|
| 3.1 Blame and origin | Record: `5396fdac56d8`, first present in
`v5.14-rc3`, moved live-disk shutdown into normal last-path removal
while allocation unwind still only put the head. Blame traces the exact
extra put in this checkout to `ba806c900379`, first present in
`v6.16-rc5`. That change addressed reference accounting for a head that
might never become live. |
| 3.2 Fixes target | Record: The candidate has no `Fixes:` trailer. The
attribution above comes from blame, historical diffs, and release-tag
ancestry. |
| 3.3 Related history | Record: `62188639ec16` introduced delayed head
removal. `ef248d5de446` added the SRCU grace period in this error path.
Both are ancestors of the target. The grace period protects readers
already traversing the path list, but leaves the head disk registered. |
| 3.4 Author | Record: The path-limited author search found this
candidate in its upstream history and no earlier NVMe-host commit under
Kyle Smith’s name in the target history. The local `MAINTAINERS` lists
reviewer Christoph Hellwig and signatory Keith Busch as NVMe
maintainers. [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:19580)
|
| 3.5 Prerequisites | Record: The target has the queue policy, removal
helper, delayed worker, and cancellation handling. `9e221d8cf90b`
explains the naming difference between `nvme_mpath_shutdown_disk()` in
the commit message and `nvme_mpath_remove_disk()` in the diff. No
prerequisite backport was identified. |

### Phase 4 — Mailing-list evidence

| Step | Record |
|---|---|
| 4.1 Original discussion | Record: `b4 dig` matched the submission by
patch ID. Its revision search found one v1. Hellwig reviewed it and
Busch confirmed the upstream commit. The three-message thread contains
no objection, requested change, stable nomination, or post-fix test
result. [Original submission](https://lore.kernel.org/linux-nvme/DM4PR84
MB1590C08CB556D28CBA707E74A0772@DM4PR84MB1590.NAMPRD84.PROD.OUTLOOK.COM/
) · [Full review thread](https://lore.landau.one/lkml/179398160956.36510
19.17847243207833237031.b4-ty@kernel.org/T/) |
| 4.2 Recipients | Record: `b4 dig -w` identified LKML, linux-nvme,
Keith Busch, Jens Axboe, Christoph Hellwig, and Sagi Grimberg. Hellwig
supplied the review. |
| 4.3 Bug report | Record: The original email adds an observation absent
from the commit body. Smith’s setup had a faulty target and a namespace
Identify command timed out in `nvme_update_ns_info_block()`. One
reporting setup is documented. The number of affected users is unknown.
[Original report](https://lists.openwall.net/linux-
kernel/2026/11/05/4075) |
| 4.4 Series | Record: The archive search found the submission and its
two replies. Busch identified it as patch `1/1`. |
| 4.5 Stable discussion | Record: Searches of the stable-list archive by
exact subject and by bug terms returned no matches. I found no stable-
specific technical objection or nomination. |

### Phase 5 — Code semantics

| Step | Record |
|---|---|
| 5.1 Changed functions | Record: Only `nvme_alloc_ns()` changes. |
| 5.2 Callers | Record: Its sole direct caller is `nvme_scan_ns()`,
reached through sequential scanning or asynchronous namespace-list
scanning. `nvme_scan_work()` takes a per-controller scan mutex, so scans
on different controllers can overlap. [Scan caller](/home/sasha/linux-
cve/drivers/nvme/host/core.c:4513) |
| 5.3 Callees | Record: `nvme_init_ns_head()` links the path before
namespace update and disk registration finish. An update error, a frozen
controller, or failed path-disk registration can unwind through the
changed block. On the fixed path, the removal helper rechecks whether
the head is empty and either removes it, schedules delayed removal, or
leaves it for a returning path. |
| 5.4 Reachability | Record: A controller namespace-change notification
queues scan work. On the userspace side, the head’s `nuse` attribute and
block-device ioctl handler both reach `nvme_find_path()`. This
corroborates the author’s reported crash locations. [Notification
handler](/home/sasha/linux-cve/drivers/nvme/host/core.c:4926) · [Sysfs
reader](/home/sasha/linux-cve/drivers/nvme/host/sysfs.c:187) · [NVMe
ioctl](/home/sasha/linux-cve/drivers/nvme/host/ioctl.c:745) |
| 5.5 Sibling pattern | Record: A search of the NVMe host driver found
the corresponding last-path test in `nvme_ns_remove()`. It already uses
the queue-policy check and `nvme_mpath_remove_disk()` that the patch
brings to allocation unwind. |

### Phase 6 — Applicability to this checkout

| Step | Record |
|---|---|
| 6.1 Local bug | Record: The final checkout was exactly `v7.3.6`,
`1a0388846138`. Its allocation unwind still calls the bare
`nvme_put_ns_head()` at line 4384. The shared checkout moved during
review, so I repeated the relevant source and history checks against
this pinned commit and reconfirmed `HEAD` before answering. [Affected
line](/home/sasha/linux-cve/drivers/nvme/host/core.c:4384) |
| 6.2 Application | Record: `git apply --check --verbose` succeeded at
line 4364 with a 14-line offset. The original patch also applied to an
isolated copy of the pinned source and compiled without adaptation. |
| 6.3 Equivalent fixes | Record: The local SRCU fix protects list
readers. The local cdev reference fix addresses failure of
`cdev_device_add()`. Inspection of the allocation unwind confirms the
head-disk unregister operation is still missing. |

### Phase 7 — Subsystem context

| Step | Record |
|---|---|
| 7.1 Criticality | Record: **IMPORTANT**. This is NVMe host multipath
block-device lifetime management. The failure affects storage hosts with
a live multipath namespace head. |
| 7.2 Activity | Record: The last 20 local NVMe-host commits include
namespace-list synchronization, cdev lifetime, and PCI, TCP, and RDMA
fixes. The subsystem is active. |

### Phase 8 — Impact and risk

| Step | Record |
|---|---|
| 8.1 Affected population | Record: Hosts using native NVMe multipath
with a live head disk. The reported case involved multiple controllers
sharing a namespace. |
| 8.2 Trigger | Record: Timing-dependent overlap between path removal
and a failed allocation on another controller. The author observed it
after an Identify timeout. Local source exposes `nuse` read-only with
mode `0444`. An ordinary reader can therefore encounter the stale head
where sysfs permissions allow access. Unprivileged ability to create the
underlying device condition and its field frequency are unverified. |
| 8.3 Severity | Record: **CRITICAL** for a host that encounters it. The
author reported kernel panics, failed namespace recreation, and
occasional power-management list corruption. The verdict does not depend
on assuming privilege escalation or on-disk data loss. |
| 8.4 Trade-off | Record: **High benefit, low regression risk.** The
patch addresses an observed host crash in a narrow error path, reuses
exercised removal logic, and passed checks for immediate removal,
delayed removal, a diskless head, and a surviving path. |

### Phase 9 — Synthesis

**9.1 Record:** Evidence for backporting is the observed panic,
confirmed teardown mismatch, maintainer review, clean application,
successful builds, and focused cleanup tests. The remaining uncertainty
is hardware validation of the patched kernel and how often the overlap
occurs in production.

**9.2 Record:** I applied the six requested criteria against the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Matches normal removal.
Patched objects compiled in both configurations and six isolated cleanup
cases passed. Hardware validation remains unverified. |
| Fixes a real user-visible bug | **PASS** | The author observed panics
and failure to recreate a namespace. |
| Important issue | **PASS** | Kernel panic in a storage-device lifetime
path. |
| Small and contained | **PASS** | One error path in one function,
`+4/−12`. |
| No new feature or API | **PASS** | Uses existing internal teardown and
queue-policy helpers. |
| Applies to the local tree | **PASS** | Clean application and
successful object builds against pinned `v7.3.6`. |

**9.3 Record:** No exception category is needed. This qualifies as a
crash fix.

**9.4 Record:** The missing unregister operation is present in the local
source, the failure was observed, and the established teardown
implementation is available on this tree. Those findings support
backporting the candidate as written.

### Verification

- **Phase 1.** Located the exact upstream commit with a file-scoped
  history search. `git show` and `git interpret-trailers --parse`
  confirmed the subject, body, authorship, and three trailers.
- **Phase 2.** `git show --numstat -p` and `git show --check` confirmed
  the diff and scope. Compared the allocation unwind, normal removal,
  disk registration, final reference release, and block-layer unregister
  contract.
- **Phase 3.** Ran line-range blame, path-limited file and author
  histories, historical `git show`, and `git merge-base --is-ancestor`
  checks against the target and release tags. These established the
  shutdown split, the later extra put, the helper rename, and the
  prerequisites.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. Read
  all three archived messages. Direct browser access to the canonical
  Lore message failed and direct archive-feed requests returned HTTP
  403. The `b4` mailbox, archive-query interface, and web mirrors
  supplied the thread and search results. [Archived discussion](https://
  lore.landau.one/lkml/179398160956.3651019.17847243207833237031.b4-
  ty@kernel.org/T/)
- **Phase 5.** Semcode was unavailable. Used `git grep` and pinned
  source reads to trace both scan paths, the per-controller lock, head
  publication and removal, sysfs access, and ioctl dispatch.
- **Phase 6.** Verified the exact tag, Makefile version, and source
  match. Checked patch application in the checkout and applied it in an
  isolated snapshot. Built x86-64 `core.o` with `CONFIG_NVME_MULTIPATH`
  enabled and disabled, plus `multipath.o` when enabled. The initial
  isolated build lacked an objtool makefile. Restoring the build support
  files from the same commit resolved it, and both builds completed.
- **Phase 7.** Checked the pinned `MAINTAINERS`, Kconfig, driver
  Makefile, and the last 20 path-limited NVMe-host commits.
- **Phase 8.** Checked attribute permissions and the controller-rescan
  privilege check. Ran six isolated tests using the patched cleanup
  block and actual removal-helper bodies with mocked kernel primitives.
  All passed, covering diskless, never-live, immediate, delayed, and
  surviving-path cases.
- **Phase 9.** Checked the local stable rules and confirmed upstream
  ancestry. **Unverified:** post-fix hardware behavior, production
  incidence, and independent crash traces. The focused tests establish
  cleanup decisions and reference handling under their mocks.

**YES**

 drivers/nvme/host/core.c | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 0c4423d98f32e..8b15ec0604c12 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -4396,24 +4396,16 @@ static void nvme_alloc_ns(struct nvme_ctrl *ctrl, struct nvme_ns_info *info)
 	mutex_lock(&ctrl->subsys->lock);
 	list_del_rcu(&ns->siblings);
 	if (list_empty(&ns->head->list)) {
-		list_del_init(&ns->head->entry);
-		/*
-		 * If multipath is not configured, we still create a namespace
-		 * head (nshead), but head->disk is not initialized in that
-		 * case.  As a result, only a single reference to nshead is held
-		 * (via kref_init()) when it is created. Therefore, ensure that
-		 * we do not release the reference to nshead twice if head->disk
-		 * is not present.
-		 */
-		if (ns->head->disk)
-			last_path = true;
+		if (!nvme_mpath_queue_if_no_path(ns->head))
+			list_del_init(&ns->head->entry);
+		last_path = true;
 	}
 	mutex_unlock(&ctrl->subsys->lock);
 
 	/* guarantee not available in head->list */
 	synchronize_srcu(&ns->head->srcu);
 	if (last_path)
-		nvme_put_ns_head(ns->head);
+		nvme_mpath_remove_disk(ns->head);
 	nvme_put_ns_head(ns->head);
  out_cleanup_disk:
 	put_disk(disk);
-- 
2.53.0

