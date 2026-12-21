Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874821;
	b=qpuNfJwC6lfitJsTq+XZU1ljMMpxHTQHH9CgeF+bpfuj4JCSDvqurG2S4Ycyw8hrGKQs
	 0LCzktyByJcib34/GMV4qi+G34AP7xwauuZxSJGkVv862MQFS5pjZhbTd+WGTcXxsNMp5
	 jciOOxqGHVL4wBTANAMj2OBx4/I5pgrZq3qaaAJZtSmqoZ/3nd1vAvty2dJFMKAraNV2j
	 Q4a9JS2WytbXNSg8/g8x8DtvUpHfuQSwMOuNPk1bCKE+Z2JvhwB6BI86Am4TZlnIxPXa2
	 1Sp4pp0b0t80HpcZ1u33JbPA4A6pK8eOfOAuXbe45IsJ3oJu7Uc6Ug/lvxXqwRUumig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874821;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=rpM+8cbj8gCPoTKWzW/RyGi0tDRgP+1xa8gsYRHlSxE=;
	b=l8JUMWviVZ31Y3oLhzHhMAdVr+8YnnCX+UT0+N6KhGsmKnlqFk4smGql87Uyp0I3xkzx
	 tmkcVp0SOWO3fxVX4ysWLUKnYaX/kshRVhCHp03jORpCiFweonIfuZuj53UzzCFwJ2j1A
	 fmwmSj/ZgB26KRrzpQxzaR0RE0ZEjZdqlAmBExH5h7jw/8HvSo14dXlpEIEjw4vTwXoFR
	 W5hqi9CIlydPHbHSD9zZGlT7WMI4Qzg8SKNUPQIg2cp9knQmLDfzctC4zp/EUYQunGmro
	 YBJ9lcTB8lPm2xqRtNFFZl3MfQMBCwumG5oMKKwj0jxG7bmAFLPgLyKGv7HAVGnInQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gn3i2veH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C18614E72C;
	Mon, 21 Dec 2026 17:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gn3i2veH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17BFD1F000D9;
	Mon, 21 Dec 2026 17:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874821;
	bh=rpM+8cbj8gCPoTKWzW/RyGi0tDRgP+1xa8gsYRHlSxE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gn3i2veHSdXBcaz6ID1exz9V8XNmpcDPT5OlaYQ7ez5Jbs2AboxzLxrr8gjO4D4pg
	 iu2niTSirN/pWVU7F+bkPIp7h1C8KBeB6V7XtfR6MWLO25M0ScfbQ1jf8TWp77CvWm
	 PD8oz7R5QxTSlV193rYrWIxbN6GP2dE1aDFn4qcwzZtY8duvbMog/9W8tBSNFSKgtv
	 VQa94QbTJhQsU69R0eILV7bCUTwFp9ry4VYB/vPy7TPGK6bWlXVf7t1RmnDytGgYOm
	 UuDqDFfMdzlml0FvpLqTAoPu7sTPjX6H2LOPrkk49gmClKABMneki67+wMGAEc7ZPX
	 FlSlSCuXSqtIg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Sasha Levin <sashal@kernel.org>,
	richard@nod.at,
	johannes@sipsolutions.net,
	linux-um@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] um: fix futex implementation
Date: Mon, 21 Dec 2026 12:03:14 -0500
Message-ID: <20261221171316.1184659-879-sashal@kernel.org>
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

From: Johannes Berg <johannes.berg@intel.com>

[ Upstream commit 4099191a6724e1c7a2e3ea0c9e9718b1c7face4e ]

The futex operations are both now wrong, neither have proper
atomic semantics, which are needed for SMP. Even if we don't
have SMP across threads of a process yet, multiple processes
can use futexes to synchronize.

Also remove the documentation that's duplicated (and wrong,
as this implementation never returns -EAGAIN).

Acked-By: Anton Ivanov <anton.ivanov@cambridgegreys.com>
Link: https://patch.msgid.link/20260723113137.9f16fc4d0c83.I76c3b1c4de6591fa277db8da39e5a24a62361694@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport the atomicity fix to the checked-out v7.3.6 tree
(`1a0388846138e`).** Its UML implementation can lose an update to a
shared futex word or tell the futex core that a failed compare-and-
exchange succeeded. Both results matter to guest applications. I
verified a smaller equivalent backport that preserves the existing
symbol exports and 32-bit mapping cleanup, applies cleanly, and builds
for both i386 and x86-64 UML SMP.

