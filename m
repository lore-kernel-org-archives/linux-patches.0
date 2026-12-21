Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874819;
	b=s/q3hLLqyYh+qCiPA4eefLy7iZ8v2ksouhudTt9jQ7X7paBK4/Ey49KSLrBOnjFs64hL
	 S6HG/eqhAjXZfEprq09CoCV2aCzZob7+66Q1VuCNvI+bsa84WkdVAnZGOi9/MiRq3RbFw
	 8+bR9nYlNdc5cPriZSyT3Bz4qHaP87JJsWhBy+4d+EQyUYE+Zb7nhEHnpwmk+AhjrnZq8
	 ZprAyKnFzZtt9RpeSB3zFeiPkUBs4er63X2JXgFHIwdF3Wmb1oSlOTW6/4E8Fhrr4N6nK
	 XDcfK2JogWgARaM9gEguDner9+IvBcWXKKTl1Bxio99XMFKWtE3rFZXgZYhHKUOKhMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874819;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=a2G0jieIz28VubjQYRQS7tnbAy7OZReQUhKyuaZQZZs=;
	b=zYQFTEHCAQPMGwFUEGxRBUFJjRInCN1GywuyUbuLaRJYgnRyoi1PYWKGO/QiJwhNrkDh
	 LPkqR+cSM2qVqUtlbBqKO5rchbMjLsGnoQD//tZiOqmFstU6Gmjk2a7l5qzkTFCbas70S
	 l5taVUOQjDM91E6YTI4+PZ1yU0/udOwH+T9LfXoQBVqN4vdzMfXkcYy18KwTN5u9BdnhE
	 ZmOsgADPug1JZls6VFUfgSCmYY6s8ltMuo6tYvdMg1YQFSaX+OSTsOotKdE3QHxOg8hAX
	 snW7d2lBybJUzjgL+WOTqTchxvnIC1UvuvlWcSUw6i95H3QTGi88+06EG3x38y8Nzdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5nOUVIe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72918614E710;
	Mon, 21 Dec 2026 17:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5nOUVIe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA8E41F000D9;
	Mon, 21 Dec 2026 17:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874819;
	bh=a2G0jieIz28VubjQYRQS7tnbAy7OZReQUhKyuaZQZZs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R5nOUVIeQvBa8qgL5Yy05jU1ucuJObQZyMIC0RHmIqTzjxj8oc03ckHj6aNZm/JkW
	 1V2BOp+pgz4aQPjELZGqEfWXoMhdCiMroyhk3GJwmgeqXKpJP7JJmmArsP13zWgbKQ
	 AQWweCEi9Scy7WojfUJuAeCf3pOynidqzZ5uPihWE9qU21RVaq3woQXEvOwnTf/+R4
	 jEHmumsDL0MRG+yIjRb+LFYYqeGUKR62K/tC2RXJrYctQQBCXYR+o5IFH58bXcq8L/
	 nq9CxnQ3Udzw8F8wwxYCfod1vKWgwPt/IBuLQpW52Mqoa4afM453Is9fRu0RGH65bu
	 Pjqmgepv2OKxw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] drm/amdgpu/ih6.1: Use IH_SW_RING_SIZE for soft IH ring instead of PAGE_SIZE
Date: Mon, 21 Dec 2026 12:03:13 -0500
Message-ID: <20261221171316.1184659-878-sashal@kernel.org>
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

[ Upstream commit 35976da2ab7b3f9cd71c06b34e8c52c1d9a7568f ]

When there are a lot of retry faults happening, the soft IH ring
can fill up really quickly and possibly overflow. PAGE_SIZE was
too small, use IH_SW_RING_SIZE to match what other GPU generations
are doing.

Signed-off-by: Timur Kristóf <timur.kristof@gmail.com>
Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The IH 6.1 soft ring in this 7.3.6 tree is still allocated at
`PAGE_SIZE`. That is the same undersize that already hangs other AMD
GPUs when retry faults pile up, and this change only brings IH 6.1 in
line with the 16KB ring those generations already use.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [drm/amdgpu/ih6.1] [Use] [size the software
interrupt ring with `IH_SW_RING_SIZE` instead of `PAGE_SIZE`]. The verb
is not "fix", but the body describes an overflow.

**Step 1.2:** Record: tags present are `Signed-off-by: Timur Kristóf
<timur.kristof@gmail.com>`, `Reviewed-by: Tvrtko Ursulin
<tvrtko.ursulin@igalia.com>`, `Reviewed-by: Christian König
<christian.koenig@amd.com>`, `Signed-off-by: Alex Deucher
<alexander.deucher@amd.com>`. No `Fixes:`, no `Reported-by:`, no `Cc:
stable`, no `Link:`. Absence of those tags is expected for this review.
Christian König is the amdgpu maintainer; Alex Deucher applied the
patch.

