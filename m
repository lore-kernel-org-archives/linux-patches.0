Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874730;
	b=f0GxttQ1/6AdrXg0GsjLAg1ACV5Dyf8sLqQroMjWMcWDEWtUCXt5CQP6454BJAmhRnUf
	 o8PIqWAAGqibGDtpWuEh0OGstSE7I9j+z+yQ9OFPwq2ZbjqUMxWKdeg6GOkT00/D1ywt8
	 84vtzgLlaDyua+r2UIVlUvNeI7pYXOG4qibxjQByKkchjl75/I/SGCLKXWsfKMyUepMlR
	 8N2yAHJilvysyq4+virddvNPt4s0XZbGulrIoIjvz0Jstbhv4uO0LOAxQPiI5Ii1s/lTd
	 TFeZpVLD5b7CtjuqrKPU2NQ2YexKobDjwcCRmOjzyShusOJYSPvuEIkhMl0zrTm+QIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874730;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=2ivDgBVkQMySgbaPURBvbWjqQeXUczdCANOcl6dfTqg=;
	b=lQD9VGkWy9OTEFurChHaH66ZivHTL1RAvGD/WcGkKpgvJOF0PkEk3VDcCF+yDdGdFqrD
	 M5eFjlxyjX1d/Twjl1Jm1xpTdgdXLg9v7XSFgqdXDPHwh82q4BZbb8WwjGfx/eTpBGg1d
	 VgbcHlYYZFjlhqRYMyLOkeqwdF+pshn74LR4eVe2qGybVEknsMMCOxEDMNl8BLEIB/3vS
	 6Y48T031NpMTVsUo7W3F9dppOTm5YL79DDV7rzXY7hBdJhNUQOwHxCXWaaVRDD1djcd+J
	 db2wJ9ZB5w4s2QVzuBfxhuq60LCF0s4hh1BGylQR++Z1SqZ+hY62es2VFB1eswJB9Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6Y2JNCB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE0060B7164;
	Mon, 21 Dec 2026 17:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6Y2JNCB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFFFA1F000D9;
	Mon, 21 Dec 2026 17:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874730;
	bh=2ivDgBVkQMySgbaPURBvbWjqQeXUczdCANOcl6dfTqg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S6Y2JNCBAh4MavxAMMKpXRHJvHN51yKMSU7mr0KpaCYBYkuyp9CuHhgah7mkXoQDq
	 6g+07L/zsaeHroaqD3j3JUoqNEue43DzrvEPEDe5uL3Xz+RhwXa8CKDk8UzOCQkCEi
	 h88fL4oQ1MQUM8JtNRzz5KtPT3ZUN2qqnzulSBdSSLy9H3Jri3F8ZBxTG4KAG1llEk
	 QAUZWZGvE+s3hJL0iEZbREIoUQKWLVvOh26w9amFxplfYARbQBkaMSXi9GxDIDyIJu
	 PocPLLTnqhyCp4aHUSnAgb6zU67VewmUzn3SKQv5Amh5/YmGMsa1jWPUaxxnnQzeUt
	 ZnaGvihPmbs6g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Horatio Zhang <hongkun.zhang@amd.com>,
	Hawking Zhang <Hawking.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	Felix.Kuehling@amd.com,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] drm/amdkfd: allow 255 queues per process on GFX 12.1.0
Date: Mon, 21 Dec 2026 12:02:23 -0500
Message-ID: <20261221171316.1184659-828-sashal@kernel.org>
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

From: Horatio Zhang <hongkun.zhang@amd.com>

[ Upstream commit cf8112f6714eb3b955cf663371ce44b70a1d220d ]

GFX 12.1.0 queues are managed by MES, not by the HWS runlist, so the
127 queue limit does not apply.

The topology advertises 32 CP queues plus 16 SDMA engines with 6 queues
each, so creating every queue needs 128 and the last one fails with
-ENOSPC.

Signed-off-by: Horatio Zhang <hongkun.zhang@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `cf8112f6714e` to the checked-out **v7.3.6** tree. Its KFD
driver supports GFX 12.1.0 and enables MES, but rejects a process’s
128th queue before asking the device queue manager to allocate it. The
original submission documents that failure in `KFDQMTest.AllQueues`. The
patch applies cleanly, the patched kernel object builds, and a focused
test confirms that queue 128 passes the corrected limit. [Local queue-
count check](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c:341) ·
[Original test report](https://lore.kernel.org/amd-
gfx/20260907095011.1223820-1-hongkun.zhang@amd.com/)

## Phase 1 — Commit message

