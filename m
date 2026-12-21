Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873304;
	b=gorLhf1AFZ0Ej2Y25dmRokqo81ZgZKdoGKil0HNvkrjbR5uQIalILzzf+d7CvVQPSv7T
	 MJw0ywJFVuq1TdUAZ2KioYFDQfTuT9TajfvlKtkzUO8vxy6vac5V8ZvNi9NEOGp38k4ul
	 xo8fg9U6gTi6S6/70TaoGoq9a8qU8EzPk30WulBgp5ghKfOOpK3AoAJ3uwW1Cyd5jG3kK
	 qsnAju8Y+iK9XftR9hcf29LQf4K8Z6PqEdvfPIQDToe0QCPs3YQIc9RSauwU8wislVEwb
	 /erloDXJunryFYPw5IPraVEWz6R86bhwN6zvIoL6mOlt2YnjGRwhpWbORQ0ScC6O4jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873304;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=+PuYd0R0UYMyVp96HCz0KRTTM+LLaVdAJNmrB4YYnAQ=;
	b=FaWsWiPP9mMuELkbrrRLcuc2jyxiCGxjBPqpAQmmjNEt7TXBeICmXaHGbedgjRU6wmhr
	 16jP5T+uPlqRldwg07vbWC7T1vVUI8+IRKCWMtYF0HstYtYheLM8OzjNwwkbTpIZDU9Pp
	 /sDgGsQ9CDKk1iJjQxjD8bNB660cA48BgTqNKheIAqrvKON6N8l6VG057MkiQQYYNdaz9
	 XZCJASnrlpZaUQN3S8wHOhZkrNPg/DUvHAGtz3ZgvadZyBFQr6U8g/l9q3rAp8N6zuGjb
	 AY8U+0v7bvt/Enk8QL2T4uEVcV0TnrQB2YNc4fsen1xmHotCVFXjbczDCERAaUxDuyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cfCXi249;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38FCF606CBB6;
	Mon, 21 Dec 2026 17:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cfCXi249
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED4971F000DB;
	Mon, 21 Dec 2026 17:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873304;
	bh=+PuYd0R0UYMyVp96HCz0KRTTM+LLaVdAJNmrB4YYnAQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cfCXi2491hKENMoEE5zy30v2X8HQuaeNeux+X2RjtSSd3BxC855b+7Ao5TW5+SOL1
	 PFdt2YrURCMjfQ9KU3QzD2XAXhONwUpOFjFbTQswFd7DQa+QiPgzaweu13a9eDnnt+
	 5ir7QQUeKqKrITngOtlj8fg5d7bqH+wMX8M6zCCnPf9MahGj7FxF8yfbIS/A7ea/ag
	 7VCNLubyTrsBXo8Q+DpyBak3C/kHzIQjRucJvu2J/6J37ETl9LcgWWQq8+DJt6ziLz
	 aYo6tbKdvX4kgOvQFnxx230reA3Dt52+Qwblh1IzoNe2jdygyKaOrQbegzIRzP+sfn
	 jJHmtPBL09LYQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Haobin Wu <853555@gmail.com>,
	Christian Schoenebeck <linux_oss@crudebyte.com>,
	Dominique Martinet <asmadeus@codewreck.org>,
	Sasha Levin <sashal@kernel.org>,
	ericvh@gmail.com,
	lucho@ionkov.net,
	v9fs-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] 9p: skip over-long directory entry names for legacy 9p2000 too
Date: Mon, 21 Dec 2026 11:49:33 -0500
Message-ID: <20261221171316.1184659-58-sashal@kernel.org>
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

From: Haobin Wu <853555@gmail.com>

[ Upstream commit 55d6732b8015705a657d96fc5bd37fbed349624a ]

The legacy 9p2000 and 9p2000.u readdir path, v9fs_dir_readdir(), parses
each entry with p9stat_read() and, unlike the 9p2000.L path, never had
a 256-byte name limit: a name of any length up to the wire maximum was
handed to dir_emit(). getdents64() therefore returned names longer than
NAME_MAX that no later syscall can use, and failed with -EIO for names
of PATH_MAX bytes or more.

Apply the same NAME_MAX check as the previous patch does for
v9fs_dir_readdir_dotl(), so both protocol variants behave the same.

Note that this is a behaviour change for 9p2000 and 9p2000.u,
Name length 256..4095:
  - before: listed, but unusable (ENAMETOOLONG)
  - now: entry skipped, fetch continues
