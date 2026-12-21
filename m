Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874462;
	b=T78bVWELI+bJsE+KYNVD5OcE9GPP+tV+6/HTiC+zReik6TnH7bccejMJQMbNKSKtSF0K
	 liTzDfGd/s0i6vyRxKjEXKDrNAhpmm3HGLmPXSv8QyHpfglo8cB9GLQ4e+tmAaMQ1/d+g
	 HjE/+0XYYrXVz7HpKPMWiT5yvuoVu1sUtBZfj1tyYJChiIU283V+vTeH/iJeF1iTJYOjC
	 YP3kaZ60Pr4bkZFIWUc8WAjR7yECgzL0AeKIvp2ODElsEsQUD5KEkfHk6zd/n8BHoAH/7
	 QeyUkIqbVgoaQN8Z8oiOg+ESLXCdmZ5L48KaoXrf74oqW8I19PxDS63ogbrYjKQvJxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874462;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=T185eC+srzb2AxUlOqemEZT/BYhItQRi0vL2CieIe40=;
	b=JOGZEJVKeandsQJgM3TARCJcJD9NL4O3Ph/iMNuBLrBkyE5I1t0v4qJPZuv0l0Fj2MDe
	 ZKmI4LMuFwUzC+VOyDQ2EyyDvG/MNWF2XwqyxTrfgnVYC3bD/uY9nGflXJ+r+PblL5C2q
	 +7TyEQLYduddVfV5IgRoBUuEEkQARaOKH6OHmK0NZJP6OytkC7iaqsMl/ZnnaATG6tLTH
	 FsxSMARGg/PxT54V1w7nsUB9N9HSNhXmP5JiFWybTyfoB7KvclJujSf5u2A2mpi11hCOA
	 UNLa/ARMTIS3SzIfN+74Y4ZTil0DLuLR4AMRJ81FVup1qCLSOmz7ywEnqHPgA2I8kGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ffXYodKp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C201660A86CB;
	Mon, 21 Dec 2026 17:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ffXYodKp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A261E1F000D9;
	Mon, 21 Dec 2026 17:34:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874462;
	bh=T185eC+srzb2AxUlOqemEZT/BYhItQRi0vL2CieIe40=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ffXYodKpB0/tuap8o4NU1Nh1RqiQyhpaaoi2U4znaRaBxyAvMzo17iuEPOw5Vg/jg
	 60D3JBm/GQRC5dQnUpHqKn6itOQD8p00f/lt/tP27pSWRK8aRT0xjv422Z52AcMqwN
	 muen/mDlpZz47PqJEKcARRsolRkEVfs5BBa1FaNF2c/O9RrXFO/8BuyUPIAtsN0SxG
	 Cpf4tdg1GJB7xjFqNPcotb/JKAnZqJg9YsHVIuT2ikHO05qP4vGr+vm1O5k+6kflZS
	 4RG7B8cWdXnMVCWXM6wMYWHsOc98z/XrhghKFcYBvGTwlAVywHNjFKcOOAIzxQUmra
	 1V20Shco80MKA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Avi Weiss <thnkslprpt@gmail.com>,
	Jan Kara <jack@suse.cz>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	viro@zeniv.linux.org.uk,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] fs: clamp FIONREAD result to int range
Date: Mon, 21 Dec 2026 11:59:53 -0500
Message-ID: <20261221171316.1184659-678-sashal@kernel.org>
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

From: Avi Weiss <thnkslprpt@gmail.com>

[ Upstream commit d87631c337258a90e10ffa76eb76bb5b5d559a40 ]

FIONREAD returns the difference between the file size and the current
position in an int. When the difference is outside the int range, the
result wraps, so a file with 4 GiB remaining can be reported as empty.

Clamp the result to the signed int range before returning it to userspace.
Preserve negative counts for file positions past EOF.

Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Link: https://patch.msgid.link/20261031072208.3096100-2-thnkslprpt@gmail.com
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `d87631c33725` to the checked-out v7.3.6 tree.** Its regular-
file FIONREAD handler can report zero with 4 GiB left to read. On the
running host kernel, I observed the ioctl succeed with a count of zero,
then read a byte from the same file descriptor. The checkout contains
the exact faulty expression. The patch applies cleanly, compiles against
the checkout, and preserves every count the existing `int` result can
represent.