**Step 1.3:** Record: Under a burst of retry faults the software IH ring
fills and can overflow because `PAGE_SIZE` is too small. The stated
remedy is to use the same `IH_SW_RING_SIZE` as every other GPU
generation. No stack trace, no version range, no reproducer steps in the
message itself.

**Step 1.4:** Record: This is a real bug fix written as a size
correction. The failure mode (dropped retry faults, GPU stuck) is
already documented in this tree by an earlier commit for the other IH
blocks.

## Phase 2: Diff analysis

**Step 2.1:** Record: `drivers/gpu/drm/amd/amdgpu/ih_v6_1.c`, one line
replaced inside `ih_v6_1_sw_init`. Scope is a single-file, one-constant
change.

**Step 2.2:** Record: Before, software init allocates
`adev->irq.ih_soft` with `PAGE_SIZE` and `use_bus_addr = true`. After,
it allocates that ring with `IH_SW_RING_SIZE`. Hardware rings (`ih` at
256KB, `ih1` at `IH_RING_SIZE` on dGPUs) are unchanged. This runs at
driver init, not on an error path.

**Step 2.3:** Record: Ring-capacity bug. `IH_SW_RING_SIZE` is `(16 *
1024)` in `amdgpu_ih.h`, commented as enough for 512 CAM entries. Retry
faults are delegated with `num_dw = 8` (32 bytes) from
`amdgpu_gmc_handle_retry_fault()`. On a 4KB-page build that is 128
entries versus 512. `amdgpu_ih_ring_write()` refuses to publish the new
write pointer when the ring is full, so the interrupt vector is dropped.
IH 6.1 never sets `retry_cam_enabled`, so that drop is also silent: the
overflow `dev_warn_once` only runs when the CAM flag is set.

**Step 2.4:** Record: Obviously correct and minimal. It calls the same
`amdgpu_ih_ring_init()` with a larger power-of-two size that
`amdgpu_ih_ring_init()` already accepts. Extra cost is about 12KB of
coherent DMA per GPU on 4KB pages. On a 64KB-page build `PAGE_SIZE` is
larger than 16KB, so the ring would shrink to the size every other
generation already uses. That is the size the driver comment and the
earlier GFX 9.4.3 overflow fix treat as sufficient.

## Phase 3: Git history

**Step 3.1:** Record: `git blame` attributes the `PAGE_SIZE` allocation
to `0ba96fd3c017f8` (`drm/amdgpu: add ih 6.1 support`, Ben Li, committed
2023-08-07). That commit is an ancestor of this tree. The line is still
`PAGE_SIZE` at `ih_v6_1.c:586`.

**Step 3.2:** Record: No `Fixes:` tag. The missed update is visible from
neighboring history: `bf80d34b6c58ad` (Philip Yang, 2023-07-12,
"drm/amdgpu: Increase soft IH ring size") changed `ih_v6_0`, Navi10,
Vega10, and Vega20 off `PAGE_SIZE` because a 128-entry ring "may
overflow and drop retry faults, causes HW stucks". `bcfb9cee61207b` then
raised `IH_SW_RING_SIZE` to 16KB after GFX 9.4.3 dGPUs logged `IH soft
ring buffer overflow` and applications timed out at 8KB. Both commits
are ancestors of HEAD. IH 6.1 was added a month after the first increase
and kept the old `PAGE_SIZE`.

**Step 3.3:** Record: Recent `ih_v6_1.c` history is IP-block plumbing
and a minor-version fix (`29b5def20a2cc`). Nothing else resizes
`ih_soft`. The change is standalone, not "patch X/Y" in the committed
subject. On the mailing list it was 04/11 of a retry-fault series; the
diff itself does not depend on the other patches.

**Step 3.4:** Record: Timur Kristóf has many amdgpu commits in this tree
(mostly GFX6/7 and SDMA). Christian König reviewed this one; Alex
Deucher applied it. Philip Yang, who wrote the original ring-size fix,
was on the series Cc list.

