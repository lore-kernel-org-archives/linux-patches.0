Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875187;
	b=wpbVs3whR/gD/I4ja4PLQco96AOdoiF+UXVCq3OdjmnlwQJ4OAH8KBiKlM5EiXpZKXnd
	 PsY3ZZrh+tf8TqyiQhfDQqDVbPbmKBpGvLtigotg2ouzVX6YT7FJKwX4laLpBIkur014H
	 qeqjJogrRLJUVuKQLI59zFX2Sq90GOHqQgz7nLR/KHgugIp27w4sF8/L/55GV4AGk5tL2
	 rY2fX4EwQ+wHhY9lonxOlKpDdJaBSLr8R1mY+aucIzqxBLMV6JDcTt2LiuXW9GQh7fe9I
	 UrPNZS8PbWE0MwUSiuWmFyNrizteROecFi/StzstfhLg8ZzhA//wwzUJFaKdoAgLhzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875187;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=psRVyiHVjPnPPk9a09Xb5pKFEMO+ao3c3bLMNIggH04=;
	b=syK+mkjY8+e0fwoetVgW0vZPqetgsWEtEIWSiG1l6eHWaePv68iqdmPNaerWH8b+d4OJ
	 hk0PY8zECjLM1vQWZpUiRN8lEU5j3IbzpGfi5Vis41S88+mXYow7euCLtihdnNnh6eZzp
	 AUCR3Lze7XhQ+2EfILFSgALeSuivHcK2MvO+hhIrNQA9R9GxFUc7eCqatwmgVOFNA+A7N
	 ry+c8BZ104iEArwdNBHTNEY9L+1wIbMRxTSQE+UQy9D8TqQ9QJRopCCr/DSOqUxxoEwSh
	 y9XjkYgztwgmd+vAIf21emPPsbdKYTfBPekTznIJQxj2WB7n62bUon0r/+d84Hnanag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7UTlMPM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CFDC60A382F;
	Mon, 21 Dec 2026 17:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7UTlMPM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B40651F000E8;
	Mon, 21 Dec 2026 17:46:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875187;
	bh=psRVyiHVjPnPPk9a09Xb5pKFEMO+ao3c3bLMNIggH04=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f7UTlMPMoMawZmBb1rQKJndC4FISStXWcwKa74G7Gq4lfp1jJhBAa4adJmARKekaB
	 ripURSzJp8qtQZSYULCpE2YMMS2PYoFIirFHVWqmO8L3Gj+wRRhIi1JjraCWu4/UC8
	 SEk8w3vp61jeBEiZ9Essbqmfh3/UlJvikr61NlYT9K6evMNYyKHEHzUKYz3k1CR9KI
	 BiVm0/u6ESYSXGGgg6dtcu2Dufk77Y/C2ezsu1CVQtypxvFNQolOkAEQwTDxN8psLV
	 rTRkgyr672Xbd8CqozKE+Bb7fwbZTOOiZ0EcjTvKdSHhwPaEmiZm2ubakzf9vWyYxR
	 4pTgQ3um9lrxg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: David Laight <david.laight.linux@gmail.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>,
	tglx@linutronix.de,
	mingo@redhat.com,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] x86/local: Support large immediate values in local_(add|sub)()
Date: Mon, 21 Dec 2026 12:06:44 -0500
Message-ID: <20261221171316.1184659-1089-sashal@kernel.org>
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

From: David Laight <david.laight.linux@gmail.com>

[ Upstream commit 966bbfa5f24f601593a0890154e3fb5fddc51e6e ]

Replace the "ir" constraint with "er" so that constants over 2^31 get loaded
into a register due to ADD/SUB supporting only 32-bit signed immediates.

  [ bp: Massage commit message. ]