Name length >=4096:
  - before: aborts the entire fetch (similar to 9p2000.L side)
  - now: entry skipped, fetch continues

Suggested-by: Christian Schoenebeck <linux_oss@crudebyte.com>
Link: https://lore.kernel.org/all/3910569.MHq7AAxBmi@weasel/
Signed-off-by: Haobin Wu <853555@gmail.com>
Message-ID: <20260918024851.51229-4-853555@gmail.com>
Signed-off-by: Dominique Martinet <asmadeus@codewreck.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `55d6732b8015` to the checked-out Linux v7.3.6 tree
(`1a0388846138e`).** On a legacy 9p mount, one directory entry with a
name of 4096 bytes or more can keep `getdents64()` from reaching valid
entries that follow it. The patch fixes that failure, applies cleanly on
its own, and passed a focused iterator test. The compatibility cost is
that names of 256–4095 bytes disappear from listings even though
applications could previously see their spelling. The local 9p lookup
path already rejects those names. [Legacy iterator](/home/sasha/linux-
cve/fs/9p/vfs_dir.c:127) · [9p lookup](/home/sasha/linux-
cve/fs/9p/vfs_inode.c:729) · [VFS name validation](/home/sasha/linux-
cve/fs/readdir.c:155)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `9p`, action `skip`. The subject proposes
  skipping overlong names during legacy directory enumeration.
- **1.2 Record:** The complete trailers are `Suggested-by: Christian
  Schoenebeck <linux_oss@crudebyte.com>`, `Link:
  https://lore.kernel.org/all/3910569.MHq7AAxBmi@weasel/`, `Signed-off-
  by: Haobin Wu <853555@gmail.com>`, `Message-ID:
  <20260918024851.51229-4-853555@gmail.com>`, and `Signed-off-by:
  Dominique Martinet <asmadeus@codewreck.org>`. There is no `Fixes`,
  `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc`
  trailer on this commit.
- **1.3 Record:** The author identifies two symptoms. A 256–4095-byte
  name can be listed but fails subsequent 9p lookup with `ENAMETOOLONG`.
  A name of at least 4096 bytes can stop enumeration with `EIO`. The
  body identifies the affected protocol variants, 9P2000 and 9P2000.u,
  and gives no kernel release, stack trace, or legacy runtime report.
- **1.4 Record:** This is an explicit correctness fix. Its standalone
  benefit is that callers can enumerate valid entries after an overlong
  one. Matching the `.L` policy is a secondary effect. [Candidate commit
  ](https://github.com/martinetd/linux/commit/55d6732b8015705a657d96fc5b
  d37fbed349624a)

### Phase 2 — Diff

- **2.1 Record:** `fs/9p/vfs_dir.c`, **12 additions and 3 deletions**,
  all in `v9fs_dir_readdir()`. One file, one function, three diff hunks.
- **2.2 Record:** The first hunk removes the function-wide `over`
  variable. The second initializes `over = false` for each record and
  declares `namelen`. The third measures the decoded name once, logs and
  skips it above `NAME_MAX`, and calls `dir_emit()` for names within the
  limit. Both branches reach `p9stat_free()`. A skipped entry advances
  `rdir->head`, `ctx->pos`, and `rdir->offset`. If the actor declines a
  valid entry, the function returns before advancing, so the caller can
  retry it.
- **2.3 Record:** The bug is a mismatch between enumeration and lookup
  limits. On v7.3.6, `filldir64()` rejects a name of at least
  `PATH_MAX`, and the legacy iterator leaves its position on that
  record. If earlier records were copied, `getdents64()` can first
  return a positive byte count. The next call at the same position then
  returns `EIO`. This explains how later entries become inaccessible
  through sequential enumeration. [VFS actor and syscall return
  handling](/home/sasha/linux-cve/fs/readdir.c:346)
- **2.4 Record:** The strict `>` comparison preserves a 255-byte name.
  The decoded stat is freed once, and the existing byte-offset and
  buffer-full rules still apply. The regression risk is observable and
  confined to enumeration: software that used listings to discover the
  spelling of otherwise inaccessible names will lose that information.

### Phase 3 — Git history

- **3.1 Record:** `git blame` attributes the current unchecked
  `dir_emit()` call to `8f29843a5187`, the v3.11 readdir conversion. Its
  predecessor already passed the full length to `filldir()`. I traced
  that behavior to `e69e7fe5b0c8` in v2.6.14. The 9p lookup limit
  arrived in `11e9b49b7fa0` in v2.6.34. The VFS `len >= PATH_MAX`
  rejection arrived in `2c6b7bcd7472` in v5.5. These are distinct points
  in the history of the two symptoms.
