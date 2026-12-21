Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875055;
	b=WQfMSBpQDdTQ0IjeHHHdgCEvl6bQpMDEtkIai/ESNXpRWIoqI9U4NVSog7+ZkpsxSC8f
	 EJqqsm6KWBtDD3UmU49txgDPZo7P9Ihx0CuovDq8TZLrFVUDLIvHETvpKO0+4mL8D/JfR
	 W/7mJs6LZtO7PBkh/MaeS7t4GPa2bgh37g1iijJvfJJ+1tACH0AXwmGYtYGyxNuxXYTuT
	 9LPbMPKHuj69TTjCIfQFI5hF4U9NbnCGp6FEIchjfGhhmBKDYgsFN1LeXhUj883K1oRmT
	 adnP1EiS9Hvyv4HpU2ZM7PZHl6Hp72x3xEdSJjZEh5boV0N4evjmXR0s6jWKk+pgVXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875055;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=HJuijh8LgJDzVYz2aXcAYwjgbeEltQcKmDGZ3ARiMIQ=;
	b=OogyIfBpk4rUpC/qjf3MFRwjYSep6iqMqhqCiLRJWVd4FkaqGsbv3VXnKJsfMq3FJ5eA
	 0z4kkgtxt8IRh7EVi7rdgrN+NXeQviJUIoCBlmxKX7pR+Um3zucKbGkRZIjLITKKj7Lnh
	 Q1GncKfaDaNferPvhuCMwHs71yZVm1u0F7pKTElekA0wOlphCd+j6hjkTEf7BX44nb+ol
	 sB4jV+Byuo8S9FmjuCqsRMOy/NDy8NabZkAcFCPYNew2AefaaNkPbChSyZEi6kE7/4+Iv
	 gufxl7GpQG4c0HYZHXq9ldrEzSmQPQJrZ2iYEeSRR7ukXcG8m2i3T19KcQsIB1nMKiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2HdbcpY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FAC06073519;
	Mon, 21 Dec 2026 17:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2HdbcpY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83A1C1F000E7;
	Mon, 21 Dec 2026 17:44:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875055;
	bh=HJuijh8LgJDzVYz2aXcAYwjgbeEltQcKmDGZ3ARiMIQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n2HdbcpYT0X2HzGjXTigImrFCCJAyfpubStYRsGMKl+BXOSgUKxMqEyWQgdqkauk6
	 Rf0ZAiSXf2e/jj4PrvfPpHzFdGHuHyjWrAki8NDaFS1NP9LLFBM+reNsG3en33Swbt
	 yo6apjV0amRB4IqwDnwGg4F2cdNz4xhtnUfacf0PR2b3W21ZK36SOhtAp/nreB6W3Q
	 fbxolQ6yN96IO046k47AQ/T2yuVqJvlDOI5qMmynwqzgUuinUKUE9bLQ53M1UhXiZx
	 Ek+NZ7oN8EPFXXgRmGsZ+5WnwH2GMJhC+84qrolgYw62LXwAfnpfT6Dxt3Q7mtUoC2
	 1Lr9QBcYwNw/g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Marco Crivellari <marco.crivellari@suse.com>,
	Tejun Heo <tj@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	sgoutham@marvell.com,
	lcherian@marvell.com,
	gakula@marvell.com,
	jerinj@marvell.com,
	hkelam@marvell.com,
	sbhatta@marvell.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] Octeontx2-af: Add WQ_PERCPU to alloc_workqueue users
Date: Mon, 21 Dec 2026 12:05:30 -0500
Message-ID: <20261221171316.1184659-1015-sashal@kernel.org>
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

From: Marco Crivellari <marco.crivellari@suse.com>

[ Upstream commit ae768e41c03e865ec55a70ff1020a18a83976955 ]

This continues the effort to refactor workqueue APIs, which began with
the introduction of new workqueues and a new alloc_workqueue flag in:

    commit 128ea9f6ccfb ("workqueue: Add system_percpu_wq and system_dfl_wq")
    commit 930c2ea566af ("workqueue: Add new WQ_PERCPU flag")

The refactoring is going to alter the default behavior of
alloc_workqueue() to be unbound by default.

With the introduction of the WQ_PERCPU flag (equivalent to !WQ_UNBOUND),
any alloc_workqueue() caller that doesn’t explicitly specify WQ_UNBOUND
must now use WQ_PERCPU. For more details see the Link tag below.

This is also enforced by:

    commit 21c05ca88a548 ("workqueue: Add warnings and ensure one among WQ_PERCPU or WQ_UNBOUND is present")

