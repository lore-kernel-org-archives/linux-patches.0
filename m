Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874435;
	b=T5qToiDShOifmShbxhOt66eUUY0pnDzfOHKKUSQQ4qtS1OFZpt5O4stynZ7AEWg1W5SB
	 bqCiSr/P4Y+ufFn9m4+pF/XZ1rth981dngOmnRwzASIHCqg41fD2wkZkQjAw6/nC0ic92
	 DjgegRFpBJh2jbb012qvwdYdFtOL97PdjxDeW9yedli9AfZ6rXIEOjanrjMXfWB6rrIcX
	 RT9PRSsmH76NysMrdzcqZxg5JsSN13pe2EJAl/bsWI/9gEYELH+IXU5uWZ8r+cHH5kSmv
	 4e/I8lm0zdn3bV5V3iIIVzcPq5f+/wnwkf83sKiINVV9Q3cAx1ovNP/nRQSUlfiNizw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=XJZtzJc3t9E4nf3opBGBSvxrcvFc6JMZQZxBk0xRHZU=;
	b=tVNG2VYxl6s2Frq2Y1vNdCqVlZ1doe67VV1J7fPvzx/dsNJrD3a+tdpw18IEIDfRsugh
	 eOTIYs2kWvEghkmUEJVD2vfRJpfEEgGTt46tIDRM0xCu7hX+X9h95wSEpZBFHunhdFlBP
	 WNOfPUhtwFF7hLPixMa1xxxmSC8X/NwuOwaCdL4BYDIiJlobx7cf/3/qX2ZE6QOVCvUry
	 Y6wKA/w5whAYfLN3pqdCfXKPcrSlxvpdP+TtqsmG1BB7YvtYDeknxrlxVxkxqCDn5lOug
	 M0OgGz9lX55sqOTIq6/x5a8ADMzEnkL2MjVc19pLZKtHVQlskleeRZatT+ELM3UuQjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdYxCcEn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD4C606EB11;
	Mon, 21 Dec 2026 17:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdYxCcEn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CC8B1F000DC;
	Mon, 21 Dec 2026 17:33:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874435;
	bh=XJZtzJc3t9E4nf3opBGBSvxrcvFc6JMZQZxBk0xRHZU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hdYxCcEnSAEiG1dpB6ZUrCFY4G5NAbM4MO50TyiaVckmT0zWiatwyjqFyXbsgHlZP
	 1Eh5pP2TPtK2oyVsZElBruuYalSW8sDgA4z0PbUttXA2b3Pk3+q2nOuVSITfJhhVVS
	 +Vn3EuOWdLRB9r4ukS12wgRPh1RPh3L/ROOTZwRzHiYTPPsh4MfPe/ak/ctmcqPD2u
	 5ZnceqhdO/8tyNjaceBP/rf7e5+2GXPqQqiK8XyQG3i5IrbAgafQhw/RzJOyPBZJgp
	 frShatokLf5ervtUSwQXfyf7Vh7WjwBbzKbZomEJvZA1p9bcav9+ElkxBQlz7fa4aN
	 /fUNnhUePrkPw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Stian Halseth <stian@itx.no>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	viro@zeniv.linux.org.uk,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] fs: fix llseek() result for files with unsigned offsets
Date: Mon, 21 Dec 2026 11:59:35 -0500
Message-ID: <20261221171316.1184659-660-sashal@kernel.org>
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

From: Stian Halseth <stian@itx.no>

[ Upstream commit 829f27a9805bd28028dc73df836e966629700adc ]

sys_llseek() treats a negative result from vfs_llseek() as an error and
returns it truncated to int instead of storing it in *result.  For a
file with FOP_UNSIGNED_OFFSET a valid offset can have the top bit set,
so the seek succeeds but userspace gets a bogus return value and an
untouched result buffer.  ksys_lseek() has no such check and returns
the offset as is.

Store the offset when the file has unsigned offsets too, still treating
a value in the errno range as an error so a real failure from
->llseek() is reported.

On sparc64, where userspace is mapped above 2^63 and glibc's lseek()
uses _llseek, this makes lseek() on /proc/PID/mem return the offset it
seeked to instead of its low 32 bits.

