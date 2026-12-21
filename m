Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874942;
	b=hmc/5ntArM2hgSl0UaUS9il3wH3jjvkv8L+l5TS84ke45U7l9QTo3VZ12PdSirUB81ss
	 wdTGlhi0GSnZd2kGRZfcZDXFA8ToYDX/a208f5hbUeBLSMnlRvCOREKpz1/OBHV1YhNt4
	 OZnOyGIdBBB6b5Y/M8ZDcA9UPRn2f3ncG9eCRYt1WRmuKF6Fb20UUsljIvMbCzg+3MqQA
	 GLHCzsKeLzuLh04uG/td610W3eDiq1l4+QFVPQ1FKSQ5GDGOpWH0OXVNkd3FMGdy0Eo6D
	 Ld/DT5esJibt5N9aZop8s/TnqkMgeTWBGfuZlLeyckoz14UEyEEBmR8yWw25yZQ2cLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874942;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=k/PrzpwYPWLqJEbbZBgXaIf7LMRaHun5sYjSN1A+V1I=;
	b=sGKNQ0fvhWa7sHmj2grBRww3fpFVHxDGQR8B58qWXDty0+bQs6RASYtUxfeLwJZHjho+
	 7XtcuKtJmbDXm8aq6xRhaFiMEv1T++ZVbUENYVnY2wiA6K/4+VlMJXbPnj5Zu0a2MgUgF
	 4aH9omZXltLHSvSgDFk/qBLk3YCYM80klRF42qBz4YDgef6Cz8J0+BzUxB/2Tm8OfUdIM
	 Cq62a1+AEan7tinh0GKepDPz1ADcBGcDUnIcjnBR/JosWpS9qAUigU7F+13FU0IRqSvr9
	 j5wqO0t9OwShwhT/l/lE0tapI8E5lje7DTn3kGToG7+H1vID4h5svamh+ay2RCWrJ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DlaIAs5x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30EE260C3703;
	Mon, 21 Dec 2026 17:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DlaIAs5x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B33961F000DB;
	Mon, 21 Dec 2026 17:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874942;
	bh=k/PrzpwYPWLqJEbbZBgXaIf7LMRaHun5sYjSN1A+V1I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DlaIAs5xzNDb9THTj+UA/vOE8LbdEZusF3HdWjoKTTQdT5WBkImXzvz+wMaoDLwj4
	 1cOb9lGGumON+zRzt66MwpVUGPW8BlK93XdUUGmAN0YwtGY52GBNYbcb6savytG83L
	 bMICR8BNHgjVgvkroEiW+b2/0/A2WGGDxiLz1VHyZ94uwvQJbXtm5irzcg9xbctT37
	 dZXrxjwzqjbgdxZKLgrXb09osYB84dFQwwhIVKnQ0wYJdmuoRmq8iRVCDlbzuVHPFR
	 /jAoXQFObnBOGCy+VwLfQEs7oRGP3Cl9n6Q1yur6OHDY8jDBrNmdXG/3BfSU1dcMVB
	 5T1CMmx7iQing==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mukul Joshi <mukul.joshi@amd.com>,
	Philip Yang <philip.yang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: Drop BUG_ON in PDE address verification for GFX 12.1
Date: Mon, 21 Dec 2026 12:04:25 -0500
Message-ID: <20261221171316.1184659-950-sashal@kernel.org>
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

From: Mukul Joshi <mukul.joshi@amd.com>

[ Upstream commit 2760bfb1fdd1b9eb336ec7e21f88fdf3a399a444 ]

Update the address mask to support 52-bits addresses when validating the
PDE addresses for GFX 12.1. Currently the address mask was incorrect and
only permitted 48-bits addresses. Additionally, drop the BUG_ON() and
replace it with code to reset the invalid address and valid bit if the
address verification fails. This should help generate a page fault instead
of crashing the kernel.

Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
Reviewed-by: Philip Yang <philip.yang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checked-out tree is Linux 7.3.6. `gmc_v12_1_get_vm_pde()` still
panics on a 48-bit mask while this ASIC already programs a 52-bit
physical address mask, so this commit should be backported here.

## Phase 1: Commit message forensics

**Step 1.1:** Subject is `drm/amdgpu:` / Drop / remove the `BUG_ON` in
GFX 12.1 PDE address verification and accept 52-bit PDE addresses.

**Record:** [drm/amdgpu] [Drop] [BUG_ON in GFX 12.1 PDE address check;
allow 52-bit addresses and fault instead of panicking]