In order to keep alloc_workqueue() behavior identical, explicitly request
WQ_PERCPU.

Link: https://lore.kernel.org/all/20250221112003.1dSuoGyc@linutronix.de/
Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Marco Crivellari <marco.crivellari@suse.com>
Link: https://patch.msgid.link/20260907094822.121457-1-marco.crivellari@suse.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `ae768e41c03e` to the checked-out v7.3.6 tree.** During
normal PCI probe, the OcteonTX2 Admin Function driver allocates its
function-level reset (FLR) workqueue without either affinity flag. The
local allocator reaches `WARN_ONCE` and supplies `WQ_PERCPU` itself.
Passing that flag explicitly prevents this driver from firing the
warning while producing the same effective flags. If the warning fires
with `panic_on_warn=1`, it can panic the kernel during probe. [Driver
allocation](/home/sasha/linux-
cve/drivers/net/ethernet/marvell/octeontx2/af/rvu.c:3373) · [Allocator
check](/home/sasha/linux-cve/kernel/workqueue.c:5937) · [Panic
handling](/home/sasha/linux-cve/kernel/panic.c:528)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `Octeontx2-af`. Action `Add`. The stated
  intent is to request per-CPU execution explicitly for the FLR queue.
- **1.2 Record:** The five trailers, in order, are `Link` to the
  workqueue design discussion, `Suggested-by: Tejun Heo
  <tj@kernel.org>`, `Signed-off-by: Marco Crivellari
  <marco.crivellari@suse.com>`, `Link` to the submitted patch, and
  `Signed-off-by: Paolo Abeni <pabeni@redhat.com>`. There are no
  `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
  stable `Cc` trailers. [Design discussion](https://lore.kernel.org/all/
  20250221112003.1dSuoGyc@linutronix.de/) · [Patch submission](https://p
  atch.msgid.link/20260907094822.121457-1-marco.crivellari@suse.com)
- **1.3 Record:** The author describes a planned change to the default
  affinity and identifies the commit that warns about omitted flags. The
  message gives no affected release, crash trace, reproducer, or
  hardware incident.
- **1.4 Record:** The migration fixes a present-day issue in this
  checkout. The driver passes exactly the flag combination that the
  allocator diagnoses.

### Phase 2 — Diff analysis

- **2.1 Record:** One file,
  `drivers/net/ethernet/marvell/octeontx2/af/rvu.c`, one function,
  `rvu_flr_init()`, and one line replaced (`+1/−1`).
- **2.2 Record:** The sole hunk changes the flags from `WQ_HIGHPRI |
  WQ_MEM_RECLAIM` to `WQ_HIGHPRI | WQ_MEM_RECLAIM | WQ_PERCPU`. It
  affects queue creation during initialization. The queue name and
  `max_active = 0` are the same on both sides.
- **2.3 Record:** This is an allocator API contract violation. With the
  old argument, the allocator enters the missing-affinity branch, warns
  once at that shared site, and adds `WQ_PERCPU`. The new argument
  bypasses that branch.
- **2.4 Record:** Regression risk is very low. A focused test of the
  local validation code produced effective flags `0x118` for both
  inputs. The old input reached the warning once and the new input
  reached it zero times.

### Phase 3 — Git history

- **3.1 Record:** Blame identifies `4e527f1e5c155` as the change from
  `alloc_ordered_workqueue()` to this `alloc_workqueue()` call, first
  released in v7.1. The missing-flag warning came from `21c05ca88a548`,
  first released in v7.2. The latter is when this omission became
  diagnostic.
- **3.2 Record:** No `Fixes` target was supplied. I inspected the driver
  conversion and the warning-introducing commit directly and verified
  both are ancestors of local `HEAD`.
- **3.3 Record:** The similarly titled `a77fb1ace44ed` converted the
  mailbox queue in `rvu_mbox_init()`. Its diff leaves the FLR allocation
  untouched. The candidate is a standalone follow-up.
- **3.4 Record:** Marco Crivellari authored that mailbox conversion, the
  related networking conversion `27ce71e1ce818`, and the allocator
  warning. `MAINTAINERS` lists other developers as the RVU AF
  maintainers. [RVU AF maintainers](/home/sasha/linux-
  cve/MAINTAINERS:15902)
- **3.5 Record:** All three workqueue commits cited in the message are
  ancestors of `HEAD`. The flag definition from `930c2ea566af` is
  available. The candidate calls no new function and needs no
  prerequisite backport. [Flag definition](/home/sasha/linux-
  cve/include/linux/workqueue.h:406)

### Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` matched the September 7 submission by patch
  ID. The retrieved thread contains the patch and an automated net-next
  application notice. No later revision, human objection, testing
  report, or stable nomination appeared in that thread. [Submission thre
  ad](https://patch.msgid.link/20260907094822.121457-1-
  marco.crivellari@suse.com)
