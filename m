Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874107;
	b=f8p71694n1UqAnYYcqAB0nn9cdYIz23AtYArAN2P/E8DDQnfpdoL1S3/BbwgrEibwIiS
	 dB/yfuaA0X0zm0MBAUueC8JgIVo62O+S2VbgKlWh/j0t9yU/dqpjUpEQPmWc5Gd9PNIUO
	 cexER0iC31a0oWujJ/1rQr1AVSsGhBShT3YtHHi+TdQIK1kCqJ0Q3nvrhXymEI0im5VGG
	 m+1h4CgOVtGXqWv+9i50CE/WkylizJoHjAZRzlGqJx0UBSRGTFGdA6CMZ51mT9AGnDQg8
	 /iUzzyqN5slZa543hNlZI65p0jVMlMtU4Bd/RadGXyp3WqUz1s2Mkr5id/KFTBX8GhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874107;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=SnFRY/rjV+1q/zD2AAxn1EKCj+yLiuwYk9tN/sKYk3I=;
	b=H3ftLfsV7PqywW4t8DBPlzlujl0X991M9mlbHHC7+247o7WMyFvG6pJHfdfS4werBcou
	 GiEdpF6J4IIfLOnTS2y5pmNqmphRv881ExugsuZoZlANx2gyjDzf0cRl7BORx16wuTRpJ
	 r/SQMEOZ1vi+GTMP3WOcQWEPMUS0etz+0rZhudJ6t21+jNFgl+RFznAHRIE0mF+5dGf8v
	 Y5YSVLJSCwkA9qo3SpLJLcbOuvPwXmrTq5Zl3m89/7NBLbU9m67Xigli3W7UK/IABeXiP
	 Sss9xiiAnUHfdRPvg1HtGy1zF4zEUGqu2ZAf7ipnUWB3hJD70HNYrE/FagIS8+UdA8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCRzLrUa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C41960A44D1;
	Mon, 21 Dec 2026 17:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCRzLrUa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F40B1F000DA;
	Mon, 21 Dec 2026 17:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874107;
	bh=SnFRY/rjV+1q/zD2AAxn1EKCj+yLiuwYk9tN/sKYk3I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TCRzLrUausee+rhezI9EkesXNWuD/qsQQx9DxHoft/nx9PaDqRJhZAWzDaNaxCfZ2
	 6QaYzVsdc21xxmTY10Y1abWzVgZsASEWPRUGkUWbHepuKpaUwAIdd7NPz1DX1Z5WLm
	 5vmBBA+KivHcdW/4GQyxhClPKy2XwdC2Tz+758MIU5pANnhtw6AyrYjz8z5baxAu8l
	 k4QzP8xWtEQYVNeY8Do8+VJGLksBveNXJbP73WgMdbD1WzUWwmmqvweQl2HU/F39zr
	 Ah6WAm5NOlNWZErhh39kGs4KHJfhe9ceUnBaK6pYMsg/iJv/dVZ6pzPsBsIt21a9S+
	 SjiGRDUveoXNg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	andrey.grodzovsky@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] drm/sched: document the RCU dependency
Date: Mon, 21 Dec 2026 11:56:39 -0500
Message-ID: <20261221171316.1184659-484-sashal@kernel.org>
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

From: Christian König <christian.koenig@amd.com>

[ Upstream commit 88306bc5e1437cae9a97b44adc14199934d82e88 ]

Tvrtko's patches (506aa8b02a8d "dma-fence: Add safe access helpers and
document the rules") added RCU protection to the returned strings from
get_timeline_name()/get_driver_name() callbacks of the dma_fence
backends.

This fixed use after free problems for a couple of drivers, but we never
documented the consequences for the drm_sched_fence.

Add a few words on the function documentation to note that we need an
RCU grace period between signaling the last hardware fence and
scheduler teardown.