## Phase 1 — Commit message forensics

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `fs`, action `clamp`. The patch bounds the
regular-file FIONREAD result before writing it to userspace. |
| 1.2 Tags | `Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>` · `Link:
https://patch.msgid.link/20261031072208.3096100-2-thnkslprpt@gmail.com`
· `Reviewed-by: Jan Kara <jack@suse.cz>` · `Signed-off-by: Christian
Brauner (Amutable) <brauner@kernel.org>`. These are all four trailers. |
| 1.3 Body | The file size and position yield a difference that can
exceed the signed `int` output range. Narrowing can make a nonempty file
appear empty. The author gives 4 GiB as a concrete example and
explicitly preserves negative counts past EOF. The message names no
affected release. |
| 1.4 Hidden fix | The bug is explicit. The subject describes the remedy
and the body identifies an observable wrong answer. |

## Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `fs/ioctl.c`, with 3 insertions and 2
deletions. Two hunks affect one include and one function,
`do_vfs_ioctl()`. |
| 2.2 Before and after | The first hunk includes `<linux/minmax.h>`. The
second changes the normal regular-file path from writing
`i_size_read(inode) - filp->f_pos` directly to bounding that difference
in `loff_t` before `put_user()` writes the `int`. |
| 2.3 Mechanism | Signed integer narrowing at the userspace boundary. A
positive difference above `INT_MAX` now yields `INT_MAX`. A difference
below `INT_MIN` yields `INT_MIN`. Values between the bounds pass
through, including zero at EOF and `-1` one byte past EOF. |
| 2.4 Quality | The comparison happens at the width of the file offsets.
The patch keeps the existing file-type guard, ioctl number, output type,
and user-copy operation. The compatibility exposure is confined to
callers observing formerly wrapped values. [Local FIONREAD
handler](/home/sasha/linux-cve/fs/ioctl.c:549) · [Clamp
implementation](/home/sasha/linux-cve/include/linux/minmax.h:181) |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Blame points to `0a061743af93`, but its diff shows that it
**moved** the existing subtraction. The same subtraction and `int __user
*` destination are visible in `1da177e4c3f4`, the Linux 2.6.12-rc2 Git
import. That establishes a lower bound on the bug’s age. Its original
introduction predates or coincides with that snapshot. |
| 3.2 Fixes target | No `Fixes:` trailer to follow. The historical
source and the local handler independently establish applicability. |
| 3.3 Related history | `0a061743af93` changed FIONREAD dispatch for
devices. `19bbfe7b5fcc` added the anonymous-inode guard. Both are
ancestors of local `HEAD`. Neither bounds the count. |
| 3.4 Author | The scoped `fs/` author history also found Avi Weiss’s
unrelated Btrfs fix `d0285dfbc3b4`. The local VFS entry lists Christian
Brauner as a maintainer and Jan Kara as a reviewer. Both participated in
this patch. [VFS maintainers](/home/sasha/linux-cve/MAINTAINERS:10061) |
| 3.5 Dependencies | No prerequisite backport identified. The local tree
provides `clamp_t`, `loff_t`, and both integer limits. The full source
file matches the candidate’s parent, and the patched file compiled. |

## Phase 4 — Mailing list and external research

| Step | Record: |
|---|---|
| 4.1 Original discussion | `b4 dig` matched the submission by patch ID.
It found one revision, v1, dated October 31, 2026. The three-message
thread contains Jan Kara’s review and Christian Brauner’s maintainer
reply. It contains no objection, revision request, or stable nomination.
[Original submission](https://patch.msgid.link/20261031072208.3096100-2-
thnkslprpt@gmail.com) · [Review](https://lists.openwall.net/linux-
kernel/2026/11/05/1763) |
| 4.2 Review coverage | `b4 dig -w` identified Brauner, Alexander Viro,
Kara, and the `linux-fsdevel`, `linux-api`, and `linux-kernel` lists
among the original participants. Kara supplied the `Reviewed-by`.
[Maintainer reply and recipients](https://lists.openwall.net/linux-
kernel/2026/11/05/3539) |
| 4.3 Bug report | The commit link leads to the patch itself. The
submission describes the false-zero case. The thread gives no
independent reporter, affected-user count, or test result. I verified
the observable failure separately. |
| 4.4 Series | `b4` found a single patch, and Brauner identified it as
`[1/1]`. The subsequent VFS pull request also describes the 4 GiB
failure. [Maintainer reply](https://lists.openwall.net/linux-
kernel/2026/11/05/3539) · [VFS pull request](https://lore.kernel.org/all
/20261110-vfs-7.4-rc3.fixes-a971ed79be85@brauner/) |
| 4.5 Stable discussion | I found no stable-specific rationale or
objection for this change. The October–November stable-archive search
returned five subjects mentioning FIONREAD, all concerning a different
sockmap issue. This finding is limited to the searches performed. |

## Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Function | `do_vfs_ioctl()` is the only modified function. |
| 5.2 Callers | The native `ioctl` syscall calls it after descriptor
validation and the security hook. The `CONFIG_COMPAT` ioctl default path
calls it after its corresponding checks and pointer conversion. [Native
call](/home/sasha/linux-cve/fs/ioctl.c:583) · [Compat
call](/home/sasha/linux-cve/fs/ioctl.c:638) |
| 5.3 Callees | The affected branch reads the inode size through
`i_size_read()`, subtracts the file’s `loff_t` position, and writes
through `int __user *` with `put_user()`. Nonregular files and inodes
marked `S_ANON_INODE` take the existing `vfs_ioctl()` branch. [Dispatch
and output](/home/sasha/linux-cve/fs/ioctl.c:549) |
| 5.4 Reachability | A process with an accessible regular-file
descriptor can reach the calculation through an ordinary FIONREAD ioctl.
I exercised this path as effective UID 1000. |
| 5.5 Similar patterns | A search under `fs/` found this exact
subtraction only in `fs/ioctl.c`. The pipe FIONREAD handler sums queued
pipe-buffer lengths. It uses a separate calculation. [Pipe
handler](/home/sasha/linux-cve/fs/pipe.c:700) |

## Phase 6 — Local-tree applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe --exact-match HEAD` returned `v7.3.6`,
commit `1a0388846138`. Its FIONREAD branch writes the unbounded
subtraction to the caller’s `int`. [Local faulty
line](/home/sasha/linux-cve/fs/ioctl.c:553) |
| 6.2 Backport difficulty | Clean application. `HEAD:fs/ioctl.c` and the
upstream parent’s file have identical blob ID `1c152c2b1b67d`. `git
apply --check` passed. The patched translation unit compiled with the
checkout’s x86-64 headers and kernel compiler flags. |
| 6.3 Equivalent fix | The local FIONREAD history shows the earlier
dispatch fix. Direct inspection confirms the narrowing remains in the
current handler. |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **CORE**. `fs/ioctl.o` is built into the VFS. The
affected operation is specifically a byte-count query on ordinary
regular files. [VFS build list](/home/sasha/linux-cve/fs/Makefile:10) |
| 7.2 Activity | The latest 20 local `fs/` history entries show active
maintenance. File-specific history and the matching parent blob
establish that intervening work poses no application conflict here. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Programs using FIONREAD on ordinary regular files.
The relevant condition is the distance between the current position and
EOF, so file size alone does not determine exposure. |
| 8.2 Trigger | The difference falls outside `INT_MIN` through
`INT_MAX`. The result is deterministic for a fixed size and position.
The unprivileged host test exercised both sides of the range. Workload
prevalence is unverified. |
| 8.3 Severity | **MEDIUM**, a demonstrably wrong userspace result. On a
4 GiB file at offset zero, the ioctl succeeded and wrote `0`. An
immediate read returned the byte `B`. This assessment rests on the false
count itself. |
| 8.4 Trade-off | **Clear correctness benefit, low regression risk.**
Saturation keeps a large positive count positive and a far-past-EOF
count negative. Every representable count keeps its exact value. The
only identified compatibility concern is software relying on the old
wraparound. |

The host syscall ran on `7.3.4+deb14-amd64`. The patched column comes
from a separate executable test of the candidate expression with the
checkout’s actual `i_size_read()` and `clamp_t` definitions.

| Bytes to EOF | Host ioctl output | Patched expression |
|---:|---:|---:|
| 4,294,967,296 | 0 | 2,147,483,647 |
| 2,147,483,648 | −2,147,483,648 | 2,147,483,647 |
| 0 | 0 | 0 |
| −1 | −1 | −1 |
| −2,147,483,649 | 2,147,483,647 | −2,147,483,648 |

## Phase 9 — Final synthesis