Signed-off-by: David Laight <david.laight.linux@gmail.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: H. Peter Anvin <hpa@zytor.com>
Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20260803094702.3852-3-david.laight.linux@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `966bbfa5f24f6` to the checked-out Linux v7.3.6 tree.** I
reproduced the assembler failure through this tree’s Kbuild with a valid
`long` argument to each helper. The same object built with the candidate
header. GCC and Clang also produced correct arithmetic results for the
previously failing values and identical instructions for the tested
operands that already worked.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `x86/local`. Action “Support”. The stated
intent is to accept large constants in `local_add()` and `local_sub()`.
|
| 1.2 Tags | `Signed-off-by: David Laight
<david.laight.linux@gmail.com>` · `Signed-off-by: Borislav Petkov (AMD)
<bp@alien8.de>` · `Reviewed-by: H. Peter Anvin <hpa@zytor.com>` ·
`Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>` · `Link:`
[original submission](https://patch.msgid.link/20260803094702.3852-3-
david.laight.linux@gmail.com). No `Fixes`, `Reported-by`, `Tested-by`,
or stable `Cc` trailer. |
| 1.3 Body | The author identifies an inline-assembly constraint that
admits constants the instruction cannot encode. The message gives no
affected release or failing caller. The exact positive boundary is
**`2^31` itself**. The negative boundary also matters because `-2^31 -
1` cannot be encoded. |
| 1.4 Hidden fix | “Support” describes a build fix. Both existing
interfaces already accept a `long`, and both failed to assemble for
valid values of that type. |

### Phase 2 — Diff and fix quality

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `arch/x86/include/asm/local.h`, with two
insertions and two deletions. The only modified functions are
`local_add()` and `local_sub()`. |
| 2.2 Before and after | In `local_add()`, `"ir"` allowed an unencodable
immediate for `addq`. In `local_sub()`, it did the same for `subq`. Each
becomes `"er"`, which permits an encodable immediate or a register. The
memory operand remains `"+m"` in both. |
| 2.3 Mechanism | This is an operand-constraint bug. For 64-bit ADD and
SUB, an immediate must fit after sign extension from 32 bits. GCC
documents `e` for precisely this case. Wider constants can use the
existing `r` alternative. [GCC x86 machine
constraints](https://gcc.gnu.org/onlinedocs/gcc/Machine-
Constraints.html) |
| 2.4 Quality | The patch changes only operand selection. GCC and Clang
both passed the arithmetic tests with the candidate, and both produced
identical before-and-after disassembly for the in-range and variable
controls. Regression risk is very low. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | Blame attributes the current lines to
`69cde6512c3a`, a formatting change. Following the earlier x86-64 header
found `94949436191f`, which switched to `addq`/`subq` while retaining
`"ir"`. `2cf8d82d6380` then gave both helpers their signed `long`
argument. The 64-bit instruction/constraint mismatch first shipped in
**v2.6.17**. |
| 3.2 `Fixes` target | No target was supplied. Historical diffs and
ancestry establish the origin independently. |
| 3.3 Related changes | `e0f6dec35f92` gave `local_sub_and_test()` and
`local_add_negative()` the same `"er"` constraint. The more recent
`ceea7868b594` touched `local_add_return()` only. Neither corrected
these two helpers. |
| 3.4 Author | Path-limited history shows David Laight also authored the
related `x86/div64` fix `f65d38155aef` and earlier x86 arithmetic
changes. The local `MAINTAINERS` file lists Petkov as an x86 maintainer
and Anvin as an x86 reviewer. |
| 3.5 Dependencies | The companion `div64.h` fix is an ancestor of local
`HEAD`, but this patch has no code dependency on it. The candidate
changes two constraint strings in an existing header and applies
independently. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the August 3 submission,
patch 2/2. Its patch ID matches the committed diff. `b4 dig -a` found v1
and tip notifications, with no later author revision. Anvin endorsed the
change. Nicolas Pitre suggested test coverage for the series. I found no
technical objection to this diff or stable nomination in the retrieved
thread. [Submission and discussion](https://lore.kernel.org/all/20260803
094702.3852-3-david.laight.linux@gmail.com/) |
| 4.2 Recipients | `b4 dig -w` confirmed the original recipients
included the x86 maintainers, Anvin, Zijlstra, `x86@kernel.org`, and
`linux-kernel@vger.kernel.org`. |
| 4.3 Bug report | The cover letter says the author found the `local.h`
instance by searching after a build failure involving `div64.h`. The
thread identifies no affected user or failing configuration for
`local_add()` or `local_sub()`. [Series cover letter](https://lore.kerne
l.org/all/20260803094702.3852-1-david.laight.linux@gmail.com/) |
| 4.4 Series context | IIO maintainer Jonathan Cameron explicitly
confirmed his driver needed only patch 1. Petkov also proposed taking
the patches on different schedules. The IIO failure therefore supplies
no impact evidence for patch 2. [Cameron’s clarification](https://lore.k
ernel.org/all/20260910170913.1a3ab4b2@jic23-hlaptop/) |
| 4.5 Stable discussion | Targeted `lei` searches of the stable archive
returned no matches for this fix. A control search returned results from
the same archive. This establishes what the searches found, not the
absence of every possible discussion. |

