Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873895;
	b=P1jUJBwj2JN/gkHv1paPOF47r2K2gzZKF0YESdJu0PJ0nAla0ryf4FEnupsP+y7vmlOU
	 mUMdkB3B8N/jajlPD8AA5QvzYqs7JRtRcmU4c8lVeD6ad0pvAI3UO+tjNc51Hd6vQqDWn
	 7xTlUgsHkd+pDRcrJfbcZlfCEVPz+fNEZLlZ0/Xzoq+ly4/pFk8MZ+CidkJCnpscrX5Ee
	 Dm+ozedsVr6G05Srh4WoBsgltBNwCqjfIRL8s1icoTu7VsZp7j/L4R8TtXE/i2v2BV6We
	 WyjCfJd7JD7XrIFXIFWKfR7xHFCiWZl+4PN65QBPrZ5qp7t/aY2C9kgAEBs72aJYX9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873895;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=dzCpqcClL+1Id3de5oijkXxLd8L77uPDwlxt2Xj5W9Y=;
	b=jHrJkrNavh53SSpjm20h1D8ZX0exy6WZyCU6eoPpyzbha1FS1nTDgBevRbAn1Qbj8sK0
	 mPUW6r54p7Pl/LyYto6NJkMwbIW/HYyxBv8dw4bFeH/FaRtkspOEieg4Od4ljhvkrJsEU
	 k2j4FCpHNo6DtBDEXSj6hxPFHgub7zXOMU8okco82njTQIJYHGQ/idW11E09D4tT7+zI3
	 O2al++wUQ95BpBB4JAq29VxeK4xlHFhJeAR1+eL9Cbt+dpa1OwsVyvHljFh1naNzhBwzQ
	 uiaVRO188l9WD1/+E2C6RYOe5E8i1e0ZtcsSE55a/pDeTKU5un8Mp40prI3CSxA09aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B75+ZdD0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B9D60C9817;
	Mon, 21 Dec 2026 17:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B75+ZdD0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3F611F000DA;
	Mon, 21 Dec 2026 17:24:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873895;
	bh=dzCpqcClL+1Id3de5oijkXxLd8L77uPDwlxt2Xj5W9Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B75+ZdD0V5tfEeogoXiKTOTFMGpdWCY7tgmybusElsIUvKVaOhlHqvN+lBao/FWar
	 JlImciOGom3Zo31EwP2qIkjnlyGny93ps5BY7w6FhrR4wNpMRuHdFafYIzwLeYTQdP
	 ksqj77xopHrQ0VoyQ4RZjNN3LIoSvekZtPDjCUQhPd+cFGY1fPd3oZyLNrMNxpOAVD
	 NazNWDh0ZQrUR0YHWZ5iMwW9Se6q9rJiKAZePMdcbXali5ukJa7fJZbj8ofXhp8ADU
	 36sop5aTgoy39ze0jvQuEG7S6mb+78Yos1Oa16xn68WzkO1s/F+cFksy2xUvnuOg4c
	 cBkn6guAT1MwQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Xiang Mei <xmei5@asu.edu>,
	Joanne Koong <joannelkoong@gmail.com>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	miklos@szeredi.hu,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] fuse: return -E2BIG for an oversized SETXATTR over io-uring
Date: Mon, 21 Dec 2026 11:54:53 -0500
Message-ID: <20261221171316.1184659-378-sashal@kernel.org>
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

From: Xiang Mei <xmei5@asu.edu>

[ Upstream commit ab38882862f7ca0fec35b1c85a48fb51b0ae9c65 ]

fuse_dev_do_read() returns -E2BIG when a SETXATTR does not fit the
server's buffer, since the value may legitimately be that large.  The
io-uring transport fails the copy with -EIO instead.  Map it so both
transports agree.

