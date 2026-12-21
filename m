Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873951;
	b=hNUc0XiwK48gv84v65B6peWEFBB1NFbqDDXcn8T6u8OUX2duJk5chjSlm3iFAs5+IcP0
	 mnlGlmXQ8wPXBPLdLk5c7B1UX/rJvUiW6X/0SZKJidUJ4AFeBox+YL/5UDaUtW/4ir2Ko
	 IBI8uz5jtLfYe6Lo/H6ceIvLuDJcDamtV56UqEkl/xPKHjR8zrrBFTakSK6C6lSeuI8vK
	 1Vl2LqXLOr6ROQNKhcuL8KuKMh4MFvg2DWPG0yZuvZNe1Jb9IvIihTjMXrEcgv8kiCKsV
	 wJbMEd4owhtn3bMUBmx8xrr4mKR0HbtXaHfKxy/rq2o0+ERcOW55JpNMuJjNeKqeulQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873951;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=MOP6nIT0N5lk/oCPTpouXDgudbzTER5MJnk6k5Tbn6E=;
	b=zRCK2oOVgxDCgUDvOAGno7lUYuZafemfBKycTluQcmQZvq4qiMNEnXej88ZdgQIJikSj
	 /KFEUWCYZWA9VA6Jyg29VQH9I87jU0QYhHXpcNb/1ghJ2J3y/0w4g8eirSwn54jry5+dP
	 MlywfXFdnGxeDu9qqSfsdHoXHB1e/VM1spi8+eZQ7YTCgsInRHybeaNgWLMbUojTs+reN
	 zCB+WhgJaaoUT+WcWG4qCNQf7OILqZ+MyTrTqM+va+Zl6hEb30gHp6IgaYnVCjz+3Di1s
	 t6M53+I8mimMitb/8buh4jGHSV3Oa0x0Parp4WTJaFULlcGs/RqvVm2usmOBtM7uLDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWlWu3Vj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 979A3608A8EA;
	Mon, 21 Dec 2026 17:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWlWu3Vj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C03611F000DD;
	Mon, 21 Dec 2026 17:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873951;
	bh=MOP6nIT0N5lk/oCPTpouXDgudbzTER5MJnk6k5Tbn6E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IWlWu3Vj5tPYOr7D2X5RSJnXFpQrLTP87Rp5ULhapf1/75ab+hnQWKY9fmU8uNDOD
	 39QnmzFw0cXuTgMX/g9GCbMfC5umRXn3Civo0l+tnD753QApv/XxkKnY3fS8t2J5AR
	 4rG3kiBCGhJvFLufl+MGN6/0Oes3RZnws/N2Gs2Z4olLjAbXGWBXvVG7/Zg+W8qaAo
	 og3JmIfBGi8Qlwv/h0vJrWA8Fm49XJNZDZnLB0/PrfAuPx/S9ppjd1GyYGtoVV5ezh
	 FU9FdpuPXIsTPDlI7zb9y1Gv9e8z3Y4Crh1h0uAjyvw8NgHCaIQqSW+8xY8TqLFW6S
	 H/vg5KiERcAmg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>,
	dinguyen@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] nios2: check the signal frame address before writing to it
Date: Mon, 21 Dec 2026 11:55:19 -0500
Message-ID: <20261221171316.1184659-404-sashal@kernel.org>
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

From: Linus Torvalds <torvalds@linux-foundation.org>

[ Upstream commit 1d82db25c9b6c9ada9629edd95e2ae8eeebc1cc2 ]

setup_rt_frame() never checks that the signal frame it builds is in
user space.  The frame address comes from the user stack pointer (or
the alternate signal stack), and nios2's __put_user() is a plain store
with no address check.  The kernel runs in supervisor mode above
TASK_SIZE, so those stores succeed.

The errors are OR-ed together and the frame setup carries on, so even
though copy_siginfo_to_user() fails its own check, the ucontext header
and every saved register are still written.  A task that points its
stack pointer at kernel memory and takes a signal gets its own register
values written there.

Check the whole frame with access_ok() before writing any of it, as the
sigreturn side already does.  This goes back to the original nios2
signal code in commit b53e906d255d ("nios2: Signal handling support").

Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: nios2: check the signal frame address before writing to it
(upstream 1d82db25c9b6c)

**Tree:** v7.3.6 (`git describe HEAD` = v7.3.6, Makefile 7/3/6).

**Recommendation: backport.** This closes a kernel-memory write that any
unprivileged nios2 user can trigger. It is two lines and applies cleanly
to this tree.