- **1.1 Record:** Subsystem `drm/amdkfd`, action `allow`. The patch
  extends the existing 255-queue ceiling to GFX 12.1.0.
- **1.2 Record:** The complete trailers are `Signed-off-by: Horatio
  Zhang <hongkun.zhang@amd.com>`, `Reviewed-by: Hawking Zhang
  <Hawking.Zhang@amd.com>`, and `Signed-off-by: Alex Deucher
  <alexander.deucher@amd.com>`. The commit has no `Fixes:`, `Reported-
  by:`, `Tested-by:`, `Acked-by:`, `Link:`, or `Cc:` trailer.
- **1.3 Record:** The author reports a topology with 32 command-
  processor queues and 16 SDMA engines offering six queues each. That
  totals 128. The last creation returns `-ENOSPC` because KFD applies a
  limit inherited from the HWS runlist to a GPU that uses MES. The
  message identifies the hardware IP version and gives no kernel
  release.
- **1.4 Record:** Despite the verb *allow*, this corrects an observable
  mismatch between the capacity KFD advertises and the capacity one
  process can use through the existing queue ioctl. The submission
  identifies the failing SDMA creation call. [Patch
  submission](https://lore.kernel.org/amd-
  gfx/20260907095011.1223820-1-hongkun.zhang@amd.com/)

## Phase 2 — Diff

- **2.1 Record:** One file, `kfd_process_queue_manager.c`, changes by
  **+4/−3**. A single hunk modifies `pqm_create_queue()`, including two
  comment lines.
- **2.2 Record:** Before the patch, GFX 12.1.0 takes the default
  `max_queues = 127`. Afterward, its exact IP version selects `255`. The
  comparison is `queue_count >= max_queues` and runs before queue-slot
  allocation. With 127 queues already created, request 128 therefore
  passes this check after the patch.
- **2.3 Record:** This is a hardware-specific limit-selection bug. The
  2017 commit introducing 127 explains that HWS uses bit 7 of the queue
  count in its map-process packet. Local AMDGPU discovery enables MES on
  GFX 12.1.0, and KFD submits active queues through the MES path. [MES
  selection](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c:3038) · [Queue
  submission](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c:2311)
- **2.4 Record:** Regression risk is low. The exact IP comparison limits
  the scope, the subsequent debug-process override still applies, and
  SDMA allocation and device-wide resource checks still run. Raising the
  ceiling to 255 lets allocation proceed without promising 255 physical
  queues.

## Phase 3 — Git history

- **3.1 Record:** Blame identifies `36c2d7eb5e99` as the source of the
  127 limit and the `-ENOSPC` return, first released in v4.15. The
  hardware-specific mismatch arose later. `1fca2832e02e` added GFX
  12.1.0 to KFD, and `d6d64bf9754c` enabled its MES discovery path. Both
  were present by v7.0-rc1. This dates the relevant code, not the first
  observed failure.
- **3.2 Record:** There is no `Fixes:` target. I inspected the original
  limit and hardware-enablement commits directly and verified the
  relevant code in this checkout.
- **3.3 Record:** `3697b9bd7c69` established the 255-queue exception for
  GFX 9.4.3. Recent changes to the same file include `a107f74c38ed` for
  a queue-ID leak and `9cfce679d88f` for restore validation. Neither
  changes the limit at issue.
- **3.4 Record:** Path-limited author searches found this candidate
  under Horatio Zhang’s name and email through the upstream commit, with
  no other matching KFD commit in that history. `MAINTAINERS` names
  Felix Kuehling for KFD and Alex Deucher as an AMDGPU maintainer.
  Hawking Zhang supplied the review. [KFD
  maintainers](/home/sasha/linux-cve/MAINTAINERS:1217) · [AMDGPU
  maintainers](/home/sasha/linux-cve/MAINTAINERS:22684)
- **3.5 Record:** The patch uses the existing `KFD_GC_VERSION()`,
  `IP_VERSION()`, and 255 branch. The local tree has the required device
  and scheduler support. A clean application and object build confirm
  that it needs no prerequisite backport.

## Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the original submission by patch ID.
  Its revision search found one standalone v1, dated September 7, 2026.
  The retrieved thread contains the patch and Hawking Zhang’s review,
  with no objection, revision request, or stable nomination in either
  message. [Submission and review](https://lore.kernel.org/amd-
  gfx/20260907095011.1223820-1-hongkun.zhang@amd.com/)
