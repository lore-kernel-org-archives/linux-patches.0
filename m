Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874200;
	b=sDn15/cLJGYSfpd9FFWwl0brOu3he1vnHy56n1YvFnsN9zL9yx3D5PTgA9XAuqCUn4Xl
	 p6vBhxAzHjQWzFunLBGJ+iN5e15Gafg54TVLq4l/kllw7jokJfa5taRqTPo3iZ4fXH+4H
	 KKAlJyqJbYCB3W/xDqYdqvyYtmJdG8HS+tFKDiRGP5a2WbS+kvrwf8HZyE0bHR6z5ec0/
	 Z0CnkSJ9pUxMMsSh4ltsGdh5wH19lkavM0J33GS6Q9EMZS4t9iTHO6YnP6Q8rGDjEQteC
	 EeDpNxruM0Of/CUQvQqBDXCzGzwvqfVXRTsDITZM/nr8ZgHlLwY9wFmREAFPsrKJwTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874200;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=7YwdgrasAxhAtsA4/Q85ll/XUuO6Wf4OvaIOzBJZzMU=;
	b=tjHGU4pq9dU1W5WMrCAvLNCzAVKFJ0I5kRKsHSZT6RQZLY2lRyXp3FOvYzW3recf1aB9
	 gh1oqiiNpuME7L1f9Ay3p9gjCDQ94sMy9aVoqOTU6unaBgkVXYvdw1ABkGMYayiYO5rJO
	 OM9pYNEGip6+QE89qBU/IJeKQP+ylvyPLk0+wTUpZ0friIvO5f1PlLN9Pg6dnNcCFwS6q
	 asvzIPqq1mpi4q3EWEKm6uz1KiZSBBVZUV9qAroltk/aQdnGlhBeMz67EmPDdxiIcyLvS
	 4AFFCXQaiYA9QRWBs8LntMgKY8nbpW9FMDX1vBT/tJeObcjrUwAQb7NIvI+SjUQT1aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6h+t7Fz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF91760F4438;
	Mon, 21 Dec 2026 17:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6h+t7Fz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 077531F000DA;
	Mon, 21 Dec 2026 17:29:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874199;
	bh=7YwdgrasAxhAtsA4/Q85ll/XUuO6Wf4OvaIOzBJZzMU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P6h+t7FzTmDeMInvi6lwTyUkjHjVFi4UOEBRiIQ8x2jWbe4dVUNDlZQ67WfIAoKF1
	 I32bD1ClAgcjlJ9fuuMbc3Q+9g2D6Xg6dO6au40JQ5g6sy7tUy77kAsAjpWQHBkj1h
	 1/WDoC2L0OncUKM/GAIeVBFBEodymGHHCXcVowugCq2+gtE5T0yVYLqZyNaD/m/gR6
	 rpLnTqVq9lrj+ujAamKTzjQJwj8UlQtc61lMvjXjzN9/CMrck/IyuNq2RlzdTGkIwj
	 juJ7l0NBjFDKiZggEZMdCXEiIW8EXcQ2KDyv6aCax/rOWUMbXjH6hV+hA38aJSyli7
	 szNGAX97DKZ1A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Orgad Shaneh <orgads@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sasha Levin <sashal@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] MIPS: OCTEON: cvmx-l2c: add the CN66XX L2 geometry
Date: Mon, 21 Dec 2026 11:57:28 -0500
Message-ID: <20261221171316.1184659-533-sashal@kernel.org>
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

[ Upstream commit 2d1d4f443975acc64d81f0ededd44864542dbd08 ]

cvmx_l2c_get_set_bits() and cvmx_l2c_get_num_assoc() know the CN63XX as
the only OCTEON II part, so on a CN6635 both fell through to their
"Unsupported OCTEON Model" defaults: 2048 sets, and 8 ways which the
CN3XXX/CN5XXX fuse path - a read of L2D_FUS3, which is not a register
on OCTEON II - then shifted down to 2.

