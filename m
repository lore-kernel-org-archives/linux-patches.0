Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873955;
	b=5GtvDFpQWCtPgMEs9GoeYAo6tYQ5+d3EAEQmKN33A9awP6t10dd1mKyccmjw9RQGEc0P
	 XgFmsTDQYu7rB/jwOxjzgko/B24mXG7ii6BkkNfqM7p7SOOTFgxzhQZdGfmzqjFBekvvn
	 7hATXYMHnPTEbJvZ3RrmrKViZ0+vHDcXPiGRQB6sysvRKOtDvnVT0kWmIOIuVGHrthqed
	 TA12cGN4YKwQOJ7gAyO4gb+/R0+z3yYz2UPPtKNaRVxbn9kYSaRF/aBbrC+7elo8XwvTK
	 tE6MqlupltGGxRo8O3dazstSgglqbhs8d5sEwd/S40/yKYmv9gakUSOj9CmgMvfE4oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873955;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=6eRsjzALgtzMHmh2MJ5P9nS7Cuw3mdcIgheLUV8r2Wo=;
	b=LOUzfXBrhkKZIq+v27XgAK490jN1gOlKkK+jxCjCBuyB6pcCHP5D/NV7Mei8b/pgWGU1
	 DisrCSCG1VfxulWhxYqdzN6tvN3AGKGKl7PgtkFaZgPRiqN+pr9Vap+HN0Yf3EaY4YGhE
	 gD8KwlgnpzjB3y4GyxPUEd97t9mHGuuUKzvv/TNEXrCBEPIA+Jw+0nuct164Bn1dWG6m+
	 0JYBU3IOXYPRK/A2b5yNixYnYaqDWufNzY6u/NmfnK01b5bwVn9rJE3ovFH+WKs98CbB/
	 Ln7u3iAGwt/TRqzQdGK0fCpUN2D8WJSjNYyNhM6/L9ami54e7Q+8X5+xHTAmWdwGFgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qn+ohnNK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C06CF606AB0A;
	Mon, 21 Dec 2026 17:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qn+ohnNK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCEE41F008B3;
	Mon, 21 Dec 2026 17:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873955;
	bh=6eRsjzALgtzMHmh2MJ5P9nS7Cuw3mdcIgheLUV8r2Wo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qn+ohnNKMXRX28B+7pYnXP9vl6pegZRKfuAS2EacrlvK7KQjfaBoo6RPCsJaCKkWU
	 XcPN0OBC+moGl5B8dtipX91Zjhggj/NcFivwuv4sI+0p7Vgde+QTy/P8y9fuDWnJFL
	 NuizkHUvtgkGBzjBEvowCMzDvrgS9ctnxHeHuS234013neaSxuhgWx6ERnGU/Dd/0M
	 xac9cgIREwNaAiVLSN2HTraC7apr4qgDWpdv8AVx6zsC3/W6Yl16o/0jVZwjKBhvpW
	 jv9mayc2oqj9Z81n1Qy5PiltQ8ebiB8QSnLJu3eIoC3xfD4sPXvCPvzwFu1m4OkGz6
	 jqCdRxhARjCZQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Orgad Shaneh <orgads@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sasha Levin <sashal@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] MIPS: OCTEON: cvmx-l2c: use the OCTEON II register model on all CN6XXX
Date: Mon, 21 Dec 2026 11:55:21 -0500
Message-ID: <20261221171316.1184659-406-sashal@kernel.org>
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

From: Orgad Shaneh <orgads@gmail.com>

[ Upstream commit 9a486d67423ea2f95d1f1b085a981f8c33c45452 ]

The L2 helpers pick between the OCTEON II and the CN3XXX/CN5XXX
register model with OCTEON_IS_MODEL(OCTEON_CN63XX), which matches the
CN63XX only. Every other OCTEON II part - CN66XX, CN68XX, CN61XX -
takes the CN3XXX/CN5XXX branch and touches registers that do not exist
on it: L2C_DBG, L2C_LCKBASE, L2C_LCKOFF and L2C_SPAR4 instead of the
LCKL2 cache operation, the L2C_WPAR_{PPX,IOBX} way-partitioning
registers and L2C_TADX_TAG.