Signed-off-by: Stian Halseth <stian@itx.no>
Link: https://patch.msgid.link/20260917151614.376867-2-stian@itx.no
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# 829f27a9805bd "fs: fix llseek() result for files with unsigned
offsets": backport review for v7.3.6

The tree checked out here is **v7.3.6** (Makefile 7.3.6). Upstream this
is commit 829f27a9805bd, which went into v7.4-rc1
(`v7.4-rc1~26^2~40^2~1`).

## Phase 1: Commit message

**1.1 Subject.** The subsystem is `fs:` (the VFS syscall layer). The
verb is "fix". The commit claims to make `_llseek()` give the right
result for files whose offsets are unsigned.

**1.2 Tags.**
- Signed-off-by: Stian Halseth (the author).
- Link: patch.msgid.link/20260917151614.376867-2-stian@itx.no.
- Signed-off-by: Christian Brauner, the VFS maintainer.
- There is no Reported-by, Tested-by, Reviewed-by, Fixes: or Cc: stable
  tag. The missing Fixes: and Cc: stable tags are expected for a commit
  in this review.

**1.3 Body.**
- `sys_llseek()` treats any negative `vfs_llseek()` result as an error.
  It returns `(int)offset` and never writes `*result`.
- For a file with FOP_UNSIGNED_OFFSET, a valid offset can have the top
  bit set. The seek then succeeds, but userspace gets a bogus return
  value and an untouched result buffer.
- The user-visible symptom is on sparc64. User memory there is mapped
  above 2^63, and glibc's `lseek()` is built on `_llseek`. As a result,
  `lseek()` on `/proc/PID/mem` returns only the low 32 bits of the
  offset.

**1.4 Hidden fix?** No. This is an explicit fix for a wrong return value
from a syscall.

## Phase 2: Diff

**2.1 Size.** One line changes in `fs/read_write.c`, inside
`SYSCALL_DEFINE5(llseek)`. It is a single-file, surgical change.

**2.2 Behaviour.**
- **Before:** the result was copied out only when `offset >= 0`.
- **After:** it is also copied out when the file has unsigned offsets
  and `offset < -MAX_ERRNO`.
- Values in [-4095, -1] are still returned as errors. Behaviour for
  files without FOP_UNSIGNED_OFFSET does not change.

**2.3 Bug class.** A logic error. The syscall return path ignores the
FOP_UNSIGNED_OFFSET contract that `vfs_setpos_cookie()`,
`default_llseek()` and `rw_verify_area()` in this tree already honour
(`fs/read_write.c:60`, `:376`).

**2.4 Quality.** The fix is obviously correct.
- A real `->llseek()` error is always in [-MAX_ERRNO, -1], so error
  reporting is preserved.
- The only behaviour that changes is the case that used to return
  garbage: either a truncated int, or 0 with `*result` never written.
- Regression risk is essentially nil.

## Phase 3: Git history

**3.1 Blame.** The `if (offset >= 0)` check dates from the initial git
import (`^1da177e4c3f41`, 2005). Unsigned-offset files arrived with
4a3956c790290 ("vfs: introduce FMODE_UNSIGNED_OFFSET…", v2.6.37-rc1).
The bug has therefore existed since v2.6.37 and is present in this tree.

**3.2 Fixes: tag.** There is none to follow. The functional origin is
4a3956c790290, which is in this tree.

