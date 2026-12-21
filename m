Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873670;
	b=VGJ/cP5O0nC9w1tF6sD4dD+AgnpmxrnG3FXRqgbQUFHJt6r7zkMgPMwZ2ExVYIm2zmIN
	 7rBE5tFm6ES5ChH2IbPkJLHlDeGb10ToCTQx/dIyWHGwzSfLirmha3PFVyeWpYR1+LQ2v
	 OUu48d06sTV3t4iLRf9+lg0dnjCs9HGGU1kVTEktSDoMsbZeM63W+hD8TbM5/Y6SEhYe9
	 v85gP4zRKKLI+XaWkgYHKYyIvOgQTp1QjhDY6TresZ8RuXHU8pbcj/DdC/ZvphKtxthwn
	 i/+RHpvhPQWypRKjpn41P+8L6/a4AU+45IjHHgIAYA4UnFnRUSWAHyJ3RHrrhzn+Ulg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873670;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=LJeU8/jMgnnO4YWw63ThHefUBAXtyOB2TQPzCZZB43o=;
	b=EMkMc+FREpJFuGDgjYg0vZLpSqEs2ZSUfMxSrdC4CMNE+fLvvFKarAlit404k8ml63ho
	 bXNEKoY6XQyOuSqGvQSHh+AdC5x5tG+vtNafWBcxol3wBiKfAqfYqqkGCWlCJeTYpkcet
	 Injolfb44Vdw9TzSenO9rLR7bGiYcNdAKj5n1i4WKvSuLhd+iRahBTA27YP/Nd5h031g5
	 qcg7+jKi2nmcpeg4oJv2L7jsQsXHUNMnHZ1Zjj4DnX5N7ZgwRByCeQuyVQzq6pITDBvYC
	 vZobjPaSqlh+4Qs61q2uitHV9rpegb8GiMe+LTzXBgnFqMLNq4RizCv8ldYjBCFV0+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFZmb74I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A89A607D6C1;
	Mon, 21 Dec 2026 17:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFZmb74I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 566DF1F000DC;
	Mon, 21 Dec 2026 17:21:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873670;
	bh=LJeU8/jMgnnO4YWw63ThHefUBAXtyOB2TQPzCZZB43o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WFZmb74Id7+E72F9M7UYNuFPiD05ky5zrkJJ5HbhF0e7Dk36mLDTWcCw4mXkbRNY/
	 OxQzwwHOsHUhYbBxPjTq7x+HIuOIvqDdgvXgMwSWDYn6F9+dO4W9EF4KkhlUHuqkzD
	 snDYV81SBB8IkreVlyHDpvNXG0cPyoUviMql6hHl5koJnJ0uB9j+njxgyQwZmN9QQ7
	 GmdKNEcthpf4+wxWrYr0G0p+GJ6lc6aePomanrR1EGR5bb/vUmq01lWNe8LxhJHdQG
	 qenil4zNw1Fb3SBx0pT1zA+ozzgEbqHZBemSndpLkn7TfYb/QqIgEjcePPLf+gJuC3
	 fslRdBJLgwguA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	viro@zeniv.linux.org.uk,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] coredump: refuse negative skips
Date: Mon, 21 Dec 2026 11:52:52 -0500
Message-ID: <20261221171316.1184659-257-sashal@kernel.org>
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

From: Christian Brauner <brauner@kernel.org>

[ Upstream commit 15809d78acf4b79a8e3d77144a86abbf369f57df ]

The dump_skip_to() helper calculates a relative skip based on the
absolute positon of the coredump:

	cprm->to_skip = pos - cprm->pos;

That's easy to mess up for callers and one already did. This risk
endless zero PAGE_SIZE loops or overwriting already written coredump
data thereby corrupting the dump.

I don't think skipping backwards has any meaning. So warn and refuse.

