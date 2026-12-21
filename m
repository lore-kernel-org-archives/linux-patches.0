Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873256;
	b=mGXIX5PzcjPc69LLolsShAcXi5riWVaf5DlohRBKzoBgx1TnCul+uYbda4j7ETl8FlNW
	 Tj40eAFFeUhQ+uyVDp5GOxpdkQGD6AnBmdw4GO53naYP0VYMwyOpSYSNTLcUjT8aO4cDC
	 BjID7lTdkIYzmduLyk6ejKtJ/C8bFP3DyiJcysSQslrGPTfknQnpJCoduY912w76RQQKq
	 gbwGOyzX9wuxg1m5kM3BoJpj951CVMVXAPmwhC7y5Pxn5c6+1ZcSILK3etn80fK2GZZ6L
	 6IbenRmA9qiLwAzl/HiS6UM359QszRKZU6pSI1Utib2+4P/IQmVckqr8wS1O3DRF9bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873256;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=Z52cyRito3jBBF0f6ykYH/w8oU4HNcRGqkSGToPLSUU=;
	b=mG8xKYPERhT1+gmUV86EufSYBuPe/XNYQUJ3WnsT7XTTBWRbxfTgOTGmgtJsdxsF25fk
	 7N16JoGbAIvhcHJku04ncg8V38GfwsQONXw8TUw7ej4T9jqo+h4AJ2dCnpB0n+fN4QGl2
	 AJUZc/5n7lHyUeFW4HXts7rBDywpSVppTGd/k+ZKvcyeZiHK83Q6wDkZxfhUqTb4a/SiI
	 2SUsrRhIO0k/HqMPHM0YmtaYocRf/7H/Zyced/Svo1PPBPjfvdk0S0opV0XXdiJfiVQyf
	 tloEA7yJHo42fDXYSil2aQLBesZDh+NblDLlunBwnx8W78T1o5LNSe7UQiTMFKeAVbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Kek3I/R8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AC7606A698;
	Mon, 21 Dec 2026 17:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kek3I/R8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8365E1F00AE7;
	Mon, 21 Dec 2026 17:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873256;
	bh=Z52cyRito3jBBF0f6ykYH/w8oU4HNcRGqkSGToPLSUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kek3I/R8b1GbGGyoospsB5nYoQhfg7bJewCyW7dk+ilc0OMjE35qZc4Z9cqwSQQ4x
	 9TOgFQDrFIEqW+iLgwNq8NfwarNyq7uZENhw/aBbqztESR81KQGhEuTR+xrhqcOOVd
	 othaHuWpvZ3CXnsqUlpCnFFI1Y9ZNsZpRVZiRj6EA7SlvyJq+nM4Gwvgu36TPl/VEX
	 7UknHrFGAFMcXmZRypXbzgUoKpNEWXiadxQBJ9pdbwRvt1NIlv4FsBhZB4x4IpUwWI
	 V9PxX/VSMveqbLFKgDYojff9GFvaQfSsc+Wk+Y86azKkc84gKdQQ39mNQwTu7cqsaH
	 x3ZzULeruoPSg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] drm/amdgpu/sdma: Fix executing duplicate commands after recovery on SDMA v4.4.2
Date: Mon, 21 Dec 2026 11:49:07 -0500
Message-ID: <20261221171316.1184659-32-sashal@kernel.org>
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

From: Timur Kristóf <timur.kristof@gmail.com>

[ Upstream commit 0518c66cf841f5f701143ffa72840ad367838490 ]

SDMA v4.4.2 had a custom recovery implementation that
tried to keep ring contents and restore the rptr after
an SDMA soft reset. Later it was changed to use the
more common amdgpu_sdma_reset_engine() implementation.

Currently, SDMA v4.4.2 may execute some commands twice
after a recovery:

1. From the old ring buffer contents at the restored rptr
2. From the contents restored by amdgpu_sdma_reset_engine()
   that calls the ring reset helper functions.