### Phase 1 — Commit message

- **1.1 Record:** `um` is User-Mode Linux. The action is `fix`. Commit
  `4099191a6724e` restores atomic semantics to two existing futex
  helpers.
- **1.2 Record:** The complete trailers are `Acked-By: Anton Ivanov
  <anton.ivanov@cambridgegreys.com>`, `Signed-off-by: Johannes Berg
  <johannes.berg@intel.com>`, and the `Link` to the [July 23 submission]
  (https://patch.msgid.link/20260723113137.9f16fc4d0c83.I76c3b1c4de6591f
  a277db8da39e5a24a62361694@changeid).
- **1.3 Record:** Berg identifies concurrent access by separate UML
  processes as the reason atomicity matters even though userspace
  threads of one process have limited SMP support. He also notes that
  the helpers’ comments incorrectly advertise `-EAGAIN`. The message
  gives no affected version, crash trace, reproducer, or observed
  application failure.
- **1.4 Record:** This is an explicit synchronization fix. Removing the
  duplicated comments is secondary.

### Phase 2 — Diff

- **2.1 Record:** One file changes, `arch/um/kernel/skas/uaccess.c`,
  with 51 insertions and 83 deletions. The two affected functions are
  `arch_futex_atomic_op_inuser()` and `futex_atomic_cmpxchg_inatomic()`.
  [Local implementation](/home/sasha/linux-
  cve/arch/um/kernel/skas/uaccess.c:251)
- **2.2 Record:** The first helper previously read the old value
  separately, then used ordinary C stores or read-modify-write
  operations for SET, ADD, OR, ANDN, and XOR. The candidate validates
  the opcode before mapping, computes the new value, and retries
  `try_cmpxchg()` until it succeeds. It returns the old value from the
  successful attempt. Both helpers still return `-EFAULT` on a failed
  mapping and restore preemption. In the second helper, the candidate
  replaces the preliminary load and discarded exchange result with
  `*uval = cmpxchg(...)`. It also removes both comments and both
  `EXPORT_SYMBOL` declarations.
- **2.3 Record:** The first defect breaks the atomic relationship
  between the update and the value used for the wake comparison. The
  second defect is subtler. The existing exchange instruction is atomic,
  but the value reported to its caller comes from an earlier load. The
  caller can therefore make the wrong success or retry decision. [Wake
  comparison](/home/sasha/linux-cve/kernel/futex/waitwake.c:251) · [PI
  retry decision](/home/sasha/linux-cve/kernel/futex/pi.c:549)
- **2.4 Record:** The two atomic changes are sound. The upstream diff
  also introduces a 32-bit cleanup mismatch. It stores the mapped
  address in `p`, then passes the original user address `addr` to
  `kunmap_atomic()`. In this tree, UML has neither `HIGHMEM` nor an
  architecture unmap-flush hook, so its compiled unmap path ignores that
  argument. The verified smaller form retains the mapped address for
  cleanup, preserves both exports, and retains the existing error
  ordering for invalid opcodes. [Unmap
  implementation](/home/sasha/linux-cve/include/linux/highmem-
  internal.h:238) · [Mapping contract](/home/sasha/linux-
  cve/include/linux/highmem.h:165)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes both faulty sequences to
  `dd3035a21ba7c`, “um: add a UML specific futex implementation,” first
  released in v5.14. The distinction that matters here is when cross-
  process SMP became possible. `1e4ee5135d814` added UML SMP
  infrastructure and `aa3e6faf620b1` enabled it on x86, first released
  in v6.19. The implementation and the SMP enablement are both ancestors
  of local `HEAD`.
- **3.2 Record:** There is no `Fixes:` trailer to follow. Inspection of
  the introducing commit confirms that it replaced separate user
  mappings with one mapping. The ordinary updates and the separate pre-
  exchange load were already in that implementation.
- **3.3 Record:** The target file’s subsequent history includes
  `3297481d688a5` removing runtime cmpxchg detection, `a8e75902f4d7d`
  editing futex documentation, and `8aae2da6104ab` changing string-copy
  code. The faulty operations remain intact.
