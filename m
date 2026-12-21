Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873849;
	b=oU2y5cK8W6X94sLWXasKETXdw3XmCqnOdHtzKqbr55RCugZ8aOMK1i5BWus2ihhZoiay
	 9PjnzT/U22DUJaDHp8aW9SZbuzRMoLHP0R4V8sTG4NYrEtYJJc/8/hnBj/21ZFw7KoNr+
	 W7z3Xuomz748Q2WcCBTldglRKq+FcI6C7P9qWpXMbna9ejCqd28Dej4eH+ZFKAjDFNJ35
	 s4o5Td2biTgQmCzZ4reK53jR1UO5E7x/KH45Pe8XHbayzh6mrTQu9kk7QbtWuqSr4P/xv
	 FOWBjyDfbtAeRQGCejG0Aixcwcg6iBrKSBC5mMRkHlyMOoJB5TZg5R0i1jUBZDyJKxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873849;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=vfQPUrCxutlpgASxoAyK2c7mjP1db4ncWcBxNfPG7FE=;
	b=I1/+qM+DG0Cb3n0fSdoMZ+q4LpEWt8yhrW74CCN3BM9R/sRoyJXTxNhiP39tT+Z/2Ban
	 QMJUoQZp/9j8G2MR/UO1Mduqqg8MkEhRbIR4/vqufPFpOH6lXKtmYT5AUJJvPfuP7Ge9q
	 1ZwwP8iZqo2m32WMFVGAysDiQwaVYnnflOKysgZH7IGbiIamdj1RueEH3inymP8o6DCVP
	 vRIlzlDyXrZXUBNjyNjHxvFYhvpTpwrHXSkChghv7d2/uEPK/T1/XNo2u0HRjBDpOkX6R
	 O5cbPjphPO02j7MeXDOn1Mv6KfZRiWvl+Juxj6a3mMuizCEqcFJZMR5jGYdOrVhjByw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LPDhIqFd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D6F66085561;
	Mon, 21 Dec 2026 17:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LPDhIqFd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8902E1F000DB;
	Mon, 21 Dec 2026 17:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873848;
	bh=vfQPUrCxutlpgASxoAyK2c7mjP1db4ncWcBxNfPG7FE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LPDhIqFdZm6J90iTi9kwovG3tgJJ4+9J450L+NFTYtT1Sp0YqWrPjTIfeIjVvgyJP
	 thuDNHW5v2u3YA+0VO4vfSmMg1JEkSnmbtdadQ57QmeGxLTTB3aORFFkhKd071s8b3
	 pANuh11rzdc+h+EnLcD7oMiakybKkCPaFydqtZZ5C0UCEjteEoQQ6NQhOMRYCnye4l
	 0pkFCmlpaMzolIW1FqKSWMalM+RG3ON8yQSyxZcFLHA2Q+9LmqbCFEyeDjm8yRGqxx
	 Tk9pMo+rjH+biTwfHtWsHxwdcgzLbctqUaLLF2fHGaWdYi3yCqBEg823FmBXxnBIdp
	 hcKW5qMHoPSOA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	tglx@linutronix.de,
	mingo@redhat.com,
	bp@alien8.de,
	x86@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] x86/mm: Fix void/int conditional in pgd_clear()
Date: Mon, 21 Dec 2026 11:54:31 -0500
Message-ID: <20261221171316.1184659-356-sashal@kernel.org>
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

From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>

[ Upstream commit 4f8c177caac8ecdedeb95caa673214fc3f6a75cb ]

sparse building mm/ reports an error for every pgd_clear() caller:

  mm/pgtable-generic.c:30:9: error: incompatible types in conditional expression (different base types):
  mm/pgtable-generic.c:30:9:    void
  mm/pgtable-generic.c:30:9:    int

pgtable_l5_enabled() ? native_pgd_clear(pgd) : 0 mixes a void function
call with an int constant. C11 6.5.15 requires the second and third
operands of a conditional expression to both have arithmetic type, both
have the same structure or union type, both have void type, or to be
compatible pointer types. void and int are none of those, so this is a
type error, not just a style issue. GCC accepts it as an extension, and
the result type is void, so there is no runtime effect today.

The macro only exists when the p4d level is not folded, that is, when
CONFIG_PGTABLE_LEVELS > 4; with a folded p4d, asm-generic/pgtable-nop4d.h
defines pgd_clear() as a no-op.