On a CN6635 board cvmx_l2c_lock_line(), called from prom_init() under
CONFIG_CAVIUM_OCTEON_LOCK_L2 to lock the TLB refill and exception
vectors, therefore went through L2C_DBG/L2C_LCKBASE. Whatever those
writes hit inside the L2 controller left it silently dropping stores to
DRAM above 512 MB: a probe that wrote 0x20400000, 0x40000000,
0x80000000 and 0xe0000000 in prom_init read its values back before the
lock block and the old contents right after it, on CCA 0, 2 and 3
alike, while writes below 256 MB and every u-boot "mw" stuck. Since the
cvmx bootmem free list keeps its nodes inside the free blocks
themselves, the kernel's first split above 0x20000000 was lost, the
walk of the free list stopped there, and the board came up with 248 MB
of its 8 GB.

Match the whole CN6XXX family, which is what these register accesses
are keyed to. The CN63XX keeps exactly the same path.

The geometry helpers in this file need the same treatment but not the
same condition; they are handled in the next patch.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Orgad Shaneh <orgads@gmail.com>
Signed-off-by: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `9a486d67423e` to the checked-out **v7.3.6** tree. On a CN6635,
the author traced silent loss of high-memory writes to the L2-locking
block in early boot. The board exposed **248 MB of its 8 GB**. The local
kernel contains the exact affected code. In a test using the local
`cvmx_l2c_lock_line()` body, the patch eliminated all five writes to the
legacy debug and lock registers on CN66XX and issued `LCKL2` instead.
The patched object also cross-compiled with the OCTEON defconfig.
[Original hardware report](https://lore.kernel.org/linux-
mips/20260915071306.15006-1-orgads@gmail.com/)