Signed-off-by: Christian König <christian.koenig@amd.com>
Acked-by: Philipp Stanner <phasta@kernel.org>
Link: https://lore.kernel.org/r/20260914182740.1587-2-christian.koenig@amd.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `88306bc5e143` to the checked-out **Linux v7.3.6** tree. It
documents a teardown requirement that already applies here. A fence
reader can obtain the scheduler’s timeline name before the fence signals
and still be using it when signaling completes. The driver must allow
one RCU grace period before tearing down the scheduler. The local DMA-
fence code documents its side of that contract, but `drm_sched_fini()`
omits the caller’s obligation. The upstream commit applies cleanly, and
the updated kernel-doc renders without warnings. [Scheduler
teardown](/home/sasha/linux-
cve/drivers/gpu/drm/scheduler/sched_main.c:1195) · [DMA-fence lifetime
contract](/home/sasha/linux-cve/drivers/dma-buf/dma-fence.c:1186)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `drm/sched`, action `document`. The stated
  intent is to tell driver authors when scheduler teardown is safe after
  signaling the final hardware fence.
- **1.2 Record:** The complete trailers are `Signed-off-by: Christian
  König <christian.koenig@amd.com>`, `Acked-by: Philipp Stanner
  <phasta@kernel.org>`, and `Link: https://lore.kernel.org/r/20260914182
  740.1587-2-christian.koenig@amd.com`. The candidate carries no
  `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, or stable Cc
  trailer. [Original submission](https://lore.kernel.org/r/2026091418274
  0.1587-2-christian.koenig@amd.com)
- **1.3 Record:** The body credits `506aa8b02a8d` with establishing safe
  access to driver-provided fence names. It identifies a missing
  explanation in the scheduler API. It provides no crash trace,
  reproducer, or affected version. The underlying failure is a read from
  freed memory if driver-owned data disappears while a reader still uses
  it.
- **1.4 Record:** The documentation fix is explicit. The diff adds no
  synchronization and changes no executable statement. Runtime
  protection depends on callers observing the documented ordering.

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/gpu/drm/scheduler/sched_main.c`,
  **+5/−0**, one hunk. Only the kernel-doc for `drm_sched_fini()`
  changes. `drm_sched_cancel_remaining_jobs()` appears in the hunk
  header as context.
- **2.2 Record:** Before the change, the comment covers stopping
  submission, canceling jobs, and freeing them. The added paragraph
  tells the caller to wait a grace period after signaling the last
  hardware fence and explains which readers the wait protects.
- **2.3 Record:** This is a lifetime-contract documentation bug. The
  scheduler fence returns `fence->sched->name`. Observing the signaled
  bit prevents a new lookup from entering that callback, while the grace
  period protects a reader that already obtained the name. [Scheduler
  callback](/home/sasha/linux-
  cve/drivers/gpu/drm/scheduler/sched_fence.c:92) · [Signaled-state
  check](/home/sasha/linux-cve/drivers/dma-buf/dma-fence.c:1205)
- **2.4 Record:** The wording agrees with the local DMA-fence contract
  and the scheduler’s hardware-completion path. Kernel-doc rendered the
  patched function with `-Werror`. The hunk introduces no runtime
  regression risk or API change. [Hardware-completion
  callback](/home/sasha/linux-
  cve/drivers/gpu/drm/scheduler/sched_main.c:184)

### Phase 3 — Git history

- **3.1 Record:** Blame traces the current `fence->sched->name` spelling
  to the rename `9b398fa5c24e`. Its predecessor `c14692f0a728`
  introduced the scheduler-name lookup in v4.3. The explicit DMA-fence
  grace-period contract arrived with `506aa8b02a8d` in v6.17. These are
  distinct dates for the lookup and the obligation being documented.
- **3.2 Record:** There is no `Fixes` target. I followed the body’s
  reference instead. `git show 506aa8b02a8d` explicitly requires
  exporters to allow a grace period between signaling and freeing
  driver-private data. An ancestry check confirms it is in local `HEAD`.
