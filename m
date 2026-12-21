Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873281;
	b=tIPpSnH4FktK13+c1SIeo7L2fvQC8QmtftHpAKSC6LpiMZRzhyx5Ba/Dr9SMtbHEEhXF
	 itDkhufCZuze4kjPewImOmHdNfD8FR0Vq0lI+b2B/YQK42rnDKtCHmB39+irB3fLUHM6S
	 x4En2IBIREd1McAO/IlprzD38UuIjZEI7Kpkdoq/9gvtGMGyD6pWmrMlYWqh0a4AzpR2W
	 YfRqatI3M3XuecYIAdaCojnniPAS8AmWEOocMJSKD/yg1zI0XZJFTDbLgLXwNXKAOqaPp
	 Vb/4sY2G1xSjm4sTDsQ8vTY5kswMbDD8h0xKpugKA6oiufA4uFmVvw2FHa1KGKr9wyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873281;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ljzCWLl2aqufVpT0KgfdOgvsXf1vDFbDx5m0HJ2BCWU=;
	b=RmFkIMK9LOZME8H8EDnhJYzZRC14oWJgZVs90e0LRTj/XTxSin5S9o8KUi1IjCuO9QG+
	 X8X2+/IJC8Znr8h5incd5DKLL1G2bl9Jsmd0c2EJZVH91ypiUoKRqgkbVHJKclzDCtsJ4
	 4X3ObT8a/NQ2mcQJv9h/VaklX0e2jmdxcG592d8VeXMjJhHVa/hQgdYAX7qivqiVeBkfx
	 Pcg/zSsUBgZ7ye+UBYUOTKFkh9C4OqnOHeWI4CmB0EIriOLGPWdvTAxVvbGafyptnWYNc
	 AgLgvksuxP1Hv3QNvicKGC3UMZLEnEqG9sKs102/U2SgN++smZdP3WmBYChd0vPDuEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6w8ac1G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 911BB60A261C;
	Mon, 21 Dec 2026 17:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6w8ac1G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F8501F008B3;
	Mon, 21 Dec 2026 17:14:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873281;
	bh=ljzCWLl2aqufVpT0KgfdOgvsXf1vDFbDx5m0HJ2BCWU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m6w8ac1GXBgSr5O7dvxtOt+4QkCMWGN36Kw/XgbjAUfZSTdjb3FlizEreX0iQ1aut
	 CL7hY9YS88eTcKwZuzkN5mlzEi/XjvDotgtSRvzEu6jy2NiszeY/IKEZKzb2qjBQ6K
	 Mrm6/toK8l6NtNtF2bUfot6K9NNhTcEpSw24AT4OqcpAYgc/SUM51qFIMjL7AB0Bci
	 ALGEzTYT4zjckFPeRYDpp+FW4sGg7YQmILN7PUJGA9X4oagPiMmh1NcOrUkREK+/9W
	 y7BwBChyYap9NDwfL6OnUou8hcod1e+Lj6hFff+FlXzLtUzP4KHk2IpMZiRs0T16tE
	 kWu83v5R05Vzg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Kaixuan Li <kaixuanli0131@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>,
	adilger.kernel@dilger.ca,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ext4: stop verify_reserved_gdb() one entry short of the block
Date: Mon, 21 Dec 2026 11:49:20 -0500
Message-ID: <20261221171316.1184659-45-sashal@kernel.org>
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

From: Kaixuan Li <kaixuanli0131@gmail.com>

[ Upstream commit eb63eca72747d85cc0ac3e7d8044bba77080a3f1 ]

verify_reserved_gdb() walks the backup group list, reading one __le32 from
the reserved GDT block per iteration, and bounds the walk after the read:

	if (le32_to_cpu(*p++) !=
	    grp * EXT4_BLOCKS_PER_GROUP(sb) + blk){
		...
		return -EINVAL;
	}
	if (++gdbackups > EXT4_ADDR_PER_BLOCK(sb))
		return -EFBIG;