- **3.4 Record:** Johannes Berg and Anton Ivanov are both listed UML
  maintainers. Ivanov authored the original implementation and
  acknowledged this fix. Berg’s UML history also includes
  `68025adfc13e6`, which fixed `_nofault` accesses. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:28498)
- **3.5 Record:** No prerequisite is missing. The local file is byte-
  for-byte the upstream preimage, and both target builds resolved the
  required atomic primitives. The separate NOMMU futex change
  `282d0be41047f` concerns a different implementation.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the July 23 submission by patch ID.
  Its revision search found RFC v1 and RFC v2 on July 21. V1 read
  `oldval` through the user pointer. V2 corrected the read to use the
  mapped pointer `p`. The RFC v2, final submission, and committed
  histogram diff have the same patch ID. Ivanov acknowledged v2. I found
  no NAK, later technical revision, or stable nomination in the
  retrieved threads. [RFC v1](https://lore.kernel.org/linux-um/202607211
  03647.6389fa1c77b9.I0fd77a631c19219f79fd88788fa334437becafe9@changeid/
  ) · [RFC v2](https://lore.kernel.org/linux-
  um/20260721084356.290579-2-johannes@sipsolutions.net/) · [Maintainer
  reply](https://lore.kernel.org/linux-um/abb41c3f-1fb7-45dd-
  bd54-bbd340e45885@cambridgegreys.com/)
- **4.2 Record:** `b4 dig -w` and the saved message headers identify
  `linux-um@lists.infradead.org`, Ivanov, and Berg. The acknowledgement
  contains no test report.
- **4.3 Record:** The commit link leads to the patch submission. Neither
  it nor the recovered RFC threads contains a separate user report,
  sanitizer finding, or affected-user count.