Fix that by removing the code that restores rptr.
This is not needed anymore because amdgpu_sdma_reset_engine()
already saves and restores the contents of both the SDMA gfx
and paging rings, so there is no need to do anything extra.

Signed-off-by: Timur Kristóf <timur.kristof@gmail.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `0518c66cf841` to the checked-out Linux v7.3.6 tree.** Its
SDMA v4.4.2 recovery path can restart a ring at its saved read pointer,
exposing old commands to hardware, while the common reset code
independently saves and re-emits pending work. The patch removes the
hardware replay path. It applies cleanly, both affected C files compile,
and a mocked-register test confirms that both rings restart empty.
Recovery on affected hardware remains unverified.

## Verification

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | **Subsystem** `drm/amdgpu/sdma`. **Verb** `Fix`. The
stated intent is to prevent duplicate command execution after SDMA
v4.4.2 recovery. A path-limited subject search identified upstream
commit `0518c66cf841f5f701143ffa72840ad367838490`. |
| 1.2 Tags | `git show` found exactly two trailers. `Signed-off-by:
Timur Kristóf <timur.kristof@gmail.com>` and `Signed-off-by: Alex
Deucher <alexander.deucher@amd.com>`. There is no `Fixes`, `Reported-
by`, `Tested-by`, `Reviewed-by`, `Acked-by`, `Link`, or `Cc` trailer. |
| 1.3 Body | The author identifies two sources for the same work:
commands exposed by restoring the old read pointer and commands restored
by `amdgpu_sdma_reset_engine()`. The reported symptom is duplicate
execution. The message identifies the SDMA IP version and gives no
kernel release, crash trace, user report, or reproduction procedure. |
| 1.4 Hidden fix | This is an explicit correctness fix. Removing
`cached_rptr` matters because that field controls where hardware resumes
consuming commands. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `git show --numstat` gave `amdgpu_ring.c` **+0/−2**,
`amdgpu_ring.h` **+0/−2**, and `sdma_v4_4_2.c` **+14/−62**. Total
**+14/−66**. The patch changes five functions and removes one private
structure member. |
| 2.2 Hunk behavior | `amdgpu_ring_init()` drops the cache initializer,
and `struct amdgpu_ring` drops the field. `sdma_v4_4_2_stop_queue()`
stops sampling the read pointers. Both `gfx_resume()` and
`page_resume()` lose the `restore` argument and set software WPTR and
both halves of hardware RPTR/WPTR to zero. `inst_start()` calls the
revised functions and retains its own `restore` flag for firmware
handling. Normal initialization already used zero pointers. |
| 2.3 Mechanism | On the old non-guilty path, resume programs the cached
RPTR and then publishes the retained software WPTR. If those positions
enclose pending packets, hardware can consume the old interval. Starting
with equal zero pointers removes that interval before the common helper
publishes recovery work. [GFX resume](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/sdma_v4_4_2.c:713) · [Paging
resume](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/sdma_v4_4_2.c:805) |
| 2.4 Quality | The patch removes one recovery mechanism without adding
allocation, locking, or a userspace interface. One minor defect is
verifiable: `kernel-doc` reports the obsolete `@restore` parameter
description on `sdma_v4_4_2_page_resume()`. Removing that comment line
would resolve the warning. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | Targeted `git blame` attributed the field
and initializer to `4d3c4f4f7f22`, and the cached-pointer recovery to
`fdbfaaaae06b`, first released in v6.15. The commit that created the
overlap was **`59c66cc3605c`**, which added common backup and re-
emission around the existing backend reset. `git show` confirmed the
change. `git merge-base --is-ancestor` placed it in v7.3-rc1 and HEAD,
after v7.2. |
| 3.2 Fixes target | No `Fixes:` target was supplied. The attribution
above comes from the affected lines and the introducing diff. |
| 3.3 File history | The last 20 changes to the touched files included
queue-reset, fence, RAS, and initialization work. The candidate follows
`088c6a324d9f` and `5992cc68111b`, which remove unused SDMA callbacks.
Neither supplies a function or field required by this fix. |
| 3.4 Author | Path-limited author history shows Timur Kristóf
contributed other AMDGPU recovery changes, including `5e996008db321` and
`752480ad62964`. The local `MAINTAINERS` lists Alex Deucher and
Christian König for AMDGPU. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:22684) |
| 3.5 Prerequisites | `0c3c2e334c4f` supplies the caller-handling
argument, and the v4.4.2 callback passes `false`, enabling common
kernel-ring handling. Both that commit and `59c66cc3605c` are ancestors
of HEAD. The candidate builds independently of the surrounding series. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig -c 0518c66cf841` matched patch
3/9 by patch ID. `b4 dig -a` found September 1, 4, and 8 postings. The
cover letters identify them as v2, v3, and v4. This fix entered in v2.
The v3 correction concerned another patch’s paging scheduler, and v4
added a ring-clearing helper. The matching submission is v4, the latest
revision found. [Matched submission](https://lore.kernel.org/amd-
gfx/20260908181052.381126-4-timur.kristof@gmail.com/) · [Revision
history](https://www.mail-archive.com/amd-
gfx@lists.freedesktop.org/msg150975.html) |
| 4.2 Review | `b4 dig -w` confirmed delivery to `amd-gfx`, both listed
maintainers, and other AMDGPU developers. Deucher gave the v2 series his
review subject to correcting patch 7 and later confirmed upstream
acceptance of v4. I found no objection specific to patch 3. [Maintainer
review](https://www.mail-archive.com/amd-
gfx@lists.freedesktop.org/msg150664.html) · [Final series
reply](https://www.mail-archive.com/amd-
gfx@lists.freedesktop.org/msg151212.html) |
| 4.3 Bug report | The submission describes the defect directly. I found
no separate reporter, hardware test result, incident count, or confirmed
crash attributable to this patch. [Patch thread](https://lore-
kernel.gnuweeb.org/amd-
gfx/20260908181052.381126-4-timur.kristof@gmail.com/T/) |
| 4.4 Related patches | Patch 4 removes the remaining guilty-queue
tracking. Patches 5–6 add a helper and clear stale ring contents more
broadly. Those are related follow-ups. Patch 3 independently prevents
this backend from publishing the saved interval. [Series
contents](https://www.mail-archive.com/amd-
gfx@lists.freedesktop.org/msg150975.html) · [Ring-clearing follow-
up](https://www.mail-archive.com/amd-
gfx@lists.freedesktop.org/msg150977.html) |
| 4.5 Stable discussion and access limits | Direct lore requests
returned HTTP 403, and `b4 dig -m` failed with HTTP 503. I read the
discussion through archive mirrors. Both a stable-list mirror and the
Mail Archive returned no match for the exact subject phrase. A separate
stable nomination or objection remains unverified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | Semcode was unavailable. Diff headers and source
inspection identified `amdgpu_ring_init()`, `sdma_v4_4_2_gfx_resume()`,
`sdma_v4_4_2_page_resume()`, `sdma_v4_4_2_inst_start()`, and
`sdma_v4_4_2_stop_queue()`. |
| 5.2 Callers | The common ring initializer has 76 call sites in 66
AMDGPU functions. The two relevant calls are in `sdma_v4_4_2_sw_init()`.
`inst_start()` calls both resume helpers and is called by hardware
initialization, XCP resume, and queue recovery. The common engine reset
calls `stop_queue()` through `stop_kernel_queue`. [Ring
initialization](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/sdma_v4_4_2.c:1496) · [Callback
registration](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/sdma_v4_4_2.c:1342) |
| 5.3 Callees | The resume helpers program pointer registers and publish
WPTR through their ring-specific setters. The common reset calls
`amdgpu_ring_reset_helper_begin()` before stopping the queues and
`amdgpu_ring_reset_helper_end()` after restarting them. The latter tests
the ring and selectively re-emits backed-up packets according to fence
state. With a page queue, the common code calls the start callback for
each ring, and each callback restarts the same SDMA instance. [Engine
reset](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_sdma.c:568) · [Reset
helpers](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c:915) · [Fence
replay](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c:715) |
| 5.4 Reachability | `AMDGPU_CS` permits render-node submissions. A
scheduled SDMA job that times out can reach `amdgpu_job_timedout()` →
`amdgpu_ring_reset()` → `sdma_v4_4_2_reset_queue()` →
`amdgpu_sdma_reset_engine(..., false)`. This path checks recovery
enablement and per-queue reset support. KFD hung-queue recovery also
calls the engine helper with `false`. [IOCTL
registration](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c:3089) · [Timeout
path](/home/sasha/linux-cve/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c:133)
· [KFD caller](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c:2620) |
| 5.5 Similar patterns | A DRM-wide `git grep` found `cached_rptr` only
in its declaration, initializer, and this SDMA backend. Other engines
also use the common reset helpers. The field removal therefore has a
narrow behavioral scope despite its location in a shared header. |

### Phase 6 — Checked-out tree

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned **`v7.3.6`**, commit
`1a0388846138`. The Makefile confirms `7.3.6`. Both the cached-pointer
resume code and the common gfx/paging replay calls are present. [Backend
reset](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/sdma_v4_4_2.c:1680) · [Common
reset](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_sdma.c:553) |
| 6.2 Applicability and tests | `git apply --check --verbose` accepted
every hunk with line offsets only. In a temporary source tree, I applied
the candidate and built `amdgpu_ring.o` and `sdma_v4_4_2.o` with
`CONFIG_DRM_AMDGPU=m`. A separate test executed the patched gfx and page
resume functions and their WPTR setters with mocked registers. All four
ring/register-or-doorbell combinations passed from nonzero initial
pointer state. The checkout’s tracked driver files stayed unmodified. |
| 6.3 Related local fixes | `56b2b97e7893` prevents generic replay of an
empty fence interval. `6b6c4fab8815` preserves pending work when a ring
has no guilty fence. Inspection of both changes confirms that neither
removes the backend’s cached-RPTR writes. They address different parts
of recovery. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT, driver-specific.** The backend controls
DMA command execution. Hardware discovery selects it for SDMA IP 4.4.2,
4.4.4, and 4.4.5. This is a shared backend within AMDGPU. [IP
selection](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c:2836) |
| 7.2 Activity | The last 20 local AMDGPU commits include fixes for
command submission, fences, memory management, and hardware recovery.
Blame and release ancestry date this particular interaction more
precisely than subsystem activity alone. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of the affected AMDGPU backend on hardware
supporting the relevant recovery path. The paging path additionally
requires `has_page_queue`. The common engine helper rejects SR-IOV VFs.
[Reset capability checks](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/sdma_v4_4_2.c:2344) |
| 8.2 Trigger | Recovery must restart an engine with pending commands in
an old ring interval. Ordinary submissions can supply the work. Incident
frequency and an unprivileged user’s ability to force this condition
were not established. |
| 8.3 Severity | **HIGH for command-execution correctness.** The failure
is that a DMA command can run twice during recovery. Confirmed data
corruption, a kernel crash, and a security impact remain unverified. |
| 8.4 Trade-off | **High benefit on affected recoveries, low
implementation risk.** The patch eliminates a specific path to stale
work while preserving fence-aware replay. The main residual uncertainty
is physical reset behavior. The available device reports SDMA 6.1.0, so
the local tests cover pointer programming, not an affected GPU reset. |

### Phase 9 — Synthesis

**9.1 Record:** The strongest evidence for backporting is the
coexistence of both mechanisms in v7.3.6, their verified ordering, and
the clean standalone application and build. The qualifications are the
absence of an affected-hardware test, a kernel-doc warning, and the
default diff length. Frequency and downstream damage remain unknown.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** for the pointer change | Both
modified objects compile. The mocked-register test verifies the empty-
ring starting state on both queues. |
| Fixes a real bug | **PASS** | The backend exposes old pending packets
while common recovery owns command replay. |
| Important issue | **PASS** | Duplicate DMA command execution is a
functional recovery error. |
| Small and contained | **FAIL** on the literal documented size limit |
The change is functionally contained and totals 80 added/deleted lines.
The default unified diff has 163 lines including context, above the
documented 100. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9) |
| No new feature or public API | **PASS** | Removes private state and
arguments from static driver functions. |
| Applies to this tree | **PASS** | Clean apply, successful object
builds, and no missing replay prerequisite. |

**9.3 Record:** No device-ID, quirk, device-tree, build, or
documentation exception applies. This qualifies on the technical merit
of the recovery fix.

**9.4 Record:** The size excess is primarily diff context and removal of
obsolete code. The verified recovery defect and narrow behavioral change
justify backporting the candidate to v7.3.6.

**YES**

 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c |  2 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h |  2 -
 drivers/gpu/drm/amd/amdgpu/sdma_v4_4_2.c | 76 +++++-------------------
 3 files changed, 14 insertions(+), 66 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
index 05220a690b168..d2d360786ddfa 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -355,8 +355,6 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 	ring->buf_mask = (ring->ring_size / 4) - 1;
 	ring->ptr_mask = ring->funcs->support_64bit_ptrs ?
 		0xffffffffffffffff : ring->buf_mask;
-	/*  Initialize cached_rptr to 0 */
-	ring->cached_rptr = 0;
 
 	if (!ring->ring_backup) {
 		ring->ring_backup = kvzalloc(ring->ring_size, GFP_KERNEL);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
index 8dd016736e92f..bc9fd0f354509 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -423,8 +423,6 @@ struct amdgpu_ring {
 
 	bool            is_sw_ring;
 	unsigned int    entry_index;
-	/* store the cached rptr to restore after reset */
-	uint64_t cached_rptr;
 };
 
 #define amdgpu_ring_parse_cs(r, p, job, ib) ((r)->funcs->parse_cs((p), (job), (ib)))
diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v4_4_2.c b/drivers/gpu/drm/amd/amdgpu/sdma_v4_4_2.c
index 6fe3d3d56c406..4ad4753db0eb2 100644
--- a/drivers/gpu/drm/amd/amdgpu/sdma_v4_4_2.c
+++ b/drivers/gpu/drm/amd/amdgpu/sdma_v4_4_2.c
@@ -675,12 +675,11 @@ static uint32_t sdma_v4_4_2_rb_cntl(struct amdgpu_ring *ring, uint32_t rb_cntl)
  *
  * @adev: amdgpu_device pointer
  * @i: instance to resume
- * @restore: used to restore wptr when restart
  *
  * Set up the gfx DMA ring buffers and enable them.
  * Returns 0 for success, error for failure.
  */
-static void sdma_v4_4_2_gfx_resume(struct amdgpu_device *adev, unsigned int i, bool restore)
+static void sdma_v4_4_2_gfx_resume(struct amdgpu_device *adev, unsigned int i)
 {
 	struct amdgpu_ring *ring = &adev->sdma.instance[i].ring;
 	u32 rb_cntl, ib_cntl, wptr_poll_cntl;
@@ -688,7 +687,6 @@ static void sdma_v4_4_2_gfx_resume(struct amdgpu_device *adev, unsigned int i, b
 	u32 doorbell;
 	u32 doorbell_offset;
 	u64 wptr_gpu_addr;
-	u64 rwptr;
 
 	wb_offset = (ring->rptr_offs * 4);
 
@@ -708,32 +706,16 @@ static void sdma_v4_4_2_gfx_resume(struct amdgpu_device *adev, unsigned int i, b
 	WREG32_SDMA(i, regSDMA_GFX_RB_BASE, ring->gpu_addr >> 8);
 	WREG32_SDMA(i, regSDMA_GFX_RB_BASE_HI, ring->gpu_addr >> 40);
 
-	if (!restore)
-		ring->wptr = 0;
+	ring->wptr = 0;
 
 	/* before programing wptr to a less value, need set minor_ptr_update first */
 	WREG32_SDMA(i, regSDMA_GFX_MINOR_PTR_UPDATE, 1);
 
-	/* For the guilty queue, set RPTR to the current wptr to skip bad commands,
-	 * It is not a guilty queue, restore cache_rptr and continue execution.
-	 */
-	if (adev->sdma.instance[i].gfx_guilty)
-		rwptr = ring->wptr;
-	else
-		rwptr = ring->cached_rptr;
-
 	/* Initialize the ring buffer's read and write pointers */
-	if (restore) {
-		WREG32_SDMA(i, regSDMA_GFX_RB_RPTR, lower_32_bits(rwptr << 2));
-		WREG32_SDMA(i, regSDMA_GFX_RB_RPTR_HI, upper_32_bits(rwptr << 2));
-		WREG32_SDMA(i, regSDMA_GFX_RB_WPTR, lower_32_bits(rwptr << 2));
-		WREG32_SDMA(i, regSDMA_GFX_RB_WPTR_HI, upper_32_bits(rwptr << 2));
-	} else {
-		WREG32_SDMA(i, regSDMA_GFX_RB_RPTR, 0);
-		WREG32_SDMA(i, regSDMA_GFX_RB_RPTR_HI, 0);
-		WREG32_SDMA(i, regSDMA_GFX_RB_WPTR, 0);
-		WREG32_SDMA(i, regSDMA_GFX_RB_WPTR_HI, 0);
-	}
+	WREG32_SDMA(i, regSDMA_GFX_RB_RPTR, 0);
+	WREG32_SDMA(i, regSDMA_GFX_RB_RPTR_HI, 0);
+	WREG32_SDMA(i, regSDMA_GFX_RB_WPTR, 0);
+	WREG32_SDMA(i, regSDMA_GFX_RB_WPTR_HI, 0);
 
 	doorbell = RREG32_SDMA(i, regSDMA_GFX_DOORBELL);
 	doorbell_offset = RREG32_SDMA(i, regSDMA_GFX_DOORBELL_OFFSET);
@@ -786,7 +768,7 @@ static void sdma_v4_4_2_gfx_resume(struct amdgpu_device *adev, unsigned int i, b
  * Set up the page DMA ring buffers and enable them.
  * Returns 0 for success, error for failure.
  */
-static void sdma_v4_4_2_page_resume(struct amdgpu_device *adev, unsigned int i, bool restore)
+static void sdma_v4_4_2_page_resume(struct amdgpu_device *adev, unsigned int i)
 {
 	struct amdgpu_ring *ring = &adev->sdma.instance[i].page;
 	u32 rb_cntl, ib_cntl, wptr_poll_cntl;
@@ -794,7 +776,6 @@ static void sdma_v4_4_2_page_resume(struct amdgpu_device *adev, unsigned int i,
 	u32 doorbell;
 	u32 doorbell_offset;
 	u64 wptr_gpu_addr;
-	u64 rwptr;
 
 	wb_offset = (ring->rptr_offs * 4);
 
@@ -802,26 +783,11 @@ static void sdma_v4_4_2_page_resume(struct amdgpu_device *adev, unsigned int i,
 	rb_cntl = sdma_v4_4_2_rb_cntl(ring, rb_cntl);
 	WREG32_SDMA(i, regSDMA_PAGE_RB_CNTL, rb_cntl);
 
-	/* For the guilty queue, set RPTR to the current wptr to skip bad commands,
-	 * It is not a guilty queue, restore cache_rptr and continue execution.
-	 */
-	if (adev->sdma.instance[i].page_guilty)
-		rwptr = ring->wptr;
-	else
-		rwptr = ring->cached_rptr;
-
 	/* Initialize the ring buffer's read and write pointers */
-	if (restore) {
-		WREG32_SDMA(i, regSDMA_PAGE_RB_RPTR, lower_32_bits(rwptr << 2));
-		WREG32_SDMA(i, regSDMA_PAGE_RB_RPTR_HI, upper_32_bits(rwptr << 2));
-		WREG32_SDMA(i, regSDMA_PAGE_RB_WPTR, lower_32_bits(rwptr << 2));
-		WREG32_SDMA(i, regSDMA_PAGE_RB_WPTR_HI, upper_32_bits(rwptr << 2));
-	} else {
-		WREG32_SDMA(i, regSDMA_PAGE_RB_RPTR, 0);
-		WREG32_SDMA(i, regSDMA_PAGE_RB_RPTR_HI, 0);
-		WREG32_SDMA(i, regSDMA_PAGE_RB_WPTR, 0);
-		WREG32_SDMA(i, regSDMA_PAGE_RB_WPTR_HI, 0);
-	}
+	WREG32_SDMA(i, regSDMA_PAGE_RB_RPTR, 0);
+	WREG32_SDMA(i, regSDMA_PAGE_RB_RPTR_HI, 0);
+	WREG32_SDMA(i, regSDMA_PAGE_RB_WPTR, 0);
+	WREG32_SDMA(i, regSDMA_PAGE_RB_WPTR_HI, 0);
 
 	/* set the wb address whether it's enabled or not */
 	WREG32_SDMA(i, regSDMA_PAGE_RB_RPTR_ADDR_HI,
@@ -835,8 +801,7 @@ static void sdma_v4_4_2_page_resume(struct amdgpu_device *adev, unsigned int i,
 	WREG32_SDMA(i, regSDMA_PAGE_RB_BASE, ring->gpu_addr >> 8);
 	WREG32_SDMA(i, regSDMA_PAGE_RB_BASE_HI, ring->gpu_addr >> 40);
 
-	if (!restore)
-		ring->wptr = 0;
+	ring->wptr = 0;
 
 	/* before programing wptr to a less value, need set minor_ptr_update first */
 	WREG32_SDMA(i, regSDMA_PAGE_MINOR_PTR_UPDATE, 1);
@@ -991,9 +956,9 @@ static int sdma_v4_4_2_inst_start(struct amdgpu_device *adev,
 		uint32_t temp;
 
 		WREG32_SDMA(i, regSDMA_SEM_WAIT_FAIL_TIMER_CNTL, 0);
-		sdma_v4_4_2_gfx_resume(adev, i, restore);
+		sdma_v4_4_2_gfx_resume(adev, i);
 		if (adev->sdma.has_page_queue)
-			sdma_v4_4_2_page_resume(adev, i, restore);
+			sdma_v4_4_2_page_resume(adev, i);
 
 		/* set utc l1 enable flag always to 1 */
 		temp = RREG32_SDMA(i, regSDMA_CNTL);
@@ -1696,7 +1661,6 @@ static int sdma_v4_4_2_stop_queue(struct amdgpu_ring *ring)
 	struct amdgpu_device *adev = ring->adev;
 	u32 instance_id = ring->me;
 	u32 inst_mask;
-	uint64_t rptr;
 
 	if (amdgpu_sriov_vf(adev))
 		return -EINVAL;
@@ -1708,18 +1672,6 @@ static int sdma_v4_4_2_stop_queue(struct amdgpu_ring *ring)
 		adev->sdma.instance[instance_id].page_guilty =
 			sdma_v4_4_2_is_queue_selected(adev, instance_id, true);
 
-	/* Cache the rptr before reset, after the reset,
-	* all of the registers will be reset to 0
-	*/
-	rptr = amdgpu_ring_get_rptr(ring);
-	ring->cached_rptr = rptr;
-	/* Cache the rptr for the page queue if it exists */
-	if (adev->sdma.has_page_queue) {
-		struct amdgpu_ring *page_ring = &adev->sdma.instance[instance_id].page;
-		rptr = amdgpu_ring_get_rptr(page_ring);
-		page_ring->cached_rptr = rptr;
-	}
-
 	/* stop queue */
 	inst_mask = 1 << ring->me;
 	sdma_v4_4_2_inst_gfx_stop(adev, inst_mask);
-- 
2.53.0