The block holds exactly EXT4_ADDR_PER_BLOCK(sb) entries, so when gdbackups
reaches that value the test is false, the loop runs once more, and *p++
reads one entry past the block before -EFBIG is returned. The same value is
also the largest gdbackups the function can return, and
reserve_backup_gdb() then uses it as an index into a block of exactly that
many entries:

	data = (__le32 *)primary[i]->b_data;
	data[gdbackups] = cpu_to_le32(blk + primary[i]->b_blocknr);

which writes one entry past. Comparing with >= stops the walk before the
read and caps the return value one lower, which closes both.

The walk enumerates the groups ext4_list_backups() produces -- the powers
of 3, 5 and 7 below the group being added -- so EXT4_ADDR_PER_BLOCK of
them, 256 at a 1K block size and 1024 at 4K, cannot occur within a 32-bit
group number. The entry the old bound went on to read was therefore never a
real backup.

Signed-off-by: Kaixuan Li <kaixuanli0131@gmail.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20260919113940.1823559-1-kaixuanli0131@gmail.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `eb63eca72747` to the checked-out **Linux v7.3.6** tree. The
original submission reports a KASAN-detected out-of-bounds write during
an ext4 resize that returned success. The patch rejected that resize
with `-EFBIG`, also prevented a separately observed out-of-bounds read,
and passed an ordinary resize control. The three relevant functions in
this checkout are byte-identical to the versions in the author’s tested
kernel. The one-line fix applies cleanly and compiles locally. [Original
submission and test results](https://patch.msgid.link/20260919113940.182
3559-1-kaixuanli0131@gmail.com)

## Verification

### Phase 1 — Commit message forensics

- **1.1 Record:** `git show` identified the subsystem as `ext4`, the
  action as *stop*, and the intent as keeping reserved group descriptor
  table (GDT) verification within one block.
- **1.2 Record:** The complete commit trailers, in order, are `Signed-
  off-by: Kaixuan Li <kaixuanli0131@gmail.com>`, `Reviewed-by: Jan Kara
  <jack@suse.cz>`, `Link: https://patch.msgid.link/20260919113940.182355
  9-1-kaixuanli0131@gmail.com`, and `Signed-off-by: Theodore Ts'o
  <tytso@mit.edu>`. There are no `Fixes`, `Reported-by`, `Tested-by`,
  `Acked-by`, or stable `Cc` trailers. The author’s test results appear
  in the submission below the commit-message separator. [Upstream commit
  ](https://linux.googlesource.com/linux/kernel/git/torvalds/linux/+/eb6
  3eca72747d85cc0ac3e7d8044bba77080a3f1)
- **1.3 Record:** The body describes two consequences of accepting a
  full block. The verifier can read one more entry, and its caller can
  use the full count as an array index. The body gives no affected
  release or crash trace. Its powers-of-3/5/7 argument covers the sparse
  layout. The local iterator also has a branch that returns every
  consecutive group. [Backup-group iterator](/home/sasha/linux-
  cve/fs/ext4/resize.c:732)
- **1.4 Record:** This is an explicit memory-safety fix. The commit
  identifies both the invalid read and the subsequent use of the count
  for a write.

### Phase 2 — Diff analysis

- **2.1 Record:** `git show --numstat --patch` found one hunk, one
  insertion, and one deletion, all in `verify_reserved_gdb()` in
  `fs/ext4/resize.c`. The only edit is `>` to `>=`. [Local
  comparison](/home/sasha/linux-cve/fs/ext4/resize.c:799)
- **2.2 Record:** Let `N` be `EXT4_ADDR_PER_BLOCK(sb)`, the block size
  divided by four. After validating entry `N - 1`, the old code
  increments the count to `N` and continues. If iteration ends there, it
  returns `N`. If another group follows, it first reads entry `N`. The
  patch returns `-EFBIG` immediately after validating entry `N - 1`.
  Every successful return is therefore a valid append index. [Capacity
  definition](/home/sasha/linux-cve/fs/ext4/ext4.h:343) · [Verification
  loop](/home/sasha/linux-cve/fs/ext4/resize.c:788)
