Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875057;
	b=5KNigNdsG3wVDz6heW5ELt0zsj6DG5JRzb6NMD+/jH6Lx+F1vkh8oLFvwiv3YhLXu/IJ
	 dWlpv3ISxXz+pIqI4fcU70XjCGrKCzWfqYGrD8xVkT12IYT3Sah8sM8bMbbYpx97ndwfn
	 H6ZhF8nZvOnEk8YPPnDEL+XRsNp5hEgbcJ6eNv6JV8kpvVdg92L3TYLHILWGlw8eIgK/8
	 kehvlrCTLbgcXhFxcTS3ZFQ9+hzE3EwbYIdQUerT06epk04nQnE7Qo8XLqR+02IFsJbe9
	 VU1DpyNnMbGqeS5w5q/WogGRNdkieDrnftGLbuu6lIbeBk/3sCJ4df9ecfsKE34DOCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875057;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=z/oQ4+P1bTC/THiNMQ3/+7rjOxs08TFVsmOACcmxJjc=;
	b=HZgSkYVNBSe8n2qtL+iSYmCRXf7vtWobSRd6HSqdMBLJcXfcm8zTE7lAZMuCAVa8PTK1
	 KrTja4QOOJN/T05P92IAnp8JQqWkxqaK2wmCGTu1ImHFr4peACCG3JO+C7k56DLIQ8mZy
	 phNW51OIGidh55wL1tjqOvPdJasXr+dzMUsBmE+hxQjcCPYQEKxhMkLD1nmD1BfhTwVTx
	 Bxy0f8+Rih/0Bhq6g7Ko8J9rZxXtjOw/y2CEa/etaXJes3A/TbVwKhq/+h2a9usKI6kAm
	 UbjPBdfFmQXWk/BcEQG3f/Lc1vO7tWk1bsvKgOVGoo3IkrIzsB9baa77ycWFhMTUIRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i9FhbcJn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB32860C9819;
	Mon, 21 Dec 2026 17:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i9FhbcJn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9FA11F000DE;
	Mon, 21 Dec 2026 17:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875056;
	bh=z/oQ4+P1bTC/THiNMQ3/+7rjOxs08TFVsmOACcmxJjc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i9FhbcJn+5fpanbZV/Est/1pRYPBah9MRjEOh8u4bb/6QZkJIUeKYaIh2UEI3K8f1
	 MKuVsiuSZMctUOWwNf3tanBwXaCwAeKJHdPBsMiZA4R1forZyVQ0tNVK14EBKRXN7F
	 H/tY7MAy+WJDaw6YuTlCg4QLsk0ZmtgU+Gbe2eKxFY7W5KhOj17OK+UFDhksIv17Bg
	 qXpPdcpoj23NYKpfr73szEB0kgp0QpPqwJKdiA1nOPD4RtnWdy1b3jb/XGrh9YiW0u
	 t3OAYVvZ/AABho0GtCQQcp4dHNoEbM84jVeaf8e2o76oxExn2v6ok0wfs4G/88uuri
	 ZDIObhrtxIUdw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Andy Chiu <tchiu@tenstorrent.com>,
	Paul Walmsley <pjw@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	paul.walmsley@sifive.com,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] riscv: do not read csr in vector context switch
Date: Mon, 21 Dec 2026 12:05:31 -0500
Message-ID: <20261221171316.1184659-1016-sashal@kernel.org>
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

From: Andy Chiu <tchiu@tenstorrent.com>

[ Upstream commit abf33d62127fc11b8df04ea5922801aaf19af0b9 ]

CSR operation can be costly as it may introduces serialization. Instead
of reading from sstatus.vs to the detect voluntary context switch in
kernel-mode vector, we can read the context depth from riscv_v_flags, as
it is always non-zero on a trap-introduced context switch.

