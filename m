Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873313;
	b=Us0Cg5rnd7sKODWQnP1QmmWHweP7WtVd8iMvYS9hYT7g/VUC2a2evhz5Ng1Ly7PXjeI1
	 w+3aZ3SkMe3FeaE5Gg7DusSj2XFLk4lGzZYngb1Fdejpx2afxBdRQYgZnCn6TEgAC9UQr
	 jhZTJRf1S4k7QHUvBQ13OR4npRPL9fxnJZSEDQvSNrC/wiH5jo7wPB+XgojwBKTIeESNB
	 8RJ43Vet5bQmRjBgyzJ0Oee/ZgwVU4T8xCWn7mamtKUzYghkeLhKCf3llOsGHHWVfMNaX
	 HrqC1ekAEHfepAmJEJCjxp2lRPANLpxKBRgQdRvV3BjnYNmbI8FbcHUAYNUFvXEI2+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Ry0BeLPjUQ4zZTDp4Qr5Q32MrYAQih0gMZon7nopcng=;
	b=vNIjSDe9TLyKCDWpo9Hf+t6T7rhxnj1bn5ziBPejIeZhl3UpktsOicUkg8Z8sJCJ672u
	 7HiKXrUjiMm7GBoq0Yl/UtAgmOaEzjOOYOFpbI8DxUVjkUoahugnq6bMQHg9YeVT4RjJD
	 iBHubohNRKfnqr1h7MQumJmzkPc3dgKlhRkzl7dlGrfqlkh5LyZwyVPL3AhOnxolEpmYj
	 fd6Kdyxt1JsOmUqdzAwOSGA554sMF+MaITfEiRd0iGZPFo9hdoLOXlG8IXtHSbDKtgExz
	 rnJTB+yC0Fu2Yc66JH+zXujx2vNKJt/QAoiY/jIIZlUPgorf5QQZILmOu8h5NIWy3TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jm49HmPy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A9E606A664;
	Mon, 21 Dec 2026 17:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jm49HmPy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E3171F008B4;
	Mon, 21 Dec 2026 17:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873313;
	bh=Ry0BeLPjUQ4zZTDp4Qr5Q32MrYAQih0gMZon7nopcng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jm49HmPyNbVIeUPD7OfXrVzzJdFpCsuXp7q7a1Xo1/vufnQo7qShae0FpAA1gwCPn
	 iwgcFa96XSh4ROkQOr4aFXHtlJF9GzB7RpF5RCA1d2zZrg0d36JJh2zWabPQlL3I+m
	 ZtKNyvlBlo2gRiLLm/lHytyoaHvRPYHYmB9olaJF8SPOjpPupNXRack2GQmtdCQgbL
	 fQGCgpvwTZ1+VmGBhO3BJHtyOYvnZgpkEpKw/wD4+W8Cds1DA5CuiO3Z1FCrY2YEeo
	 qKo1eRBNyVtSuDy0NpJW+cxlpNiEfTGcZOtAqg3M0AdGDMkMggdQ+6lfnZOCh7CLSr
	 nlIY/5avR4qXA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mike Marshall <hubcap@omnibond.com>,
	Sasha Levin <sashal@kernel.org>,
	devel@lists.orangefs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] orangefs: don't continue on to gpf if client dies on write.
Date: Mon, 21 Dec 2026 11:49:38 -0500
Message-ID: <20261221171316.1184659-63-sashal@kernel.org>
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

From: Mike Marshall <hubcap@omnibond.com>

[ Upstream commit 2bc09cb0e9e44c7e622b956332ebfb9b638fd5f7 ]

I got a message from Farhad Alemi (farhad.alemi@berkeley.edu)
showing that this can happen:

Oops: general protection fault, probably for non-canonical address
0xdffffc0000000002: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
  RIP: 0010:orangefs_writepages_callback fs/orangefs/inode.c:144 [inline]
  RIP: 0010:orangefs_writepages+0x642/0xc60 fs/orangefs/inode.c:205
  Call Trace:
   orangefs_writepages+0x642/0xc60 fs/orangefs/inode.c:205
   do_writepages+0x328/0x550 mm/page-writeback.c:2571
   filemap_write_and_wait_range+0x332/0x3f0 mm/filemap.c:685
   orangefs_flush+0x44/0x60 fs/orangefs/file.c:566
   filp_flush+0xbd/0x190 fs/open.c:1467
   filp_close+0x1d/0x40 fs/open.c:1480
   close_files fs/file.c:494 [inline]
   put_files_struct+0x1b6/0x340 fs/file.c:509
   do_exit+0x6a8/0x2360 kernel/exit.c:971

With the help of Grok I created a reproducer program that
causes a gpf on the same line: "ow->folios[ow->nfolios++] = folio;"
in orangefs_writepages_callback. The reproducer program flows into
this new code after this patch.