- **4.2 Record:** `b4 dig -w` confirmed recipients included `netdev`,
  `linux-kernel`, workqueue maintainer Tejun Heo, networking maintainer
  Paolo Abeni, and RVU AF maintainers Sunil Goutham, Geetha Sowjanya,
  and Subbaraya Sundeep. The thread supplies no individual review
  endorsements beyond the recorded trailers.
- **4.3 Record:** The earlier link is a design discussion. Frederic
  Weisbecker proposed warning on omitted flags to catch missed callers,
  and Tejun agreed with the staged approach. Neither linked thread
  documents an OcteonTX2 field failure. The affected-user count is
  unknown. [Design-thread exchange](https://lore.kernel.org/all/Z-1-
  _hOEzp9st1wg@slm.duckdns.org/)
- **4.4 Record:** `b4 dig -a` returned the design thread and the single
  September driver patch. An author-and-subject search also found the
  earlier OcteonTX2 conversion. The Git diffs establish that it
  addressed a different queue.
- **4.5 Record:** Stable-archive searches by driver subject and by
  `rvu_afpf_flr` plus `WQ_PERCPU` returned “No results found.” I found
  no stable-specific objection or nomination in those searches.

### Phase 5 — Code semantics

- **5.1 Record:** `rvu_flr_init()` is the only modified function.
- **5.2 Record:** Its sole direct caller is `rvu_probe()`. Probe calls
  it after mailbox initialization and before interrupt registration.
  [Probe sequence](/home/sasha/linux-
  cve/drivers/net/ethernet/marvell/octeontx2/af/rvu.c:3638)
- **5.3 Record:** `rvu_flr_init()` programs the PF reset configuration,
  allocates the queue and work-item array, initializes work items with
  `rvu_flr_handler`, and initializes the mutex. The edit affects only
  the queue allocation. [Function body](/home/sasha/linux-
  cve/drivers/net/ethernet/marvell/octeontx2/af/rvu.c:3360)
- **5.4 Record:** PCI device matching invokes `rvu_probe()` →
  `rvu_flr_init()` → `alloc_workqueue()` → `__alloc_workqueue()` through
  the allocation wrappers. Reaching queue creation is sufficient. A
  reset interrupt is unnecessary. [PCI probe
  dispatch](/home/sasha/linux-cve/drivers/pci/pci-driver.c:476) ·
  [Workqueue wrapper](/home/sasha/linux-cve/kernel/workqueue.c:6030)
- **5.5 Record:** The sibling mailbox queue already passes the same
  three flags. The CGX, representor, and MCS queue allocations inspected
  in the AF directory also specify `WQ_PERCPU`. [Mailbox
  allocation](/home/sasha/linux-
  cve/drivers/net/ethernet/marvell/octeontx2/af/rvu.c:2648)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, commit
  `1a0388846138`. The checkout contains both the driver’s omitted flag
  and the allocator warning.
- **6.2 Record:** The entire local `rvu.c` blob matches the candidate’s
  parent blob. `git apply --check` passed. I applied the patch to a
  temporary copy and compiled the resulting `rvu.o` against the local
  v7.3.6 build headers with x86-64 `COMPILE_TEST`.
- **6.3 Record:** The path-limited history and current source agree. The
  earlier mailbox fix covers its caller, and the FLR caller still
  reaches the missing-flag branch.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, in the requested classification. The
  change is specific to the Marvell OcteonTX2 RVU Admin Function
  networking driver. That driver manages hardware resources for the
  device’s physical and virtual functions. [Driver
  Kconfig](/home/sasha/linux-
  cve/drivers/net/ethernet/marvell/octeontx2/Kconfig:9)
- **7.2 Record:** The AF driver is actively maintained. Its latest 20
  local history entries include fixes for completion-queue state
  tracking, MCS resource cleanup, SR-IOV memory scaling, and mailbox
  lifetime.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is systems with
  `CONFIG_OCTEONTX2_AF` built in or loaded and a matching RVU AF PCI
  device whose probe reaches FLR initialization. [PCI ID
  table](/home/sasha/linux-
  cve/drivers/net/ethernet/marvell/octeontx2/af/rvu.c:44)
