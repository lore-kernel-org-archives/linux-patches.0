Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873502;
	b=mH+CsRrZeHVCEDVHuODCmVlRCm2dq4XLA9oo33hPpf5r7ailHm8AtF+X3lt9qm+EYO7A
	 FGPUtozJeM8RZQwELt47fcvK7U5nXtDOE2OM+rlqGss4L+EM0b8NAwpPSfKinjLe2tGja
	 +bXupeAWMi122N70rBXoRkK4oYf9q3DO3vXVlVHGSfFlWHwr42abfQwWQubSFW4x8bcjm
	 Lymny11dzpuOSiEZLJZs/4nsnuACJaBnlKT/tECYz5RM2QcjtRlugUcmLCaJ2OoGRSi0y
	 DMTDG/kgJ6FA3+OTCK7LuubbI7DBVH5nBp/ilDva2syJQxwv33s+6In5+llQCWs3V0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=gRp58gpJaxeYynJ+CYuT0SdJfFKE058U3ZLBzbKoiOg=;
	b=Q4ZxndDrI5JYZixKM7NEDIpu5JIhOPwvlEXCnv9vlTJ4v4UAzJPEtlG6ivGfMmwI6Tji
	 pHp2q9zMWtG+ExRiAKw/l+RHZBQg+VAhhaw1Kj4S5GaUAESDg7DTVMhACNCugDWW05Fj9
	 vND0YiuDeRsKVxe/mU96ovOhedfeHnYQ2Yw3uUfMJyLNyyVZGwfFoTAk2nG51X8kKZcoi
	 FYpsKYjWmTpleH8lKqx6khGQb0N+afpuldxmEzYJqFqS3xJ6O1DC3fSvRXy0HNBjFz6cI
	 7k4Pi15AdG4JoHuvO5hHnvCxoYQ7Z4MEU4chDuwczYmIC1urVTYvPWw4OAwH6aURoGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2djAsxj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 155D76073B78;
	Mon, 21 Dec 2026 17:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2djAsxj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B150D1F000DA;
	Mon, 21 Dec 2026 17:18:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873501;
	bh=gRp58gpJaxeYynJ+CYuT0SdJfFKE058U3ZLBzbKoiOg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m2djAsxjxwzZtblQiGKkHJCqWazggQurzyEQx89kYNVlKBK4GC99yzr4oQk5Z42/L
	 FLX9Es8kwUqEwoPeX/H0IC1ryJrW0HmKrzvLE04UYZSgp0XeSJ7sYClSRAEbKiMBk6
	 js6w6tLfY8sQEQsmNoPyR4V7vF0GFWxsOXuavVa0g6JkH6YOnWlkj9lDj9Lwh5LvNB
	 rPxP1+DiK8wEkXh+XPmhfm2waa01fki4pcm+BVp5u5d+7HoBVdK1IZwQFB2ST/oNJq
	 dpwjg6aj71eoIkmJogyv6/goL26gTEpRtLzEXL04oJ9CouBIBMTScviDXlDzwMG1K6
	 lTFV44c552Oag==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Sasha Levin <sashal@kernel.org>,
	mark@fasheh.com,
	jlbec@evilplan.org,
	ocfs2-devel@oss.oracle.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ocfs2: Refuse to enable ocfs2 format for another filesystem
Date: Mon, 21 Dec 2026 11:51:19 -0500
Message-ID: <20261221171316.1184659-164-sashal@kernel.org>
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

From: Jan Kara <jack@suse.cz>

[ Upstream commit 6a35b82f8ef70e0129344ece5bbe5bca76acd886 ]

It is possible to issue Q_QUOTAON quotactl(2) e.g. for ext4 filesystem
requesting to enable quota using ocfs2 quota format. With suitable
passed arguments this can get upto ocfs2_local_check_quota_file() where
the passed superblock is from the ext4 filesystem and that can cause all
sorts of interesting things, most likely crashes. As ocfs2 quotas are
specific to ocfs2 filesystem, verify we are indeed enabling quotas
there.

Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Link: https://patch.msgid.link/20260903090508.1360863-3-jack@suse.cz
Signed-off-by: Jan Kara <jack@suse.cz>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checked-out tree is Linux 7.3.6. `Q_QUOTAON` can run the ocfs2 quota
checker against another filesystem’s superblock, and this 4-line guard
is not in the tree.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [ocfs2] [Refuse] [reject the ocfs2 quota format unless the
superblock is actually ocfs2]