Link: https://patch.msgid.link/20260820-work-coredump-sparse-v2-2-ba32dd718c51@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `15809d78acf4` to the checked-out **v7.3.6** tree. A PowerPC
spufs coredump writer in this tree can emit eight bytes for a four-byte
ELF note, then ask `dump_skip_to()` to move backward by four bytes. The
next write can overwrite part of the note or start an enormous zero-fill
on a pipe or socket. The two-line guard prevents both operations and
applies cleanly. The spufs writer still needs its own size correction to
guarantee a well-formed core file.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `coredump`, action **refuse**. The patch
  rejects an absolute skip target behind the current coredump position.
- **1.2 Record:** The commit has two trailers. `Signed-off-by: Christian
  Brauner (Amutable) <brauner@kernel.org>` and `Link:` to the original
  submission. There are no `Fixes`, `Reported-by`, `Tested-by`,
  `Reviewed-by`, `Acked-by`, or `Cc` trailers in the commit. A separate
  testing reply is recorded in Phase 4. [Original
  submission](https://lore.kernel.org/all/20260820-work-coredump-
  sparse-v2-2-ba32dd718c51@kernel.org/)
- **1.3 Record:** The author identifies the unchecked subtraction `pos -
  cprm->pos` and says a caller already supplied a backward target. The
  reported consequences are repeated page-sized zero writes and
  overwriting earlier dump data. The message gives no affected version,
  stack trace, or reproduction results.
- **1.4 Record:** This is an explicit correctness fix. The companion
  submission identifies the caller, and the local source confirms the
  arithmetic.

### Phase 2 — Diff and mechanism

- **2.1 Record:** One file, `fs/coredump.c`, **+2/−0**. The only changed
  function is `dump_skip_to()`.
- **2.2 Record:** Previously every call replaced `cprm->to_skip` with
  the difference. The new guard warns once and returns when `pos <
  cprm->pos`, preserving any existing pending skip. An equal target
  still sets the skip to zero. A forward target still sets the requested
  distance. [Local helper]( /home/sasha/linux-cve/fs/coredump.c:1259)
- **2.3 Record:** This is a signed-offset and length bug. `to_skip` is
  `loff_t`, but `__dump_skip()` takes `size_t`. On the affected 64-bit
  path, a pending `-4` becomes a huge unsigned length. Nonseekable
  output consumes that length in page-sized zero writes. Seekable output
  passes it to `vfs_llseek()` as a signed relative offset, which can
  move the file position back four bytes. The loop can exit on
  interruption or write failure, so a permanent system hang is not
  established. [Field types](/home/sasha/linux-
  cve/include/linux/coredump.h:29) · [Skip
  implementation](/home/sasha/linux-cve/fs/coredump.c:1227)
- **2.4 Record:** The comparison acts before the invalid distance enters
  either output path. It adds no locking, allocation, or interface
  change. Two limitations matter for stable: the writer may already have
  emitted a malformed note, and the new warning can panic a system
  configured with `panic_on_warn=1`. [Warning
  handling](/home/sasha/linux-cve/kernel/panic.c:528)

### Phase 3 — Git history

- **3.1 Record:** Plain blame points to `9c7417b5ec44`, which moved the
  helper. Move-aware blame and a path-limited history search trace the
  subtraction to `d0f1088b31db`, first released in **v5.13**. The spufs
  writer mismatch originated separately in `5456ffdee666`, first
  released in **v5.8**. Both are ancestors of local `HEAD`.
- **3.2 Record:** The candidate has no `Fixes:` target. The companion
  spufs patch names `5456ffdee666`. Its diff confirms the conversion to
  callbacks that emit the full saved fields while the note table
  continues to declare four bytes.
- **3.3 Record:** Recent local coredump changes cover signal
  interruption and releasing parked threads. The candidate’s upstream
  parent is v7.3-rc1. It was posted in a larger series, but its diff
  uses only fields and helpers already present locally.
- **3.4 Record:** `MAINTAINERS` lists Christian Brauner as a VFS
  maintainer covering `fs/*`. His local history includes `2f22342b9f4c`
  on interrupted coredumps and `b0eca0edddf4` on releasing parked
  threads. [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:10061)