All callers use pgd_clear() as a statement (mm/memory.c and friends), so
use the do { } while (0) form, matching the paravirt definition in
asm/paravirt.h.

Found by running sparse 0.6.5-rc1 over mm/. No functional change.

Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Link: https://patch.msgid.link/20260923212731.19599-1-azpijr@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `4f8c177caac8e` to the checked-out Linux 7.3.6 tree.** I
reproduced a build failure on the actual `mm/pgtable-generic.o` target
when sparse errors are fatal. The patch fixes that failure, applies
cleanly, and produces a byte-identical GCC object.

| Local test on Linux 7.3.6 | Before patch | After patch |
|---|---|---|
| GCC build of `mm/pgtable-generic.o` | Passed | Passed, identical
object |
| `make C=2 mm/pgtable-generic.o` | Printed the `void`/`int` error,
exited 0 | Clean, exited 0 |
| `make C=2 CF=-Wsparse-error mm/pgtable-generic.o` | Failed, `make`
exited 2 | Passed, exited 0 |

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `x86/mm`, action **Fix**. The patch corrects
  the operand types in the native `pgd_clear()` macro.
- **1.2 Record:** `Signed-off-by: Jose A. Perez de Azpillaga
  <azpijr@gmail.com>`, `Signed-off-by: Dave Hansen
  <dave.hansen@linux.intel.com>`, and `Link:` to the [original submissio
  n](https://patch.msgid.link/20260923212731.19599-1-azpijr@gmail.com).
  These are the complete trailers.
- **1.3 Record:** The author reported sparse 0.6.5-rc1 diagnosing
  `mm/pgtable-generic.c:30:9`. One arm of `?:` calls a function
  returning `void`; the other is the integer `0`. The message identifies
  the unfolded-P4D configuration and gives no affected release number or
  runtime failure.
- **1.4 Record:** This is an explicit type-correctness fix. The reported
  symptom and the locally reproduced symptom match.

### Phase 2 — Diff

- **2.1 Record:** One file, one hunk, five lines added and one removed.
  The only changed definition is `pgd_clear()` in [the x86 page-table
  header](/home/sasha/linux-cve/arch/x86/include/asm/pgtable.h:69).
- **2.2 Record:** Previously the conditional called `native_pgd_clear()`
  when five-level paging was active and evaluated `0` otherwise. The
  replacement uses `do { if (...) native_pgd_clear(pgdp); } while (0)`.
  Both forms evaluate the pointer argument only on the active branch.
- **2.3 Record:** This is a C conditional-expression type error. A
  statement-form `if` expresses the operation without combining
  incompatible operands.
- **2.4 Record:** Regression risk is very low. The predicate and clear
  operation are preserved, every relevant caller uses statement syntax,
  and GCC generated identical objects for the tested caller.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the current line to `ed7588d5dc6f5`,
  which changed the spelling of `pgtable_l5_enabled()`. Following blame
  through its parent found the actual introduction in `98219dda2ab56`,
  *x86/mm: Fold p4d page table layer at runtime*. Its diff first adds `:
  0`. Release ancestry places it after v4.16 and in v4.17-rc1. It is an
  ancestor of local `HEAD`.
- **3.2 Record:** The candidate has no `Fixes:` trailer to follow. The
  introducing commit was independently verified from the diff and
  ancestry.
- **3.3 Record:** The last 20 local header changes include THP, PTE-
  accessor, and `ptdesc` work. The only difference between the candidate
  parent’s header and the local header is in `pmd_modify()`, outside the
  candidate hunk.
- **3.4 Record:** The bounded x86 author-history search found this
  candidate as Jose A. Perez de Azpillaga’s only matching change since
  January 2025 through the upstream reference searched. Dave Hansen
  committed it and is listed as an x86 and x86 MM maintainer.
  [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:29613)
- **3.5 Record:** The patch is standalone. Both the predicate and native
  helper exist locally, and the change introduces no dependency.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the submission by exact patch ID. `b4
  dig -a` printed a duplicate v1 result. Reading the thread and
  searching the subject resolved that duplication to one `[PATCH]`
  submission and one tip-bot application notice. I found no later
  revision, objection, or reviewer nomination in that record. [Original
  thread](https://lore.kernel.org/all/20260923212731.19599-1-
  azpijr@gmail.com/)
- **4.2 Record:** `b4 dig -w` confirmed recipients included Dave Hansen,
  Thomas Gleixner, Ingo Molnar, Borislav Petkov, `x86@kernel.org`,
  Andrew Morton, and LKML. Hansen’s sign-off and committer identity are
  verified. The thread contains no separate `Reviewed-by` or `Tested-by`
  reply. [Application notice](https://lore.kernel.org/all/179027786597.2
  819794.11702575723414712469.tip-bot2@tip-bot2/)
- **4.3 Record:** The submission is the author’s first-hand sparse
  report. Searching the diagnostic found the submission and bot notice.
  The number of other affected users is unverified.
- **4.4 Record:** The original was a single, unnumbered patch. The
  author and subject searches found no companion patch needed for the
  fix.
- **4.5 Record:** Stable-list searches for the subject and diagnostic
  found no matching discussion. The verdict rests on the local build
  results.

### Phase 5 — Code semantics

- **5.1 Record:** `pgd_clear()` is the only modified macro. No function
  body changes.
- **5.2 Record:** The x86 and generic MM sources contain statement uses
  in `pgd_clear_bad()`, `free_p4d_range()`, `pgd_clear_tests()`,
  `pgd_populate_tests()`, `destroy_args()`, `kasan_free_p4d()`,
  `kasan_remove_zero_shadow()`, `clear_pgds()`, and `mop_up_one_pmd()`.
  The last is used by preallocated-PMD cleanup, whose loop counts are
  zero on the affected non-PAE configuration. [Reported
  caller](/home/sasha/linux-cve/mm/pgtable-generic.c:30) · [Teardown
  caller](/home/sasha/linux-cve/mm/memory.c:282)
- **5.3 Record:** `native_pgd_clear()` returns `void` and calls
  `native_set_pgd(pgd, native_make_pgd(0))`. The setter performs the
  page-table write. [Native implementation](/home/sasha/linux-
  cve/arch/x86/include/asm/pgtable_64.h:158)
- **5.4 Record:** Ordinary process exit can reach the macro. On the last
  `mm` reference, `mmput()` leads through `__mmput()`, `exit_mmap()`,
  `free_pgtables()`, `free_pgd_range()`, and `free_p4d_range()`. The
  verified failure occurs during source checking, before any process
  executes that path. [Last-reference handling](/home/sasha/linux-
  cve/kernel/fork.c:1212) · [Page-table teardown](/home/sasha/linux-
  cve/mm/mmap.c:1327)
- **5.5 Record:** The paravirtual `pgd_clear()` already uses a guarded
  `do/while` statement. The compile-time folded implementation is an
  empty `void` function. Nearby native `p4d_clear()`, `pud_clear()`, and
  `pmd_clear()` definitions directly invoke their helpers. [Paravirtual
  definition](/home/sasha/linux-cve/arch/x86/include/asm/paravirt.h:447)
  · [Folded definition](/home/sasha/linux-cve/include/asm-
  generic/pgtable-nop4d.h:24)

### Phase 6 — Local applicability

- **6.1 Record:** `HEAD` is exactly `v7.3.6`, commit `1a0388846138e`.
  The offending expression is present at line 69. The tested x86-64
  configuration has `CONFIG_PGTABLE_LEVELS=5` with `CONFIG_PARAVIRT_XXL`
  disabled.
- **6.2 Record:** `git apply --check` passed. The original patch also
  applied to an isolated copy of the local header and passed the
  targeted build without adjustment.
- **6.3 Record:** The local header retains the original expression, the
  path-limited history search found no equivalent fix, and the unpatched
  target reproduced the diagnostic.

### Phase 7 — Subsystem

- **7.1 Record:** **CORE**, within x86 memory management. The macro
  participates in address-space teardown. The diagnostic affects builds
  selecting the native, unfolded definition.
- **7.2 Record:** The latest 20 local `arch/x86/mm` commits show active
  maintenance, including ASID allocation, page attributes, and page-
  table freeing. Blame dates this particular expression to 2018.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is developers and build
  systems checking the relevant x86 configuration with sparse.
- **8.2 Record:** Checking a translation unit containing the expanded
  macro triggers the diagnostic regardless of the build host’s runtime
  paging mode. With `CF=-Wsparse-error`, that diagnostic stops the
  tested Kbuild target. An unprivileged process can reach ordinary page-
  table teardown, but the build diagnostic has no userspace runtime
  trigger.
- **8.3 Record:** **MEDIUM for strict sparse builds.** The target fails
  deterministically. Default sparse checking reports the error and exits
  successfully. No kernel crash, corruption, or security impact was
  established.
- **8.4 Record:** The benefit is narrow and demonstrated. The change
  restores the strict checker build at very low regression risk. The
  full 11,416-byte GCC object for `mm/pgtable-generic.c` matched before
  and after.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting is the reproduced strict-
  build failure, clean application, independent before-and-after test,
  statement-only callers, and identical generated object. The limiting
  factor is that ordinary GCC compilation already succeeds. Broader
  deployment impact is unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. The
  local rules explicitly include build errors. [Stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Before-and-after Kbuild and
sparse tests |
| Fixes a real bug affecting users | PASS | Reproduced error in a
documented kernel checking workflow |
| Important issue | PASS | Strict sparse checking stops the build target
|
| Small and contained | PASS | One macro, +5/−1 |
| No new feature or API | PASS | Existing statement callers and clear
semantics preserved |
| Applies to the local tree | PASS | Dry-run, actual application, and
targeted build succeeded |

- **9.3 Record:** The **build-fix exception** applies. Kbuild documents
  both `C=2` and `CF` for running and configuring sparse. [Kernel sparse
  documentation](/home/sasha/linux-cve/Documentation/dev-
  tools/sparse.rst:74)
- **9.4 Record:** The demonstrated build benefit and low regression risk
  justify backporting this commit to Linux 7.3.6.

### Verification

| Phase | Verification performed and result |
|---|---|
| 1 | Located the non-merge commit by path and subject. `git show`
confirmed the message, authorship, diagnostic, and complete trailers. |
| 2 | Inspected `git show --numstat --patch`, the macro guards, and the
native helper. Confirmed one hunk and the same conditional clear
operation. |
| 3 | Used line-limited blame, parent diffs, path-limited history and
author searches, release-boundary ancestry checks, and `MAINTAINERS`.
Distinguished the introducing commit from the later spelling change. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. Direct browser fetches failed, so
I retrieved the lore thread mbox and archive search responses directly.
The stable subject search returned “No results found.” |
| 5 | Semcode was unavailable. `git grep`, `rg`, and function-body
inspection verified the callers, callees, folded alternatives, and last-
reference teardown chain. |
| 6 | Checked the exact Git tag, Makefile version, configuration, local
source, candidate-parent diff, and clean application. The reviewed files
matched `HEAD` after testing. |
| 7 | Read the local x86 maintainer entries and the last 20 path-limited
`arch/x86/mm` commits. |
| 8 | Ran GCC, default sparse, and strict sparse directly and through
the actual Kbuild target. Used Debian’s checksum-verified `0.6.5~rc1-2`
sparse package. A separate minimal GCC/Clang test also diagnosed the
mixed operands under `-Wpedantic -Werror`. |
| 9 | Checked the results against the local stable rules. Testing
covered the affected translation unit. A full kernel build, boot test,
and distribution adoption of strict sparse checking were unverified. |

The sandbox and the first scratch patch attempt encountered exhausted
`/tmp` inodes. The comparison was rerun successfully using workspace
temporary storage. All commands finished and the temporary build
directories were removed.

**YES**

 arch/x86/include/asm/pgtable.h | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/x86/include/asm/pgtable.h b/arch/x86/include/asm/pgtable.h
index d551120a7c889..c79554dac5f75 100644
--- a/arch/x86/include/asm/pgtable.h
+++ b/arch/x86/include/asm/pgtable.h
@@ -66,7 +66,11 @@ extern pmdval_t early_pmd_flags;
 
 #ifndef __PAGETABLE_P4D_FOLDED
 #define set_pgd(pgdp, pgd)		native_set_pgd(pgdp, pgd)
-#define pgd_clear(pgd)			(pgtable_l5_enabled() ? native_pgd_clear(pgd) : 0)
+#define pgd_clear(pgdp)			\
+do {					\
+	if (pgtable_l5_enabled())	\
+		native_pgd_clear(pgdp);	\
+} while (0)
 #endif
 
 #ifndef set_p4d
-- 
2.53.0

