Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873726;
	b=t/JLu8lO+MId4H+BoP6Hx9x6tn/t84Ug947/JDn/VBuY+r9luRGLq5BeOpdt+dPAs8T6
	 CQVaLGC02NFWPSv7yWUinnhqBi00p8aSCJ4guoiTnopjmCRVw3K8Bi0rY60aro1Nfqetf
	 lDmEHT/OkQPsDYM2l+ZpRRNHz4pWrprSIV3uusqy+fwPzlGpd7gBfoEPObhlxOqgWVXl1
	 b9nf+XuaaHyBi2+j5QZB+PGh3k1lgvshypmXcF2RFdhZAfDbAMnP6sxWFqqUslFVHAv2H
	 b8P6szCOh9TQo/5q5PLMJJmpe7EAimjvmreaV5P6EhHbWaMTRlkCGPmrBQ5eMy5tQgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873726;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=qOWNp0S64Vl3GWiCKV6NzOVIijwPaNP0xnVltYOlH3A=;
	b=2IJNMtLteyeBPtwd6ld5uEaE4ksknGCLNwQH9JspzWnf3lDSyNIUKKGfjTL1sjrF0+Ly
	 ja9hGFR8VQDizVe+F51a7VUVd39EoAM/+m1nL4CB5zsn0RoqVsoo8KZh0qNhhideOBX1+
	 yFW+ctk1H9OvhVPiPUFSxAcPu3ZI8U318FSG+f+zRfIhkbFOdPdkv5+NG+r68Q98BvS6y
	 dX5KjiOvc4nUnGoJ9BnZE/5ei2adTzsyBA15ZEauyjmlP36fIHKecs/oOfElMwYzrMw4U
	 3rrlMIs7ZSqy13I1IEgp9MRxaTrS776GnGwApm8++yd19ua17uQklpoU1/ttyfnG12A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FXDY01c9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC23606F651;
	Mon, 21 Dec 2026 17:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FXDY01c9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F56C1F000DC;
	Mon, 21 Dec 2026 17:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873726;
	bh=qOWNp0S64Vl3GWiCKV6NzOVIijwPaNP0xnVltYOlH3A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FXDY01c9S70Jxc3muihhwn11/xzgqXCrudvr4jHqzZ0wVD+lC8Xlca51noOYQV+Ky
	 mdzjZsGR4QgdLqWQtaJkTEjnzkLPxSM025fO0dtktvFSQRsdqGrRytLmLCIiX95qO7
	 UkmMpT0WxT+O+GAN3Oy+vn0E9n/VhdWyig/i8HHsr4Hx9t+YUXm9FLRWgYspoKuB0n
	 G+HUgDmJLxVLk2XEUuHS9izECsVavpyoNkcoEsIkqYqTMtKcbqkSbUlVW+WcSpdFmS
	 8tAlSlypNH/dVa+TSjGYN5eVfQJapEV3Y26mpuH/N0RURMJSvKAnhv04u5zhxS4Fiu
	 8/xzWIoza7/nQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Vidhu Sarwal <vidhu.linux@gmail.com>,
	syzbot+57f9327d593d301ce2a2@syzkaller.appspotmail.com,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Sasha Levin <sashal@kernel.org>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] fs/ntfs3: prevent positive E_NTFS_NONRESIDENT from reaching writeback error handling
Date: Mon, 21 Dec 2026 11:53:23 -0500
Message-ID: <20261221171316.1184659-288-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Vidhu Sarwal <vidhu.linux@gmail.com>

[ Upstream commit 2727ac2ba87af3d5469a17648207fcfd72f6be7f ]

attr_data_write_resident() returns the internal positive status code
E_NTFS_NONRESIDENT when the DATA attribute becomes non-resident.
ntfs_writepages() propagates this value into generic writeback error
handling, which expects a standard negative errno and triggers
WARN_ON_ONCE(err > 0).

Translate positive E_NTFS_* status codes to -EIO before recording
the writeback error. This prevents positive internal status codes from
reaching generic writeback code while preserving the existing behaviour
of treating this path as a writeback error.

Reported-by: syzbot+57f9327d593d301ce2a2@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=57f9327d593d301ce2a2
Signed-off-by: Vidhu Sarwal <vidhu.linux@gmail.com>
Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The answer is YES for this tree (v7.3.6). It is a two-line fix for a
WARNING that syzbot can reproduce with a plain `write()` on ntfs3, the
bug is in this tree, and the patch applies cleanly.