The CN66XX L2 has the CN63XX geometry, 16 ways and 1024 sets, and
reports its fused-off ways in MIO_FUS_DAT3[l2c_crip] like the rest of
OCTEON II, so name it in those three branches. With this the board
reports assoc 16, sets 1024, and cvmx_l2c_lock_line() computes the tag
alias from the right associativity.

The CN68XX and CN61XX are deliberately left alone: their L2 geometry
differs from the CN63XX, and the CN68XX also uses bit <2> of
MIO_FUS_DAT3[l2c_crip], which the decoding here does not handle. I have
no such board to test on.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Orgad Shaneh <orgads@gmail.com>
Signed-off-by: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `2d1d4f443975` to the checked-out **Linux v7.3.6** tree. On the
author’s CN6635, the existing helpers returned **2,048 sets and 2
ways**. The patch selects the correct fuse register and returns **1,024
sets and 16 ways** on that board. It applies cleanly, and the patched
source cross-compiles for MIPS64. The separate register-selection fix
`9a486d67423e` is needed for CN66XX to use the OCTEON II cache-locking
path. The geometry correction has value independently. [Original
submission](https://lore.kernel.org/linux-
mips/20260915071306.15006-2-orgads@gmail.com/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `MIPS: OCTEON: cvmx-l2c`. The verb is **add**. The
stated intent is to describe the L2 geometry of an existing processor
family. |
| 1.2 | Complete trailers are `Assisted-by: Claude:claude-opus-5`,
`Signed-off-by: Orgad Shaneh <orgads@gmail.com>`, and `Signed-off-by:
Thomas Bogendoerfer <tsbogend@alpha.franken.de>`. The commit has no
`Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, `Link`,
or `Cc` trailers. |
| 1.3 | The author reports before-and-after results on a CN6635. Both
helpers missed the model. One defaulted to 2,048 sets. The other
defaulted to 8 ways and then read `L2D_FUS3`, a register for earlier
OCTEON families. The value read on this board reduced 8 to 2. The
message gives no affected kernel version or crash report. |
| 1.4 | This is a hardware correctness fix under an additive subject.
The tree already recognizes CN66XX. The omission is in the cache
helpers. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `arch/mips/cavium-octeon/executive/cvmx-l2c.c`,
**+6/−3**. Three hunks modify two existing functions. |
| 2.2 | Hunk 1 gives CN66XX 10 set bits instead of the fallback 11. Hunk
2 gives it 16 ways before fuse adjustment instead of 8. Hunk 3 reads
`MIO_FUS_DAT3.l2c_crip` instead of `L2D_FUS3`. All three affect normal
geometry queries. |
| 2.3 | The defect is model selection. The corrected decoder returns 16,
12, 8, or 4 ways for fuse values 0, 1, 2, or 3. Cavium’s SDK
independently confirms the 1,024-set geometry, OCTEON II base
associativity, and fuse-register choice. [Cavium SDK cache
implementation](https://github.com/HighW4y2H3ll/OCTEON-
im8724-SDK/blob/master/executive/cvmx-l2c.c#L1218) |
| 2.4 | Regression risk is low. Each edit adds the same CN66XX predicate
to an existing branch. The patch changes no interface or register write.
CN61XX and CN68XX retain their existing behavior. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame traces the fallbacks to `58f07778ce9d` and the CN63XX
geometry and fuse branches to `b8db85b5b5c2`, first released in v2.6.37.
`751c9f684963` added the CN66XX model definition, first released in
v3.3, without adding it to these branches. Both relevant changes are
ancestors of local `HEAD`. This dates the identifiable omission, rather
than the first successful boot on this board. |
| 3.2 | No `Fixes:` target to follow. The introducing changes above were
identified from blame, model-header history, and release ancestry. |
| 3.3 | Local file history includes bitfield, type, and comment changes.
The upstream file history places `9a486d67423e` immediately before the
candidate. That companion broadens register-model checks across the L2
implementation. |
| 3.4 | Orgad Shaneh is a recurring OCTEON contributor. Local history
includes his USB and swiotlb fixes. `MAINTAINERS` names Thomas
Bogendoerfer, the committer and second signatory, as MIPS maintainer. |
| 3.5 | The geometry helpers have no missing prerequisite. The claimed
locking benefit has one. In v7.3.6, `cvmx_l2c_lock_line()` enters the
OCTEON II way-search branch only for CN63XX. `9a486d67423e` extends that
branch to CN66XX and is absent from `HEAD`. [Local locking
branch](/home/sasha/linux-cve/arch/mips/cavium-
octeon/executive/cvmx-l2c.c:314) |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the patch by exact patch ID. It found one
revision, v1, submitted September 15, 2026 as patch 2/5. Bogendoerfer
replied on September 26 that he had applied it to `mips-next`. The
retrieved thread contains no objection, requested revision, or stable
nomination. [Patch](https://lore.kernel.org/linux-
mips/20260915071306.15006-2-orgads@gmail.com/) · [Maintainer
reply](https://lore.kernel.org/linux-
mips/areRvL0ywRZ76NWZ@alpha.franken.de/) |
| 4.2 | `b4 dig -w` identified Shaneh, Bogendoerfer, `linux-mips`, and
`linux-kernel`. The maintainer’s reply confirms acceptance. There is no
independent review or testing trailer. |
| 4.3 | The submission documents one CN6635 board. Cavium’s product
brief lists a 2 MB L2 for that model, consistent with 1,024 sets × 16
ways × 128 bytes. I found no independent board report or affected-user
count. [Cavium CN66XX product brief, p.
2](https://datasheet.octopart.com/CN6640-210SV-G-Cavium-Networks-
datasheet-25352748.pdf) |
| 4.4 | Patch 1 changes the register model used by locking and other L2
operations. Patch 3 fixes a separate fuse read in `prom_init()`. Patches
4 and 5 address packet-I/O arbitration and a prefetch workaround. The
severe boot-memory loss described in patch 1 cannot be credited to patch
2 alone. [Patch 1](https://lore.kernel.org/linux-
mips/20260915071306.15006-1-orgads@gmail.com/) · [Patch
3](https://lore.kernel.org/linux-
mips/20260915071306.15006-3-orgads@gmail.com/) |
| 4.5 | No stable-specific discussion was verified. Direct archive
access and stable-list searches returned access or server errors. The
original MIPS thread was retrievable through `b4`. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | The modified functions are `cvmx_l2c_get_set_bits()` and
`cvmx_l2c_get_num_assoc()`. [Local geometry helpers](/home/sasha/linux-
cve/arch/mips/cavium-octeon/executive/cvmx-l2c.c:770) |
| 5.2 | Set bits feed `cvmx_l2c_get_num_sets()` and the index and tag-
address macros. Associativity feeds the core and hardware way-partition
setters, cache-size calculation, flush, tag validation, lock, and unlock
code. In `lock_line()`, **set bits determine the tag shift**, while
**associativity bounds the way search**. [Macro
definitions](/home/sasha/linux-
cve/arch/mips/include/asm/octeon/cvmx-l2c.h:38) |
| 5.3 | The helpers use `OCTEON_IS_MODEL()`. The associativity helper
reads one CSR and decodes its fuse bits. Neither helper allocates memory
or takes a lock. |
| 5.4 | The verified external path is `setup_arch()` → `prom_init()` →
`cvmx_l2c_lock_mem_region()` → `cvmx_l2c_lock_line()`, conditional on
the L2-lock configuration and boot fuse test. The local CN66XX legacy
branch can use set bits for aliasing. The OCTEON II way search requires
patch 1. No direct userspace trigger was found. [Boot call
sites](/home/sasha/linux-cve/arch/mips/cavium-octeon/setup.c:803) |
| 5.5 | Local `octeon-model.c` already restricts its `L2D_FUS3` read to
CN3XXX/CN5XXX. Also, `cvmx_l2c_flush()` already selects its indexed
flush loop for CN6XXX and uses both geometry helpers. Correct geometry
therefore fixes that loop’s bounds independently, although the tree-wide
search found no external caller of this flush routine. [Model
detection](/home/sasha/linux-cve/arch/mips/cavium-
octeon/executive/octeon-model.c:74) · [Flush loop](/home/sasha/linux-
cve/arch/mips/cavium-octeon/executive/cvmx-l2c.c:431) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, commit `1a0388846138`.
The local file contains all three faulty decisions, and the local
headers define the model and register used by the fix. |
| 6.2 | `git apply --check --verbose` passed against the checkout. The
exact patch also applied to an isolated copy of the local source, and
the patched object cross-compiled for big-endian MIPS64. No backport
edit was required. |
| 6.3 | Path-limited history and direct inspection found no equivalent
geometry correction. The companion register-model commit is also absent.
|

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** by population. This is architecture-specific L2
cache code for Cavium OCTEON. It handles cache operations important to
the affected platform. |
| 7.2 | The latest 20 changes under `arch/mips/cavium-octeon/` show
ongoing platform maintenance. The narrower L2 file history shows the
CN63XX-only geometry decisions surviving across that work. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The change affects CN66XX systems using the OCTEON executive
cache helpers. The hardware observation is specifically from a CN6635. |
| 8.2 | A geometry query on this model takes the wrong branches
deterministically. The observed two-way result depends on the value read
from the unsupported register. Boot locking has additional configuration
and fuse gates. No race or unprivileged trigger was established. |
| 8.3 | **MEDIUM** verified severity. The kernel reads an unsupported
register and computes wrong hardware geometry. With the author’s
reported values, the cache-size helper computes 512 KiB for a 2 MiB
cache. A crash, corruption event, or boot-memory loss caused by this
geometry error alone is unverified. |
| 8.4 | **Meaningful platform benefit, low regression risk.** Three
model checks correct the register read, set count, and way count. The
benefit is established on hardware, and the scope is narrow enough for
this tree. |

### Phase 9 — Synthesis

**9.1 — Record:** Evidence for backporting includes the board
observation, the SDK implementation, the incorrect local CSR path, clean
application, cross-compilation, and fuse-decoder tests. The limiting
evidence is one reported board, no independent hardware retest, and the
separate dependency for boot locking.

**9.2 — Record:** The six requested stable criteria evaluate as follows.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Author’s CN6635 result, SDK
corroboration, MIPS64 object build, and four tested fuse values. |
| Fixes a real user-affecting bug | PASS | The board returned the wrong
number of sets and ways. |
| Important issue | PASS | Confirmed unsupported hardware register
access and incorrect cache-operation parameters. Severity is medium. |
| Small and contained | PASS | One file, two helpers, +6/−3. |
| No new feature or API | PASS | Only existing model predicates change.
|
| Applies to this tree | PASS | Exact diff applied and compiled without
adjustment. |

**9.3 — Record:** This fits the hardware-specific correction exception
for an already supported processor.
**9.4 — Record:** The standalone geometry defect warrants the backport
to v7.3.6. The boot-locking dependency limits which symptoms this commit
resolves.

### Verification

- **Phase 1.** Checked the repository root, Makefile and `HEAD`. Located
  the exact upstream subject with path-limited `git log` and read the
  complete commit with `git show`.
- **Phase 2.** Checked `--numstat`, all three hunks, the local helper
  bodies, model definitions, CSR layout, and Cavium SDK source. The SDK
  register definition restricts `L2D_FUS3` to the older families. [SDK
  register definition](https://github.com/HighW4y2H3ll/OCTEON-
  im8724-SDK/blob/master/executive/cvmx-l2d-defs.h)
- **Phase 3.** Ran line-range blame on the helpers and model header,
  inspected the introducing commits, checked release boundaries and
  local ancestry with `git merge-base --is-ancestor`, and searched file
  and author history. Inspected the full companion diff to identify the
  locking dependency.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m` and read the saved
  ten-message thread. The recipient and mbox options required separate
  invocations. Direct web retrieval failed, but the mbox supplied the
  submission and replies. Stable-specific archive results remain
  **unverified**.
- **Phase 5.** Semcode was unavailable. Used `rg`, tree-wide `git grep`
  at `HEAD`, macro expansion, and function-body inspection to verify
  callers, CSR reads, the boot chain, configuration gates, tag shift,
  way-search bound, and flush bounds.
- **Phase 6.** Checked the local file against its history and upstream
  parent, ran the clean-application check, then applied the patch in a
  temporary source tree. The first build setup encountered generated
  files from the checkout. After isolating them, Clang rejected the
  default CN63XX pass-1 assembler option. With `CONFIG_CAVIUM_CN63XXP1`
  disabled, the patched object built successfully. `file` and `llvm-nm`
  confirmed big-endian MIPS64 output containing both helpers.
- **Phase 7.** Checked `MAINTAINERS`, the OCTEON build rules, and the
  latest 20 path-limited subsystem commits.
- **Phase 8.** Compiled the actual local helper bodies before and after
  patching with mocked model and CSR inputs. A legacy-register value
  with bit 35 set reproduced 2,048 sets and 2 ways. The patched code
  selected `MIO_FUS_DAT3` and returned 1,024 sets with 16/12/8/4 ways.
  All 40 comparisons across ten other model inputs were unchanged. This
  test verifies software behavior. Physical fuse variants and a local
  hardware boot remain **unverified**.
- **Phase 9.** Compared the findings with the checked-out stable rules.
  The verdict relies on the verified hardware-description defect. It
  takes no credit for the separate boot-memory failure.

**YES**

 arch/mips/cavium-octeon/executive/cvmx-l2c.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/arch/mips/cavium-octeon/executive/cvmx-l2c.c b/arch/mips/cavium-octeon/executive/cvmx-l2c.c
index 33b303691bc2c..d7ce276e6fbc9 100644
--- a/arch/mips/cavium-octeon/executive/cvmx-l2c.c
+++ b/arch/mips/cavium-octeon/executive/cvmx-l2c.c
@@ -773,7 +773,9 @@ int cvmx_l2c_get_set_bits(void)
 
 	if (OCTEON_IS_MODEL(OCTEON_CN56XX) || OCTEON_IS_MODEL(OCTEON_CN58XX))
 		l2_set_bits = 11;	/* 2048 sets */
-	else if (OCTEON_IS_MODEL(OCTEON_CN38XX) || OCTEON_IS_MODEL(OCTEON_CN63XX))
+	else if (OCTEON_IS_MODEL(OCTEON_CN38XX) ||
+		 OCTEON_IS_MODEL(OCTEON_CN63XX) ||
+		 OCTEON_IS_MODEL(OCTEON_CN66XX))
 		l2_set_bits = 10;	/* 1024 sets */
 	else if (OCTEON_IS_MODEL(OCTEON_CN31XX) || OCTEON_IS_MODEL(OCTEON_CN52XX))
 		l2_set_bits = 9;	/* 512 sets */
@@ -805,7 +807,8 @@ int cvmx_l2c_get_num_assoc(void)
 	    OCTEON_IS_MODEL(OCTEON_CN50XX) ||
 	    OCTEON_IS_MODEL(OCTEON_CN38XX))
 		l2_assoc = 8;
-	else if (OCTEON_IS_MODEL(OCTEON_CN63XX))
+	else if (OCTEON_IS_MODEL(OCTEON_CN63XX) ||
+		 OCTEON_IS_MODEL(OCTEON_CN66XX))
 		l2_assoc = 16;
 	else if (OCTEON_IS_MODEL(OCTEON_CN31XX) ||
 		 OCTEON_IS_MODEL(OCTEON_CN30XX))
@@ -816,7 +819,7 @@ int cvmx_l2c_get_num_assoc(void)
 	}
 
 	/* Check to see if part of the cache is disabled */
-	if (OCTEON_IS_MODEL(OCTEON_CN63XX)) {
+	if (OCTEON_IS_MODEL(OCTEON_CN63XX) || OCTEON_IS_MODEL(OCTEON_CN66XX)) {
 		union cvmx_mio_fus_dat3 mio_fus_dat3;
 
 		mio_fus_dat3.u64 = cvmx_read_csr(CVMX_MIO_FUS_DAT3);
-- 
2.53.0