**3.3 File history.** The commit is patch 1/2 of a series. Patch 2/2 is
697f252a941cf ("fs: allow positional I/O on files with unsigned
offsets") and touches different functions. Patch 1 stands alone. The
later upstream changes 7a5783cfac71b and 1284ecd57375f are unrelated
`default_llseek()` changes, and nothing upstream fixes this commit.

**3.4 Author.** An outside contributor who found the bug while fixing
pldd(1) on sparc64. The patch was applied by the VFS maintainer.

**3.5 Dependencies.** `unsigned_offsets()` (`fs/read_write.c:39`) and
`MAX_ERRNO` both exist in this tree. There are no prerequisites.

## Phase 4: Mailing list

**4.1 Thread.** `b4 dig` matched v1 [PATCH 1/2], and it is the only
revision.
- The cover letter says the series was tested on an UltraSPARC T4:
  `lseek()` and `pread()` on `/proc/PID/mem` above 2^63 returned the
  correct offset and data, and the error cases on regular files and
  pipes behaved as before.
- A later ping says the series had run for a month as the production
  kernel on a T4-1 (7.2.y) and a T7-1 (7.3-rc5).
- Florian Weimer (glibc) asked whether the top 4095 offsets are
  ambiguous with error codes. The author explained that this window
  stays unchanged and is unreachable in practice. There was no NAK.
- Brauner applied the series to **vfs.fixes**, the fixes branch rather
  than the feature branch.

**4.2 Recipients.** The patch went to linux-fsdevel and sparclinux, and
the VFS maintainer applied it.

**4.3 Bug report.** The cover letter refers to glibc BZ 34641 and gdb PR
30525. I could not fetch the gdb PR because of bot protection.

**4.4 Series.** Patch 2/2 changes the pread64/pwrite64/preadv/pwritev
wrappers. It is independent of this patch and is not needed for this fix
to work.

**4.5 Stable list.** A lore search turned up no stable-list discussion.

## Phase 5: Code semantics

**5.1 Function.** Only `sys_llseek` (`_llseek`) changes.

**5.2 Callers.** It is reached directly from syscalls:
- 32-bit userspace, including compat on 64-bit kernels.
- Native sparc64 (syscall 236) and ppc64 (syscall 140), where glibc uses
  `_llseek` for `lseek`.

**5.3 Callees.** `vfs_llseek()` → `->llseek()`.
- `mem_lseek()` (`fs/proc/base.c:949`) sets `f_pos` to any value and
  returns it.
- `memory_lseek()` (`drivers/char/mem.c:577`) does the same but rejects
  values in the errno range.

Both return negative values on success for top-bit offsets, which is
exactly the case the old check misread.

**5.4 Reachability.** Unprivileged users can reach it. For example, gdb
or pldd seeking in `/proc/PID/mem` on sparc64 hits it whenever the
target address has the top bit set.

**5.5 Similar patterns.** `ksys_lseek()` already returns the offset
unchanged, so after this fix `_llseek` behaves the same way.

## Phase 6: This tree

**6.1** The buggy code is present, matching upstream exactly
(`fs/read_write.c:443-447`).

**6.2** `git apply --check` of the upstream patch succeeds: it applies
cleanly.

**6.3** No other fix for this bug is in this tree.

## Phase 7: Subsystem

The change is in the core VFS syscall path, but it only has an effect
for FOP_UNSIGNED_OFFSET files: `/proc/PID/mem`, `/dev/mem`, sparc ADI,
and the DRM/accel device files. The code is mature, and the bug has
existed since 2010.

## Phase 8: Impact and risk

**8.1 Who is affected.** In practice, users on sparc64 (debuggers, pldd
and other tools reading `/proc/PID/mem`). 32-bit or compat programs
seeking to top-bit offsets in these files are affected in principle as
well.

**8.2 Trigger.** Any `_llseek` to an offset ≥ 2^63 on such a file. On
sparc64 this is the normal case for memory mapped above the VA hole.

**8.3 Severity.** LOW to MEDIUM.
- The syscall returns the wrong value and leaves the result buffer
  unwritten. A program that checks `lseek() == addr` fails.
- If the low 32 bits happen to fall in the errno range, the seek is
  reported as an error.
- There is no crash or memory corruption.

**8.4 Risk versus benefit.** The benefit is a real, user-visible syscall
fix that was tested on hardware. The risk is very low: one line, and
only the previously broken case changes. The ratio is favourable.

## Phase 9: Synthesis

**For backporting:**
- A real bug that has been in the tree since v2.6.37.
- The fix is one line, obviously correct and tested on real SPARC
  hardware.
- It went upstream through the VFS fixes branch.
- No dependencies, and it applies cleanly here.
- Files without FOP_UNSIGNED_OFFSET are unaffected.

**Against backporting:**
- The practical impact is mostly on sparc64, which is a niche platform.
- The failure is a wrong return value, not a crash or corruption.
- Nobody nominated it for stable.

**Unresolved:** I could not see what the gdb PR 30525 workaround does.

**Stable rules checklist:**
1. Obviously correct and tested: PASS (tested on a T4 and a T7, ran in
   production).
2. Fixes a real bug: PASS (`lseek` on `/proc/PID/mem` returns a
   truncated value).
3. Important issue: borderline PASS. It is functional breakage of a
   syscall for debuggers on sparc64, not a crash.
4. Small and contained: PASS (one line).
5. No new features or APIs: PASS. It makes `_llseek` agree with `lseek`
   and the existing FOP_UNSIGNED_OFFSET contract.
6. Applies to this tree: PASS (clean).

**Exception category:** none applies.

**Decision.** The fix is a minimal, essentially risk-free correction to
a syscall that returns wrong results for a documented class of files. It
is tested on the affected hardware and applies cleanly to 7.3.y. The
severity is modest, but the risk is close to zero, so including it is
reasonable.

## Verification
- [Phase 1] Read the upstream commit 829f27a9805bd: the tags are author
  SoB, Link and Brauner SoB only. `git describe --contains` gives
  v7.4-rc1~26^2~40^2~1.
- [Phase 2] Read the diff: one condition changes in
  `SYSCALL_DEFINE5(llseek)`.
- [Phase 2] Checked `MAX_ERRNO` = 4095 in `include/linux/err.h`.
- [Phase 3] `git blame` on lines 443-447: the check comes from
  `^1da177e4c3f41` (2005).
- [Phase 3] Read 4a3956c790290: it introduced unsigned offsets in
  v2.6.37-rc1.
- [Phase 3] Read 697f252a941cf (patch 2/2): it touches other functions,
  so this patch is standalone.
- [Phase 3] Searched origin/master for commits referencing 829f27a9805b
  or 34e5caa86b12: none.
- [Phase 3] Read 7a5783cfac71b and 1284ecd57375f: both are unrelated
  `default_llseek()` changes.
- [Phase 4] Ran `b4 dig -a`: v1 is the only revision.
- [Phase 4] Read the thread mbox:
  - The cover letter gives the T4 test results.
  - Florian Weimer's question was answered, and there was no NAK.
  - The ping mentions production use on a T4-1 and a T7-1.
  - Brauner applied the series to vfs.fixes.
- [Phase 4] lei search on lore: only the patch postings; no stable
  discussion.
- [Phase 5] syscall.tbl: sparc 236 and powerpc 140 map `_llseek` to
  `sys_llseek`. Read `mem_lseek` (`fs/proc/base.c:949`) and
  `memory_lseek` (`drivers/char/mem.c:577`).
- [Phase 5] `git grep FOP_UNSIGNED_OFFSET`: used by `/proc/PID/mem`,
  `/dev/mem`, adi and DRM/accel.
- [Phase 6] `git describe HEAD` gives v7.3.6.
- [Phase 6] The code in `fs/read_write.c` matches the pre-image, and
  `git apply --check` succeeds.
- [Phase 6] `unsigned_offsets()` is present at `fs/read_write.c:39`.
- UNVERIFIED: the content of gdb PR 30525 (sourceware bot wall) and how
  many sparc64 users hit this in practice.

**YES**

 fs/read_write.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/read_write.c b/fs/read_write.c
index de8b8fafd61a5..ce33c59aed0f6 100644
--- a/fs/read_write.c
+++ b/fs/read_write.c
@@ -443,7 +443,7 @@ SYSCALL_DEFINE5(llseek, unsigned int, fd, unsigned long, offset_high,
 			whence);
 
 	retval = (int)offset;
-	if (offset >= 0) {
+	if (offset >= 0 || (unsigned_offsets(fd_file(f)) && offset < -MAX_ERRNO)) {
 		retval = -EFAULT;
 		if (!copy_to_user(result, &offset, sizeof(offset)))
 			retval = 0;
-- 
2.53.0