- **4.4 Record:** The final submission is a standalone `[PATCH]`. The
  contemporary NOMMU series had its own SMP futex patch for
  configurations where this MMU implementation is not built. [UML list
  archive](https://lore-kernel.gnuweeb.org/linux-um/?t=20260818040059)
- **4.5 Record:** Direct lore stable searches returned HTTP 403. The
  stable list’s Mail Archive mirror returned zero matches for both the
  exact subject and `"UML" "futex implementation"`. No stable-specific
  objection or request was verified.

### Phase 5 — Code semantics

- **5.1 Record:** The two functions identified in Phase 2 are the only
  modified functions. UML declares both in its architecture futex
  header. [UML declarations](/home/sasha/linux-
  cve/arch/um/include/asm/futex.h:10)
- **5.2 Record:** `futex_atomic_op_inuser()` calls the arithmetic
  helper. `futex_cmpxchg_value_locked()` calls the exchange helper on
  behalf of PI lock acquisition, handoff, owner fixup, unlock, and
  robust owner-death cleanup. The identified generic callers are built
  into the futex core. [Exchange wrapper](/home/sasha/linux-
  cve/kernel/futex/futex.h:290) · [Futex build rules](/home/sasha/linux-
  cve/kernel/futex/Makefile)
- **5.3 Record:** Both helpers check access, request a writable mapping
  through `maybe_map()`, and operate on the mapped page. The candidate
  uses `try_cmpxchg()` for arithmetic and `cmpxchg()` for conditional
  exchange. Disassembly of both SMP builds confirmed a locked `cmpxchg`
  instruction in each helper.
- **5.4 Record:** The wake path is `futex()` → `do_futex()` →
  `futex_wake_op()` → `futex_atomic_op_inuser()` → UML. The second wake
  depends on the returned old value. The hash-bucket locks serialize
  participating kernel operations, but a guest process updating its
  shared word in userspace does not take those locks. On the PI path,
  `lock_pi_update_atomic()` compares the reported value with the
  expected value to decide whether to retry. Robust exit cleanup makes
  the same comparison before proceeding past the owner-death update.
  [Syscall dispatch](/home/sasha/linux-cve/kernel/futex/syscalls.c:143)
  · [Conditional wake](/home/sasha/linux-
  cve/kernel/futex/waitwake.c:340) · [Robust cleanup](/home/sasha/linux-
  cve/kernel/futex/core.c:1095)
- **5.5 Record:** Native x86 futex operations likewise obtain the old
  value from the atomic operation, including a cmpxchg retry loop for
  bitwise updates. UML’s nearby `do_op_one_page()` also demonstrates the
  intended 32-bit cleanup by unmapping the mapped address. [Native x86
  futexes](/home/sasha/linux-cve/arch/x86/include/asm/futex.h) · [UML
  page operation](/home/sasha/linux-
  cve/arch/um/kernel/skas/uaccess.c:66)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`. The local file
  contains the ordinary arithmetic update at lines 276–294 and the
  separate load and discarded exchange result at lines 353–355. UML SMP
  is configurable here and explicitly supports concurrent execution
  across processes. [Arithmetic helper](/home/sasha/linux-
  cve/arch/um/kernel/skas/uaccess.c:276) · [Exchange
  helper](/home/sasha/linux-cve/arch/um/kernel/skas/uaccess.c:353) ·
  [UML SMP configuration](/home/sasha/linux-cve/arch/um/Kconfig:92)
- **6.2 Record:** The upstream patch passed `git apply --check`. The
  smaller equivalent also passed. It changes 29 lines in each direction
  and occupies 94 lines including unified-diff headers and context. Both
  forms compiled as i386 and x86-64 UML SMP objects.
- **6.3 Record:** The local file blob is `caef1deef795c`, identical to
  the candidate’s parent. The source and path-limited history establish
  that no equivalent atomic repair is present in this checkout.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL by platform reach.** This is
  architecture-specific UML code. Within an affected UML guest, it
  implements a userspace synchronization primitive used by the generic
  futex core.
- **7.2 Record:** The 20 most recent `arch/um` history entries show
  active maintenance, including scheduling, timing, and driver fixes.
  Blame shows that the two futex sequences themselves persisted from
  their introduction.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is UML guests using futexes
  with concurrent execution on multiple virtual CPUs. PI operations
  additionally depend on `CONFIG_FUTEX_PI`. UML SMP defaults off in this
  checkout. [UML configuration](/home/sasha/linux-
  cve/arch/um/Kconfig:92) · [Futex configuration](/home/sasha/linux-
  cve/init/Kconfig:1881)
- **8.2 Record:** The trigger is contention on a shared futex word while
  another guest process can update it. Ordinary guest processes can use
  the traced futex operations on their own shared writable memory. The
  timing window is established by the code. Its production frequency is
  unknown.
- **8.3 Record:** **HIGH for application synchronization.** A lost
  update or stale old value can select the wrong wake action. A stale
  exchange result can make PI code accept an ownership update that did
  not happen, or make robust cleanup skip a required retry. These
  consequences follow from the callers. No guest-wide crash, security
  compromise, or production hang was verified.
- **8.4 Record:** **High benefit for affected workloads, low risk for
  the smaller backport.** It restores the old-value contract in two
  helpers while preserving the mapping lifetime, existing exports, and
  syscall interface. The upstream diff’s additional cleanup provides no
  synchronization benefit.

### Phase 9 — Synthesis

- **9.1 Record:** The local SMP capability, faulty source, callers’
  dependence on the returned value, maintainer acknowledgement, clean
  application, successful object builds, and functional checks support
  backporting. The upstream diff’s size, export removals, and 32-bit
  unmap argument favor the smaller equivalent. Field incidence and end-
  to-end guest behavior under contention remain unverified.
- **9.2 Record:** The six stable criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:8)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | **PASS** for the smaller form | Both
  word sizes compiled with SMP. Isolated helper tests passed. Testing
  did not include a booted guest. |
  | Fixes a real user-facing bug | **PASS** | The wake and PI callers
  act on an old value that the local implementation can report
  incorrectly. |
  | Important issue | **PASS** | Incorrect wake and lock-ownership
  decisions break application synchronization. |
  | Small and contained | **FAIL** for the submitted diff; **PASS** for
  the smaller equivalent | Upstream changes 134 lines before context.
  The verified equivalent fits the documented 100-line limit in one
  file. |
  | No new features or APIs | **PASS** | The smaller form retains the
  existing operations, signatures, and exported symbols. |
  | Applies to this tree | **PASS** | Both forms passed the apply check
  and compiled against v7.3.6. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  synchronization correctness fix.
- **9.4 Record:** Backport both atomic corrections together in the
  verified smaller form.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified `HEAD` with `git describe`, `git rev-parse`, and the
Makefile version. Located the candidate by a file-limited subject search
and checked its full message and trailers. The normal sandbox initially
failed because `/tmp` had exhausted its inodes. The repository checks
then completed outside that sandbox. |
| 2 | Compared the preimage and postimage, read both complete helper
bodies, and checked `--numstat` and `--check`. Inspected UML Kconfig,
the highmem implementation, and the architecture flush-hook definitions
to determine the actual effect of the 32-bit pointer mismatch. |
| 3 | Ran line-limited blame, `git show`, release-tag ancestry checks,
and file- and author-limited history. These established the v5.14
implementation, v6.19 x86 UML SMP enablement, subsequent file changes,
and maintainer roles. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`, then read the three archived
submission threads with `b4 mbox`. The first patch-ID algorithm
encountered a server error, and this b4 version required separate `-a`
and `-w` calls. The histogram patch ID matched. Compared the RFC bodies,
checked Ivanov’s reply, and searched the stable archive mirror after
direct archive requests failed. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source
inspection to trace syscall dispatch, wake decisions, PI callers, and
exit/exec cleanup. Compared native x86 atomics, UML page handling, and
generic futex build rules. |
| 6 | Matched the local and upstream-parent blob IDs and dry-applied
both diffs. Built both forms as SMP `uaccess.o` objects for i386 and
x86-64 and disassembled all four objects. The first scratch archive
attempt included a nonexistent optional filename. The first i386 compile
lacked a host libc header. Correcting the file list and supplying
checksum-verified headers in temporary storage resolved both. The
checkout’s source file remained unchanged. |
| 7 | Checked `MAINTAINERS`, the latest 20 path-limited UML history
entries, and the target file’s history and blame. |
| 8 | Checked UML SMP configuration and startup, shared-key handling,
bucket locking, old-value comparisons, and robust-futex documentation.
Ran both forms through the same isolated functional tests using a mock
page mapping and compiler atomics. All five operations, unsigned
wraparound, exchange match/mismatch, invalid opcode, access failure, and
mapping failure passed. |
| 9 | Compared the actual upstream diff and the 94-line equivalent with
the local stable rules. **Unverified:** production incidence, out-of-
tree consumers of the upstream-removed exports, and runtime contention
in a booted UML guest. The recommendation rests on the checked-out code
and verified caller contracts. |

**YES**

 arch/um/kernel/skas/uaccess.c | 134 +++++++++++++---------------------
 1 file changed, 51 insertions(+), 83 deletions(-)

diff --git a/arch/um/kernel/skas/uaccess.c b/arch/um/kernel/skas/uaccess.c
index caef1deef795c..f48f0e7c2497c 100644
--- a/arch/um/kernel/skas/uaccess.c
+++ b/arch/um/kernel/skas/uaccess.c
@@ -231,116 +231,90 @@ long strnlen_user(const char __user *str, long len)
 }
 EXPORT_SYMBOL(strnlen_user);
 