- **4.2 Record:** `b4 dig -w` identified `amd-
  gfx@lists.freedesktop.org`, Horatio Zhang, Hawking Zhang, and Jack
  Xiao. Hawking replied with `Reviewed-by`. Alex Deucher’s sign-off is
  in the commit.
- **4.3 Record:** The submission includes a pre-fix
  `KFDQMTest.AllQueues` failure at `KFDQMTest.cpp:365` while creating an
  SDMA queue. The archive search found the report and its quoted review
  reply. The number of affected users and a post-fix hardware test
  result are unverified. [Author’s test
  output](https://lore.kernel.org/amd-
  gfx/20260907095011.1223820-1-hongkun.zhang@amd.com/)
- **4.4 Record:** The revision listing, thread, and author/subject
  search identified a single patch with no companion patch.
- **4.5 Record:** The cross-list subject and failure-text searches
  returned the two `amd-gfx` messages. Direct stable-archive requests
  returned HTTP 403, including on retry, and stable-filtered archive
  queries returned 404. An independent stable-list discussion remains
  unverified and carries no weight in the verdict.

## Phase 5 — Code semantics

- **5.1 Record:** `pqm_create_queue()` is the only modified function.
  Semcode was unavailable, so I used the diff, `git grep`, and source
  inspection.
- **5.2 Record:** There are two direct callers in the driver,
  `kfd_ioctl_create_queue()` for normal userspace requests and
  `kfd_criu_restore_queue()` for checkpoint restore. Both run in process
  context. [Normal creation](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c:446) ·
  [Restore](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c:1096)
- **5.3 Record:** The function looks up the process-device record,
  checks its queue count, assigns a queue ID, initializes the queue, and
  calls `dev->dqm->ops.create_queue()`. `create_queue_cpsch()` checks
  device capacity, allocates an SDMA slot when appropriate, increments
  the process-device count, and calls `add_queue_mes()` for active MES
  queues. [Device queue creation](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c:2243)
- **5.4 Record:** `AMDKFD_IOC_CREATE_QUEUE` dispatches to
  `kfd_ioctl_create_queue()`, which calls the affected function and
  propagates its error. A process with the required device access can
  reach it without a privileged ioctl flag. The separate CRIU operation
  has a capability check. [Ioctl registration](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c:3502)
- **5.5 Record:** GFX 9.4.3, 9.4.4, and 9.5.0 already use 255 in this
  function. KFD allocates a 1,024-entry process queue-ID bitmap, and the
  process-device queue count is an `unsigned int`. Both accommodate the
  proposed ceiling. [Queue-ID allocation](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c:180) · [KFD
  limits](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdkfd/kfd_priv.h:98)

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. This checkout selects the GFX 12.1.0 KFD interface and
  MES block, yet omits 12.1.0 from the 255 branch. The affected code is
  present. [KFD device selection](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdkfd/kfd_device.c:472) · [Local
  limit](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c:347)
- **6.2 Record:** `git apply --check --index` succeeded with a two-line
  offset. I applied the patch without edits to an isolated copy of this
  HEAD and built `kfd_process_queue_manager.o` with AMDGPU and HSA
  enabled. The original checkout’s `.config` disables AMDGPU.
- **6.3 Record:** The targeted history search found earlier queue-limit
  work. Reading the live condition and testing its original behavior
  confirmed that this tree still rejects queue 128 on the target IP.

## Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT**, driver-specific. The affected subsystem
  is AMD KFD compute queue management under
  `drivers/gpu/drm/amd/amdkfd/`.
- **7.2 Record:** The latest 20 local KFD commits show active
  maintenance, including queue restore, doorbell allocation, GPU reset,
  and GFX 12.1 SDMA fixes.

## Phase 8 — Impact and risk

- **8.1 Record:** The affected population is processes using KFD on GFX
  12.1.0 with enough available resources to reach the old ceiling.
  `CONFIG_HSA_AMD` depends on AMDGPU. [KFD
  configuration](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdkfd/Kconfig:6)
- **8.2 Record:** The trigger is deterministic for ordinary queue
  creation. One process has 127 queues on a device and requests another.
  KFD publishes the CP count, SDMA engine counts, and available queues
  per engine. The exact 32 CP and 16 × 6 SDMA combination comes from the
  submitting hardware report. Workload prevalence is unverified.
  [Topology calculation](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdkfd/kfd_topology.c:2128) · [Reported
  topology](https://lore.kernel.org/amd-
  gfx/20260907095011.1223820-1-hongkun.zhang@amd.com/)
- **8.3 Record:** **MEDIUM** severity. A valid userspace queue request
  fails, preventing the reported workload from using the full advertised
  capacity. The documented symptom is a failed operation and test.