Signed-off-by: Mike Marshall <hubcap@omnibond.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `2bc09cb0e9e44` to the checked-out v7.3.6 tree with one
adjustment: assign `ow->maxpages = maxpages` from the value the patch
already checked.** The local tree contains the reported OrangeFS
writeback crash, and the patch applies cleanly. As submitted, it reads
the buffer-map size a second time before allocation. Client teardown can
clear the map between the two reads and leave the original fault
reachable. Both the submitted and adjusted versions compiled against
this checkout.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `orangefs`. Action “don't continue.” The
  intent is to prevent a general protection fault when the userspace
  client dies during writeback.
- **1.2 Record:** The sole trailer is `Signed-off-by: Mike Marshall
  <hubcap@omnibond.com>`. The body credits Farhad Alemi
  `<farhad.alemi@berkeley.edu>`. There are no `Fixes`, `Reported-by`,
  `Tested-by`, `Reviewed-by`, `Acked-by`, `Link`, or `Cc` trailers.
- **1.3 Record:** Alemi reported a KASAN near-NULL dereference in
  `orangefs_writepages_callback()` during file close at process exit.
  Marshall independently reproduced the fault at the first folio-array
  store and reported that his test entered the new branch after
  patching. The message gives no affected release or post-patch data-
  integrity result. [Original report](https://lore.kernel.org/linux-fsde
  vel/CA+0ovChOY+cRnRkfRWr5X9gcdXsz_L6BkBpXvL6=zdFBWFfUwg@mail.gmail.com
  /) · [Patch submission](https://patch.msgid.link/20260908154152.230936
  -1-hubcap@kernel.org)
- **1.4 Record:** This is an explicit crash fix. The stack trace and the
  author’s test identify the same failing store.

### Phase 2 — Diff

- **2.1 Record:** One hunk changes `orangefs_writepages()` in
  `fs/orangefs/inode.c`, with 20 insertions and one deletion. The
  callback named in the trace is an existing consumer of the affected
  allocation.
- **2.2 Record:** Originally, writeback allocated two arrays using the
  buffer-map capacity and then entered the batching callback. The patch
  initializes `error`, checks the capacity, and sends each folio
  returned by `writeback_iter()` through the existing single-folio
  helper when capacity is below one page. It records the mapping error,
  unlocks the folio, ends writeback, and returns the iterator’s error.
- **2.3 Record:** With no buffer map, the size query returns zero. A
  zero-byte kernel allocation can return `ZERO_SIZE_PTR`, whose value is
  `0x10`. That passes the existing NULL checks. The callback then writes
  the first folio pointer at index zero, matching the reported KASAN
  range `0x10–0x17`. [Local allocation contract](/home/sasha/linux-
  cve/include/linux/slab.h:264) · [Faulting store](/home/sasha/linux-
  cve/fs/orangefs/inode.c:144)
- **2.4 Record:** The fallback correctly pairs the helper’s
  `folio_start_writeback()` with `folio_end_writeback()`. The remaining
  defect is the second size query. Each query drops
  `orangefs_bufmap_lock` before returning, and client-device release can
  clear the map under that lock. Reusing the checked count makes the
  guard cover both allocations. [Size query](/home/sasha/linux-
  cve/fs/orangefs/orangefs-bufmap.c:207) · [Map
  teardown](/home/sasha/linux-cve/fs/orangefs/orangefs-bufmap.c:585)

### Phase 3 — Git history

- **3.1 Record:** `8f04e1be7848` introduced the unchecked capacity and
  first array store in the page-based implementation, first present in
  v5.2. `73f233b972ce` converted the array to folios, first present in
  v6.15. Both commits are ancestors of this checkout.
- **3.2 Record:** There is no `Fixes` trailer to follow. The original
  diff and release ancestry independently establish the origin.
- **3.3 Record:** File history shows the folio conversion and later
  allocator-helper conversions. The candidate was submitted as a
  standalone patch. The other changes in the maintainer pull concern
  shutdown and debugfs. [Maintainer pull](https://kernel.googlesource.co
  m/pub/scm/linux/kernel/git/torvalds/linux.git/+/9206d6c40b52fab9bd59e8
  a8f7dd2d9a68d71a21)
- **3.4 Record:** `MAINTAINERS` lists Marshall as the OrangeFS
  maintainer. His local subsystem history includes buffer-map folio
  management (`e61bc5e4d874`) and a readahead buffer-slot fix
  (`415e507cdefc`). [Maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:20579)