-/**
- * arch_futex_atomic_op_inuser() - Atomic arithmetic operation with constant
- *			  argument and comparison of the previous
- *			  futex value with another constant.
- *
- * @op:		operation to execute
- * @oparg:	argument to operation
- * @oval:	old value at uaddr
- * @uaddr:	pointer to user space address
- *
- * Return:
- * 0 - On success
- * -EFAULT - User access resulted in a page fault
- * -EAGAIN - Atomic operation was unable to complete due to contention
- * -ENOSYS - Operation not supported
- */
-
 int arch_futex_atomic_op_inuser(int op, u32 oparg, int *oval, u32 __user *uaddr)
 {
-	int oldval, ret;
-	struct page *page;
 	unsigned long addr = (unsigned long) uaddr;
+	u32 *p, oldval, newval;
+	struct page *page;
 	pte_t *pte;
 
-	ret = -EFAULT;
 	if (!access_ok(uaddr, sizeof(*uaddr)))
 		return -EFAULT;
-	preempt_disable();
-	pte = maybe_map(addr, 1);
-	if (pte == NULL)
-		goto out_inuser;
-
-	page = pte_page(*pte);
-#ifdef CONFIG_64BIT
-	pagefault_disable();
-	addr = (unsigned long) page_address(page) +
-			(((unsigned long) addr) & ~PAGE_MASK);
-#else
-	addr = (unsigned long) kmap_atomic(page) +
-		((unsigned long) addr & ~PAGE_MASK);
-#endif
-	uaddr = (u32 *) addr;
-	oldval = *uaddr;
-
-	ret = 0;
 
 	switch (op) {
 	case FUTEX_OP_SET:
-		*uaddr = oparg;
-		break;
 	case FUTEX_OP_ADD:
-		*uaddr += oparg;
-		break;
 	case FUTEX_OP_OR:
-		*uaddr |= oparg;
-		break;
 	case FUTEX_OP_ANDN:
-		*uaddr &= ~oparg;
-		break;
 	case FUTEX_OP_XOR:
-		*uaddr ^= oparg;
 		break;
 	default:
-		ret = -ENOSYS;
+		return -ENOSYS;
+	}
+
+	preempt_disable();
+	pte = maybe_map(addr, 1);
+	if (pte == NULL) {
+		preempt_enable();
+		return -EFAULT;
 	}
+
+	page = pte_page(*pte);
 #ifdef CONFIG_64BIT
-	pagefault_enable();
+	pagefault_disable();
+	p = page_address(page) + (addr & ~PAGE_MASK);
 #else
-	kunmap_atomic((void *)addr);
+	p = kmap_atomic(page) + (addr & ~PAGE_MASK);
 #endif
 
-out_inuser:
-	preempt_enable();
+	do {
+		oldval = READ_ONCE(*p);
+
+		switch (op) {
+		case FUTEX_OP_SET:
+			newval = oparg;
+			break;
+		case FUTEX_OP_ADD:
+			newval = oldval + oparg;
+			break;
+		case FUTEX_OP_OR:
+			newval = oldval | oparg;
+			break;
+		case FUTEX_OP_ANDN:
+			newval = oldval & ~oparg;
+			break;
+		case FUTEX_OP_XOR:
+			newval = oldval ^ oparg;
+			break;
+		}
+	} while (!try_cmpxchg(p, &oldval, newval));
 
-	if (ret == 0)
-		*oval = oldval;
+	*oval = oldval;
 
-	return ret;
+#ifdef CONFIG_64BIT
+	pagefault_enable();
+#else
+	kunmap_atomic((void *)addr);
+#endif
+	preempt_enable();
+	return 0;
 }