- **3.5 Record:** No prerequisite was identified for the guard. The
  spufs note-size correction addresses the producer independently. The
  later sparse-socket protocol changes are unnecessary for this
  backport.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID to **v2 02/22**.
  It found an 11-patch v1 and a 22-patch v2. The v1 cover does not list
  the guard. The committed diff matches v2, the latest submission found.
  R Nageswara Sastry replied with `Tested-by` on a ppc64le IBM POWER
  LPAR running 7.3-rc2. The reply does not say the Cell-specific failure
  was exercised. I found no objection or stable nomination in the direct
  replies to this patch. [v1
  cover](https://lore.kernel.org/all/20260811-work-coredump-
  sparse-v1-0-cd3e8b1e356d@kernel.org/) · [v2
  patch](https://lore.kernel.org/all/20260820-work-coredump-
  sparse-v2-2-ba32dd718c51@kernel.org/) · [Testing reply](https://lore.k
  ernel.org/all/30360c50-0238-40e8-b598-bdfda1141cc8@linux.ibm.com/)
- **4.2 Record:** Original recipients included VFS maintainers Alexander
  Viro and Christian Brauner, VFS reviewer Jan Kara, and the fsdevel,
  PowerPC, MM, kernel, and kselftest lists. The testing reply is the
  independent endorsement I found for this individual patch.
- **4.3 Record:** An earlier spufs submission credits Yuhao Jiang with
  reporting the note-size mismatch. Its author followed up with a
  successful PowerPC build and explicitly said they lacked Cell/PS3
  hardware for runtime testing. No affected-user count or observed
  production outage was verified. [Earlier
  report](https://lore.kernel.org/all/20260814-spufs-
  groupa-v1-3-f38f7549ce20@gmail.com/) · [Testing follow-up](https://lor
  e.kernel.org/all/20260814162538.669042-1-whi4ed0g@gmail.com/)
- **4.4 Record:** Patch 01/22 corrects the three spufs callbacks to emit
  the declared four bytes. Patch 02/22 independently prevents an invalid
  skip from reaching the output layer. Only the former corrects the
  underlying ELF note contents. [Companion
  patch](https://lore.kernel.org/all/20260820-work-coredump-
  sparse-v2-1-ba32dd718c51@kernel.org/)
- **4.5 Record:** The stable archive contains both the earlier spufs
  proposal and patch 01/22, with explicit stable copies for the caller
  bug. A separate subject search found no stable-list discussion of the
  generic guard itself.

### Phase 5 — Code paths

- **5.1 Record:** `dump_skip_to()` is the sole modified function.
- **5.2 Record:** A tree-wide symbol search found three direct source
  call sites: `elf_core_dump()` and `elf_fdpic_core_dump()` skip to
  their calculated segment-data offset, and `spufs_arch_write_note()`
  skips to the calculated end of an SPU note. The compat ELF
  implementation includes the ordinary ELF source.
  [ELF](/home/sasha/linux-cve/fs/binfmt_elf.c:2101) ·
  [FDPIC](/home/sasha/linux-cve/fs/binfmt_elf_fdpic.c:1639) ·
  [spufs](/home/sasha/linux-
  cve/arch/powerpc/platforms/cell/spufs/coredump.c:153)
- **5.3 Record:** The original helper only assigns the pending distance.
  The patch adds `WARN_ON_ONCE()`. `dump_emit()` and `dump_emit_page()`
  later flush the distance through `__dump_skip()`, which performs the
  seek or zero writes. [Emit path](/home/sasha/linux-
  cve/fs/coredump.c:1248) · [Page path](/home/sasha/linux-
  cve/fs/coredump.c:1283)