### Phase 1: Commit message
- **1.1 Subject:** `nios2:`, verb "check". It adds a missing user-
  address check to the signal frame setup.
- **1.2 Tags:** only `Signed-off-by: Linus Torvalds`. There are no
  Reported-by, Tested-by, Reviewed-by, Link or Cc: stable tags. The body
  names the origin commit b53e906d255d ("nios2: Signal handling
  support") in prose, not as a `Fixes:` tag.
- **1.3 Body:**
  - `setup_rt_frame()` builds the frame at an address taken from user
    `sp` or the sigaltstack, and never checks that address.
  - nios2 `__put_user()` is a plain store, and the kernel runs in
    supervisor mode, so stores to kernel addresses succeed.
  - The errors are OR-ed together, so the stores keep happening even
    after `copy_siginfo_to_user()` fails its own check.
  - **Symptom:** a task that points `sp` at kernel memory and takes a
    signal gets its register values written there.
- **1.4:** This is an explicit security fix, not a disguised one.

### Phase 2: Diff
- **2.1:** One file, `arch/nios2/kernel/signal.c`, +2/-0, in
  `setup_rt_frame()`.
- **2.2:**
  - **Before:** unchecked `__put_user` stores (uc_flags, uc_link,
    `__save_altstack`, and about 29 gregs in `rt_setup_ucontext`) go to
    whatever address `get_sigframe()` returned.
  - **After:** if the whole frame fails `access_ok()`, the function
    jumps to `give_sigsegv` before writing anything.
- **2.3 Category:** memory safety, a missing bounds check on a user
  pointer. The result is a kernel write whose target and contents the
  user controls.
- **2.4 Quality:** obviously correct. It mirrors the `access_ok(frame,
  sizeof(*frame))` that `do_rt_sigreturn()` already does. The only
  behaviour change is that a bad frame now gets SIGSEGV without the
  stray writes; before, it got SIGSEGV after them. Regression risk is
  negligible.

### Phase 3: Git history
- **3.1:** `setup_rt_frame()` dates from b53e906d255d7 (`git describe
  --contains` → `pm+acpi-3.19-rc1`), so the bug has been present since
  v3.19 and is in this tree.
- **3.2:** The origin commit b53e906d255d7 is an ancestor of HEAD.
- **3.3:** The last changes to signal.c in this tree are 411a76b721955
  and 2d631bd58fe0e from 2022. There is no churn.
  - Upstream, the fix is followed by 939e5a481a881 ("nios2: use scoped
    user access for the signal frame"), a cleanup with no fix content.
    It is not needed.
  - Both arrived through merge 22a78a25438d2 ("Merge __{get,put}_user()
    removal branch"), which went into v7.4-rc1.
- **3.4:** The author is Linus Torvalds, as part of his
  `__{get,put}_user()` removal series. That series has sibling fixes
  such as 0a4e3e979b5ec ("ARM: signal: check the FDPIC function
  descriptor address").
- **3.5:** No dependencies. `access_ok()` comes from `asm-
  generic/access_ok.h`, which `arch/nios2/include/asm/uaccess.h:21`
  already includes.

### Phase 4: Mailing list
- `b4 dig -c 1d82db25c9b6c` returned "Server returned an error" on every
  lookup, so it found nothing.
- `lei` searches did not find the original submission either. The commit
  came through Linus's own branch, and the merge message describes the
  series.
- The stable list search found no earlier request for, or discussion of,
  this fix.
- I could not look at review discussion.

### Phase 5: Code semantics
- **Call chain:** `entry.S` → `do_notify_resume()` → `do_signal()` →
  `handle_signal()` → `setup_rt_frame()`. This runs on every signal
  delivery to userspace.
- **Callees:**
  - `__put_user` in this tree is the unchecked `__put_user_common` asm
    store.
  - `__save_altstack()` in `kernel/signal.c:4545` also uses
    `__put_user`.
  - `copy_siginfo_to_user` and `copy_to_user` do check, but by then the
    other stores have already landed.
- **Reachability:** any unprivileged process can do this. It sets `sp`
  to a kernel address, or calls `sigaltstack()` with a kernel `ss_sp`
  (`do_sigaltstack` has no `access_ok`), and then raises a signal.
- **5.5:** The same pattern was fixed in sibling architectures in the
  same series.

### Phase 6: Local tree
- **6.1:** The buggy code is present and identical. The local blob
  `a5b93a30c6eb2` matches the patch's preimage index exactly.
- **6.2:** `git apply --check` passes cleanly.
- **6.3:** No related fix is already in this tree. `git log v7.3..HEAD
  -- arch/nios2/` shows only the `__mulsi3` export change.

### Phase 7: Subsystem
- nios2 architecture, a peripheral platform: Altera/Intel FPGA soft-
  core, embedded use.
- Low activity, so this is a long-standing bug in mature code.

### Phase 8: Impact and risk
- **Who is affected:** everyone running nios2 Linux, which is MMU-only
  (`config MMU def_bool y`).
- **Trigger:** any unprivileged user, deterministic, no race.
- **Severity: critical.** It is a kernel write with user-chosen address
  and contents (the saved registers), which allows privilege escalation.
- **Risk:** very low (two lines, an early-exit check).
- **Benefit:** high for nios2 users.

### Phase 9: Synthesis
**For:**
- Unprivileged write to kernel memory.
- Two-line fix that copies the existing check on the sigreturn side.
- Written by Linus.
- The bug has existed since v3.19 and is present here.
- Applies cleanly.

**Against:** a niche architecture. That is not a reason to leave a
privilege escalation open.

**Unresolved:** no review thread was found, and there was no runtime
test on nios2.

**Stable rules:**
1. Obviously correct: PASS (identical to `do_rt_sigreturn`'s check).
2. Real bug: PASS (`__put_user` here does no address check).
3. Important: PASS (security, kernel memory write).
4. Small: PASS (+2 lines).
5. No new features: PASS.
6. Applies to this tree: PASS (`git apply --check` is clean, preimage
   blob matches).

**Exception category:** none needed.

### Verification
- [Phase 1] `git show 1d82db25c9b6c`: only Linus's SoB; the body names
  b53e906d255d in prose.
- [Phase 2] Diff: +2 lines adding `access_ok(frame, sizeof(*frame))` →
  `give_sigsegv` in `setup_rt_frame()`.
- [Phase 2] `arch/nios2/include/asm/uaccess.h`: `__put_user` →
  `__put_user_common`, a plain `stw`/`sth`/`stb` with an extable entry
  and no `access_ok`. `put_user` does check.
- [Phase 2] `include/asm-generic/access_ok.h`: the limit is `TASK_SIZE`
  (nios2 0x7FFF0000), applied when MMU is on and there is no alternate
  address space. nios2 Kconfig has `MMU def_bool y` and no
  `ALTERNATE_USER_ADDRESS_SPACE`.
- [Phase 3] b53e906d255d7 is an ancestor of HEAD and was first in
  v3.19-rc1.
- [Phase 3] 1d82db25c9b6c and 939e5a481a881 are in origin/master
  (v7.4-rc5) through merge 22a78a25438d2.
- [Phase 3] `git log v7.3..HEAD -- arch/nios2/`: only 7723e8cc03768.
- [Phase 4] `b4 dig`: lore returned server errors, no match. `lei`
  searches did not find the submission or any stable discussion of this
  patch.
- [Phase 5] Callers: `do_notify_resume` (entry.S:317) → `do_signal` →
  `handle_signal` → `setup_rt_frame`.
- [Phase 5] `kernel/signal.c:4545`: `__save_altstack` uses the unchecked
  `__put_user`.
- [Phase 6] Local blob `a5b93a30c6eb2` equals the patch's preimage
  index, and `git apply --check` succeeds on v7.3.6.
- UNVERIFIED: no runtime reproduction on nios2 hardware or QEMU. That
  supervisor-mode stores to kernel addresses succeed is inferred from
  the uaccess implementation and the commit message.

**YES**

 arch/nios2/kernel/signal.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/nios2/kernel/signal.c b/arch/nios2/kernel/signal.c
index a5b93a30c6eb2..73a99c348158d 100644
--- a/arch/nios2/kernel/signal.c
+++ b/arch/nios2/kernel/signal.c
@@ -186,6 +186,8 @@ static int setup_rt_frame(struct ksignal *ksig, sigset_t *set,
 	int err = 0;
 
 	frame = get_sigframe(ksig, regs, sizeof(*frame));
+	if (!access_ok(frame, sizeof(*frame)))
+		goto give_sigsegv;
 
 	if (ksig->ka.sa.sa_flags & SA_SIGINFO)
 		err |= copy_siginfo_to_user(&frame->info, &ksig->info);
-- 
2.53.0