- **3.3 Record:** The relevant companion is `3ed11c671ff7`, which
  restored the signaled-bit check alongside the ops-pointer check. It is
  in local `HEAD`. File history also shows `2302669bb4b5`, which moved
  run-queue freeing within `drm_sched_fini()` and explains the differing
  context below the comment.
- **3.4 Record:** Local `MAINTAINERS` lists Christian König as a DRM GPU
  scheduler reviewer and Philipp Stanner as a maintainer. König’s path-
  limited history includes fence-ops RCU work in `f4cc3ab824d6`, as well
  as scheduler fence-error and lifetime changes. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:9049)
- **3.5 Record:** The candidate was patch 2/2. Both the original
  contract and the companion runtime fix are present. The documentation
  can be backported independently to this checkout.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` identified the September 14 submission.
  Archive searches also found a September 9 posting. Stanner pointed out
  that drivers signal the **hardware fence**, which causes the
  scheduler’s finished fence to signal. The revised paragraph uses that
  distinction. On September 15 he requested the originating commit ID
  and matching terminology in the message, then acked it. An automated
  reviewer raised the separate concern of teardown with outstanding
  unsignaled work. The paragraph does not establish that such teardown
  is safe. I found no human NAK or later posting under this subject.
  [September 9 review](https://lkml.iu.edu/2609.1/04605.html) ·
  [September 15 acknowledgement](https://lore.kernel.org/r/1fa1da9650fdd
  7cecb11195134d6fd0e1c3978df.camel@mailbox.org) · [Automated review](ht
  tps://lore.kernel.org/r/20260914184846.4ADC41F000FF@smtp.kernel.org)
- **4.2 Record:** `b4 dig -w` lists scheduler maintainers Stanner,
  Matthew Brost, and Danilo Krummrich, along with Tvrtko Ursulin,
  Jonghyuk Kim, `dri-devel`, and `linux-kernel`. Stanner supplied the
  recorded acknowledgement. [Submission and
  recipients](https://lists.openwall.net/linux-kernel/2026/09/14/2765)
- **4.3 Record:** Kim reported a KASAN slab-use-after-free in
  `drm_sched_fence_get_timeline_name()` and tested the companion runtime
  fix with a mock scheduler. The test covered the already-signaled case.
  It did not measure the frequency of failures on deployed systems or
  test this documentation change. [Reporter’s test results](https://lore
  .kernel.org/r/20260908104910.183638-1-malhyuk97@gmail.com)
- **4.4 Record:** Patch 1/2 fixes the DMA-fence name helpers. Patch 2/2
  explains the remaining obligation on the driver. Kim’s `Reported-by`
  and `Tested-by` belong to the runtime fix. [Companion submission](http
  s://lore.kernel.org/r/20260914182740.1587-1-christian.koenig@amd.com)
- **4.5 Record:** The stable archive contains discussion and a review
  posting for the companion fix. A targeted subject search found no
  stable nomination or objection specific to this documentation patch.
  [Companion stable review](https://lore.kernel.org/r/20260923140652.320
  774198@linuxfoundation.org)

### Phase 5 — Code semantics

- **5.1 Record:** No function body is modified. The documented function
  is `drm_sched_fini()`. The relevant name provider is
  `drm_sched_fence_get_timeline_name()`, shared by the scheduled and
  finished fence ops. [Fence ops](/home/sasha/linux-
  cve/drivers/gpu/drm/scheduler/sched_fence.c:183)
- **5.2 Record:** The local tree has 26 direct calls to
  `drm_sched_fini()` across AMDGPU, AMD XDNA, Ethos-U, Rocket, Etnaviv,
  PowerVR, Lima, MSM, Nouveau, Panfrost, Panthor, V3D, Xe, and the mock
  scheduler. They include driver and queue teardown, VM close, and
  initialization unwind. The documentation therefore reaches multiple
  independent callers.
- **5.3 Record:** `drm_sched_fini()` stops scheduler work, cancels
  delayed timeout work, optionally cancels remaining jobs, and releases
  scheduler resources. It contains no RCU grace-period wait. On the
  completion side, `drm_sched_job_done_cb()` calls
  `drm_sched_job_done()`, which calls `drm_sched_fence_finished()` to
  signal the finished fence. [Teardown
  implementation](/home/sasha/linux-
  cve/drivers/gpu/drm/scheduler/sched_main.c:1207) · [Finished-fence
  signaling](/home/sasha/linux-
  cve/drivers/gpu/drm/scheduler/sched_fence.c:80)
- **5.4 Record:** The sync-file information ioctl reaches
  `sync_fill_fence_info()`, which obtains and copies the timeline name
  inside one RCU read-side critical section. That establishes a
  userspace-facing reader and explains why the name must survive through
  the copy. [Sync-file reader](/home/sasha/linux-cve/drivers/dma-
  buf/sync_file.c:268)
- **5.5 Record:** Panthor supplies a concrete local example. Its group-
  release worker calls `synchronize_rcu()` before freeing queues. Queue
  cleanup calls `drm_sched_fini()` and frees `queue->name`. Commit
  `efe24898485c` explicitly identifies the race between the timeline
  callback and queue cleanup. [Panthor queue
  teardown](/home/sasha/linux-
  cve/drivers/gpu/drm/panthor/panthor_sched.c:913) · [Grace-period
  wait](/home/sasha/linux-
  cve/drivers/gpu/drm/panthor/panthor_sched.c:941)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The Makefile agrees. This tree has the scheduler-name
  lookup, both DMA-fence lifetime protections, and the teardown function
  whose kernel-doc omits the wait.
- **6.2 Record:** The upstream commit’s standard diff passes `git apply
  --check` at a one-line offset. The supplied **20-line-context** diff
  fails literally because this checkout frees run queues earlier in the
  function. Applying the upstream commit’s normal hunk requires no
  source adjustment or prerequisite run-queue change.
- **6.3 Record:** The generic callback documentation, the companion
  runtime fix, and Panthor’s driver-specific wait are present.
  Inspection of the local `drm_sched_fini()` comment and path-limited
  history found no equivalent scheduler teardown paragraph. [Generic
  callback documentation](/home/sasha/linux-cve/include/linux/dma-
  fence.h:152)

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT** under the requested classification. The
  DRM GPU scheduler is shared by multiple graphics and accelerator
  drivers. Its build is controlled by `CONFIG_DRM_SCHED`. [Scheduler
  Makefile](/home/sasha/linux-cve/drivers/gpu/drm/scheduler/Makefile:25)
- **7.2 Record:** The subsystem is active. Its latest 20 local commits
  include run-queue changes, a virtual-runtime race fix, an entity-
  priority bounds fix, and KUnit work. The applicability check above
  accounts for the local teardown differences.

### Phase 8 — Impact and risk

- **8.1 Record:** The immediate audience is authors and maintainers of
  drivers using the DRM scheduler. The underlying lifetime issue
  concerns users of those drivers when fence readers can overlap
  scheduler teardown.
- **8.2 Record:** The relevant condition is a reader still using driver-
  owned data across signaling and teardown. The sync-file query is
  available to a holder of the file descriptor without a capability
  check in that ioctl path. Trigger frequency and a currently failing
  local driver were not established. [Ioctl dispatch](/home/sasha/linux-
  cve/drivers/dma-buf/sync_file.c:391)
- **8.3 Record:** **HIGH** for the underlying failure class. KASAN
  recorded a use-after-free in the timeline callback. The candidate
  corrects documentation. It does not repair a noncompliant caller.
- **8.4 Record:** **Moderate preventive benefit, negligible application
  risk.** The rule appears at the function driver authors call, and
  Panthor’s history demonstrates why it matters. The patch adds no wait,
  latency, locking, or binary behavior.

### Phase 9 — Decision

- **9.1 Record:** Evidence for inclusion is the missing local API
  requirement, the matching DMA-fence contract, a concrete driver
  precedent, maintainer acknowledgement, and clean application. The
  limitation is that the benefit depends on driver authors following the
  rule. The number of affected systems and compliance of every local
  driver remain unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. The
  local stable rules require user benefit and exclude trivial edits
  without it. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Matches the local contract and
completion path. Patched kernel-doc renders with `-Werror`. |
| Fixes a real bug affecting users | PASS | Corrects an API
documentation omission for a lifetime rule implicated in a reported UAF
and a local driver fix. |
| Addresses an important issue | PASS | Teardown ordering protects
readers from freed scheduler data. The benefit here is preventive. |
| Small and contained | PASS | Five added comment lines in one file. |
| No new feature or API | PASS | Function signature and implementation
are untouched. |
| Applies to the local tree | PASS | The canonical hunk applies to
v7.3.6 and renders successfully. |

- **9.3 Record:** The documentation-fix exception applies. This is a
  missing memory-lifetime precondition with a demonstrated reason for
  callers to observe it.
- **9.4 Record:** Backport the upstream documentation hunk to v7.3.6 on
  its technical merit.

### Verification

| Phase | Verification actions and results |
|---|---|
| 1 | Checked repository root, `HEAD`, `git describe`, and Makefile
version. Located the matching upstream commit with a path-limited
subject search on `origin/master`, then checked its full message and
trailers. The checkout has no project-specific memory directory. |
| 2 | Inspected `git show --numstat --patch` and `git diff --check`.
Confirmed a single five-line comment addition and no whitespace errors.
|
| 3 | Blamed the teardown comment, fence callback, and generic callback
documentation. Inspected the predecessor before the field rename,
checked release-tag ancestry, read the referenced and companion commits,
and reviewed path-limited file, function, and author history. Checked
maintainer roles against local `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. Some b4 searches returned server
errors, and direct web opens of lore failed. `lei` retrieved the threads
and stable-archive results. It located both September postings where `b4
-a` listed only the September 14 series. Checked reviewer replies, the
reporter’s test account, recipients, and the stable discussion for the
companion. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source
inspection to enumerate callers, trace hardware completion and the sync-
file reader, compare both fence ops, and verify Panthor’s wait and name
cleanup against blame and `efe24898485c`. |
| 6 | Compared relevant checked-out files with `HEAD`. Ran application
checks against the working tree, index, and an isolated copy of the
`HEAD` file. The standard hunk passed. The 20-line-context hunk failed
at the verified run-queue difference. Applied the standard hunk to the
isolated copy and rendered `drm_sched_fini()` with `scripts/kernel-doc
-Werror`. |
| 7 | Checked scheduler Kconfig and Makefile wiring, `MAINTAINERS`, and
the latest 20 path-limited scheduler commits. |
| 8 | Checked the ioctl dispatcher, RCU-protected string copy, scheduler
completion path, Panthor teardown, and archived KASAN report.
**Unverified:** production frequency, affected-user count, and whether
any specific v7.3.6 driver still violates the rule. |
| 9 | Checked the local stable rules and confirmed upstream ancestry.
The documentation render was tested locally. No kernel runtime or
hardware test was run for this comment-only change. |

**YES**

 drivers/gpu/drm/scheduler/sched_main.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
index 627c151af0dde..61f95d330e1eb 100644
--- a/drivers/gpu/drm/scheduler/sched_main.c
+++ b/drivers/gpu/drm/scheduler/sched_main.c
@@ -1214,6 +1214,11 @@ static void drm_sched_cancel_remaining_jobs(struct drm_gpu_scheduler *sched)
  * is implemented, all jobs will be canceled through it and afterwards cleaned
  * up through &struct drm_sched_backend_ops.free_job. If cancel_job is not
  * implemented, memory could leak.
+ *
+ * The user must wait one RCU grace period between signaling the last hardware-
+ * fence and calling this function because the timeline name returned by
+ * scheduler fences must stay valid until all readers have exited their RCU read
+ * side critical section.
  */
 void drm_sched_fini(struct drm_gpu_scheduler *sched)
 {
-- 
2.53.0