Signed-off-by: Andy Chiu <tchiu@tenstorrent.com>
Link: https://patch.msgid.link/20260918215154.2481482-2-tchiu@tenstorrent.com
Signed-off-by: Paul Walmsley <pjw@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `abf33d62127f` to the checked-out `v7.3.6` tree.** The commit
describes a performance optimization, but it also corrects a hardware-
specific error. On T-Head vector hardware, `riscv_v_is_on()` reads the
wrong status bits. A task that voluntarily schedules while using
preemptible kernel vector can therefore miss the flag that tells the
scheduler to re-enable vector on its return. A C906 hardware report
confirms the false status reading. The candidate fixes the scheduling
decision using trap depth, which this tree already tracks. [Local switch
code](/home/sasha/linux-cve/arch/riscv/include/asm/vector.h:374) · [C906
hardware report](https://lore.kernel.org/linux-riscv/20261006-riscv-
xtheadvector-vs-v1-0-b00e5abc9f7a@gmail.com/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `riscv`. Action “do not read.” The stated
  intent is to avoid reading `sstatus.VS` when distinguishing a
  voluntary switch from one caused by a trap.
- **1.2 Record:** The complete trailers are `Signed-off-by: Andy Chiu
  <tchiu@tenstorrent.com>`, `Link: https://patch.msgid.link/202609182151
  54.2481482-2-tchiu@tenstorrent.com`, and `Signed-off-by: Paul Walmsley
  <pjw@kernel.org>`. There are no `Fixes`, `Reported-by`, `Tested-by`,
  `Reviewed-by`, `Acked-by`, or `Cc` trailers. [Original submission](htt
  ps://patch.msgid.link/20260918215154.2481482-2-tchiu@tenstorrent.com)
- **1.3 Record:** The author identifies possible CSR serialization and
  explains that a trap increments the active vector context’s nesting
  depth. The message gives no affected release, crash, reproducer, or
  measurement specific to this patch.
- **1.4 Record:** There is a correctness fix beyond the stated intent.
  The local enable and disable helpers select `SR_VS_THEAD` on T-Head
  hardware. The old switch predicate always checks `SR_VS`. These masks
  are disjoint. [Status helpers](/home/sasha/linux-
  cve/arch/riscv/include/asm/vector.h:113) · [Mask
  definitions](/home/sasha/linux-cve/arch/riscv/include/asm/csr.h:36)

### Phase 2 — Diff

- **2.1 Record:** `arch/riscv/include/asm/vector.h` changes by `+1/−2`
  in `__switch_to_vector()`. `arch/riscv/kernel/kernel_mode_vector.c`
  changes by `+0/−8` in `riscv_v_start_kernel_context()`. Total
  `+1/−10`, with one executable hunk and one comment deletion.
- **2.2 Record:** Previously, switch-out disabled vector and set
  `RISCV_PREEMPT_V_IN_SCHEDULE` only when the CSR check succeeded. The
  candidate does this when the outgoing task owns an active preemptible
  vector context at depth zero. It removes the `WARN_ON` inside the old
  branch. The second hunk deletes a comment about stale state. The
  initialization order remains `put_cpu_vector_context()` followed by
  `riscv_v_start(RISCV_PREEMPT_V)`. [Initialization
  order](/home/sasha/linux-
  cve/arch/riscv/kernel/kernel_mode_vector.c:181)
- **2.3 Record:** The bug is a wrong hardware-status predicate. When it
  returns false during a voluntary switch, switch-out skips both the
  disable and the marker. On switch-in, the missing marker selects
  deferred restoration and skips the immediate `riscv_v_enable()` that
  the resumed kernel context expects. The architecture documents that
  vector enablement must survive a voluntary schedule, while vector
  register contents are caller-saved. [Switch-in
  logic](/home/sasha/linux-cve/arch/riscv/include/asm/vector.h:395) ·
  [Scheduling contract](/home/sasha/linux-
  cve/arch/riscv/include/asm/processor.h:83)
- **2.4 Record:** The replacement tests the state the scheduler needs
  directly. Trap entry and exit maintain the depth, and `current` still
  identifies `prev` at this point. The principal regression risk is
  reliance on that accounting after removing the warning. The patch
  introduces no locking, allocation, ABI, or register-save format
  change. [Trap accounting](/home/sasha/linux-
  cve/arch/riscv/kernel/kernel_mode_vector.c:198) · [Architecture switch
  order](/home/sasha/linux-cve/arch/riscv/include/asm/switch_to.h:114)

### Phase 3 — Git history

- **3.1 Record:** Blame identifies `d1049fc0de81`, “riscv: vector:
  Support calling schedule() for preemptible Vector,” as the commit that
  introduced the CSR predicate. Release-tag ancestry places its first
  mainline release at `v6.16`. The depth tracking dates to
  `2080ff949307`, first released in `v6.8`. Both are ancestors of this
  checkout.
- **3.2 Record:** The candidate has no `Fixes` target. I inspected the
  introducing commit identified by blame. Its message explicitly
  accounts for scheduling through ftrace while kernel vector is active.
- **3.3 Record:** `b5060a4aa33d` introduced the initialization ordering
  and comment seen in the second hunk. It fixes separate KVM guest-
  context corruption and is present locally. More recent changes
  `572b25f3a645` and `55b1276ef9c1` fix save-assembly operands. None
  corrects the outgoing status predicate.
- **3.4 Record:** Andy Chiu authored the preemptible vector
  implementation, voluntary-schedule support, and the KVM context fix.
  `MAINTAINERS` lists signatory Paul Walmsley as a RISC-V architecture
  maintainer. [RISC-V maintainers](/home/sasha/linux-
  cve/MAINTAINERS:23495)
- **3.5 Record:** All flags, trap hooks, and switch-in handling used by
  the candidate exist locally. The next series commit, `333485f3e021`,
  changes dirty-state handling and builds on this patch. The candidate
  works independently of that follow-up.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched v6 patch 1/8 by exact patch ID. The
  series changelog introduces this change in v5, and the v5 and v6
  submissions have identical patch IDs. The later v7 cover resubmits the
  remaining work and does not replace this patch. Walmsley accepted
  patch 1 for mainline. I found no objection to patch 1 in the retrieved
  thread. [Patch reply](https://lore.kernel.org/linux-
  riscv/af9c0f66-d742-0b02-91db-8e542fb3a468@kernel.org/) · [v7
  cover](https://lore.kernel.org/linux-
  riscv/20261111184359.1239821-1-tchiu@tenstorrent.com/)
- **4.2 Record:** `b4 dig -w` lists Paul Walmsley, Palmer Dabbelt,
  Albert Ou, Alexandre Ghiti, and `linux-riscv` among the recipients.
  Walmsley replied directly. No independent testing endorsement for this
  exact patch appears in that reply.
- **4.3 Record:** In a separate report, Gleb Pesin measured
  `riscv_v_is_on()` returning false inside `kernel_vector_begin()` on a
  T-Head C906 while the vendor status field was dirty. A module test
  that slept inside the vector section reportedly hung before his
  alternative fix. He used a downstream kernel and questioned the sleep
  test’s semantics. The false CSR reading is hardware-confirmed.
  Resolution of that hang by this exact candidate remains unverified.
  [Hardware observations](https://lore.kernel.org/linux-
  riscv/20261006-riscv-xtheadvector-vs-v1-0-b00e5abc9f7a@gmail.com/)
- **4.4 Record:** The eight-patch series targets mode-switch latency.
  Its nginx measurements cover the whole series. The cover names the KVM
  prerequisite, and Andy identifies it as `b5060a4aa33d`. The later
  vectorized-usercopy selftest and dirty-state refactor are separate
  patches. [Series cover and
  measurements](https://lore.kernel.org/linux-
  riscv/20260918215154.2481482-1-tchiu@tenstorrent.com/)
- **4.5 Record:** The stable archive returned Pesin’s alternative fix
  for the same predicate. His cover explicitly identifies this candidate
  as removing the affected caller. Searches for the candidate’s exact
  subject and abbreviated SHA found no separate stable-list discussion.
  [Stable-list
  alternative](https://lore.kernel.org/stable/20261006-riscv-
  xtheadvector-vs-v1-1-b00e5abc9f7a@gmail.com/)

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `__switch_to_vector()` is the only function whose
  executable behavior changes. `riscv_v_start_kernel_context()` loses
  only a comment.
- **5.2 Record:** The architecture `switch_to` macro calls
  `__switch_to_vector(prev, next)` when either standard vector or
  XTheadVector is available. It runs before `__switch_to()` changes the
  `tp` register that supplies `current`. `kernel_vector_begin()` calls
  `riscv_v_start_kernel_context()`. [Switch caller](/home/sasha/linux-
  cve/arch/riscv/include/asm/switch_to.h:121) · [Task-pointer
  change](/home/sasha/linux-cve/arch/riscv/kernel/entry.S:472) · [Vector
  entry point](/home/sasha/linux-
  cve/arch/riscv/kernel/kernel_mode_vector.c:250)
- **5.3 Record:** The switch helper handles vector enablement, dirty
  kernel-state saves, and immediate or deferred restoration. The start
  helper checks for allocated kernel vector state, handles nesting,
  flushes the previous owner, and marks the preemptible section active.
  Trap entry increments depth while that section is active. Trap exit
  decrements it and processes deferred restoration at depth zero.
- **5.4 Record:** The scheduling chain is `__schedule()` →
  `context_switch()` → `switch_to()` → `__switch_to_vector()`. Standard-
  vector usercopy can enter an active section from userspace. On
  XTheadVector-only hardware, the in-tree usercopy path requires the
  standard `ZVE32X` extension, and I found no in-tree vector consumer
  exercising the T-Head case. The local kernel nevertheless explicitly
  supports XTheadVector in its exported `kernel_vector_begin()`
  interface. The hardware reporter exercised that interface from a
  module. An unprivileged T-Head trigger was not established.
  [Scheduler](/home/sasha/linux-cve/kernel/sched/core.c:7298) ·
  [Usercopy gate](/home/sasha/linux-cve/arch/riscv/lib/uaccess.S:15) ·
  [Exported interface](/home/sasha/linux-
  cve/arch/riscv/kernel/kernel_mode_vector.c:264)
- **5.5 Record:** The nearby vector-state query and enable/disable
  helpers already account for the vendor field. Other context-management
  code already uses nesting depth to determine ownership. Pesin’s report
  also identifies a separate trap-entry mask issue. This candidate
  changes only the scheduler predicate. [Status
  handling](/home/sasha/linux-cve/arch/riscv/include/asm/vector.h:33) ·
  [Depth handling](/home/sasha/linux-
  cve/arch/riscv/kernel/kernel_mode_vector.c:147)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The local helper reads `CSR_SSTATUS & SR_VS`, and the
  outgoing switch still calls it.
- **6.2 Record:** Both affected files are byte-identical to the
  candidate’s parent. `git apply --check` passed for both hunks. No
  backport adjustment is needed.
- **6.3 Record:** Local file history contains the separate T-Head
  register-save fix `4262bd0d9cc7`, which corrects preservation of
  `v8`–`v31`. Inspection of the current predicate confirms that issue
  was addressed independently of the status-bit error reviewed here.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT, architecture-specific.** The modified
  code is the RISC-V vector portion of the scheduler switch. The changed
  branch requires an active preemptible kernel-vector section.
- **7.2 Record:** The last 20 local `arch/riscv/` commits show ongoing
  work across architecture, KVM, and platform code. The history of the
  two affected files includes recent vector save/restore fixes.

### Phase 8 — Impact and risk

- **8.1 Record:** The demonstrated correctness benefit is confined to
  XTheadVector hardware using `CONFIG_RISCV_ISA_V_PREEMPTIVE` with a
  kernel vector consumer. Standard-vector platforms can benefit from
  avoiding the CSR read. [Configuration](/home/sasha/linux-
  cve/arch/riscv/Kconfig:673)
- **8.2 Record:** The relevant event is a voluntary switch while the
  outgoing task owns the active vector context at depth zero. The
  hardware report used a module. Production frequency and direct
  unprivileged reachability on T-Head remain unknown.
- **8.3 Record:** **High, narrowly scoped.** The old branch violates the
  documented switch contract and can resume a kernel vector consumer
  without re-enabling the unit. The hardware report observed a hang in
  its test. The verdict rests on the confirmed false reading and
  incorrect switch state, without assuming every occurrence hangs.
- **8.4 Record:** The benefit is narrow but concrete. Regression risk is
  low given the existing depth accounting, identical preimage, targeted
  build, and switch-state tests. The removed warning and lack of a
  direct run of this candidate on C906 hardware are the principal
  limitations.

### Phase 9 — Synthesis and stable rules

- **9.1 Record:** Evidence for backporting includes the disjoint status
  masks, a hardware observation of the false reading, the documented
  voluntary-switch contract, and a clean standalone patch. Evidence
  against includes the absence of a known in-tree T-Head consumer and
  the loss of a diagnostic. The candidate’s standalone performance gain
  and its effect on the reported hardware hang remain unverified.
- **9.2 Record:** The six requested checks are below. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Trap accounting supports the
predicate. The patched RISC-V objects built, and a focused test
exercised the exact old and new switch logic with modeled CSRs. |
| Fixes a real bug affecting users | PASS | A hardware reporter observed
the false status reading through an interface this checkout exports and
explicitly enables for T-Head. |
| Important issue | PASS | The error breaks the kernel’s vector-enable
contract across a voluntary task switch. |
| Small and contained | PASS | Two files, `+1/−10`, one executable hunk.
|
| No new feature or API | PASS | Uses existing task flags, trap
accounting, and switch-in behavior. |
| Applies to the local tree | PASS | Identical preimage, clean
application check, successful targeted cross-build. |

- **9.3 Record:** No device-ID, quirk-table, DT, build, or documentation
  exception is needed. This qualifies as a hardware-specific correctness
  fix.
- **9.4 Record:** Backport the candidate alone to `v7.3.6`. Its
  correction to the outgoing task’s vector state justifies inclusion
  independently of the wider optimization series.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked `git describe HEAD`, `git rev-parse HEAD`, and the
Makefile version. Located the upstream commit by a path-limited subject
search and read its complete message and trailers. |
| 2 | Read `git show --numstat --patch` and both functions in context.
Confirmed the line counts, the single executable change, and the
preserved initialization order. |
| 3 | Blamed both affected ranges, read the introducing and related
commits, checked ancestry against `HEAD` and bounding release tags, and
inspected path-limited file and author histories. Checked maintainer
roles in `MAINTAINERS`. |
| 4 | Ran `b4 dig`, `-a`, and `-w`. Direct web fetches failed, and `b4
dig -m` encountered HTTP 503. Recovered the 17-message v6 thread with
`b4 mbox` and used `lei` to check linux-riscv and stable archives. Read
the v7 cover, the C906 report, and the alternative fix. Independently
computed identical v5/v6 patch IDs. |
| 5 | Semcode was unavailable. Traced callers, callees, flag setters,
CSR masks, `current`, trap entry/exit, and vector-consumer capability
gates using source searches. Repeated the consumer search across the
tree after an initial search included nonexistent paths. |
| 6 | Compared both local files with the upstream preimage, checked
local history for equivalent fixes, and ran `git apply --check`. Cross-
built patched `kernel/sched/core.o` and
`arch/riscv/kernel/kernel_mode_vector.o` with LLVM and both preemptible
vector and XTheadVector enabled. Verified both RISC-V ELF objects and
their patched-header dependencies. A temporary filesystem inode limit
interrupted scratch setup; the build completed in a fresh directory. |
| 7 | Read RISC-V Kconfig and the 20 most recent path-limited
architecture commits to establish scope and activity. |
| 8 | Compiled and ran the actual old and new switch functions in a host
harness with modeled hardware operations. Across eight cases covering
both revisions, both status layouts, and depths zero and one, only the
T-Head voluntary case changed outcome. The candidate disabled vector and
set the marker on switch-out, then re-enabled vector on switch-in. The
old code missed all three. This was a control-flow test, not a hardware
boot. |
| 9 | Checked the local stable rules, removed the temporary build and
test files, and verified that tracked files were unchanged. No kernel
hardware run, production incidence estimate, or patch-specific
performance measurement was obtained. |

**YES**

 arch/riscv/include/asm/vector.h        | 3 +--
 arch/riscv/kernel/kernel_mode_vector.c | 8 --------
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/arch/riscv/include/asm/vector.h b/arch/riscv/include/asm/vector.h
index 7065d1bbd5a6b..9a08abb439e58 100644
--- a/arch/riscv/include/asm/vector.h
+++ b/arch/riscv/include/asm/vector.h
@@ -379,8 +379,7 @@ static inline void __switch_to_vector(struct task_struct *prev,
 	struct pt_regs *regs;
 
 	if (riscv_preempt_v_started(prev)) {
-		if (riscv_v_is_on()) {
-			WARN_ON(prev->thread.riscv_v_flags & RISCV_V_CTX_DEPTH_MASK);
+		if (!(current->thread.riscv_v_flags & RISCV_V_CTX_DEPTH_MASK)) {
 			riscv_v_disable();
 			prev->thread.riscv_v_flags |= RISCV_PREEMPT_V_IN_SCHEDULE;
 		}
diff --git a/arch/riscv/kernel/kernel_mode_vector.c b/arch/riscv/kernel/kernel_mode_vector.c
index 77e98b504485e..5ad93ddf6a105 100644
--- a/arch/riscv/kernel/kernel_mode_vector.c
+++ b/arch/riscv/kernel/kernel_mode_vector.c
@@ -182,14 +182,6 @@ static int riscv_v_start_kernel_context(void)
 	get_cpu_vector_context();
 	__riscv_flush_vector_context();
 	put_cpu_vector_context();
-	/*
-	 *  A voluntary context switch caused by put_cpu_vector_context() can
-	 *  raise the NEED_RESTORE flag if preempt_v starts too early due to a
-	 *  failed risv_v_is_on() check.
-	 *
-	 *  This causes the next context_nesting_end pollute the v-reg from
-	 *  the stale context memory in kernel-mode vector.
-	 */
 	riscv_v_start(RISCV_PREEMPT_V);
 	return 0;
 }
-- 
2.53.0