- **3.5 Record:** No prerequisite is missing. The iterator, single-folio
  write helper, mapping-error helper, and buffer-map query are present.
  The complete local inode source is byte-identical to the candidate’s
  parent version.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the submission by patch ID. `b4 dig
  -a` found one revision, v1, dated September 8, 2026. The retrieved
  thread contains Alemi’s report, Marshall’s request for the reproducer,
  and the patch. It contains no NAK, requested revision, or stable
  nomination. [Patch thread](https://patch.msgid.link/20260908154152.230
  936-1-hubcap@kernel.org)
- **4.2 Record:** `b4 dig -w` identified linux-fsdevel, the OrangeFS
  development list, Alemi, Marshall, and VFS maintainers Al Viro and
  Christian Brauner. The thread contains no review endorsement from
  either VFS maintainer.
- **4.3 Record:** Alemi reported the kernel oops and offered to test.
  Marshall documented his own reproduction. One original reporter is
  identifiable. Independent post-patch testing and the number of
  affected installations remain unverified. [Report
  thread](https://lore.kernel.org/linux-fsdevel/CA+0ovChOY+cRnRkfRWr5X9g
  cdXsz_L6BkBpXvL6=zdFBWFfUwg@mail.gmail.com/)
- **4.4 Record:** The archive and maintainer pull identify a single
  writeback patch. The adjacent pull commits modify `super.c` and
  `orangefs-debugfs.c`.
- **4.5 Record:** I could not verify a separate stable-list discussion.
  Direct lore searches returned HTTP 403 or an archive error, and the
  fallback web search surfaced no substantive stable-specific review.
  This carries no weight in the verdict.

### Phase 5 — Code semantics

- **5.1 Record:** `orangefs_writepages()` is the only modified function.
  OrangeFS registers it as its address-space `.writepages` operation.
  [Registration](/home/sasha/linux-cve/fs/orangefs/inode.c:608)
- **5.2 Record:** The direct dispatcher is `do_writepages()`. Both file
  flush and background inode writeback reach it.
  [Dispatcher](/home/sasha/linux-cve/mm/page-writeback.c:2551) ·
  [Background caller](/home/sasha/linux-cve/fs/fs-writeback.c:1809)
- **5.3 Record:** The fallback calls `orangefs_writepage_locked()`,
  which starts writeback, attempts I/O, records failure, and detaches
  the private write range. `wait_for_direct_io()` propagates buffer-slot
  acquisition errors. `writeback_iter()` preserves the first error
  during synchronous writeback and can stop at the first error during
  background writeback. [Single-folio helper](/home/sasha/linux-
  cve/fs/orangefs/inode.c:19) · [I/O helper](/home/sasha/linux-
  cve/fs/orangefs/file.c:49) · [Iterator](/home/sasha/linux-cve/mm/page-
  writeback.c:2462)
- **5.4 Record:** The reported user-visible route is process exit → file
  close → `orangefs_flush()` → `filemap_write_and_wait_range()` →
  `do_writepages()` → OrangeFS. The local file operations and writeback
  dispatcher confirm that route. [OrangeFS flush](/home/sasha/linux-
  cve/fs/orangefs/file.c:554) · [Filemap writeback](/home/sasha/linux-
  cve/mm/filemap.c:674)
- **5.5 Record:** The existing callback already uses the same single-
  folio write, error, unlock, and end-writeback sequence for folios it
  cannot batch. `orangefs_launder_folio()` also uses the helper.
  [Callback fallback](/home/sasha/linux-cve/fs/orangefs/inode.c:166) ·
  [Launder operation](/home/sasha/linux-cve/fs/orangefs/inode.c:477)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The unchecked capacity and first-folio store are both
  present. [Capacity calculation](/home/sasha/linux-
  cve/fs/orangefs/inode.c:190)
- **6.2 Record:** The local file and upstream preimage have blob ID
  `cd3273c88e030`. `git apply --check` passed. The one-line adjustment
  addresses correctness. No textual adaptation is needed.
- **6.3 Record:** The local file still executes the faulty path.
  Inspection of its history and a path-limited search for related fixes
  found no equivalent guard.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT**, filesystem-specific. OrangeFS registers
  its own writeback operation. `CONFIG_ORANGEFS_FS` controls the build.
  The checkout’s current `.config` disables it, while the source tree
  supports it. [Kconfig](/home/sasha/linux-cve/fs/orangefs/Kconfig:2)
- **7.2 Record:** The latest 20 local OrangeFS commits show active
  maintenance, including readdir error handling, readahead bounds, and
  buffer-map changes. Blame establishes that this particular batching
  defect predates those changes.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of an enabled,
  mounted OrangeFS filesystem with dirty file data.
- **8.2 Record:** The observed case is writeback after the userspace
  client has lost its buffer map. Ordinary file close or exit reaches
  flush. Whether an unprivileged user can independently cause client
  loss, and how often it occurs in production, remain unverified.