- **8.2 Record:** The condition is deterministic at that allocation.
  Whether it prints depends on whether another caller has already fired
  the shared `WARN_ONCE`. The traced entry is PCI probe. Manual driver
  binding is owner-write-only (`0200`), and I found no direct
  unprivileged trigger. [Driver bind attribute](/home/sasha/linux-
  cve/drivers/base/bus.c:277)
- **8.3 Record:** **MEDIUM** under the default warning policy. The
  allocator reports the problem and supplies the intended flag.
  **CRITICAL** if this warning fires with `panic_on_warn=1`, because the
  warning path calls `panic()`. The latter is a verified code
  consequence, with no field incident established. [Warning
  policy](/home/sasha/linux-cve/Documentation/admin-
  guide/sysctl/kernel.rst:893)
- **8.4 Record:** The benefit is confined to affected hardware, but it
  removes a probe-time warning and its conditional panic. The one-line
  change retains the same priority, reclaim behavior, affinity, and
  concurrency argument. The benefit outweighs the very low regression
  risk.

### Phase 9 — Stable criteria and decision

- **9.1 Record:** Evidence for backporting includes a reachable warning,
  identical effective flags, an exact source match, a clean application,
  and a successful object build. The limits are hardware-specific reach
  and the allocator’s existing fallback under the default policy.
  Physical-hardware execution and field incidence remain unverified.
- **9.2 Record:** Applying the [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8):

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Patched object compiled.
  Isolated validation test confirmed the warning difference and equal
  final flags. |
  | Fixes a real user-visible bug | PASS | Normal device probe reaches
  the missing-affinity diagnostic. |
  | Important issue | PASS | Kernel warning by default, conditional
  kernel panic under the documented policy. |
  | Small and contained | PASS | One argument changed in one driver
  function. |
  | No new feature or API | PASS | Uses an existing flag to request the
  existing behavior. |
  | Applies to the local tree | PASS | Identical parent blob and
  successful `git apply --check`. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  runtime warning fix.
- **9.4 Record:** Backport the candidate as written to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located `ae768e41c03e` with a path-limited subject search and read
its complete Git message. Verified the subject, three referenced
commits, five trailers, and absence of a reported incident. |
| 2 | Inspected `git show --numstat --patch`, the flag definitions, and
the allocator body. Confirmed one line replaced and the fallback to
`WQ_PERCPU`. |
| 3 | Ran line-limited blame, inspected the originating diffs, checked
release-tag and `HEAD` ancestry with `git merge-base --is-ancestor`, and
searched file and author history. Distinguished the mailbox conversion
from the FLR allocation. |
| 4 | Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`. Read the two-message
patch thread and the nine-message design thread. Direct web fetches
failed, but `b4` recovered both threads. Lore’s mailbox search returned
related submissions and explicitly returned no results for the two
stable queries and the exact warning-report query. |
| 5 | Searched local call sites and sibling allocations, then read PCI
dispatch, driver probe, FLR initialization, interrupt queueing, and the
allocator wrappers. Confirmed the warning is on the probe path. |
| 6 | Checked `git describe HEAD`, the top-level `Makefile`, tracked
source differences, and blob IDs. Dry-applied the diff, applied it in a
temporary directory, verified the patched blob against the candidate,
compiled `rvu.o`, and inspected its allocation calls. |
| 7 | Read `Kconfig`, the driver Makefile, `MAINTAINERS`, and 20 path-
limited AF history entries to verify scope, maintainership, and
activity. |
| 8 | Read the warning implementation, `__warn()`,
`check_panic_on_warn()`, the sysctl documentation, and bind permissions.
Ran an isolated test using the actual allocator condition and both
source flag expressions, with warnings counted by a stub. The counts
were `1` and `0`, and both results were `0x118`. |
| 9 | Compared the findings with the checkout’s stable rules. No
physical-device runtime test, independent hardware test report, or
affected-user count was verified. |

**YES**

 drivers/net/ethernet/marvell/octeontx2/af/rvu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu.c
index 937b085582b5f..b8f81e068f531 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu.c
@@ -3371,7 +3371,7 @@ static int rvu_flr_init(struct rvu *rvu)
 	}
 
 	rvu->flr_wq = alloc_workqueue("rvu_afpf_flr",
-				      WQ_HIGHPRI | WQ_MEM_RECLAIM, 0);
+				      WQ_HIGHPRI | WQ_MEM_RECLAIM | WQ_PERCPU, 0);
 	if (!rvu->flr_wq)
 		return -ENOMEM;
 
-- 
2.53.0