**Step 1.2:** Tags present:
- Signed-off-by: Mukul Joshi \<mukul.joshi@amd.com\> (author)
- Reviewed-by: Philip Yang \<philip.yang@amd.com\>
- Signed-off-by: Alex Deucher \<alexander.deucher@amd.com\> (amdgpu
  maintainer)

No `Fixes:`, `Reported-by:`, `Tested-by:`, `Link:`, or `Cc: stable`.
Absence of those tags is expected for this review.

**Record:** Author SOB, VM reviewer Reviewed-by, maintainer SOB. No
syzbot or stable tag.

**Step 1.3:** The PDE check uses a mask that only allows 48-bit
addresses. GFX 12.1 physical addresses are 52 bits. A failing check hits
`BUG_ON()` and panics. The replacement clears the address and
`AMDGPU_PTE_VALID` so the GPU page-faults.

**Record:** [48-bit PDE check rejects legal 52-bit addresses] [kernel
BUG / panic] [no version range named] [mask too narrow, and `BUG_ON` is
the wrong failure mode]

**Step 1.4:** This is an explicit crash fix, not a cleanup in disguise.

**Record:** Direct bug fix. Not a hidden fix.

## Phase 2: Diff analysis

**Step 2.1:** One file, `drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c`.
Function `gmc_v12_1_get_vm_pde()`. About +6/−1 lines. Single-function
surgical change.

**Record:** [gmc_v12_1.c, +6/−1] [gmc_v12_1_get_vm_pde] [single-file
surgical fix]

**Step 2.2:** Before, after the VRAM MC adjustment, `BUG_ON(*addr &
0xFFFF00000000003FULL)` panics if bits 63:48 or 5:0 are set (only bits
47:6 allowed). After, `if (*addr & ~adev->gmc.pte_addr_mask)` logs the
address, sets `*addr = 0`, and clears `AMDGPU_PTE_VALID`. The rest of
the function (snoop bit, PDB fragment size) is unchanged. This runs on
every non-leaf page-directory update.

**Record:** [panic on bits outside 47:6 → log, zero the address, clear
VALID, continue]

**Step 2.3:** Logic / memory-safety fix. `0xFFFF00000000003FULL` is a
48-bit check. For GC 12.1.0, `gmc_v12_0_sw_init()` already sets
`adev->gmc.pte_addr_mask = 0x000FFFFFFFFFF000ULL` (bits 51:12, commented
“52 bit PA”) and `dma_addr_bits = 52`. The writer path
`amdgpu_gmc_set_pte_pde()` already keeps `addr & pte_addr_mask`. The
`BUG_ON` is stricter than the mask the rest of this driver uses, so a
legal 52-bit PDE panics before it is written. Clearing VALID turns a bad
address into a GPU fault.

Page tables are allocated at `AMDGPU_GPU_PAGE_SIZE` (4096), and
`MMMC_VM_FB_OFFSET` is shifted by 24, so addresses this function builds
are 4K-aligned. Bits 11:0 are already outside `pte_addr_mask`.

**Record:** [Incorrect address check plus kernel BUG] [48-bit `BUG_ON`
disagrees with the 52-bit `pte_addr_mask` already installed for GC
12.1.0; failure now drops VALID instead of panicking]

**Step 2.4:** The fix matches the mask the PTE writer already uses. It
does not change locking, APIs, or structures. `pte_addr_mask` is stored
before GART/VM init (`gmc_v12_0_sw_init()` assigns it, then calls
`gmc_v12_0_gart_init()`). `gmc_v12_1_get_vm_pde` is installed only for
`IP_VERSION(12, 1, 0)`, which is the same branch that sets the 52-bit
mask. A zero mask would reject every address; that assignment is already
in this tree.

**Record:** [Obviously correct, minimal] [Regression risk is low: same
mask the write path already applies]

## Phase 3: Git history

**Step 3.1:** `git blame` on lines 550–572: the `BUG_ON` comes from
`5056b75fedc01` (“drm/amdgpu: Add gmc v12_1 gmc callbacks”, author date
2025-02-24, committer date 2025-12-08, Hawking Zhang). `git merge-base
--is-ancestor` confirms that commit is in HEAD. The snoop-bit line next
to it is `b8c27208b2876` (Mukul Joshi), also in this tree.

**Record:** [5056b75fedc01] [present in 7.3.6; bug arrived with GFX 12.1
GMC callbacks]

**Step 3.2:** No `Fixes:` tag. The introducing commit is the one above,
and it is in this tree.

**Record:** [No Fixes: tag] [introducer 5056b75fedc01 is in this tree]
[no intermediate replacement of this BUG_ON]