**Step 3.5:** Record: `IH_SW_RING_SIZE`, `amdgpu_ih_ring_init()`, and
`adev->irq.ih_soft` all exist here. No prerequisite commit is required
for this one-liner to build or to take effect. A sibling patch in the
same series ("Don't perturb HW registers when accessing soft IH ring")
stops `ih_v6_1_set_rptr()` from writing MMIO for the software ring. That
is a separate bug. `ih_v6_1_sw_init()` does not set `use_doorbell` on
`ih_soft`, and `ih_soft.ih_regs` is never filled in, so
`ih_v6_1_set_rptr()` currently takes the register path with a zero
offset. Software rptr/wptr accounting in `amdgpu_ih_process()` still
advances without that patch, which is why the ring can fill and overflow
today. The size change does not need that patch.

## Phase 4: Mailing list

**Step 4.1:** Record: The commit is not in this checkout, so `b4 dig -c
<sha>` had no hash to match. Lore search found the submission. Latest
revision is v4, patch 04/11: https://lore.kernel.org/all/20260828114113.
13523-5-timur.kristof@gmail.com/ . Cover letter: https://lore.kernel.org
/all/20260828114113.13523-1-timur.kristof@gmail.com/ ("Improve retry
fault handling (v4)", 2026-08-28). The committed text and diff match
that v4 patch. v3 was https://lore.kernel.org/all/20260701161721.85681-
6-timur.kristof@gmail.com/ . v2 reordered the series to put bug fixes
first; this patch stayed a one-line size change. No NAK.

**Step 4.2:** Record: Cover letter To/Cc includes Alexander Deucher,
Christian König, Felix Kuehling, Philip Yang, Mukul Joshi, Mario
Limonciello, and amd-gfx. Christian König replied `Reviewed-by` on the
v3 patch: https://lore.kernel.org/all/afb46518-8c45-4fab-8d54-
d578d5b9ee29@amd.com/ . Tvrtko Ursulin's Reviewed-by was already on the
patch. The drm 7.4-rc1 pull (2026-10-22) is after this tree's 7.3.6 tag,
which is why the fix is not here yet.

**Step 4.3:** Record: No separate bugzilla or syzbot report. The failure
mode is the one Philip Yang already reported for the same ring: dropped
retry faults leave the GPU stuck, and an undersized ring produced `IH
soft ring buffer overflow` plus application timeouts. The cover letter
says the series lets Navi 3 and 4 survive most page faults without a
hang or a GPU reset when `amdgpu.noretry=0`.

**Step 4.4:** Record: The series also enables the retry CAM and fixes
fault handling on other blocks. This patch does not enable that hardware
and does not change the delegate path. Those other patches are not
required for the larger ring to be used. Current code already delegates
retry faults from the primary IH ring to `ih_soft`.

**Step 4.5:** Record: A lore stable query for this subject returned HTTP
404, so no stable-list discussion was retrieved. Nobody in the v3/v4
thread added `Cc: stable`. That is not a reason to reject it.

## Phase 5: Code paths

**Step 5.1:** Record: Only `ih_v6_1_sw_init()` is modified.

**Step 5.2:** Record: `ih_v6_1_sw_init` is the IH 6.1 IP block's
software init (`ih_v6_1_ip_funcs.sw_init`).
`amdgpu_discovery_set_ih_ip_blocks()` attaches `ih_v6_1_ip_block` for
OSSSYS `6.1.0`, `6.1.1`, and `6.4.0`. The soft ring is consumed by
`amdgpu_irq_delegate()` → `amdgpu_ih_ring_write()`, then
`amdgpu_irq_handle_ih_soft()` → `amdgpu_ih_process()`.

**Step 5.3:** Record: The changed call is `amdgpu_ih_ring_init()`, which
`dma_alloc_coherent()`s `ring_size + 8` when `use_bus_addr` is true and
rounds the size up to a power of two. 16KB is already a power of two.

**Step 5.4:** Record: Reachable from GPU page faults, not from a generic
syscall. `gmc_v11_0_process_interrupt()` (GC 11.x, which is what pairs
with this era of IH) calls `amdgpu_gmc_handle_retry_fault()`. If the
fault is a retry fault and it arrived on the primary IH ring, the
handler delegates 8 dwords to `ih_soft` and returns. IH 6.1 APUs do not
allocate `ih1`, so faults stay on the primary ring and take that path.
dGPUs redirect client `0xa` to ring 1, so their VM faults are less
dependent on the soft ring. `amdgpu.noretry` defaults to disabled retry
for GC `>= 10.1.0` (`amdgpu_gmc_noretry_set()`). The overflow path is
the supported `amdgpu.noretry=0` configuration, which turns on
`RETRY_PERMISSION_OR_INVALID_PAGE_FAULT`.

**Step 5.5:** Record: `ih_v6_0`, Navi10, Vega10, Vega20, SI, CIK,
Iceland, Tonga, and CZ already pass `IH_SW_RING_SIZE`. IH 7.0 still uses
`PAGE_SIZE` unless the OSS version is 7.1.0; that is a different file
and a different patch in the same series.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6`. Makefile is
`VERSION=7`, `PATCHLEVEL=3`, `SUBLEVEL=6`. The buggy call is present at
`drivers/gpu/drm/amd/amdgpu/ih_v6_1.c:586`. It has been there since IH
6.1 support in 2023. The fix is not in this tree (`git log --grep` on
that file is empty; the source still says `PAGE_SIZE`).

**Step 6.2:** Record: Clean apply. The surrounding function matches the
committed hunk: `ih1` init, `ih_v6_1_init_register_offset()`, then the
`ih_soft` allocation. `IH_SW_RING_SIZE` is already defined.

**Step 6.3:** Record: No other fix for the IH 6.1 soft-ring size is in
this tree. The equivalent fix for the other IH versions is already
present.

## Phase 7: Subsystem

**Step 7.1:** Record: DRM amdgpu interrupt handler. Criticality is
IMPORTANT: it affects every GPU that probes OSSSYS 6.1.0, 6.1.1, or
6.4.0, not the whole kernel.

**Step 7.2:** Record: The file is actively maintained (IP-block rework
through 2024–2025, a minor-version fix on top). The bug is an omission
from 2023, not a regression introduced after 7.3 branched.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific, and only those OSS versions.
Within that, the soft ring is the retry-fault backlog, which matters
when `amdgpu.noretry=0`.

**Step 8.2:** Record: Trigger is a burst of retry faults, which the
author describes as filling the ring quickly. That is a realistic
compute/SVM workload once retry is enabled, not a boot-time path. An
unprivileged process with GPU access can generate the faults, but only
after an administrator has enabled retry. Default desktop graphics on
these ASICs keeps retry off.

**Step 8.3:** Record: Dropped retry-fault vectors. The in-tree
description of the same bug is that the fault is never recovered and the
hardware sticks; the follow-up report was application timeouts plus the
overflow warning. Severity is HIGH for that configuration (GPU hang /
reset), not a host oops.

**Step 8.4:** Record: Benefit is high for anyone who enables retry on
these GPUs, and zero behavior change otherwise aside from a slightly
larger allocation. Risk is very low: one constant, same helper, same
size already shipped for every older IH block in this tree. The 64KB-
page shrink is the only behavior change that is not strictly "bigger
buffer", and it lands on the size the rest of the driver already treats
as the correct one.

## Phase 9: Synthesis

**Step 9.1:** For: the ring really is 128 entries on 4KB pages; overflow
drops fault interrupts and the same bug already hangs GPUs; the fix
matches code that has been in this tree since 2023; one line; maintainer
reviewed; applies cleanly; the buggy code is in 7.3.6. Against: retry is
off by default on GC 10.1 and newer, so typical desktops never enter the
path; the patch shipped inside a larger retry-fault series; on 64KB
pages the ring gets smaller; there is no syzbot report and no `Cc:
stable`. Unresolved: the stable-list search URL 404'd, and this checkout
has no commit object to run `b4 dig` against. Neither gap changes the
code-level conclusion.

**Step 9.2:**
1. Obviously correct and tested? PASS. Same constant and same helper as
   the other IH versions; reviewed by Christian König and applied by
   Alex Deucher. The mechanism was already confirmed on other ASICs in
   this tree.
2. Fixes a real bug that affects users? PASS. IH 6.1 still allocates the
   soft ring at `PAGE_SIZE`, so retry-fault storms drop vectors.
3. Important issue? PASS. Dropped retry faults leave the GPU stuck. Not
   a default-config crash, but a hang in a documented module-parameter
   mode.
4. Small and contained? PASS. One line, one function, one file.
5. No new features or APIs? PASS. Allocation size only.
6. Can apply to this tree? PASS. The line and its context are present;
   `IH_SW_RING_SIZE` already exists.

**Step 9.3:** Record: Not a device-ID, quirk, DT, build, or
documentation exception. It qualifies as an ordinary bug fix.

**Step 9.4:** Backport it to this 7.3.6 tree. The software ring on IH
6.1 was left at the size that the rest of amdgpu already abandoned
because it drops retry faults and sticks the GPU. The correction is the
existing 16KB constant, it does not depend on the rest of the 7.4
series, and it applies as written.

Verification:
- [Phase 1] Parsed subject and body from the review request. Tags: two
  Reviewed-by (Ursulin, König) and SOB from Kristóf and Deucher. No
  Fixes, Reported-by, Cc stable, or Link.
- [Phase 2] Diff is one line in `ih_v6_1_sw_init`: `PAGE_SIZE` →
  `IH_SW_RING_SIZE`.
- [Phase 2] `amdgpu_ih.h:31` defines `IH_SW_RING_SIZE` as `(16 * 1024)`
  "enough for 512 CAM entries".
- [Phase 2] `amdgpu_gmc.c:559` and `:579` delegate with `num_dw = 8` (32
  bytes). 4096/32 = 128 entries; 16384/32 = 512.
- [Phase 2] `amdgpu_ih_ring_write()` (`amdgpu_ih.c:162-169`) does not
  commit `wptr` on a full ring, and warns only if `retry_cam_enabled`.
- [Phase 2] `retry_cam_enabled = true` appears only in `vega20_ih.c` and
  `ih_v7_0.c`, not in `ih_v6_1.c`.
- [Phase 3] `git blame` line 586: `0ba96fd3c017f8` Ben Li, 2023-08-07.
  `git merge-base --is-ancestor` of that commit, `bf80d34b6c58ad`, and
  `bcfb9cee61207b` against HEAD all succeeded.
- [Phase 3] `git show bf80d34b6c58ad`: PAGE_SIZE "can store 128 entries,
  which may overflow and drop retry faults, causes HW stucks".
  `bcfb9cee61207b`: 8KB still overflowed on GFX 9.4.3; 16KB stopped it.
- [Phase 3] `git log --oneline --grep='IH_SW_RING_SIZE for soft' --
  ih_v6_1.c` returned nothing. Source line 586 is still `PAGE_SIZE`.
- [Phase 4] Lore v4 patch `20260828114113.13523-5` matches the committed
  message and diff. Cover `20260828114113.13523-1` lists it as patch 4
  of 11. Christian König Reviewed-by at
  `afb46518-8c45-4fab-8d54-d578d5b9ee29`.
- [Phase 4] Companion patch `20260828114113.13523-4` adds `ih_soft`
  early-outs in `ih_v6_1_get_wptr` and `ih_v6_1_set_rptr`. Not required
  by this size change.
- [Phase 4] Stable lore query returned HTTP 404. UNVERIFIED: no stable-
  list thread was read.
- [Phase 5] Discovery (`amdgpu_discovery.c:2519-2522`) selects
  `ih_v6_1_ip_block` for OSSSYS 6.1.0, 6.1.1, and 6.4.0.
  `gmc_v11_0.c:116-118` calls the retry handler. `ih_v6_1.c:573` skips
  `ih1` on APUs.
- [Phase 5] `amdgpu_gmc_noretry_set()` defaults noretry on for `gc_ver
  >= IP_VERSION(10, 1, 0)`. `gfxhub_v11_5_0.c` programs
  `RETRY_PERMISSION_OR_INVALID_PAGE_FAULT` from `!adev->gmc.noretry`.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Makefile `7.3.6`. Hunk
  context matches `ih_v6_1_sw_init` at lines 573–586.
- [Phase 8] Failure mode taken from `bf80d34b6c58ad` and
  `bcfb9cee61207b` in this tree, plus the overflow drop in
  `amdgpu_ih_ring_write()`. No new user report was found for IH 6.1
  specifically.
- UNVERIFIED: `b4 dig` was not run because this commit object is not in
  the checkout. Lore search was used instead.
- UNVERIFIED: exact product names for OSSSYS 6.1.0/6.1.1/6.4.0 are not
  stated in the driver. The IP-version match above is what the code
  uses.

**YES**

 drivers/gpu/drm/amd/amdgpu/ih_v6_1.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/ih_v6_1.c b/drivers/gpu/drm/amd/amdgpu/ih_v6_1.c
index 9dbc201314108..f6fdb3a950e09 100644
--- a/drivers/gpu/drm/amd/amdgpu/ih_v6_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/ih_v6_1.c
@@ -590,7 +590,7 @@ static int ih_v6_1_sw_init(struct amdgpu_ip_block *ip_block)
 	/* initialize ih control register offset */
 	ih_v6_1_init_register_offset(adev);
 
-	r = amdgpu_ih_ring_init(adev, &adev->irq.ih_soft, PAGE_SIZE, true);
+	r = amdgpu_ih_ring_init(adev, &adev->irq.ih_soft, IH_SW_RING_SIZE, true);
 	if (r)
 		return r;
 
-- 
2.53.0