### Phase 5 — Callers and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | `local_add(long, local_t *)` and `local_sub(long,
local_t *)` are the complete set. [Local header](/home/sasha/linux-
cve/arch/x86/include/asm/local.h:31) |
| 5.2 Callers | Direct add callers include Intel `bts_update()` and
`pt_update_head()`, perf `__perf_output_begin()`, and tracing ring-
buffer accounting. Direct sub callers include `perf_output_sample()` and
tracing discard, resize, and tail-reset paths. On x86-64,
`local64_add/sub` also forward to these helpers, including from perf
counter updates and `u64_stats_add/sub`. [64-bit
wrappers](/home/sasha/linux-cve/include/asm-generic/local64.h:34) |
| 5.3 Callees | Neither helper calls another function. Each emits one
arithmetic instruction against `l->a.counter`. [Instruction
definitions](/home/sasha/linux-cve/arch/x86/include/asm/asm.h:32) |
| 5.4 Reachability | Reading tracefs `trace_pipe_raw` can reach
`tracing_buffers_read()` → `ring_buffer_read_page()` → `local_add()`.
The x86 PMU interrupt path can reach both helpers through
`x86_perf_event_update()`, which supplies a runtime counter delta. These
are real runtime users, but the failure occurs earlier, when the caller
is compiled with an out-of-range constant. [Tracefs
read](/home/sasha/linux-cve/kernel/trace/trace.c:7109) · [PMU
update](/home/sasha/linux-cve/arch/x86/events/core.c:128) |
| 5.5 Similar patterns | The neighboring conditional local helpers and
x86 `arch_atomic64_add/sub()` already use `"er"`. I also checked the
apparent boundary case in tracing. Its `RB_MISSED_EVENTS` is `(1 <<
31)`, which both tested compilers passed as `-2147483648`, an encodable
immediate. I found no stock caller demonstrably failing from this bug.
[Tracing flags](/home/sasha/linux-cve/kernel/trace/ring_buffer.c:322) ·
[Atomic helpers](/home/sasha/linux-
cve/arch/x86/include/asm/atomic64_64.h:23) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected tree | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138e`. The Makefile agrees. Both helpers still use `"ir"` in
this checkout. |
| 6.2 Application | The local header’s blob ID, `4957018fef3ed`, exactly
matches the candidate’s preimage. `git apply --check` succeeded without
adjustment. |
| 6.3 Equivalent fix | The path-limited history search found the sibling
constraint correction. Direct inspection and the failing Kbuild test
establish that the two reviewed helpers still exhibit the defect. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** — x86 architecture primitives used by
perf and tracing. Exposure to this build failure depends on the operand
at a particular call site. |
| 7.2 Activity | The latest 20 `arch/x86/` changes show active
development. The narrower header history and blame show that these
particular constraints are long-standing. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Affected users are builders of x86-64 kernel code
that passes a wide compile-time constant to either helper. I verified
this with an external Kbuild object against v7.3.6. |
| 8.2 Trigger | GCC 16.2.0 and Clang 21.1.8 rejected `2147483648L`,
`-2147483649L`, and `1L << 40` for both operations with the stock
header. A large value supplied at runtime already has a register
alternative. There is no unprivileged runtime trigger for the
demonstrated assembler failure. |
| 8.3 Severity | **HIGH for the affected build** — the assembler rejects
the object and Kbuild stops. The investigation established no runtime
crash, corruption, or security impact. |
| 8.4 Trade-off | The benefit is narrow and reproducible. The risk is
very low. The patch fixes both failing instructions, preserves the
tested working code generation, and follows an existing x86 constraint
convention. |