**Step 1.2**
Record: Tags present:
- Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com> (OCFS2
  maintainer)
- Link: https://patch.msgid.link/20260903090508.1360863-3-jack@suse.cz
- Signed-off-by: Jan Kara <jack@suse.cz> (DISKQUOTA maintainer)
- No Fixes:, Reported-by:, Tested-by:, Acked-by:, or Cc: stable on this
  patch. That absence is expected for this review.

The lore thread shows this is `[PATCH v2 1/2]`. The sibling, `[PATCH v2
2/2] shmem: Refuse to enable tmpfs format for another filesystem`,
carries `Reported-by: Farhad Alemi` and a panic reproducer. This ocfs2
patch does not.

**Step 1.3**
Record: `quotactl(Q_QUOTAON)` can ask for format `QFMT_OCFS2` on a non-
ocfs2 filesystem such as ext4. Control reaches
`ocfs2_local_check_quota_file()` with that foreign superblock. The
author states that this causes “all sorts of interesting things, most
likely crashes,” because ocfs2 quota ops then treat the foreign
superblock and inode as ocfs2 objects. No kernel version range is named.
Root cause given by the author: the format is registered globally and
the checker never verifies `sb` is ocfs2.

**Step 1.4**
Record: This is an explicit bug fix, not a hidden one. The subject verb
“Refuse” adds a missing safety check.

## Phase 2: Diff analysis

**Step 2.1**
Record: `fs/ocfs2/quota_local.c`, +4/0. Function modified:
`ocfs2_local_check_quota_file()`. Single-file surgical fix.

**Step 2.2**
Record: Before, the function immediately calls
`ocfs2_read_quota_block()` on `sb_dqopt(sb)->files[type]`, then
`ocfs2_get_system_file_inode(OCFS2_SB(sb), ...)`. After, if `sb->s_magic
!= OCFS2_SUPER_MAGIC` it `goto out_err` while `ret` is still 0, `bh` is
NULL, and `ginode` is NULL. That is the failure path already used for a
bad quota-file header. `dquot_load_quota_sb()` treats a 0 return from
`check_quota_file()` as `-EINVAL`. `brelse(NULL)` and `iput(NULL)` are
both no-ops. Legitimate ocfs2 mounts set `sb->s_magic =
OCFS2_SUPER_MAGIC` in `ocfs2_fill_super()` and are unchanged.

**Step 2.3**
Record: [memory safety / type confusion] The checker casts
`sb->s_fs_info` through `OCFS2_SB()` and the quota inode through
`OCFS2_I()` (`container_of` to `struct ocfs2_inode_info`). On a foreign
filesystem those casts are wrong. A short quota file hits
`ocfs2_error()` → `ocfs2_handle_error()`, which `spin_lock()`s
`osb->osb_lock` inside the foreign `s_fs_info` and, on the default path,
sets `SB_RDONLY` on that superblock. A large enough file instead
`down_read_trylock()`s `OCFS2_I(inode)->ip_alloc_sem` and continues into
`ocfs2_read_virt_blocks()` / `ocfs2_extent_map_get_blocks()`.

**Step 2.4**
Record: Obviously correct and minimal. `OCFS2_SUPER_MAGIC` is already
visible: `quota_local.c` includes `ocfs2_fs.h`, which includes
`linux/magic.h`. No API, locking, or data-structure change. Regression
risk is limited to refusing a cross-filesystem format that cannot work.

## Phase 3: Git history

**Step 3.1**
Record: The unguarded function body comes from `9e33d69f553aaf` (“ocfs2:
Implementation of local and global quota file handling”, 2009-01-05).
`git merge-base --is-ancestor` confirms that commit is in this tree.
`git blame` shows no later magic check.

**Step 3.2**
Record: No Fixes: tag. The missing check dates from the original quota
implementation, not from a recent regression.