There are two limits to that conclusion. The companion commit
`2d1d4f443975` corrects CN66XX cache geometry, which the kernel needs to
verify which way was locked. CN68XX also has a four-section cache for
which the candidate’s index and tag lookup remain incorrect. Neither
limitation requires the boot path to keep issuing the legacy register
writes. [CN66XX geometry follow-up](https://lore.kernel.org/linux-
mips/20260915071306.15006-2-orgads@gmail.com/) · [Cavium SDK index and
section selection](https://github.com/HighW4y2H3ll/OCTEON-
im8724-SDK/blob/master/executive/cvmx-l2c.c#L957-L1045)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `MIPS: OCTEON: cvmx-l2c`. Action `use`. Select the
OCTEON II L2 register model across the CN6XXX family. |
| 1.2 | Complete trailers are `Assisted-by: Claude:claude-opus-5`,
`Signed-off-by: Orgad Shaneh <orgads@gmail.com>`, and `Signed-off-by:
Thomas Bogendoerfer <tsbogend@alpha.franken.de>`. There are no other
trailers. Shaneh supplied the board observations in the body. |
| 1.3 | On CN6635, high-memory probes read back the written values
before the lock block and stale values afterward, across three cache
attributes. Low-memory writes and U-Boot writes succeeded. The author
attributed the lost bootmem free-list split to those dropped stores. The
exact internal controller effect and the kernel version used on the
board were unspecified. |
| 1.4 | The subject describes a model-selection change. The body
identifies a concrete boot failure and the operation that triggers it. |

### Phase 2 — Diff analysis

**2.1 Record:** One file, `arch/mips/cavium-
octeon/executive/cvmx-l2c.c`, with 11 lines added and 11 removed across
nine functions. Every replacement changes `OCTEON_CN63XX` to
`OCTEON_CN6XXX`. [Upstream diff](https://git.kernel.org/linus/9a486d6742
3ea2f95d1f1b085a981f8c33c45452)

**2.2 Record:** The changes below describe the newly matched processors.

| Function or functions | Before → after |
|---|---|
| `cvmx_l2c_get_core_way_partition`, `cvmx_l2c_set_core_way_partition` |
Packed `SPAR0`–`SPAR3` fields → per-core `WPAR_PPX`. The setter also
permits an all-ways mask under the existing OCTEON II rule. |
| `cvmx_l2c_get_hw_way_partition`, `cvmx_l2c_set_hw_way_partition` |
`SPAR4` → `WPAR_IOBX(0)`. The setter makes the corresponding all-ways-
mask change. |
| `cvmx_l2c_lock_line` | Legacy debug-register writes and a fault-in
load → physical-address `LCKL2`, followed by an indexed tag check. This
is the change reached by the reported boot failure. |
| `cvmx_l2c_unlock_line` | On a matching tag, indexed `flush_line` →
physical-address `WBIL2`. |
| `cvmx_l2c_get_tag` | Legacy debug-mode tag read → `LTGL2I`,
synchronization, and a read of `TADX_TAG(0)`. |
| `cvmx_l2c_address_to_index` | When index aliasing is enabled, the
legacy index calculation → the calculation previously used for CN63XX. |
| `cvmx_l2c_flush_line` | Debug-register flush → indexed `WBIL2I`. |

**2.3 Record:** This is a hardware register-selection bug. The local
model header distinguishes the CN63XX model from the CN6XXX family. A
CN6635 consequently enters the branch that writes `L2C_DBG`,
`L2C_LCKOFF`, and `L2C_LCKBASE`. [Local lock
implementation](/home/sasha/linux-cve/arch/mips/cavium-
octeon/executive/cvmx-l2c.c:314) · [Model predicate](/home/sasha/linux-
cve/arch/mips/include/asm/octeon/octeon-model.h:351)

**2.4 Record:** The fix reuses existing cache instructions and register
definitions. The main correctness caveat is CN68XX. With aliasing
enabled at address `0x1000`, the local pre-patch expression gives index
32, the candidate gives 33, and Cavium’s SDK gives **37 and tag section
1**. The candidate reads section 0. This establishes a remaining lookup
defect on a model whose old calculation was also wrong. [SDK
implementation](https://github.com/HighW4y2H3ll/OCTEON-
im8724-SDK/blob/master/executive/cvmx-l2c.c#L957-L1045)

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame and the introducing diff trace all 11 predicates to
`b8db85b5b5c2`, David Daney’s CN63XX L2 update. One line last changed in
whitespace cleanup `7034228792cc`. The predicates first shipped in
v2.6.37. Named detection for CN61XX, CN66XX, and CN68XX followed in
`751c9f684963`, first shipped in v3.3. These dates establish code
history. The first failing board boot is unknown. |
| 3.2 | No `Fixes:` trailer to follow. The blame-derived introducing
commit is an ancestor of local `HEAD`. |
| 3.3 | Local file history shows a warning fix, whitespace and bitfield
changes, a static spinlock change, and documentation cleanup. The last
local file change was in 2021. Upstream, the next change to this file is
the CN66XX geometry correction. |
| 3.4 | Shaneh has other OCTEON and MIPS fixes in the path-limited
history. `MAINTAINERS` lists Bogendoerfer as MIPS maintainer. He
committed the patch and replied to its submission. |
| 3.5 | All symbols and both register-access implementations exist
locally. The geometry follow-up is needed for correct CN66XX set counts,
way counts, and lock verification. The physical-address `LCKL2`
operation and the removal of legacy writes work independently of that
follow-up. |

### Phase 4 — Mailing-list and external evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the original by patch ID. `-a` found v1, patch
1/5, dated September 15, 2026. The retrieved thread contained five
patches and five maintainer replies. Bogendoerfer confirmed application
to `mips-next` on September 26. The thread contained no objection,
revision request, or stable nomination. [Original
submission](https://lore.kernel.org/linux-
mips/20260915071306.15006-1-orgads@gmail.com/) · [Maintainer
reply](https://lists.openwall.net/linux-kernel/2026/09/26/532) |
| 4.2 | `b4 dig -w` identified Shaneh, Bogendoerfer, `linux-
mips@vger.kernel.org`, and `linux-kernel@vger.kernel.org`. The
maintainer’s reply establishes acceptance. It supplies no independent
hardware-test result. |
| 4.3 | The submission itself is the bug report. It documents one CN6635
board, the before-and-after store probes, and the memory shortfall. The
archive search returned the same thread. No separate reporter or
affected-user count was verified. |
| 4.4 | Patch 2 fixes CN66XX geometry. Patch 3 fixes the boot-time fuse
check that decides whether to attempt locking. Patches 4 and 5 concern
packet-I/O arbitration and a prefetch erratum. None supplies an API
needed by patch 1. [Geometry patch](https://lore.kernel.org/linux-
mips/20260915071306.15006-2-orgads@gmail.com/) · [Boot fuse
patch](https://lore.kernel.org/linux-
mips/20260915071306.15006-3-orgads@gmail.com/) |
| 4.5 | Targeted stable-archive searches for the subject and for `CN6635
bootmem` returned no matches. Broader archive requests encountered
access errors, so an exhaustive absence of stable discussion is
unverified. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | The nine modified functions are listed in Phase 2.2. |
| 5.2 | `lock_mem_region` calls `lock_line`. `unlock_mem_region` calls
`unlock_line`. Both line helpers call `address_to_index`. `unlock_line`
and the deprecated `cvmx_get_l2c_tag` wrapper call `get_tag`. The legacy
unlock and full-cache flush branches call `flush_line`. The source
search found no in-tree caller of the four way-partition helpers. |
| 5.3 | The important operations are CSR reads and writes, physical-
address cache locking, indexed tag loads, synchronization, and
writeback/invalidation. Set bits determine the index and tag shifts.
Associativity bounds the tag search. `prom_init()` ignores the region-
lock return value. |
| 5.4 | The verified path is `start_kernel → setup_arch → prom_init →
cvmx_l2c_lock_mem_region → cvmx_l2c_lock_line`. Later,
`plat_mem_setup()` obtains memory from `cvmx_bootmem_phy_alloc()`. That
allocator writes the next pointer and size into newly split free blocks.
The reported path runs before userspace. [Boot-time lock
calls](/home/sasha/linux-cve/arch/mips/cavium-octeon/setup.c:803) ·
[Bootmem split](/home/sasha/linux-cve/arch/mips/cavium-
octeon/executive/cvmx-bootmem.c:364) |
| 5.5 | The local full-cache flush already uses `CN6XXX` for `WBIL2I`.
The local index helper already uses `CN6XXX` to select `L2C_CTL`. These
sibling cases support the family-wide register distinction. The SDK
documents the finer CN68XX distinction for index and tag lookup. |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6` at `1a0388846138`. The
Makefile agrees. The local file and the candidate’s parent have the
identical blob `33b303691bc2`. All affected predicates are present. |
| 6.2 | `git apply --check` passed without adjustment. Applying the
candidate to a temporary copy produced the exact upstream result blob
`535efed7b1a2`. The resulting L2 object built for MIPS64 with
`cavium_octeon_defconfig`. The geometry follow-up also passed a dry run
after the candidate. |
| 6.3 | Local path history, ancestry checks, and direct source
inspection found no equivalent register correction or CN66XX geometry
correction in this tree. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL by reach:** MIPS Cavium OCTEON platform code. Its
boot-time role is critical on the affected board because the subsequent
memory-discovery path depends on reliable DRAM writes. |
| 7.2 | The platform directory has 2026 changes, including USB and
SWIOTLB fixes. The affected L2 helper file has seen little recent churn
in this checkout. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Platform- and configuration-specific. The newly matched named
models are CN61XX, CN66XX, and CN68XX. The demonstrated memory failure
is on CN6635. |
| 8.2 | The trigger is a normal boot that enters the L2-lock block with
a region selected for locking. The OCTEON Kconfig defaults enable L2
locking and the TLB and exception-vector options. The local fuse check
can skip the block. The verified trigger requires neither a timing race
nor an unprivileged syscall. [OCTEON Kconfig](/home/sasha/linux-
cve/arch/mips/cavium-octeon/Kconfig:30) |
| 8.3 | **CRITICAL on the reported board.** Stores silently failed to
persist in high DRAM, bootmem metadata was lost, and the kernel
discovered only 248 MB. The report documents a degraded boot. |
| 8.4 | **High benefit, low integration risk, residual hardware-
correctness risk.** The patch removes the demonstrated bad writes,
applies exactly, and builds. The geometry and CN68XX lookup limitations
constrain what can be promised about lock verification. |

### Phase 9 — Stable rules and decision

**9.1 Record:** The evidence for backporting is the board-level failure,
the default-enabled boot path, exact local applicability, and the
verified elimination of invalid register writes. The evidence against
treating the candidate as a complete L2 correction is the missing CN66XX
geometry and the concrete CN68XX index mismatch. An isolated post-patch
boot showing all 8 GB and physical testing on CN61XX or CN68XX remain
unverified.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS for the reported register-write
fix.** The hardware report isolates the failing block, the routing test
confirms the correction, and the target object builds. Family-wide tag
lookup has the limitation documented above. |
| Fixes a real user-visible bug | **PASS.** One board lost access to
most of its installed RAM. |
| Important issue | **PASS.** Silent loss of DRAM writes affected boot
allocator metadata. |
| Small and contained | **PASS.** Eleven predicate replacements in one
architecture-specific file. |
| No new features or APIs | **PASS.** Existing helpers, registers, and
cache instructions are reused. |
| Applies to the local tree | **PASS.** Exact preimage, clean
application, matching result blob, and successful cross-build. |

**9.3 Record:** Hardware-specific correctness fix for an existing
platform. It qualifies on the demonstrated bug and its impact.

**9.4 Record:** Include the register-model correction in v7.3.6.
Carrying `2d1d4f443975` alongside it addresses the separate CN66XX
geometry defect. The candidate has independent value because it stops
the damaging writes even before the geometry correction.

### Verification

- **Phase 1:** Matched the supplied subject and diff to `9a486d67423e`
  on `origin/master`. Read the complete message with `git show` and
  parsed its three trailers with `git interpret-trailers`.
- **Phase 2:** Checked `--numstat`, each changed predicate, the
  surrounding function bodies, model definitions, CSR definitions, and
  cache-instruction macros. Compared the index and tag calculations with
  Cavium’s SDK. An executable comparison reproduced candidate index 33
  versus SDK index 37 and section 1.
- **Phase 3:** Blamed all 11 lines, inspected the introducing and
  whitespace commits, and checked release-tag ancestry. Read file,
  function-name, and author history with path limits. Inspected the
  companion commits and the MIPS maintainer entry.
- **Phase 4:** Ran `b4 dig` with the commit, `-a`, `-w`, and `-m`. Read
  the saved thread and the maintainer replies. Direct web retrieval and
  some broader archive queries failed. The original thread was recovered
  through `b4`, and the targeted stable-list queries returned no
  matches.
- **Phase 5:** Semcode was unavailable. Searched source and headers for
  callers, including the deprecated wrapper. Traced boot ordering,
  ignored lock returns, free-block metadata writes, and the memory-
  registration loop.
- **Phase 6:** Checked the version, ancestry, preimage and result blobs,
  clean application, whitespace, and companion dry run. The first
  temporary build lacked a syscall table, and Clang’s integrated
  assembler rejected the defconfig’s erratum flag. Restoring the table
  and using Clang 22 with GNU MIPS binutils produced the patched MIPS64
  object with the original defconfig.
- **Phase 7:** Checked platform Kbuild inclusion, `MAINTAINERS`, and the
  latest 20 path-limited platform history entries. [MIPS maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:18207)
- **Phase 8:** Ran the original and patched lock routine against nine
  representative processor IDs with mocked register and cache
  operations. CN61XX, CN66XX, and CN68XX each changed from five legacy
  writes to zero and issued one `LCKL2`. Both tested CN63XX revisions
  retained their original routing. This test verifies dispatch. The DRAM
  observations come from the author’s board.
- **Phase 9:** Compared the results with the local stable rules. No
  full-kernel boot, isolated post-patch RAM measurement, or independent
  physical-board test was performed. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:7)

**YES**

 arch/mips/cavium-octeon/executive/cvmx-l2c.c | 22 ++++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/arch/mips/cavium-octeon/executive/cvmx-l2c.c b/arch/mips/cavium-octeon/executive/cvmx-l2c.c
index d7ce276e6fbc9..373907e1e6686 100644
--- a/arch/mips/cavium-octeon/executive/cvmx-l2c.c
+++ b/arch/mips/cavium-octeon/executive/cvmx-l2c.c
@@ -54,7 +54,7 @@ int cvmx_l2c_get_core_way_partition(uint32_t core)
 	if (core >= cvmx_octeon_num_cores())
 		return -1;
 
-	if (OCTEON_IS_MODEL(OCTEON_CN63XX))
+	if (OCTEON_IS_MODEL(OCTEON_CN6XXX))
 		return cvmx_read_csr(CVMX_L2C_WPAR_PPX(core)) & 0xffff;
 
 	/*
@@ -91,14 +91,14 @@ int cvmx_l2c_set_core_way_partition(uint32_t core, uint32_t mask)
 	mask &= valid_mask;
 
 	/* A UMSK setting which blocks all L2C Ways is an error on some chips */
-	if (mask == valid_mask && !OCTEON_IS_MODEL(OCTEON_CN63XX))
+	if (mask == valid_mask && !OCTEON_IS_MODEL(OCTEON_CN6XXX))
 		return -1;
 
 	/* Validate the core number */
 	if (core >= cvmx_octeon_num_cores())
 		return -1;
 
-	if (OCTEON_IS_MODEL(OCTEON_CN63XX)) {
+	if (OCTEON_IS_MODEL(OCTEON_CN6XXX)) {
 		cvmx_write_csr(CVMX_L2C_WPAR_PPX(core), mask);
 		return 0;
 	}
@@ -147,10 +147,10 @@ int cvmx_l2c_set_hw_way_partition(uint32_t mask)
 	mask &= valid_mask;
 
 	/* A UMSK setting which blocks all L2C Ways is an error on some chips */
-	if (mask == valid_mask	&& !OCTEON_IS_MODEL(OCTEON_CN63XX))
+	if (mask == valid_mask	&& !OCTEON_IS_MODEL(OCTEON_CN6XXX))
 		return -1;
 
-	if (OCTEON_IS_MODEL(OCTEON_CN63XX))
+	if (OCTEON_IS_MODEL(OCTEON_CN6XXX))
 		cvmx_write_csr(CVMX_L2C_WPAR_IOBX(0), mask);
 	else
 		cvmx_write_csr(CVMX_L2C_SPAR4,
@@ -160,7 +160,7 @@ int cvmx_l2c_set_hw_way_partition(uint32_t mask)
 
 int cvmx_l2c_get_hw_way_partition(void)
 {
-	if (OCTEON_IS_MODEL(OCTEON_CN63XX))
+	if (OCTEON_IS_MODEL(OCTEON_CN6XXX))
 		return cvmx_read_csr(CVMX_L2C_WPAR_IOBX(0)) & 0xffff;
 	else
 		return cvmx_read_csr(CVMX_L2C_SPAR4) & (0xFF);
@@ -313,7 +313,7 @@ static void fault_in(uint64_t addr, int len)
 
 int cvmx_l2c_lock_line(uint64_t addr)
 {
-	if (OCTEON_IS_MODEL(OCTEON_CN63XX)) {
+	if (OCTEON_IS_MODEL(OCTEON_CN6XXX)) {
 		int shift = CVMX_L2C_TAG_ADDR_ALIAS_SHIFT;
 		uint64_t assoc = cvmx_l2c_get_num_assoc();
 		uint64_t tag = addr >> shift;
@@ -460,7 +460,7 @@ void cvmx_l2c_flush(void)
 int cvmx_l2c_unlock_line(uint64_t address)
 {
 
-	if (OCTEON_IS_MODEL(OCTEON_CN63XX)) {
+	if (OCTEON_IS_MODEL(OCTEON_CN6XXX)) {
 		int assoc;
 		union cvmx_l2c_tag tag;
 		uint32_t tag_addr;
@@ -661,7 +661,7 @@ union cvmx_l2c_tag cvmx_l2c_get_tag(uint32_t association, uint32_t index)
 			     (int)index, cvmx_l2c_get_num_sets());
 		return tag;
 	}
-	if (OCTEON_IS_MODEL(OCTEON_CN63XX)) {
+	if (OCTEON_IS_MODEL(OCTEON_CN6XXX)) {
 		union cvmx_l2c_tadx_tag l2c_tadx_tag;
 		uint64_t address = CVMX_ADD_SEG(CVMX_MIPS_SPACE_XKPHYS,
 						(association << CVMX_L2C_TAG_ADDR_ALIAS_SHIFT) |
@@ -745,7 +745,7 @@ uint32_t cvmx_l2c_address_to_index(uint64_t addr)
 	}
 
 	if (indxalias) {
-		if (OCTEON_IS_MODEL(OCTEON_CN63XX)) {
+		if (OCTEON_IS_MODEL(OCTEON_CN6XXX)) {
 			uint32_t a_14_12 = (idx / (CVMX_L2C_MEMBANK_SELECT_SIZE/(1<<CVMX_L2C_IDX_ADDR_SHIFT))) & 0x7;
 
 			idx ^= idx / cvmx_l2c_get_num_sets();
@@ -881,7 +881,7 @@ void cvmx_l2c_flush_line(uint32_t assoc, uint32_t index)
 		return;
 	}
 
-	if (OCTEON_IS_MODEL(OCTEON_CN63XX)) {
+	if (OCTEON_IS_MODEL(OCTEON_CN6XXX)) {
 		uint64_t address;
 		/* Create the address based on index and association.
 		 * Bits<20:17> select the way of the cache block involved in
-- 
2.53.0