- **2.3 Record:** `reserve_backup_gdb()` propagates a negative result
  before requesting journal write access. On success, it writes one
  `__le32` at `data[gdbackups]`. That connects the old equality case
  directly to a four-byte write past the block. [Error
  handling](/home/sasha/linux-cve/fs/ext4/resize.c:1066) · [Append
  operation](/home/sasha/linux-cve/fs/ext4/resize.c:1094)
- **2.4 Record:** The fix is surgical and introduces no API, allocation,
  locking, or disk-format change. Its behavioral cost is precise. Both
  callers now reject a completely full list, including `add_new_gdb()`,
  which uses the count for accounting. The author’s ordinary resize
  control succeeded with the same resulting size before and after the
  change. [Second caller](/home/sasha/linux-cve/fs/ext4/resize.c:843) ·
  [Test results](https://patch.msgid.link/20260919113940.1823559-1-
  kaixuanli0131@gmail.com)

### Phase 3 — Git history

- **3.1 Record:** Range-limited `git blame` attributed the current
  comparison to `617ba13b31fb`, the 2006 ext4 symbol rename. Inspecting
  `ac27a0ec112a`, the initial ext3-to-ext4 copy, found both the same `>`
  comparison and the indexed write. `fs/ext4` is absent from `v2.6.18`,
  and both lines are present in `v2.6.19`. The initial ext4 commit is an
  ancestor of local `HEAD`.
- **3.2 Record:** No `Fixes` trailer was present to follow. The blame
  and historical file checks independently established the origin in
  ext4.
- **3.3 Record:** The path-limited file history identified
  `c72df9f928efd`, which passed the group limit into the verifier, and
  `b1489186cc839`, which rejects online resize with `sparse_super2`.
  Both changes are reflected in the local source. Neither corrects the
  full-block comparison. The candidate is a standalone patch.
- **3.4 Record:** Author-filtered `fs/ext4` history identified another
  resize-related contribution by Kaixuan Li, `46b2ccfab37b4`, concerning
  the `GROUP_ADD` userspace structure. `MAINTAINERS` lists Theodore Ts’o
  as ext4 maintainer and Jan Kara as an ext4 reviewer. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:9852)
- **3.5 Record:** Comparing the candidate’s parent with local `HEAD`
  found differences elsewhere in `resize.c`. Hashing the complete bodies
  of `ext4_list_backups()`, `verify_reserved_gdb()`, and
  `reserve_backup_gdb()` found all three identical across local `HEAD`,
  the candidate’s parent, and the author’s tested `v7.2.4` source. No
  prerequisite is needed.

### Phase 4 — Mailing list and external evidence

- **4.1 Record:** `b4 dig -c eb63eca72747` recovered the original thread
  by author and subject after its patch-ID lookup returned a server
  error. `b4 dig -a` found one revision, v1. Applying the posted and
  committed patches separately to copies of the local file produced
  byte-identical results. Jan Kara gave his review on October 21. The
  five-message thread contained no NAK, requested code change, or
  explicit stable nomination. [Original
  thread](https://lore.kernel.org/linux-
  ext4/20260919113940.1823559-1-kaixuanli0131@gmail.com/T/) · [Jan
  Kara’s review](https://lore.kernel.org/linux-
  ext4/mlx7il3nok35qeppdkafrqgztvazj3fc44xrp2umziye5ox24m@xwg43blfi3jn/)
- **4.2 Record:** `b4 dig -w` and the original mail headers confirmed
  that Theodore Ts’o and Andreas Dilger were addressed. Jan Kara, Baokun
  Li, Ojaswin Mujoo, Ritesh Harjani, Zhang Yi, `linux-ext4`, and `linux-
  kernel` were copied.