**Step 3.3**
Record: Recent history of `fs/ocfs2/quota_local.c` is unrelated quota-
recovery and validation work (`285d5188187af`, `5778be09eab71`,
`cd3119eb1ebf8`, and others). None adds a superblock-type check. `git
log -S 's_magic != OCFS2_SUPER_MAGIC' -- fs/ocfs2/quota_local.c` is
empty. Standalone patch; the shmem sibling touches `mm/shmem_quota.c`
only.

**Step 3.4**
Record: Jan Kara is the DISKQUOTA maintainer (`MAINTAINERS` DISKQUOTA,
`fs/quota/`) and the original author of this function. Joseph Qi is an
OCFS2 maintainer and reviewed v2.

**Step 3.5**
Record: No prerequisite commit. The hunk does not depend on the shmem
patch. `QFMT_OCFS2` is already `3` in `include/uapi/linux/quota.h`, and
`ocfs2_quota_format` is registered from `ocfs2_init()`.

## Phase 4: Mailing list

**Step 4.1**
Record: `b4 dig` cannot match a hash because this commit is not in the
tree. The Link message is on lore as `[PATCH v2 1/2]` (Message-ID
`20260903090508.1360863-3-jack@suse.cz`). Thread:
https://lore.kernel.org/all/20260903090508.1360863-3-jack@suse.cz/

Cover letter (`20260903090053.13120-1-jack@suse.cz`): ocfs2 and tmpfs
quota formats crash when enabled on the wrong filesystem; found by fuzz
testing. v1 used `s_type`; v2 switched to `s_magic` after Hugh Dickins’s
comment. Joseph Qi replied `Reviewed-by` on v2. No NAK. No Cc: stable in
the thread. The committed text matches v2, which is the latest revision.

**Step 4.2**
Record: To: linux-fsdevel. Cc: linux-mm, ocfs2-devel, Joseph Qi, Hugh
Dickins, Baolin Wang, Farhad Alemi. The OCFS2 maintainer reviewed this
patch.

**Step 4.3**
Record: The attached reproducer and `Reported-by: Farhad Alemi` belong
to the shmem patch (format id `QFMT_SHMEM`). It mounts ext4 with
`usrquota` and calls `quotactl(Q_QUOTAON, ..., QFMT_SHMEM, ...)`, and
the reporter confirmed that patch stops the panic. The cover letter
applies the same crash class to ocfs2. There is no separate ocfs2 stack
trace in the thread.

**Step 4.4**
Record: Series is two independent checks. Patch 2/2 is not required to
build or apply patch 1/2. In this tree `shmem_check_quota_file()` still
returns 1 unconditionally, so the sibling bug is also unfixed, but that
does not gate this patch.

**Step 4.5**
Record: UNVERIFIED whether stable@ discussed this patch. The fsdevel
thread contains no stable nomination and no reason to exclude it.

## Phase 5: Call chain

**Step 5.1**
Record: Only `ocfs2_local_check_quota_file()` is modified. It is the
`.check_quota_file` method of `ocfs2_format_ops` (`qf_fmt_id =
QFMT_OCFS2`).

**Step 5.2**
Record: Caller is `dquot_load_quota_sb()` →
`fmt->qf_ops->check_quota_file(sb, type)`. That is reached from
`dquot_load_quota_inode()` → `dquot_quota_on()` → `ext4_quota_on()` →
`quota_quotaon()` → `do_quotactl()` → `SYSCALL_DEFINE4(quotactl)`.
ext4’s `quotactl_ops` has `quota_on` and no `quota_enable`, so
`Q_QUOTAON` passes the user format id through. The same `quota_on`
pattern exists for ext2, jfs, and f2fs. `quotactl_fd(Q_QUOTAON)` passes
`ERR_PTR(-EINVAL)` and returns before `quota_on` on ext4.

**Step 5.3**
Record: On the bad path the new code calls nothing. The path it skips
calls `ocfs2_read_quota_block()` (which uses `OCFS2_I()` and
`ocfs2_read_virt_blocks()`), `ocfs2_error()` / `ocfs2_handle_error()`
(`spin_lock` on `osb->osb_lock`, may set `SB_RDONLY` or panic if the
misread mount flags include `OCFS2_MOUNT_ERRORS_PANIC`), and
`ocfs2_get_system_file_inode(OCFS2_SB(sb), ...)`.