- **8.4 Record:** The benefit is concrete for workloads reaching this
  limit. The risk is low because the patch changes one device match and
  preserves downstream resource checks. A compiled test of the original
  and patched admission logic passed **6,168 comparisons**, covering
  counts 0–256, six IP versions, and both debug states.

## Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the reported
  hardware test failure, the local MES and ioctl paths, the existing 255
  precedent, the clean application, the object build, and the boundary
  test. The main limitations are the narrow trigger and lack of a post-
  fix run on matching hardware. No local prerequisite or conflict
  surfaced.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Reviewed exact-IP change,
successful object build, and direct before/after boundary test. Hardware
retest remains unverified. |
| Fixes a real user-visible bug | PASS | The submitted test records an
SDMA creation failure, and the local ioctl propagates the error. |
| Fixes an important issue | PASS | A supported hardware configuration
cannot allocate its advertised queues. Functional severity is medium. |
| Small and contained | PASS | One hunk, one function, +4/−3 including
comments. |
| No new feature or API | PASS | The existing queue ioctl, queue types,
and 255 ceiling are reused. |
| Applies to this tree | PASS | The unmodified patch applies and the
affected object compiles on v7.3.6. |

- **9.3 Record:** This fits the hardware-specific workaround category.
  It corrects a software limit on an already-supported GPU.
- **9.4 Record:** The demonstrated allocation failure and narrow fix
  justify backporting the commit as written to v7.3.6.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, Makefile, `git describe HEAD`, and
commit object. The scoped `master` search had no match. The
`origin/master` search found `cf8112f6714e` with the supplied subject,
body, and trailers. |
| 2 | Compared the upstream parent and commit, counted the diff, and
read the entire local function. Confirmed one changed hunk and the order
of the debug override, count check, and allocation. |
| 3 | Ran bounded blame, path-limited file and author histories, subject
searches, commit inspection, and ancestry checks. Distinguished the
v4.15 HWS limit from the GFX 12.1.0 support present by v7.0. Checked
maintainer roles against `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read both retrieved
messages. Cross-list archive queries recovered the test report and
review. Direct web and stable-filtered queries had the access failures
recorded in 4.5. |
| 5 | Searched callers and read ioctl dispatch, CRIU restore, KFD/MES
setup, queue-count accounting, queue-ID storage, and SDMA allocation.
Confirmed both userspace paths and the continuing resource checks. |
| 6 | Checked local source and related history, dry-ran the patch
against the index, and applied it in isolation. Built the patched x86-64
object and verified its `pqm_create_queue` symbol with `nm`. The
reviewed source file in the original checkout matches HEAD. |
| 7 | Read the KFD and AMDGPU maintainer entries and the latest 20 path-
limited KFD commits. |
| 8 | Compared the author’s topology with the driver’s CP geometry, SDMA
accounting, and sysfs calculations. Compiled and ran the extracted
original and patched limit checks. Queue 128 passes the patched check,
queue 256 hits the new ceiling, and the debug override passes its
boundary cases. |
| 9 | Compared the findings with the checked-out stable rules.
**Unverified:** the host exposes no `/dev/kfd` and its visible GPU has a
different GFX target, so I could not rerun `KFDQMTest.AllQueues` on GFX
12.1.0. User prevalence and independent stable-list discussion also
remain unverified. |

**YES**

 drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
index e4cc31826b008..2b86d359c4065 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
@@ -341,12 +341,13 @@ int pqm_create_queue(struct process_queue_manager *pqm,
 	unsigned int max_queues = 127; /* HWS limit */
 
 	/*
-	 * On GFX 9.4.3/9.5.0, increase the number of queues that
-	 * can be created to 255. No HWS limit on GFX 9.4.3/9.5.0.
+	 * On GFX 9.4.3/9.5.0/12.1.0, increase the number of queues that
+	 * can be created to 255. No HWS limit on GFX 9.4.3/9.5.0/12.1.0.
 	 */
 	if (KFD_GC_VERSION(dev) == IP_VERSION(9, 4, 3) ||
 	    KFD_GC_VERSION(dev) == IP_VERSION(9, 4, 4) ||
-	    KFD_GC_VERSION(dev) == IP_VERSION(9, 5, 0))
+	    KFD_GC_VERSION(dev) == IP_VERSION(9, 5, 0) ||
+	    KFD_GC_VERSION(dev) == IP_VERSION(12, 1, 0))
 		max_queues = 255;
 
 	q = NULL;
-- 
2.53.0