**9.1 Record:** The case for backporting rests on a directly observed
false count, the identical faulty source in v7.3.6, a reviewed single-
function fix, clean application, compilation, and passing boundary
tests. The compatibility consideration is the change to previously
wrapped results. I did not boot a patched v7.3.6 kernel or run a compat
binary. The number of affected applications and the exact pre-Git origin
remain unverified.

**9.2 Record:** Assessment against the local [stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | VFS review, successful
x86-64 compilation, and 12 passing boundary cases using the candidate
expression. |
| Fixes a real user-visible bug | **PASS** | Successful ioctl reported
zero immediately before a successful read. |
| Important issue | **PASS** | False emptiness is a material correctness
failure in an existing userspace interface. The local rules explicitly
admit this class of practical problem. |
| Small and contained | **PASS** | One include and one expression, 3
insertions and 2 deletions in one file. |
| No new feature or API | **PASS** | Existing command, argument, and
signed `int` output. |
| Applies to the local tree | **PASS** | Identical starting blob,
successful application check, and successful compilation. |

**9.3 Record:** No exception category is needed. This qualifies as a
direct bug fix.

**9.4 Record:** Recommend backporting the upstream commit as written to
v7.3.6.

## Verification

- **Phase 1.** Located the commit by a path-limited subject search and
  read its full message. Verified the author, four trailers, stated
  failure, and past-EOF requirement.
- **Phase 2.** Inspected `git show --numstat -p`, the local file and
  offset types, the clamp definition, integer limits, and x86
  `put_user()` conversion. Confirmed two hunks and the precise narrowing
  point.
- **Phase 3.** Ran line-limited blame, inspected the dispatch commit and
  initial Git snapshot, checked ancestry, and searched path-limited
  file, function, and author histories. An initial bad revision argument
  was corrected using the import hash from the file history. Checked
  reviewer roles against `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c`, then its revision, recipient, and mbox
  modes. The installed version required separate `-a` and `-w` calls.
  Read all three messages and the VFS pull request. Direct archive pages
  returned access errors. The mbox, public mail mirror, and broader
  archive queries supplied the discussion and stable-search results.
- **Phase 5.** Semcode was unavailable. Searched the checkout for
  callers, the exact subtraction, and sibling handlers. Read both
  syscall entry points, the file-type guard, `i_size_read()`, and the
  pipe handler.
- **Phase 6.** Verified the exact tag, Makefile version, blob
  identities, local history, clean patch application, and compilation of
  the complete patched `fs/ioctl.c` in a temporary directory. Verified
  the checkout’s file still matched `HEAD`.
- **Phase 7.** Checked `fs/Makefile`, the VFS maintainer entry, and 20
  path-limited `fs/` history entries.
- **Phase 8.** Ran ten unprivileged host ioctl boundary cases,
  independently checked the false-zero result against an actual read,
  and ran 12 patched-expression cases covering both signed limits, in-
  range values, and extreme file offsets. All assertions passed.
- **Phase 9.** Read the checkout’s stable rules and confirmed mainline
  ancestry of the candidate. The verdict uses the local source, observed
  behavior, and scoped tests. Full patched-kernel runtime testing and
  application prevalence remain unverified.

**YES**

 fs/ioctl.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/ioctl.c b/fs/ioctl.c
index 1c152c2b1b67d..ecc2a4cfe6100 100644
--- a/fs/ioctl.c
+++ b/fs/ioctl.c
@@ -7,6 +7,7 @@
 
 #include <linux/syscalls.h>
 #include <linux/mm.h>
+#include <linux/minmax.h>
 #include <linux/capability.h>
 #include <linux/compat.h>
 #include <linux/file.h>
@@ -550,8 +551,8 @@ static int do_vfs_ioctl(struct file *filp, unsigned int fd,
 		if (!S_ISREG(inode->i_mode) || IS_ANON_FILE(inode))
 			return vfs_ioctl(filp, cmd, arg);
 
-		return put_user(i_size_read(inode) - filp->f_pos,
-				(int __user *)argp);
+		return put_user(clamp_t(loff_t, i_size_read(inode) - filp->f_pos,
+					INT_MIN, INT_MAX), (int __user *)argp);
 
 	case FS_IOC_GETFLAGS:
 		return ioctl_getflags(filp, argp);
-- 
2.53.0