- **5.4 Record:** The verified path runs from fatal-signal handling
  through `vfs_coredump()`, `do_coredump()`, `coredump_write()`, the ELF
  format callback, and the PowerPC extra-note callback to
  `spufs_arch_write_note()`. This runs in the dumping task’s context.
  [Signal entry](/home/sasha/linux-cve/kernel/signal.c:3086) · [Format
  dispatch](/home/sasha/linux-cve/fs/coredump.c:1047) · [PowerPC
  dispatch](/home/sasha/linux-
  cve/arch/powerpc/platforms/cell/spu_syscalls.c:101)
- **5.5 Record:** `signal1`, `signal2`, and `ibox_info` all declare
  `sizeof(u32)` and can emit a `u64`. `spufs_dump_emit()` returns the
  actual byte count. With the payload four-byte aligned, the caller’s
  `roundup(current - 8 + 4, 4)` gives `current - 4`. The adjacent
  `mbox_info` writer uses a `u32` field matching its declaration. [Note
  table](/home/sasha/linux-
  cve/arch/powerpc/platforms/cell/spufs/file.c:2585) · [Saved field
  types](/home/sasha/linux-cve/arch/powerpc/include/asm/spu_csa.h:195) ·
  [Byte-count return](/home/sasha/linux-
  cve/arch/powerpc/platforms/cell/spufs/file.c:133)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` reports **v7.3.6**, commit
  `1a0388846138`. The Makefile agrees. Both the unchecked helper and the
  mismatched spufs callbacks are present.
- **6.2 Record:** `git apply --check --verbose` succeeded with a two-
  line location offset. No edit or prerequisite is needed.
- **6.3 Record:** Local source and path-limited history show neither an
  equivalent guard nor a correction to the three note widths. The later
  upstream removal of the spufs extra-note writer, `5c2b4ab7f437`, is
  outside this checkout’s ancestry.

### Phase 7 — Subsystem context

- **7.1 Record:** **CORE** for the shared `fs/coredump.c` output helper.
  The demonstrated bad input is **platform-specific** to PowerPC Cell
  spufs.
- **7.2 Record:** The latest 20 relevant local commits show active
  maintenance in signal handling, coredump state, and ELF handling.
  Move-aware history establishes that the unchecked calculation predates
  this recent activity.

### Phase 8 — Impact and risk

- **8.1 Record:** The confirmed affected population is users of ELF
  coredumps with Cell spufs enabled and in use. The checkout’s current
  `.config` is x86-64. The source tree also supports the affected
  PowerPC configuration. [spufs configuration](/home/sasha/linux-
  cve/arch/powerpc/platforms/cell/Kconfig:9)
- **8.2 Record:** The dumping task must hold a qualifying scheduled SPU
  context, with data present for one of the affected notes. An ordinary
  process with the necessary spufs access can reach this path. The
  context matcher excludes `SPU_CREATE_NOSCHED` contexts. The failure
  follows from the byte counts and does not require a race. Its field
  frequency is unknown. [Context filter](/home/sasha/linux-
  cve/arch/powerpc/platforms/cell/spufs/coredump.c:44) · [Context
  creation](/home/sasha/linux-
  cve/arch/powerpc/platforms/cell/spufs/inode.c:378)
- **8.3 Record:** **HIGH for the affected dump.** A seekable core can
  suffer an overwrite. A pipe or socket can spend an impractically long
  time receiving zeros. Both streaming paths set the dump limit to
  `RLIM_INFINITY`, although interruption and write failure can still
  stop output. The evidence establishes neither filesystem-wide
  corruption nor a system-wide lockup. [Socket limit](/home/sasha/linux-
  cve/fs/coredump.c:728) · [Pipe limit](/home/sasha/linux-
  cve/fs/coredump.c:995)
- **8.4 Record:** **High benefit on the affected path, low regression
  risk overall.** Valid targets retain their behavior. The material risk
  is the first rejected request on a panic-on-warn system. The guard
  also cannot retract eight bytes already emitted under a four-byte note
  header.

### Phase 9 — Stable decision

- **9.1 Record:** The concrete local caller, serious output failure,
  independent testing reply, and clean two-line application favor
  backporting. The narrow hardware population, incomplete repair of the
  malformed note, and panic-on-warn behavior weigh against it. Cell
  runtime coverage and the number of affected installations remain
  unverified.
- **9.2 Record:** The six requested criteria are assessed against the
  [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The guard checks the offending
relation directly. Four isolated boundary checks passed, and the patch
received an independent testing reply. |
| Fixes a real bug affecting users | PASS | The local spufs writer can
supply a target four bytes behind the current position. |
| Important issue | PASS | The invalid skip can overwrite dump data or
produce prolonged zero output. |
| Small and contained | PASS | Two insertions in one function. |
| No new feature or API | PASS | The existing helper retains its
signature and valid-input behavior. |
| Applies to this tree | PASS | Clean application check against v7.3.6.
|

- **9.3 Record:** No exception category applies. This qualifies as a
  correctness fix.
- **9.4 Record:** The generic guard is worth backporting on its own
  merits. The separate writer correction remains relevant to the
  integrity of the SPU notes.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked repository root, detached `HEAD`, `git describe HEAD`,
Makefile version fields, and project-memory indexes. An exact-subject,
path-limited lookup located the candidate. `git show` verified its
author, body, and two trailers. |
| 2 | Checked the full diff, blob IDs, and `--numstat`. Read the offset
types, both emit paths, seek implementation, and warning handling.
Applied the exact diff to a temporary source copy and compiled the
patched helper with a warning-condition stub. All four assertions
passed: backward with zero pending, backward with a prior pending skip,
equal, and forward. |
| 3 | Ran ordinary and move-aware blame, path-limited `-S`, file and
author history, subject searches, `git show` on the origin commits, and
`merge-base --is-ancestor` against release boundaries and `HEAD`. These
distinguished the helper’s origin from its later move and from the
earlier spufs regression. Checked the VFS maintainer entry. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the 47-message matched
mailbox, both series covers, the companion patch, and the candidate’s
testing reply. Direct web fetches failed. Successful `b4` and `lei`
archive retrievals supplied the messages. Repeated the stable subject
search with separate terms and searched `dump_skip_to` for the
underlying report. |
| 5 | No semcode tool was available. Used `git grep`, `rg`, and source
inspection to trace all three direct call sites, ELF callback
registration, SPU callback dispatch, note declarations, saved field
widths, emitted byte counts, and skip consumers. |
| 6 | Compared the candidate parent with `HEAD`, inspected local caller
source and history, checked ancestry of the later removal, and ran `git
apply --check --verbose`. The hunk applied at offset two. The repository
copy was not patched. |
| 7 | Read the latest 20 path-limited history entries, VFS ownership,
Kconfig gates, and build rules. Initial guessed PowerPC paths were
absent. Repeated the checks using the actual Cell Kconfig, Makefile, and
source paths. |
| 8 | Checked context eligibility, capability handling, dumpability,
stream limits, loop exit conditions, relative-seek behavior, and
`panic_on_warn`. **Unverified:** no local Cell hardware run, production
incident count, or evidence that the external tester exercised the
specific bad-note path. The local test covered helper arithmetic only. |
| 9 | Read the checkout’s stable rules and checked each requested
criterion against the verified local source, application result, and
testing evidence. |

**YES**

 fs/coredump.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/coredump.c b/fs/coredump.c
index 98f72f23331a0..7b32e73a10fb0 100644
--- a/fs/coredump.c
+++ b/fs/coredump.c
@@ -1258,6 +1258,8 @@ EXPORT_SYMBOL(dump_emit);
 
 void dump_skip_to(struct coredump_params *cprm, unsigned long pos)
 {
+	if (WARN_ON_ONCE(pos < cprm->pos))
+		return;
 	cprm->to_skip = pos - cprm->pos;
 }
 EXPORT_SYMBOL(dump_skip_to);
-- 
2.53.0