- **8.3 Record:** **CRITICAL** under the requested rubric. The observed
  outcome is a kernel oops during close. A system-wide panic was not
  reported.
- **8.4 Record:** **High benefit, low implementation risk with the one-
  line adjustment.** The fallback gives writeback a defined error path
  and releases each returned folio. It cannot recover data while the
  client remains unavailable. Buffer-slot acquisition can wait for a
  timeout per folio, so synchronous flush can still take time after
  client loss. [Slot wait](/home/sasha/linux-cve/fs/orangefs/orangefs-
  bufmap.c:81)

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the reported oops,
  the maintainer’s reproduction, the exact local preimage, existing
  writeback helpers, and successful compilation. The substantive concern
  is the unchecked second read. Outstanding evidence is runtime
  validation of the adjusted version, independent post-patch testing,
  and stable-specific discussion.
- **9.2 Record:** The stable-rule assessment is below. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **FAIL as submitted** | The author
exercised the new branch, but the allocation uses a second, unchecked
size. The adjusted version was compile-tested only. |
| Fixes a real user-visible bug | **PASS** | Reporter’s KASAN trace and
maintainer’s independent reproduction. |
| Fixes an important issue | **PASS** | Kernel oops during filesystem
writeback. |
| Small and contained | **PASS** | One filesystem function, 20
insertions and one deletion. |
| No new feature or API | **PASS** | Uses existing internal writeback
and error-handling interfaces. |
| Applies to this tree | **PASS** | Identical preimage, successful apply
check, and successful object compilation. |

- **9.3 Record:** No exception category is needed. A reported kernel
  oops meets the ordinary stable bug-fix criterion.
- **9.4 Record:** The v7.3.6 backport should use the checked `maxpages`
  for `ow->maxpages`. That single assignment closes the remaining zero-
  capacity allocation window.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the upstream commit object and full message. Confirmed the
subject, sole trailer, named reporter, stack trace, and author’s stated
test result. |
| 2 | Compared the before/after blobs and `--numstat`. Read the
allocator definition, callback, single-folio helper, buffer-map query,
teardown, and device-release path. Confirmed the `0x10` sentinel and
separately locked size reads. |
| 3 | Ran targeted blame, inspected the introducing diff and original
size query, checked release-boundary and `HEAD` ancestry, and reviewed
path-limited file, function, and author history. Checked the maintainer
entry and sibling pull commits. |
| 4 | Ran `b4 dig`, `-a`, `-w`, and `b4 mbox` on both the patch and
original report. Recovered the three-message thread. Direct web fetches
and the stable archive query failed. The initialized b4 author/subject
search recovered the same three messages. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source reads
to trace dispatch, close/exit, background writeback, I/O errors,
iterator behavior, and sibling helper use. |
| 6 | Verified the tag, commit, Makefile version, blob identity, local
history, and clean apply check. Compiled both inode objects in a
temporary module build against the prepared v7.3.6 headers. Both
succeeded. |
| 7 | Checked OrangeFS Kconfig, Makefile, local `.config`,
`MAINTAINERS`, and the latest 20 subsystem commits. |
| 8 | Cross-checked the reported failure against the local close path,
device release, buffer-slot wait, and synchronous iterator behavior.
Production frequency and independent unprivileged control of client loss
remain unverified. |
| 9 | Compared the evidence with the checkout’s stable rules. Runtime
behavior of the adjusted build remains unverified. |

**YES**

 fs/orangefs/inode.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/fs/orangefs/inode.c b/fs/orangefs/inode.c
index cd3273c88e030..c088a02e8215a 100644
--- a/fs/orangefs/inode.c
+++ b/fs/orangefs/inode.c
@@ -181,8 +181,27 @@ static int orangefs_writepages(struct address_space *mapping,
 {
 	struct orangefs_writepages *ow;
 	struct blk_plug plug;
-	int error;
+	int error = 0;
 	struct folio *folio = NULL;
+	int maxpages;
+
+	maxpages = orangefs_bufmap_size_query() / PAGE_SIZE;
+	if (maxpages < 1) {
+		/*
+		 * Probably the client is dead and there's no bufmap.
+		 * Walk writeback_iter anyway so each dirty folio is unlocked
+		 * and writeback is ended. wait_for_direct_io will fail; the
+		 * data is not written.
+		 */
+		gossip_err("%s: maxpages < 1. \n", __func__);
+		while ((folio = writeback_iter(mapping, wbc, folio, &error))) {
+			error = orangefs_writepage_locked(folio, wbc);
+			mapping_set_error(mapping, error);
+			folio_unlock(folio);
+			folio_end_writeback(folio);
+		}
+		return error;
+	}
 
 	ow = kzalloc_obj(struct orangefs_writepages);
 	if (!ow)
-- 
2.53.0