- **3.2 Record:** No `Fixes:` target was supplied. The introduction
  points above were verified independently from diffs and release-tag
  ancestry.
- **3.3 Record:** Recent local changes include `e661e17ddbed`, which
  invalidates the readdir buffer on seek, and `b4d71bea1445`, which
  changes buffer allocation. Both leave the unchecked legacy emission in
  place. The candidate was submitted as patch 3 of 3.
- **3.4 Record:** Haobin Wu authored all three series commits. The path-
  limited author search found no earlier matching commit on local
  `HEAD`. `MAINTAINERS` lists Dominique Martinet as a 9p maintainer and
  Christian Schoenebeck as a reviewer. [9p maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:152)
- **3.5 Record:** The preceding commits, `8bb0279930cc` and
  `edd807dc2031`, change `.L` directory-entry decoding and filtering.
  Neither is an ancestor of local `HEAD`. The legacy patch uses the
  existing `p9_wstat` and `p9stat_read()` interface. Its independent
  application and compilation confirm that neither sibling is a
  prerequisite.

### Phase 4 — Mailing list and reports

- **4.1 Record:** `b4 dig` identified v3 patch 3/3. Its patch-ID search
  encountered an archive error, then the author-and-subject search found
  the submission. `b4 dig -a` found v2 and v3. The v3 cover letter also
  identifies v1 and says the legacy patch first appeared in v3. A newer-
  revision check found no later submission. Schoenebeck raised the
  specific compatibility question of using `PATH_MAX` for legacy mounts.
  Martinet retained `NAME_MAX`, reported that `stat` failed on the long
  names he tried, and adopted the per-record initialization of `over`.
  The recorded exchange contains neither a formal NAK nor a stable
  nomination. [Original submission](https://lore.kernel.org/all/20260918
  024851.51229-4-853555@gmail.com/) · [Reviewer’s
  concern](https://lkml.iu.edu/2609.2/07825.html) · [Maintainer’s
  reply](https://lkml.iu.edu/2609.2/16369.html)
- **4.2 Record:** `b4 dig -w` confirmed that all three listed
  maintainers, Schoenebeck, and the `v9fs`, `linux-fsdevel`, `netdev`,
  and `linux-kernel` lists were included. Schoenebeck reviewed the
  cutoff in discussion. His formal `Reviewed-by` trailers appear on
  patches 1 and 2.
- **4.3 Record:** The candidate’s `Link:` leads to Schoenebeck’s
  suggestion to cover legacy 9p. The related WSL report documents one
  reporter seeing an incomplete directory listing and `getdents64()`
  returning `EIO` on a **257-byte** name. That report concerns the
  fixed-size `.L` decoder addressed by patch 1. It does not establish a
  legacy `EIO` at 257 bytes. Legacy incidence remains unknown. [Original
  suggestion](https://lore.kernel.org/all/3910569.MHq7AAxBmi@weasel/) ·
  [WSL report and syscall
  trace](https://github.com/microsoft/WSL/issues/41192)
- **4.4 Record:** The cover letter explicitly separates the legacy
  behavior change. Patch 1 removes the `.L` fixed-buffer copy, patch 2
  filters `.L` names, and patch 3 filters legacy names. [Series cover le
  tter](https://lkml.rescloud.iu.edu/hypermail/linux/kernel/2609.2/06485
  .html)
- **4.5 Record:** Stable-list searches by subject and commit ID did not
  establish a separate technical objection or nomination. The direct
  stable archive returned HTTP 403, and mirror searches were
  inconclusive. The absence of stable-specific discussion is
  **unverified** and carries no weight in the verdict.

### Phase 5 — Code semantics

- **5.1 Record:** `v9fs_dir_readdir()` is the sole modified function. I
  used source inspection and `git grep` because semcode was unavailable.
- **5.2 Record:** Its sole registration is
  `v9fs_dir_operations.iterate_shared`. `v9fs_init_inode()` selects that
  operations table for a directory on a non-`.L` session. The VFS
  invokes it in the directory reader’s process context. [Operations
  registration](/home/sasha/linux-cve/fs/9p/vfs_dir.c:251) · [Protocol
  dispatch](/home/sasha/linux-cve/fs/9p/vfs_inode.c:313)
- **5.3 Record:** `p9_client_read()` fills the directory buffer.
  `p9stat_read()` decodes the record and returns the bytes consumed. Its
  string decoder reads a 16-bit length, allocates `len + 1`, and appends
  a NUL. Thus `strlen(st.name)` can exceed both local thresholds for a
  record that fits the negotiated transfer. `dir_emit()` calls the
  actor, and `p9stat_free()` releases the decoded strings. [String
  decoder](/home/sasha/linux-cve/net/9p/protocol.c:304) · [Stat
  decoder](/home/sasha/linux-cve/net/9p/protocol.c:719) · [Actor
  dispatch](/home/sasha/linux-cve/include/linux/fs.h:3606)
- **5.4 Record:** The relevant chain is `getdents64()` → `iterate_dir()`
  → `v9fs_dir_readdir()` → `dir_emit()` → `filldir64()` →
  `verify_dirent_name()`. A process with read access to an existing
  mount can reach it through an ordinary directory read. `iterate_dir()`
  copies `ctx->pos` back to the file position, which accounts for the
  repeatable failure on the same entry. [Directory dispatch and position
  handling](/home/sasha/linux-cve/fs/readdir.c:87)
- **5.5 Record:** The sibling `.L` iterator uses `p9dirent_read()`,
  whose local implementation copies into `d_name[256]` and can fail
  earlier. The closest matching local policy is `v9fs_vfs_lookup()`
  itself, which explicitly rejects components above `NAME_MAX`. [Sibling
  decoder](/home/sasha/linux-cve/net/9p/protocol.c:768) · [Lookup
  limit](/home/sasha/linux-cve/fs/9p/vfs_inode.c:729)

### Phase 6 — Local-tree applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`; the Makefile
  reports `7.3.6`. The actual checkout contains the unconditional
  `dir_emit(ctx, st.name, strlen(st.name), …)` and both relevant VFS
  thresholds. [Local emission](/home/sasha/linux-
  cve/fs/9p/vfs_dir.c:135) · [Limit definitions](/home/sasha/linux-
  cve/include/uapi/linux/limits.h:12)
- **6.2 Record:** The candidate passed `git apply --check` against the
  working tree and index. I also applied it with zero fuzz to a
  temporary copy of the `HEAD` file and compiled `vfs_dir.o` with the
  checkout’s configured x86-64 kernel build. No backport adjustment was
  needed.
- **6.3 Record:** The path-limited name-length history search led back
  to the lookup fix. Inspection of the current iterator confirmed that
  no equivalent legacy enumeration fix is present.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT, filesystem-specific.** The change is in
  the 9p filesystem client. Its scope is directory enumeration on legacy
  protocol mounts. [9p configuration](/home/sasha/linux-
  cve/fs/9p/Kconfig:2)
- **7.2 Record:** The last 20 commits under `fs/9p` and `net/9p` show
  active maintenance, including inode, Xen, and USB transport fixes. The
  separate history of `vfs_dir.c` shows that the unchecked name emission
  predates this recent work.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users are readers of 9P2000 or 9P2000.u
  directories. The local configuration enables both `CONFIG_9P_FS` and
  `CONFIG_NET_9P`.
- **8.2 Record:** The trigger is a server-supplied, decodable directory
  record with an overlong name. An unprivileged reader can encounter it
  on an accessible mount. The result depends on the name length and
  record order. Production frequency on legacy mounts is unverified.
- **8.3 Record:** **MEDIUM severity.** At 4096 bytes and above, ordinary
  sequential enumeration cannot reach later valid entries. For 256–4095
  bytes, callers can receive names that fail 9p lookup. The demonstrated
  harm is incomplete or unusable directory output.
- **8.4 Record:** The benefit is substantial for an affected directory,
  and implementation risk is low. The compatibility cost is concentrated
  in the 256–4095-byte range. I give greater weight to recovering later
  valid entries because the position failure is demonstrable and lookup
  already enforces the same 255-byte boundary.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes the local failure
  path, successful boundary and retry tests, clean standalone
  application, successful object compilation, and the maintainer’s
  consideration of the compatibility issue. Evidence against is the loss
  of visibility for previously listed names. Unresolved items are legacy
  field incidence, end-to-end testing on a mounted legacy server, and
  independent stable-list feedback.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable-kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Patched object compiled.
Isolated execution of the actual iterator tested boundaries, offset
advancement, retry, EOF, and balanced frees. |
| Fixes a real user-visible bug | PASS | The old iterator repeatedly
stops on the same record and cannot enumerate a following valid entry. |
| Important issue | PASS | A single record can prevent completion of a
directory listing. This is a functional filesystem failure of medium
severity. |
| Small and contained | PASS | One function, one file, +12/−3. |
| No new feature or API | PASS | The change filters records within the
existing iterator and preserves its interface. |
| Applies to this tree | PASS | Working-tree and index checks, zero-fuzz
application, and object build succeeded. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  filesystem correctness fix.
- **9.4 Record:** Backport the candidate as submitted to v7.3.6. The
  other two series commits are unnecessary for this legacy fix.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked repository root, `HEAD`, `git describe HEAD`, and Makefile
version. Located the candidate by subject with a path-limited history
search and read its full Git message and trailers. The matching project
directory had no `memory/` index. |
| 2 | Read the complete patch, `--numstat`, and the local iterator
around all three hunks. `git diff --check` passed. Traced the free,
early return, and three position updates. |
| 3 | Blamed the emission, lookup check, and VFS validation lines. Read
the introducing and conversion diffs and checked ancestry against
release tags. Examined the last 20 file commits, author history,
function-name history, series parents, and their ancestry against
`HEAD`. |
| 4 | Ran `b4 dig`, `-a`, `-w`, and `-m`. Retried the initial HTTP 503
and retrieved the eight-message v3 thread. Read the linked v2
suggestion, cover letter, reviewer and maintainer replies, and WSL
issue. `b4 mbox -c` reported no newer revision. Direct web fetches and
stable-list searches had archive errors; the original review thread was
recovered through `b4`. |
| 5 | Used `git grep`, `rg`, and direct reads of the VFS, inode
operations, 9p iterator, and protocol decoder. Confirmed the caller
registration, protocol choice, decoder ownership, length checks, syscall
return semantics, and separate `.L` path. |
| 6 | Checked the target file against `HEAD`, searched local history for
related name fixes, dry-applied the candidate against the working tree
and index, applied it to a temporary copy, and compiled the patched
x86-64 object. |
| 7 | Read `MAINTAINERS`, 9p Kconfig, local `.config`, and the last 20
subsystem commits. Confirmed maintainer roles, configuration, and recent
activity. |
| 8 | Ran the original and patched iterator bodies with the checkout’s
actual `verify_dirent_name()` and mocked record input and actor. The
original emitted lengths 255, 256, and 4095, then stopped twice at 4096
at the same position. The patch emitted 255, consumed all three
oversized entries, retried a following valid entry after the actor
stopped, and reached EOF on an all-skipped buffer. Mocked allocations
and frees balanced. This was an isolated test; no mounted-server run was
performed. |
| 9 | Read the checkout’s stable rules and confirmed the candidate is in
upstream history. Weighed the verified enumeration failure against the
compatibility concern documented in review. |

**YES**

 fs/9p/vfs_dir.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/fs/9p/vfs_dir.c b/fs/9p/vfs_dir.c
index 733ec42258bc6..d7a8d23db8cd4 100644
--- a/fs/9p/vfs_dir.c
+++ b/fs/9p/vfs_dir.c
@@ -85,7 +85,6 @@ static struct p9_rdir *v9fs_alloc_rdir_buf(struct file *filp, int buflen)
 
 static int v9fs_dir_readdir(struct file *file, struct dir_context *ctx)
 {
-	bool over;
 	struct p9_wstat st;
 	int err = 0;
 	struct p9_fid *fid;
@@ -125,6 +124,9 @@ static int v9fs_dir_readdir(struct file *file, struct dir_context *ctx)
 			rdir->offset = ctx->pos;
 		}
 		while (rdir->head < rdir->tail) {
+			bool over = false;
+			size_t namelen;
+
 			err = p9stat_read(fid->clnt, rdir->buf + rdir->head,
 					  rdir->tail - rdir->head, &st);
 			if (err <= 0) {
@@ -132,8 +134,15 @@ static int v9fs_dir_readdir(struct file *file, struct dir_context *ctx)
 				return -EIO;
 			}
 
-			over = !dir_emit(ctx, st.name, strlen(st.name),
-					QID2INO(&st.qid), dt_type(&st));
+			namelen = strlen(st.name);
+			if (namelen > NAME_MAX) {
+				p9_debug(P9_DEBUG_ERROR,
+					 "skip dentry: name length %zu > NAME_MAX\n",
+					 namelen);
+			} else {
+				over = !dir_emit(ctx, st.name, namelen,
+						 QID2INO(&st.qid), dt_type(&st));
+			}
 			p9stat_free(&st);
 			if (over)
 				return 0;
-- 
2.53.0