-EXPORT_SYMBOL(arch_futex_atomic_op_inuser);
-
-/**
- * futex_atomic_cmpxchg_inatomic() - Compare and exchange the content of the
- *				uaddr with newval if the current value is
- *				oldval.
- * @uval:	pointer to store content of @uaddr
- * @uaddr:	pointer to user space address
- * @oldval:	old value
- * @newval:	new value to store to @uaddr
- *
- * Return:
- * 0 - On success
- * -EFAULT - User access resulted in a page fault
- * -EAGAIN - Atomic operation was unable to complete due to contention
- */
 
 int futex_atomic_cmpxchg_inatomic(u32 *uval, u32 __user *uaddr,
-			      u32 oldval, u32 newval)
+				  u32 oldval, u32 newval)
 {
 	struct page *page;
 	pte_t *pte;
-	int ret = -EFAULT;
 
 	if (!access_ok(uaddr, sizeof(*uaddr)))
 		return -EFAULT;
 
 	preempt_disable();
 	pte = maybe_map((unsigned long) uaddr, 1);
-	if (pte == NULL)
-		goto out_inatomic;
+	if (pte == NULL) {
+		preempt_enable();
+		return -EFAULT;
+	}
 
 	page = pte_page(*pte);
 #ifdef CONFIG_64BIT
@@ -350,19 +324,13 @@ int futex_atomic_cmpxchg_inatomic(u32 *uval, u32 __user *uaddr,
 	uaddr = kmap_atomic(page) + ((unsigned long) uaddr & ~PAGE_MASK);
 #endif
 
-	*uval = *uaddr;
-
-	ret = cmpxchg(uaddr, oldval, newval);
+	*uval = cmpxchg(uaddr, oldval, newval);
 
 #ifdef CONFIG_64BIT
 	pagefault_enable();
 #else
 	kunmap_atomic(uaddr);
 #endif
-	ret = 0;
-
-out_inatomic:
 	preempt_enable();
-	return ret;
+	return 0;
 }
-EXPORT_SYMBOL(futex_atomic_cmpxchg_inatomic);
-- 
2.53.0