**Step 3.3:** Recent history of `gmc_v12_1.c` is GFX 12.1 enablement and
bugfix commits (TLB flush, MTYPE, ECC, snoop bit). Nothing in `git log
--grep='PDE address' -- drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c` changes
this check. The 52-bit mask landed in `2ea989885941` (“drm/amdgpu: Use
asic specific pte_addr_mask”, 2026-06-03), which is an ancestor of HEAD.

**Record:** [Mask prerequisite 2ea989885941 is already in this tree]
[this patch is standalone]

**Step 3.4:** Mukul Joshi has a run of GFX 12.1 GMC/PDE commits in this
file, including `b8c27208b2876` (“Always set snoop bit in PDE on GFX
12.1”). Philip Yang reviewed; Alex Deucher applied it.

**Record:** [Author already maintains this GFX 12.1 PDE path] [related
PDE work is already in-tree; this commit is not]

**Step 3.5:** The diff uses `adev->gmc.pte_addr_mask`,
`AMDGPU_PTE_VALID`, and `dev_err`. All exist. `pte_addr_mask` for GC
12.1.0 is `0x000FFFFFFFFFF000ULL` at `gmc_v12_0.c:856` and is stored at
line 916 before any page-table build.

**Record:** [Depends only on code already in 7.3.6] [applies standalone]

## Phase 4: Mailing list

**Step 4.1:** The commit is not in this tree, so there is no local SHA
for `b4 dig`. Mail-archive has the submission: “[PATCH 09/13]
drm/amdgpu: Drop BUG_ON in PDE address verification for GFX 12.1”, Alex
Deucher, 21 Aug 2026, from Mukul Joshi. The diff matches this review
(same pre/post index `0d89cae582a8a..e8e35d1b22765`). It was merged via
the amd-drm-next-7.4-2026-09-10 pull. Later November 2026 GFX 12.1
patches (“set the A+A VF SYSTEM bit”) insert code above this exact
`pte_addr_mask` check, so upstream kept the check as written.

**Record:** [mail-archive patch 09/13, 2026-08-21; pulled in drm-
next-7.4] [single submitted revision visible] [Reviewed-by already on
the patch; no NAK in the search hits] [no stable nomination found]

**Step 4.2:** `b4 dig -w` could not be run (no local SHA). The patch
carries Philip Yang’s Reviewed-by and Alex Deucher’s Signed-off-by, and
it went through the amd-gfx drm-next pull.

**Record:** [Maintainer applied it; Philip Yang reviewed it. Full
original Cc list not retrieved]

**Step 4.3:** No `Reported-by:` or bugzilla/syzbot link. The bug is
described by the author as a wrong mask on a path that `BUG_ON`s.

**Record:** [No external bug tracker. Failure mode is a kernel BUG on a
legal PDE address]

**Step 4.4:** Numbered 09/13, but the hunk only replaces this `BUG_ON`
and the preimage matches 7.3.6 exactly. Later A+A SYSTEM-bit patches are
additional behavior and are not required for this fix.

**Record:** [Standalone relative to this tree] [later patches build on
it; they are not prerequisites]

**Step 4.5:** No stable-list discussion found. The drm-next-7.4 pull is
the only later mention.

**Record:** [No stable-list debate found]

## Phase 5: Code semantic analysis

**Step 5.1:** Modified function: `gmc_v12_1_get_vm_pde`. Wired through
`gmc_v12_1_gmc_funcs.get_vm_pde` and `amdgpu_gmc_get_vm_pde()`.

**Record:** [gmc_v12_1_get_vm_pde]

**Step 5.2:** Callers:
- `amdgpu_vm_pte_update_flags()` in `amdgpu_vm_pt.c` for every level
  other than `AMDGPU_VM_PTB` (page-directory updates)
- `amdgpu_vm_pt_clear()` in the same file for non-PTB clears
- `amdgpu_gmc_get_pde_for_bo()` → `amdgpu_gmc_pd_addr()`

`amdgpu_vm_pte_update_flags()` is called from `amdgpu_vm_ptes_update()`,
which `amdgpu_vm_update_range()` uses. That is the normal VM map/update
path (`amdgpu_vm_bo_update()` and callers). It runs in process context
for GPU virtual-memory updates, not in hardirq.

**Record:** [VM map, clear, and PD-address paths. Reachable from
ordinary GPU buffer mapping]

**Step 5.3:** Callees in the touched block: `dev_err` on the new failure
path. The function otherwise adjusts the VRAM address and sets
`AMDGPU_PTE_SNOOPED` / `AMDGPU_PDE_BFS_GFX12`.

**Record:** [dev_err; flag and address update only]