**Upstream commit:** 2727ac2ba87af ("fs/ntfs3: prevent positive
E_NTFS_NONRESIDENT from reaching writeback error handling"), first in
v7.4-rc1.

## Phase 1: Commit message

- **1.1** Record: subsystem `fs/ntfs3`. The verb is "prevent", so it is
  a bug fix: stop an internal positive status code from reaching the
  generic writeback error handling.
- **1.2** Record: Reported-by syzbot+57f9327d593d301ce2a2, Closes: link
  to the syzkaller report. Author Vidhu Sarwal, committed by Konstantin
  Komarov (ntfs3 maintainer). No Fixes:, Cc: stable, Tested-by or
  Reviewed-by.
- **1.3** Record: `attr_data_write_resident()` returns
  `E_NTFS_NONRESIDENT` (556, positive) when the DATA attribute has
  become non-resident. `ntfs_writepages()` passes it to
  `mapping_set_error()` and `writeback_iter()`, which only expect 0 or a
  negative errno. The visible symptom is a kernel WARNING. No kernel
  versions are named.
- **1.4** Record: not disguised; it says plainly that it fixes a WARN on
  a bad error value.

## Phase 2: Diff

- **2.1** Record: one file, `fs/ntfs3/inode.c`, +9/-0 (two lines of
  code, the rest is a comment), all inside `ntfs_writepages()`. Single-
  file surgical change.
- **2.2** Record: the only change is in the resident-writeback error
  branch.
  - Before: `err2 = 556` went to `mapping_set_error()` and into `err`.
    From there it reached `writeback_iter()` and was returned to the
    caller.
  - After: any positive value becomes `-EIO` first.
- **2.3** Record: logic bug (wrong sign of error code). The failure
  chain:
  - `mapping_set_error(556)` calls `errseq_set()`. There, `WARN(err == 0
    || (unsigned)-err > MAX_ERRNO)` fires on every occurrence (it is a
    plain WARN, not WARN_ONCE).
  - The next `writeback_iter()` call fires `WARN_ON_ONCE(*error > 0)`.
  - The positive value is returned through `do_writepages()`.
    `filemap_write_and_wait_range()` returns a non-zero `err` unchanged,
    and `ntfs_file_fsync()` passes that back. So the positive value can
    reach userspace from fsync / O_SYNC writes. That last step is my own
    reading of the code; I did not observe it.
- **2.4** Record: obviously correct. All 556 did was trigger WARNs and
  record nothing in errseq, so treating it as `-EIO` is the safe choice.
  Regression risk is minimal: only this error path changes, and it
  already counted as a failure. One limitation: this does not fix the
  underlying race (the folio loses its dirty bit without being written).
  That data loss happens with or without the patch.

## Phase 3: Git history

- **3.1** Record: blame puts the current loop in 65bd5da999eff
  ("fs/ntfs3: fold resident writeback into writepages loop"), first in
  v7.2-rc1. The `ntfs_resident_writepage()` it replaced also called
  `mapping_set_error(mapping, ret)` with the same positive value, so the
  bug is older than that commit.
- **3.2** Record: no Fixes: tag. The effective origin, 65bd5da999eff, is
  an ancestor of HEAD.
- **3.3** Record: the fix stands alone and is not part of a series. The
  v7.3..HEAD ntfs3 history in this tree has no related fix.
- **3.4** Record: the author is a mentee-program contributor; the
  subsystem maintainer applied the patch.
- **3.5** Record: no prerequisites. Applied with `git apply --check` to
  v7.3.6, it applies cleanly.

## Phase 4: Mailing list

- **4.1** Record: `b4 dig` found one revision, "[RFC PATCH]" at
  20260713084140.249515-1-vidhu.linux@gmail.com.
  - Jori Koolstra asked whether `-EFSCORRUPTED` would fit better.
  - The author replied that the cause is a race between `is_resident()`
    and `attr_make_nonresident()`, not corruption, so `-EIO` is right.
  - Konstantin Komarov replied "Your patch was applied". There were no
    NAKs.
- **4.2** Record: the ntfs3 maintainer, the ntfs3 list, linux-fsdevel
  and LKML were all on Cc.
- **4.3** Record: the syzbot report is "WARNING in errseq_set (2)",
  prio:high, with C and syz reproducers.
  - 68 crashes, all on upstream; the last was 2026/09/25.
  - The trace is `errseq_set` (err = 556), `ntfs_writepages`,
    `do_writepages`, `write_inode_now`, `ntfs_file_fsync`,
    `generic_write_sync`, `vfs_write`, `ksys_write`.
  - A predecessor bug, "WARNING in errseq_set", had 33 crashes and was
    auto-obsoleted in 2024.
- **4.4** Record: single patch, no series.
- **4.5** Record: a lore search for `E_NTFS_NONRESIDENT` since 2026-07
  found only the RFC thread, with nothing on the stable list.

## Phase 5: Code semantics

- **5.1** Record: only `ntfs_writepages()` changes.
- **5.2** Record: its caller is the `->writepages` hook: background
  writeback, `write_inode_now`, fsync and O_SYNC writes.
- **5.3** Record: the relevant callees are `attr_data_write_resident()`,
  `mapping_set_error()` and `writeback_iter()`.
- **5.4** Record: the race is reachable from userspace.
  - `is_resident()` reads `NI_FLAG_RESIDENT` without `ni_lock`.
  - `attr_make_nonresident()` clears that flag under the lock when a
    file grows past the MFT record.
  - So writeback that starts on a resident file and loses the race hits
    the error path. syzbot reaches it through `write(2)`.
- **5.5** Record: `E_NTFS_NONRESIDENT` is returned in exactly one place
  (`attrib.c:1438`), and this is its only caller.

## Phase 6: This tree

- **6.1** Record: the tree is v7.3.6 and contains the exact buggy code.
  The syzbot trace line `inode.c:1231` matches this tree's layout. The
  fix is not in the tree.
- **6.2** Record: applies cleanly.
- **6.3** Record: no other fix for this bug is present.

## Phase 7: Subsystem

- **7.1** Record: fs/ntfs3, a filesystem driver: IMPORTANT, widely used
  for Windows interoperability.
- **7.2** Record: very active; many fixes since v7.3.

## Phase 8: Impact and risk

- **8.1** Record: affects ntfs3 users.
- **8.2** Record: triggered by writeback racing a resident-to-non-
  resident conversion, for example O_SYNC writes or fsync while the file
  grows. An unprivileged user with write access to a mounted ntfs3 file
  can trigger it. There is a C reproducer.
- **8.3** Record: a WARNING splat, which is a panic on `panic_on_warn`
  systems; the writeback error is not recorded properly; and a positive
  return can leak to callers. Severity: MEDIUM-HIGH.
- **8.4** Record: benefit is medium (a reproducible WARN reachable by
  syscall). Risk is very low (two lines on an error path). The trade-off
  clearly favours backporting.

## Phase 9: Synthesis

- **9.1** For backporting: syzbot report with a C reproducer and 68
  crashes, the maintainer applied it, the buggy code is in this tree,
  the fix is two lines, it applies cleanly and has no follow-up fixes.
  Against: it suppresses the symptom, not the underlying race, but the
  patch does not make that race worse.
- **9.2** Stable rules checklist:
  1. Obviously correct and tested: PASS (trivial errno translation; the
     syzbot instances running it show the bug as patched).
  2. Fixes a real bug: PASS (syzbot, 68 crashes).
  3. Important issue: PASS (a WARN reachable by syscall, a panic under
     `panic_on_warn`, and a bad error value reaching callers).
  4. Small and contained: PASS (+9 lines, one function).
  5. No new features or APIs: PASS.
  6. Applies to this tree: PASS (`git apply --check` succeeds on
     v7.3.6).
- **9.3** Record: no exception category applies; it qualifies on its own
  as a fix.
- **9.4** Decision: YES.

## Verification

- [Phase 1] Read the upstream commit 2727ac2ba87af with `git show`: tags
  as listed in 1.2; contained in v7.4-rc1.
- [Phase 2] Read `attr_data_write_resident()` (`attrib.c:1424`; returns
  `E_NTFS_NONRESIDENT` = 556), `errseq_set()` (`lib/errseq.c`, WARN on a
  positive err), `writeback_iter()` (`mm/page-writeback.c:2498`,
  WARN_ON_ONCE on `*error > 0`) and `filemap_write_and_wait_range()` (a
  positive err propagates).
- [Phase 3] `git blame`: the loop comes from 65bd5da999eff (v7.2-rc1).
  `git show 65bd5da999eff`: the replaced helper also passed 556 to
  `mapping_set_error`. `merge-base --is-ancestor`: 65bd5da999eff is in
  HEAD and 2727ac2ba87af is not.
- [Phase 3] `git log --grep=2727ac2ba87a` on origin/master and linux-
  next/master over fs/ntfs3: no follow-up fixes.
- [Phase 4] `b4 dig -a`: one RFC revision. `b4 dig -w`: maintainer and
  lists on Cc. `b4 dig -m`: read the four-message thread (Jori's errno
  question, the author's race explanation, Konstantin's "applied").
- [Phase 4] syzkaller page fetched: title, crash count, C repro, trace
  through `ntfs_writepages`, `ntfs_file_fsync` and `ksys_write`, fix
  commit 2727ac2ba87a.
- [Phase 4] `lei q` on lore: only the RFC thread, nothing on stable.
- [Phase 5] `is_resident()` reads the flag without a lock.
  `attr_make_nonresident()` clears `NI_FLAG_RESIDENT` (`attrib.c:358`).
  `E_NTFS_NONRESIDENT` has one producer and one consumer.
- [Phase 6] `git describe` / Makefile: v7.3.6. `git apply --check` of
  the upstream diff: applies cleanly.
- NOT VERIFIED: I did not build the patched `fs/ntfs3/inode.o` or run
  the syzbot reproducer on this tree.
- NOT VERIFIED: that the positive value actually reaches userspace as an
  fsync return. This comes from reading the code only and does not drive
  the decision.

**YES**

 fs/ntfs3/inode.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 70dc0a63c870c..6a1db7d57cc8b 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -1232,6 +1232,15 @@ static int ntfs_writepages(struct address_space *mapping,
 
 			folio_unlock(folio);
 			if (err2) {
+				/*
+				 * attr_data_write_resident() can return the
+				 * positive internal code E_NTFS_NONRESIDENT;
+				 * both mapping_set_error() and writeback_iter()
+				 * need a negative errno and warn on a positive
+				 * value.
+				 */
+				if (err2 > 0)
+					err2 = -EIO;
 				mapping_set_error(mapping, err2);
 				if (!err)
 					err = err2;
-- 
2.53.0