- **4.3 Record:** Reading the mbox from `b4 dig -m` verified the
  author’s stock-versus-patched results. The stock kernel reported a
  KASAN fault on the write while returning resize success. A separate
  test reported a KASAN fault on the read. The patched kernel returned
  `-EFBIG` in both cases, and the ordinary control resize succeeded. The
  report came from the author. Separately, Syzbot CI recorded successful
  patched build, boot, and fuzz checks. The number of affected
  production users is unknown. [Author’s
  report](https://lists.openwall.net/linux-ext4/2026/09/19/1) · [CI resu
  lts](https://ci.syzbot.org/series/043bbdcc-18aa-452f-a389-
  f14aa2d58ca5)
- **4.4 Record:** The submission and maintainer reply identify a single
  patch. The November follow-up was a reminder referring to the existing
  reviewed change. No companion patch was requested. [Author follow-
  up](https://lists.openwall.net/linux-kernel/2026/11/16/917)
- **4.5 Record:** Direct stable-archive requests returned HTTP 403,
  including on retry. The archive mirror returned “No results found” for
  the subject and for the verifier name over the submission-to-review
  period. A control search on the mirror found the five ext4 messages.
  No separate stable discussion was verified.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The diff modifies only `verify_reserved_gdb()`.
  Semcode was unavailable, so I used scoped `git grep` and read the
  function bodies.
- **5.2 Record:** The helper has two direct callers. `add_new_gdb()`
  verifies a reserved block before consuming it as a descriptor block.
  `reserve_backup_gdb()` verifies reserved blocks before appending
  backup addresses. Both run during online group addition. [Descriptor-
  block caller](/home/sasha/linux-cve/fs/ext4/resize.c:843) · [Append
  caller](/home/sasha/linux-cve/fs/ext4/resize.c:1066)
- **5.3 Record:** The verifier calls `ext4_list_backups()`, reads and
  endian-converts each stored address, and calls `ext4_warning()` on
  mismatch. Its error results distinguish an address mismatch
  (`-EINVAL`) from exhausting capacity (`-EFBIG`). [Verifier
  body](/home/sasha/linux-cve/fs/ext4/resize.c:776)
- **5.4 Record:** Tracing the resize and group-add ioctls showed that
  both routes reach `ext4_flex_group_add()` and `ext4_add_new_descs()`,
  which selects the appropriate caller. Both ioctl routes require a
  writable mount and pass through `ext4_resize_begin()`, which enforces
  `CAP_SYS_RESOURCE`. This is a privileged userspace operation. [Ioctl
  entry](/home/sasha/linux-cve/fs/ext4/ioctl.c:1736) · [Capability
  check](/home/sasha/linux-cve/fs/ext4/resize.c:46) · [Caller
  selection](/home/sasha/linux-cve/fs/ext4/resize.c:1252)
- **5.5 Record:** A scoped search found one `data[gdbackups]` append in
  `resize.c`. The nearby double-indirect pointer walk already wraps on
  `++data >= end`. That check bounds a different pointer and does not
  protect the append. [Adjacent boundary check](/home/sasha/linux-
  cve/fs/ext4/resize.c:1072)

### Phase 6 — Applicability to the local tree

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, commit
  `1a0388846138`. The Makefile independently identifies version 7.3.6.
  The checked-out source contains both the old comparison and the
  append. [Kernel version](/home/sasha/linux-cve/Makefile:2) · [Local
  comparison](/home/sasha/linux-cve/fs/ext4/resize.c:799)
- **6.2 Record:** `git apply --check --verbose` succeeded with a one-
  line offset and no edits required. I also applied the actual diff to a
  temporary copy of the local file and compiled it with this checkout’s
  Kbuild configuration. It produced an x86-64 `resize.o`. I did not boot
  or runtime-test the patched v7.3.6 kernel.
- **6.3 Record:** Scoped history searches and source inspection found no
  equivalent fix. The related `b55c3cd102a6` check rejects reserved GDT
  blocks when the resize-inode feature is missing. It does not bound the
  count returned by the verifier. [Existing guard](/home/sasha/linux-
  cve/fs/ext4/resize.c:54)

### Phase 7 — Subsystem and maintainer context

- **7.1 Record:** **IMPORTANT, filesystem-specific.** The affected code
  is ext4 online resize. The ext4 Makefile includes `resize.o`, and the
  local configuration enables `CONFIG_EXT4_FS=y`. [Build
  definition](/home/sasha/linux-cve/fs/ext4/Makefile:6)
- **7.2 Record:** The last 20 local `fs/ext4` commits show active
  maintenance, including bounds, locking, and mount fixes. The narrower
  `resize.c` history and blame establish that this particular comparison
  dates to ext4’s introduction.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is limited to privileged online growth of an
  ext4 filesystem using reserved GDT blocks. The author demonstrated the
  fault with a specially prepared non-sparse layout. The `mke2fs` source
  rejects enabling the resize inode without sparse superblocks, which
  explains why an ordinary newly formatted filesystem is unlikely to
  encounter it. [Formatter check](https://github.com/tytso/e2fsprogs/blo
  b/master/misc/mke2fs.c#L2775-L2781)
- **8.2 Record:** The trigger is a full backup-address list during
  growth. The local non-sparse iterator enumerates consecutive groups,
  so the commit body’s sparse-layout argument cannot establish
  unreachability. The author observed the fault through privileged
  resize. No timing race is required. [Iterator](/home/sasha/linux-
  cve/fs/ext4/resize.c:750) · [Author’s
  report](https://lists.openwall.net/linux-ext4/2026/09/19/1)
- **8.3 Record:** **High severity.** The evidence establishes an invalid
  kernel-memory read and write. The write case matters particularly
  because the operation reported success. Production data loss and
  privilege escalation are unverified and do not factor into the
  recommendation.
- **8.4 Record:** The benefit is preventing demonstrated kernel-memory
  corruption in a narrow administrative path. Regression risk is low.
  The change affects the full-block boundary, both callers already
  propagate the error, and the ordinary resize control passed.

### Phase 9 — Stable rules and decision

- **9.1 Record:** Evidence for backporting includes the author’s KASAN
  results, identical relevant code in this checkout, subsystem review,
  clean application, and successful local compilation. The limiting
  factors are the unusual filesystem layout and the lack of a local
  runtime test. Production incidence remains unknown.
- **9.2 Record:** Applying the requested criteria against the [local
  stable-kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:6):

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | The bound preserves a valid
  append index. The author tested both failures and a successful
  control. |
  | Fixes a real bug affecting users | PASS | A privileged userspace
  resize completed after an invalid kernel write. |
  | Fixes an important issue | PASS | KASAN independently identified the
  read and write cases in the author’s tests. |
  | Small and contained | PASS | One comparison in one private helper,
  `+1/-1`. |
  | No new feature or API | PASS | The existing error return handles the
  full-block case. |
  | Applies to this tree | PASS | Clean dry run and successful build of
  the patched local translation unit. |

- **9.3 Record:** No exception category is needed. The patch qualifies
  as a tested memory-safety correction.
- **9.4 Record:** The demonstrated write past the block, including a
  successful return to userspace, warrants the one-line correction in
  v7.3.6.

**YES**

 fs/ext4/resize.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ext4/resize.c b/fs/ext4/resize.c
index 2c5b851c552a6..229623eb6092a 100644
--- a/fs/ext4/resize.c
+++ b/fs/ext4/resize.c
@@ -796,7 +796,7 @@ static int verify_reserved_gdb(struct super_block *sb,
 				     blk);
 			return -EINVAL;
 		}
-		if (++gdbackups > EXT4_ADDR_PER_BLOCK(sb))
+		if (++gdbackups >= EXT4_ADDR_PER_BLOCK(sb))
 			return -EFBIG;
 	}
 
-- 
2.53.0