**Step 5.4:** Userspace with the DRM/KFD node maps a buffer →
`amdgpu_vm_update_range` → `amdgpu_vm_ptes_update` →
`amdgpu_vm_pte_update_flags` → `gmc_v12_1_get_vm_pde`. On GC 12.1.0 that
is the standard page-directory update. A PDE whose physical address has
bits 51:48 set (allowed by the 52-bit DMA mask and `pte_addr_mask`) hits
`BUG_ON` and panics the machine.

**Record:** [Userspace GPU mapping reaches this on GFX 12.1] [yes,
reachable from userspace that can use the GPU]

**Step 5.5:** `gmc_v12_0_get_vm_pde` and older GMC versions still have
the 48-bit `BUG_ON`. Those ASICs set a 48-bit (or smaller)
`pte_addr_mask`. This commit only changes the GFX 12.1 helper, which is
the one whose mask is already 52-bit. Leaving the others alone matches
the per-ASIC masks.

**Record:** [Same BUG_ON remains on older GMC, where the 48-bit mask
matches the hardware]

## Phase 6: Local tree

**Step 6.1:** `git describe HEAD` is `v7.3.6`. Makefile is `VERSION 7 /
PATCHLEVEL 3 / SUBLEVEL 6`. `gmc_v12_1.c` exists and line 556 is still
`BUG_ON(*addr & 0xFFFF00000000003FULL)`. GC 12.1.0 support, including
the 52-bit mask in `gmc_v12_0_sw_init()`, is in this tree.

**Record:** [Buggy BUG_ON is in 7.3.6 at gmc_v12_1.c:556] [introduced
with GMC 12.1 callbacks, which this tree contains]

**Step 6.2:** The preimage matches the patch context (same adjustment,
same `BUG_ON`, same snoop bit afterward). It should apply cleanly.

**Record:** [Clean apply]

**Step 6.3:** No “Invalid PDE address” string and no other replacement
of this `BUG_ON` in this file.

**Record:** [No existing fix for this bug in 7.3.6]

## Phase 7: Subsystem

**Step 7.1:** DRM amdgpu GMC (GPU memory controller / GPU VM). Driver-
specific, but a panic during VM updates takes down the whole machine.
Not staging.

**Record:** [drivers/gpu/drm/amd/amdgpu] [IMPORTANT for GFX 12.1
systems; peripheral relative to all kernels]

**Step 7.2:** `gmc_v12_1.c` is actively changing in this tree (TLB,
MTYPE, ECC, fault addresses). The bug has been present since the helper
was added.

**Record:** [Active GFX 12.1 development; this particular check was
never updated after the 52-bit mask was added]

## Phase 8: Impact and risk

**Step 8.1:** Only GC 12.1.0 (`IP_VERSION(12, 1, 0)`), because only that
IP installs `gmc_v12_1_gmc_funcs` and the 52-bit mask. Everyone else is
unaffected.

**Record:** [Driver-specific: GFX 12.1 GPUs]

**Step 8.2:** Trigger is a PDE update whose address has bits set outside
47:6. Bits 51:48 are legal for this ASIC (`dma_addr_bits = 52`,
`pte_addr_mask` bits 51:12). That happens on the normal VM update path,
including system-memory page tables under the 52-bit DMA mask and VRAM
MC addresses whose FB offset uses those bits (`MMHUB 4.2` `FB_OFFSET` is
28 bits shifted by 24, so it can occupy bits 51:24). A process that can
submit GPU work can hit it. It is not a rare error-recovery path.

**Record:** [Normal GPU VM page-directory updates on GFX 12.1 when the
PDE PA uses bits 51:48, or any out-of-range PDE] [reachable by a GPU
user]

**Step 8.3:** `BUG_ON` is a kernel panic. The replacement is a GPU page
fault plus one `dev_err`.

**Record:** [Kernel panic] [CRITICAL]

**Step 8.4:** Benefit is high on the hardware this tree already
supports: stops a panic and lets 52-bit PDEs work the way
`pte_addr_mask` already says they should. Risk is low: six lines, one
function, mask already initialized for this IP, same mask the PTE writer
uses.

**Record:** [Benefit high for GFX 12.1] [Risk low] [Favor backport]

## Phase 9: Synthesis

**Step 9.1:** For: real kernel panic on a userspace-reachable GPU VM
path; mask contradicts the 52-bit programming already in this tree; fix
is tiny, reviewed, applied by the maintainer, and still the upstream
check; preimage matches 7.3.6; prerequisite mask commit is already here.

Against: only GFX 12.1; no `Fixes:` or syzbot report (expected, not a
reason to reject); patch was numbered 09/13, but the hunk does not need
the rest of that series.