**Step 5.4**
Record: Reachable from `quotactl(2)` by a caller with `CAP_SYS_ADMIN`
(`check_quotactl_permission()`). Preconditions verified in this tree:
the target filesystem must implement `quota_on` and be mounted with
quotas (ext4’s `ext4_quota_on()` returns `-EINVAL` without `QUOTA`);
`CONFIG_OCFS2_FS` must be built in or the ocfs2 module already loaded.
`INIT_QUOTA_MODULE_NAMES` lists only `quota_v1` and `quota_v2`, so
format id 3 does not autoload ocfs2. Once the module is loaded,
`register_quota_format(&ocfs2_quota_format)` makes the ops global.

**Step 5.5**
Record: The same missing check is in `shmem_check_quota_file()` in this
tree. v1 and v2 quota formats are generic and are not part of this fix.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`, released 2026-11-23). `ocfs2_local_check_quota_file()` is
present and has no magic check. The bug has been in this lineage since
the 2009 quota implementation.

**Step 6.2**
Record: Clean context apply. The lines around the insertion point match
the v2 hunk. No rework needed.

**Step 6.3**
Record: No earlier fix for this check in `fs/ocfs2/quota_local.c`.

## Phase 7: Subsystem

**Step 7.1**
Record: [filesystems / ocfs2 quota, entered from the VFS quota syscall]
[IMPORTANT]. The crash lands on whatever filesystem `quotactl` targeted
(ext4 and the other `quota_on` filesystems), not only on ocfs2 mounts.
It only exists when ocfs2 quota format is registered.

**Step 7.2**
Record: `fs/ocfs2/quota_local.c` still receives fixes in this tree
(quota recovery, chunk validation). The subsystem is maintained.

## Phase 8: Impact and risk

**Step 8.1**
Record: Config-specific and capability-specific. Affected systems are
those with ocfs2 built-in or loaded, plus a quota-capable filesystem
mounted with quotas. The victim is that other filesystem.

**Step 8.2**
Record: Trigger is one `quotactl(Q_QUOTAON)` with format id `QFMT_OCFS2`
and a regular file on the target filesystem. `CAP_SYS_ADMIN` is
required. It is not a timing race. Unprivileged callers get `-EPERM`.

**Step 8.3**
Record: [type confusion in a syscall: `spin_lock` / `down_read_trylock`
on another filesystem’s private data, possible `SB_RDONLY` on the
victim, possible panic if the misinterpreted flags include
`OCFS2_MOUNT_ERRORS_PANIC`] [CRITICAL]. The ocfs2-specific panic was not
reproduced in the thread; the shmem sibling was. The ocfs2 failure mode
follows from the code in this tree.

**Step 8.4**
Record: Benefit is high for any kernel that ships ocfs2 and quotas: it
turns a crash/corruption path into `-EINVAL`. Risk is very low (4 lines,
existing error return, reviewed by the OCFS2 maintainer, written by the
quota maintainer).

## Phase 9: Synthesis

**Step 9.1**
For: real type confusion on a syscall path; crash or forced read-only on
the target filesystem; 4-line fix; correct return convention; applies
as-is to 7.3.6; bug present since 2009; maintainer review; same class as
a fuzzer-confirmed panic.

Against: needs `CAP_SYS_ADMIN` and ocfs2 already registered; the
published reproducer is for the shmem sibling, not this function. Those
narrow the trigger. They do not remove the bug.

Unresolved: no stable@ discussion was retrieved.

**Step 9.2**
1. Obviously correct and tested? PASS. The check matches every other
   failure return in this function. Joseph Qi reviewed it. The shmem
   sibling was tested against its reproducer; this patch was not given
   its own Tested-by.
2. Fixes a real bug that affects users? PASS. `quotactl` on ext4 (and
   ext2/jfs/f2fs) with format id 3 enters this function whenever ocfs2
   is registered.
3. Important issue? PASS. Type confusion can take a spinlock on foreign
   superblock memory, mark that filesystem read-only, or panic.
4. Small and contained? PASS. Four lines, one function.
5. No new features or APIs? PASS.
6. Can apply to the local tree? PASS. Context matches
   `fs/ocfs2/quota_local.c` at `v7.3.6`.

**Step 9.3**
Record: No device-id, quirk, DT, build, or documentation exception. It
qualifies as a normal crash fix.

**Step 9.4**
This should be backported to 7.3.6. The ocfs2 quota format is global,
the checker assumes an ocfs2 superblock, and a privileged `Q_QUOTAON` on
another filesystem violates that assumption. The fix rejects that case
before any ocfs2 cast and leaves real ocfs2 quota on unchanged.

Verification:
- [Phase 1] Parsed subject and tags from the provided commit message;
  Reviewed-by Joseph Qi, Link to
  `20260903090508.1360863-3-jack@suse.cz`, author Jan Kara
- [Phase 2] Diff is +4 in `ocfs2_local_check_quota_file()`: `s_magic !=
  OCFS2_SUPER_MAGIC` then `goto out_err` with `ret == 0`
- [Phase 2] `dquot_load_quota_sb()` treats a 0 `check_quota_file()`
  return as `-EINVAL` (`fs/quota/dquot.c`)
- [Phase 2] `brelse(NULL)` returns immediately
  (`include/linux/buffer_head.h`); `iput(NULL)` returns immediately
  (`fs/inode.c`)
- [Phase 2] `OCFS2_SB()` casts `s_fs_info`; `OCFS2_I()` is
  `container_of` to `ocfs2_inode_info`; `ocfs2_handle_error()` takes
  `osb->osb_lock` and can set `SB_RDONLY` or panic
- [Phase 2] `OCFS2_SUPER_MAGIC` comes from `linux/magic.h` via
  `fs/ocfs2/ocfs2_fs.h`, which `quota_local.c` includes; ocfs2 sets it
  in `fs/ocfs2/super.c`
- [Phase 3] `git blame`: function body from `9e33d69f553aaf`
  (2009-01-05); `git merge-base --is-ancestor` exit 0
- [Phase 3] `git log -S 's_magic != OCFS2_SUPER_MAGIC' --
  fs/ocfs2/quota_local.c`: no match
- [Phase 3] `MAINTAINERS`: Jan Kara is DISKQUOTA maintainer; Joseph Qi
  is an OCFS2 maintainer
- [Phase 4] Lore mbox for the Link id: v2 1/2, cover letter cites fuzz-
  testing crashes, v1→v2 changed `s_type` to `s_magic`, Joseph Qi
  Reviewed-by, no NAK
- [Phase 4] Sibling 2/2 is `mm/shmem_quota.c` only; Farhad Alemi’s
  reproducer uses `QFMT_SHMEM` and confirmed that patch stops the panic
- [Phase 4] UNVERIFIED: stable@ discussion was not retrieved
- [Phase 5] Call chain: `quotactl` → `quota_quotaon` → `ext4_quota_on` →
  `dquot_quota_on` → `dquot_load_quota_sb` →
  `ocfs2_local_check_quota_file`
- [Phase 5] `Q_QUOTAON` requires `CAP_SYS_ADMIN`; ext4 requires the
  `QUOTA` mount option; `INIT_QUOTA_MODULE_NAMES` does not autoload
  ocfs2
- [Phase 6] `git describe HEAD` = `v7.3.6`; magic check absent; hunk
  context matches this file
- [Phase 8] Failure mode: type confusion on `quotactl`, severity
  CRITICAL for kernels with ocfs2 registered

**YES**

 fs/ocfs2/quota_local.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ocfs2/quota_local.c b/fs/ocfs2/quota_local.c
index 0c24e39cd2ece..5a241d465f463 100644
--- a/fs/ocfs2/quota_local.c
+++ b/fs/ocfs2/quota_local.c
@@ -171,6 +171,10 @@ static int ocfs2_local_check_quota_file(struct super_block *sb, int type)
 	struct ocfs2_disk_dqheader *dqhead;
 	int status, ret = 0;
 
+	/* OCFS2 quota format is supported only for OCFS2 filesystems */
+	if (sb->s_magic != OCFS2_SUPER_MAGIC)
+		goto out_err;
+
 	/* First check whether we understand local quota file */
 	status = ocfs2_read_quota_block(linode, 0, &bh);
 	if (status) {
-- 
2.53.0