### Phase 9 — Decision

**9.1 Record:** The case for backporting rests on a reproduced Kbuild
failure, correct results with two compilers, an exact preimage match,
and a two-line reviewed fix. The limiting evidence is the absence of an
identified failing stock configuration or field report. The independent
compiler and Kbuild tests establish the defect without relying on
either.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — both compilers built and ran
the corrected cases. |
| Fixes a real bug affecting users | **PASS** — a valid caller of the
shipped header fails through the local Kbuild interface. |
| Important issue | **PASS** — it prevents compilation of the affected
object. The local rules explicitly include build errors. [Stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10) |
| Small and contained | **PASS** — two operand substitutions in one
header. |
| No new feature or API | **PASS** — both existing signatures and
operations are preserved. |
| Applies to the local tree | **PASS** — exact preimage, successful
apply check, successful candidate object build. |

**9.3 Record:** Build-fix exception.

**9.4 Record:** The demonstrated build failure and clean, tested
correction justify backporting this commit to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the full commit object with `git show` and compared its
subject, body, and trailers with the supplied text. |
| 2 | Inspected the diff, numstat, instruction-size macros, and GCC
constraint definition. Confirmed the only edits are `"ir"` → `"er"` for
ADD and SUB. |
| 3 | Ran line-limited blame, inspected the pre-unification headers and
historical diffs, and used path-limited file, function, and author logs.
Ancestry checks place `94949436191f` after v2.6.16 and in v2.6.17 and
local `HEAD`. Checked reviewer roles in `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the matched thread and
independently compared the submission and commit patch IDs, both
`eca1d58d36089d8ca8d4af41bde530461722fd15`. Direct web access failed.
`b4` retrieved the discussion, and `lei --no-save` completed the stable
searches after retrying with working temporary storage. |
| 5 | Semcode was unavailable. Used `git grep`, function-context
searches, and source reads to trace direct callers, `local64` wrappers,
the tracefs read path, the PMU update path, and sibling implementations.
Checked the tracing flag’s emitted operand with `objdump`. |
| 6 | Checked `git describe HEAD`, the Makefile, the local header hash,
candidate and companion ancestry, file history, and `git apply --check`.
The candidate applies directly to v7.3.6. |
| 7 | Inspected the x86 maintainer entry, the latest 20 architecture
commits, and the header-specific history to distinguish subsystem
activity from the age of these lines. |
| 8 | Compiled and ran isolated x86-64 tests against the actual stock
and candidate headers. An initial test-harness macro collision was
corrected before collecting results. Both toolchains passed the controls
and all corrected arithmetic checks. A separate freestanding i386
compile check of the two instruction bodies produced identical before-
and-after instruction bytes. The native Kbuild test independently failed
at both stock header lines and succeeded with the candidate. |
| 9 | Checked the findings against the local stable rules.
**Unverified:** a failing stock kernel configuration, a field incidence
count, and a full kernel build. The decision rests on the reproduced
helper and Kbuild failures. |

**YES**

 arch/x86/include/asm/local.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/x86/include/asm/local.h b/arch/x86/include/asm/local.h
index 4957018fef3ed..68af7b74450af 100644
--- a/arch/x86/include/asm/local.h
+++ b/arch/x86/include/asm/local.h
@@ -32,14 +32,14 @@ static inline void local_add(long i, local_t *l)
 {
 	asm volatile(_ASM_ADD "%1,%0"
 		     : "+m" (l->a.counter)
-		     : "ir" (i));
+		     : "er" (i));
 }
 
 static inline void local_sub(long i, local_t *l)
 {
 	asm volatile(_ASM_SUB "%1,%0"
 		     : "+m" (l->a.counter)
-		     : "ir" (i));
+		     : "er" (i));
 }
 
 /**
-- 
2.53.0