Unresolved: full lore reply thread and original Cc list (`b4 dig` needs
a SHA this tree does not have). Mail-archive shows the patch and the
drm-next-7.4 pull, and no NAK. That gap does not weaken the code-level
evidence.

**Step 9.2:**
1. Obviously correct and tested? **PASS** — matches `pte_addr_mask`,
   reviewed by Philip Yang, applied by Alex Deucher.
2. Fixes a real bug that affects users? **PASS** — legal 52-bit PDE
   addresses panic on GFX 12.1 VM updates.
3. Important? **PASS** — kernel BUG / panic (CRITICAL).
4. Small and contained? **PASS** — one function, about six lines.
5. No new features or APIs? **PASS** — failure-mode and mask correction
   only.
6. Applies to this tree? **PASS** — buggy code and the 52-bit mask are
   both in 7.3.6; context matches.

**Step 9.3:** Not a device-ID, quirk, DT, build, or documentation
exception. It qualifies as a normal crash fix.

**Step 9.4:** Backport it to this 7.3.6 tree. GFX 12.1 support and the
52-bit PDE mask are already here; the check that still panics is the
piece that was left behind.

Verification:
- [Phase 1] Parsed subject and body from the review request. Tags: Mukul
  Joshi SOB, Philip Yang Reviewed-by, Alex Deucher SOB. No
  Fixes/Reported-by/Cc stable.
- [Phase 2] Diff is the `BUG_ON(*addr & 0xFFFF00000000003FULL)` in
  `gmc_v12_1_get_vm_pde` replaced by `*addr & ~adev->gmc.pte_addr_mask`,
  then `*addr = 0` and `*flags &= ~AMDGPU_PTE_VALID`.
- [Phase 2] Local `gmc_v12_0.c:845-857` and `:916`: GC 12.1.0 sets
  `pte_addr_mask = 0x000FFFFFFFFFF000ULL` and `dma_addr_bits = 52`
  before `gmc_v12_0_gart_init()`.
- [Phase 2] `amdgpu_gmc_set_pte_pde()` already writes `addr &
  pte_addr_mask`. `AMDGPU_GPU_PAGE_SIZE` is 4096. `AMDGPU_PTE_VALID` is
  bit 0.
- [Phase 3] `git blame` line 556: `5056b75fedc01`. `git merge-base --is-
  ancestor` of that commit and of `2ea989885941` both succeed. `git log
  --grep='PDE address' -- gmc_v12_1.c` is empty.
- [Phase 4] `b4 dig` not run: commit is not in this tree and no SHA was
  available. Mail-archive has PATCH 09/13 (2026-08-21) with the same
  diff index. drm-next-7.4 pull (2026-09-10) lists the subject. Later
  A+A patches keep this check. No NAK found. Full reply thread
  UNVERIFIED.
- [Phase 5] Call chain: `amdgpu_vm_update_range` →
  `amdgpu_vm_ptes_update` → `amdgpu_vm_pte_update_flags` (level != PTB)
  → `amdgpu_gmc_get_vm_pde` → `gmc_v12_1_get_vm_pde`. Also
  `amdgpu_vm_pt_clear` and `amdgpu_gmc_get_pde_for_bo`.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Makefile `7.3.6`. BUG_ON
  still at `gmc_v12_1.c:556`. Function pointer installed only for
  `IP_VERSION(12, 1, 0)` in `gmc_v12_0_early_init()`.
- [Phase 8] Failure mode verified in source: `BUG_ON` on the VM PDE
  update path. Severity CRITICAL. How often bits 51:48 are set on
  shipping VBIOS is not measured here; the driver already contracts for
  52-bit PAs, and that is what the panic rejects.

**YES**

 drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c
index d1c279104d7eb..4ce6a3b80aec6 100644
--- a/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c
@@ -575,7 +575,12 @@ static void gmc_v12_1_get_vm_pde(struct amdgpu_device *adev, int level,
 	if (!(*flags & AMDGPU_PDE_PTE_GFX12) && !(*flags & AMDGPU_PTE_SYSTEM))
 		*addr = adev->vm_manager.vram_base_offset + *addr -
 			adev->gmc.vram_start;
-	BUG_ON(*addr & 0xFFFF00000000003FULL);
+
+	if (*addr & ~adev->gmc.pte_addr_mask) {
+		dev_err(adev->dev, "Invalid PDE address: %llx\n", *addr);
+		*addr = 0;
+		*flags &= ~AMDGPU_PTE_VALID;
+	}
 
 	*flags |= AMDGPU_PTE_SNOOPED;
 
-- 
2.53.0