Assisted-by: Claude:claude-opus-4-8
Reviewed-by: Joanne Koong <joannelkoong@gmail.com>
Signed-off-by: Xiang Mei <xmei5@asu.edu>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `ab38882862f7` to the checked-out **Linux
v7.3.6** tree. A caller setting an extended attribute can receive `EIO`
solely because the FUSE io-uring payload buffer is too small. The
conventional FUSE transport reports `E2BIG` for that condition. The
patch corrects the caller-visible error, its prerequisite is present,
and it applies without adjustment. The companion fix already handles the
panic.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `fuse`, action `return`. The stated intent is to
return `-E2BIG` for an oversized SETXATTR sent over io-uring. |
| 1.2 | `Assisted-by: Claude:claude-opus-4-8` · `Reviewed-by: Joanne
Koong <joannelkoong@gmail.com>` · `Signed-off-by: Xiang Mei
<xmei5@asu.edu>` · `Signed-off-by: Miklos Szeredi
<mszeredi@redhat.com>`. These are all the candidate’s trailers. |
| 1.3 | The body identifies two transports reporting different errors
when the server buffer cannot hold a SETXATTR request. It gives no
affected version, crash trace, or separate bug report. |
| 1.4 | This is an explicit correctness fix. The error travels back to
the application that called `setxattr()`. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One hunk in `fs/fuse/dev_uring.c`, inside
`fuse_uring_args_to_ring()`. Six insertions, zero deletions. Four lines
explain the change and two implement it. |
| 2.2 | Previously the function returned the payload-copy error directly
after `fuse_copy_finish()`. The patch translates `-EIO` to `-E2BIG` when
the opcode is `FUSE_SETXATTR`. The check runs only after a payload-copy
failure. |
| 2.3 | The bug is incorrect error propagation. SETXATTR supplies the
attribute name and value as ordinary input arguments. When they exhaust
the destination iterator, `fuse_copy_fill()` receives zero bytes and
returns `-EIO`. The ring uses an iterator here and does not configure
pipe buffers. [SETXATTR arguments](/home/sasha/linux-
cve/fs/fuse/xattr.c:28) · [Copy error](/home/sasha/linux-
cve/fs/fuse/dev.c:1064) |
| 2.4 | The opcode, error value, and location of the check bound the
regression risk. Header-copy and setup errors return at their own sites.
The change adds no allocation, locking, or buffer arithmetic. [Target
function](/home/sasha/linux-cve/fs/fuse/dev_uring.c:847) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame traces the ring’s direct `return err` to `c090c8abae4b`,
present by v6.14-rc1. The **specific `-EIO` on exhaustion** came from
`10a58bf0107a`, first present in this stable series at v7.3.2. The
conventional transport’s `-E2BIG` handling traces to `1d3d752b471d` in
2006. |
| 3.2 | The candidate has no `Fixes:` trailer. Blame and the parent diff
independently identify the relevant changes. |
| 3.3 | The upstream parent, `c1338aae7b40`, changed the empty-iterator
`BUG_ON` into a return of `-EIO`. Other file history includes copy
cleanup, buffer pools, and zero-copy support. The candidate is patch 2
of a two-patch series. |
| 3.4 | Xiang Mei also authored the companion fix and `fd10f40af314`, a
FUSE io-uring header-copy change. `MAINTAINERS` lists reviewer Joanne
Koong and Bernd Schubert for FUSE io-uring, and Miklos Szeredi for FUSE
core. [Maintainer entries](/home/sasha/linux-cve/MAINTAINERS:10758) |
| 3.5 | The functional prerequisite is an exhaustion error that the
candidate can translate. Local commit `10a58bf0107a` supplies it and is
an ancestor of HEAD. This tree can take the candidate on its own. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the upstream patch ID to v8 2/2. The separate
errno patch first appeared in v7. Koong reviewed it and suggested
explaining why `-EIO` identifies a short payload here. V8 added that
comment and retained the same two executable lines. Mei reported testing
v7. Miklos Szeredi confirmed application of the v8 series upstream. [V7
review](https://lore.kernel.org/fuse-devel/CAJnrk1b=WoRPqKLEex-
WuTVxjjw95Aj77Azwzv=BeR9VTu4PSA@mail.gmail.com/) · [Author’s test
report](https://lore.kernel.org/fuse-devel/CAPpSM+TySLViMxRPcN2zjXhcdTou
wuYYYiQzqqLQEC-W4YZnjw@mail.gmail.com/) · [V8
thread](https://lore.kernel.org/fuse-
devel/20260910235110.3922068-2-xmei5@asu.edu/T/) |
| 4.2 | `b4 dig -w` confirmed that both FUSE io-uring maintainers, the
FUSE core maintainer, `fuse-devel`, and the stable list received the
submission. Koong supplied the recorded review. |
| 4.3 | The candidate has no `Reported-by:` or `Link:` trailer. The
companion patch credits Weiming Shi and records a crash on the earlier
exhaustion path. That report establishes that the path was reached. I
found no separate field report or affected-user count for the errno
mismatch. [Companion submission](https://lore.kernel.org/fuse-
devel/20260910235110.3922068-1-xmei5@asu.edu/) |
| 4.4 | In v6 review, Koong identified a zero-copy read regression in
the proposed bounds check and recommended separating the panic fix from
the SETXATTR errno correction. The final series follows that advice. The
candidate contains no bounds check on reads. [V6
review](https://lore.kernel.org/fuse-devel/CAJnrk1aXL9QuW+USSbx2La9qgNYU
8jybqqpoSSRo6wEAAZqxAw@mail.gmail.com/) |
| 4.5 | The stable-archive subject search returned the v7 submission,
Koong’s review, and v8. I found no explicit stable nomination or
objection specific to patch 2 in those messages. The explicit stable
trailer belongs to patch 1. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | `fuse_uring_args_to_ring()` is the sole modified function. |
| 5.2 | Its sole direct caller is `fuse_uring_copy_to_ring()`, called by
`fuse_uring_prepare_send()`. Both ring task work and the next-request
fetch path call `fuse_uring_prepare_send()`. [Send
preparation](/home/sasha/linux-cve/fs/fuse/dev_uring.c:1051) |
| 5.3 | The relevant callees are `setup_fuse_copy_state()`,
`copy_header_to_ring()`, `fuse_copy_args()`, and `fuse_copy_finish()`.
SETXATTR’s ordinary arguments take the `fuse_copy_one()` path. [Argument
copy](/home/sasha/linux-cve/fs/fuse/dev.c:1348) |
| 5.4 | `setxattr()` goes through the VFS xattr handler to
`fuse_xattr_set()`, `fuse_setxattr()`, and `fuse_simple_request()`. On a
ring-copy failure, `fuse_uring_req_end()` stores the error in
`req->out.h.error`. The waiting `fuse_simple_request()` returns that
field, and `fuse_setxattr()` propagates it. [Request
completion](/home/sasha/linux-cve/fs/fuse/dev_uring.c:175) · [Return to
caller](/home/sasha/linux-cve/fs/fuse/dev.c:848) |
| 5.5 | `fuse_dev_do_read()` is the direct precedent. It completes an
oversized SETXATTR request with `-E2BIG` and restarts the daemon read.
The errno belongs to the filesystem operation. [Conventional
transport](/home/sasha/linux-cve/fs/fuse/dev.c:1612) |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6`, at `1a0388846138`. Both
the exhausted-iterator `-EIO` and the unqualified ring error return are
present. |
| 6.2 | Clean apply. The local `dev_uring.c` blob is `c6dd420c4034a`,
exactly the candidate’s preimage. `git apply --check --index` passed.
The patched translation unit also compiled against this checkout’s
headers with FUSE io-uring enabled for the object build. |
| 6.3 | The local companion fix handles iterator exhaustion. Inspection
of the ring path and a path-limited history search found no equivalent
SETXATTR errno translation. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT**, with impact confined to the FUSE io-uring
transport. `CONFIG_FUSE_IO_URING` depends on both `FUSE_FS` and
`IO_URING`, and the connection negotiates use of the transport.
[Kconfig](/home/sasha/linux-cve/fs/fuse/Kconfig:68) ·
[Negotiation](/home/sasha/linux-cve/fs/fuse/inode.c:1408) |
| 7.2 | The subsystem is active. The last 20 local `fs/fuse/` commits
include November fixes for request handling, folio state, direct reads,
and copy replies. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users are applications setting extended attributes on a
FUSE filesystem using io-uring. |
| 8.2 | The request must pass VFS size and permission checks, and its
name plus value must exceed the ring payload capacity. A caller with
ordinary write permission can reach this path for a `user.*` attribute.
The condition depends on sizes, with no timing race. Field frequency is
unverified. [Permission check](/home/sasha/linux-cve/fs/xattr.c:159) ·
[VFS size check](/home/sasha/linux-cve/fs/xattr.c:642) |
| 8.3 | **LOW severity on v7.3.6.** The operation fails in either case.
The defect is that applications receive a generic I/O error for a size
limitation. The verified local failure mode is an incorrect errno. |
| 8.4 | **Modest benefit, very low risk.** Applications gain the same
actionable size error under either transport. Two executable lines
implement that correction on an existing failure path. An isolated test
of the actual function passed eight cases before and after the change. |

### Phase 9 — Stable rules and decision

| Step | Record: |
|---|---|
| 9.1 | **For:** the wrong errno reaches userspace, the conventional
transport establishes the intended behavior, the prerequisite is
present, the exact hunk applies, and the code was reviewed and tested.
**Against:** the affected configuration and failure condition are
narrow, and the operation already fails safely. **Unresolved:** field
frequency and an end-to-end run on a patched v7.3.6 mount. |
| 9.2.1 — Correct and tested | **PASS.** The author reported testing v7.
V8 has identical executable changes. The patched object compiled
locally, and the isolated before-and-after test passed. |
| 9.2.2 — Real user-visible bug | **PASS.** The request completion and
syscall return paths preserve the incorrect `EIO`. |
| 9.2.3 — Important issue | **FAIL** under the severe-impact criterion.
The verified impact is an errno mismatch. The checked-out stable rules
also admit concrete user-visible bugs below crash severity. [Stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10) |
| 9.2.4 — Small and contained | **PASS.** Six added lines in one
function, including the four-line comment. |
| 9.2.5 — No new feature or API | **PASS.** The change restores
established FUSE error behavior. |
| 9.2.6 — Applies to this tree | **PASS.** Exact preimage, successful
apply check, and prerequisite verified in HEAD. |
| 9.3 | No device-ID, hardware-quirk, device-tree, build, or
documentation exception applies. |
| 9.4 | Backport to v7.3.6. The established error contract and the
tightly bounded change justify taking this correction despite its low
severity. |

### Verification

- **Phase 1.** Matched the subject in path-limited history and read the
  full upstream commit with `git show`. Its message and trailers match
  the supplied candidate.
- **Phase 2.** Inspected the patch, numstat, surrounding function,
  iterator handling, and conventional FUSE read path. Confirmed one
  hunk, six insertions, and the two distinct errno paths.
- **Phase 3.** Ran targeted blame, inspected the introducing and
  companion commits, checked ancestry against HEAD and release tags, and
  searched file and author history with path limits. Confirmed the ring
  code’s origin, the local prerequisite, and the maintainer roles.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. Read
  the v6, v7, and v8 mailboxes and compared the executable additions in
  v7 and v8. Direct web archive views failed, but lore’s mailbox
  endpoint returned the submissions, review, and stable-list search
  results. The reporter search yielded no separate errno report.
- **Phase 5.** Semcode was unavailable. Used `git grep` and source
  inspection to trace the VFS handler, request queue, both ring-send
  contexts, copy helpers, completion, and return to the caller.
- **Phase 6.** Checked `git describe HEAD`, Makefile version fields,
  file blob identity, ancestry, related-fix history, and `git apply
  --check --index`. Compiled the patched `dev_uring.o` in a temporary
  directory with this checkout’s headers. The tracked FUSE sources were
  clean afterward.
- **Phase 7.** Read `MAINTAINERS`, Kconfig, the FUSE Makefile, transport
  negotiation, and the latest 20 path-limited subsystem commits.
- **Phase 8.** Checked VFS permissions, VFS size validation, ring
  sizing, and error propagation. Compiled and ran the actual before-and-
  after `fuse_uring_args_to_ring()` with mocked helpers. All eight cases
  passed in each version, covering the intended translation, other
  opcodes, other errors, success, and cleanup.
- **Phase 9.** Compared the findings with the checked-out stable rules.
  **Unverified:** a mounted-filesystem run on patched v7.3.6 and
  production incidence. This environment has no `/dev/fuse`, and its
  existing build configuration disables FUSE.

**YES**

 fs/fuse/dev_uring.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/fuse/dev_uring.c b/fs/fuse/dev_uring.c
index c6dd420c4034a..460776cd69cdc 100644
--- a/fs/fuse/dev_uring.c
+++ b/fs/fuse/dev_uring.c
@@ -893,6 +893,12 @@ static int fuse_uring_args_to_ring(struct fuse_req *req,
 	fuse_copy_finish(&cs);
 	if (err) {
 		pr_info_ratelimited("%s fuse_copy_args failed\n", __func__);
+		/*
+		 * fuse-uring does not use pipe buffers, so -EIO here can only
+		 * mean the in-args did not fit ent->payload
+		 */
+		if (err == -EIO && args->opcode == FUSE_SETXATTR)
+			err = -E2BIG;
 		return err;
 	}
 
-- 
2.53.0

