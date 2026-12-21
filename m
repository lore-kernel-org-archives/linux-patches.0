Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874085;
	b=LZRjFKty0Ignyr7IoCUvhlqMdQ5JBxONDJGiP0hLteKvL1K0o3Mw4ZvPGoBMUwM3PaK+
	 f7QesD+G7knTMRSbUkndFCe8AvhrUwqfKPW/H868IVeKLnjnM3gVaNhatMGWXA0oC7quR
	 +0s2nHvMUJhB8xIqgp0u7KWoezXPbSe1atq6myvx1dciTJeKYSOlnhpul38p1Kvv307RO
	 SA3CbXPrLQb7J+m4kcgOS5xLVq6RmpAkddFWDRw9W8XnNM8HmZd5JENy5SgJnN08X9jeW
	 cWVNlcufVtICpagylHzJt9wYuPgsA2uR93A1dCoRmOfsJ3gZvHKuSF1VaP8/XpDqm5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874085;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ic+f08utkK+InWJD09uQndPQakzMGibku9UXMt1jP5Y=;
	b=J7lYC6t17JGolGDN+y0zSHKonwTCpZ6OCCbEd2aNEslQ3q1pieXovH21i4pgHUX8+lse
	 R7FCGUdLu9rbk34D4Ne+eYY3/SRi353Rg7H/Dc0HyVTxdlYERCswON/RqkgpAeDXHIEaW
	 TyWLp2415Hb4h67O/crTez02Cs7+O1C/ovmuqo1ydJ6O4qR7dKtSaYPvxeyPTS9b88Nc/
	 0TypRRWqvqRIAMsEYz/pxQC43vCe9kQ16RH7IXt3I4ggx5xOHRXi/kezG7TU8KmuYpkW8
	 MD7f/ZyqJK1/pm45cwdYx5NpYcZ00r9Sd6aTUjQpoiyDWcYiAG5DBWMphyJLw6uihgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RR7sOx62;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0540A60E0E7E;
	Mon, 21 Dec 2026 17:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RR7sOx62
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C65B51F000DA;
	Mon, 21 Dec 2026 17:28:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874084;
	bh=ic+f08utkK+InWJD09uQndPQakzMGibku9UXMt1jP5Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RR7sOx62mPSJHWr3AOFqHAZ9pkgP6TA+dDDsJpQQJl1VnEenOWTWGUaNaAIkUe/nz
	 Lz4n79Y+S5lXg895Mu0sLYNkV2Q3ykE3bqPSu0CuD/XciEwozDQpB6r5F2/6FQbEZv
	 oTLdTK1CHMHCOXjmDy5zhn/rxwrsucJYs1KTHHGQkw5kvHNK3dcWezJXYm5A9lAuxX
	 zPPToMyByjtyR5qtQBPIh4KorrzhSim+TxdfM+WR49HwvMivp7XQauFm37q/PcWs4x
	 OsxEQmf/jjWN+4P09hLriTzysFOLtExmUzsI8iwbbg6EjcyT0i/TO9oywyAPun9OLh
	 KBba+qP7t9Hcg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mike Marshall <hubcap@omnibond.com>,
	kernel test robot <lkp@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	devel@lists.orangefs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] orangefs: use ssize_t instead of size_t for error codes...
Date: Mon, 21 Dec 2026 11:56:26 -0500
Message-ID: <20261221171316.1184659-471-sashal@kernel.org>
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

[ Upstream commit 57caacb0c123549fd87643753db1d932f675bf45 ]

strscpy can return size or errno.

Signed-off-by: Mike Marshall <hubcap@omnibond.com>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/202604071606.asPgJ8Fk-lkp@intel.com/
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport commit `0129ac825a377` to the checked-out v7.3.6 tree.** Both
OrangeFS debug initializers store a signed `strscpy()` result in
`size_t` and then use a positive result as an array index. A truncation
error therefore takes the branch that writes the newline and terminator.
The patch corrects both sites, applies cleanly, and passed focused
tests. The normal string builders leave enough room, so the evidence
supports a memory-safety fix without establishing that a running system
has suffered corruption.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `orangefs`, action `use`. The stated intent
  is to use `ssize_t` for a result that can carry an error.
- **1.2 Record:** The upstream object has five trailers, including two
  omitted from the supplied message. In order, they are `Signed-off-by:
  Mike Marshall <hubcap@omnibond.com>`, `Link:
  https://patch.msgid.link/20260915163027.500798-1-hubcap@kernel.org`,
  `Reported-by: kernel test robot <lkp@intel.com>`, `Closes:
  https://lore.kernel.org/oe-kbuild-all/202604071606.asPgJ8Fk-
  lkp@intel.com/`, and `Signed-off-by: Christian Brauner (Amutable)
  <brauner@kernel.org>`. There are no `Fixes`, `Tested-by`, `Reviewed-
  by`, `Acked-by`, or stable `Cc` trailers.
  [Submission](https://lore.kernel.org/linux-
  fsdevel/20260915163027.500798-1-hubcap@kernel.org/) · [Robot
  report](https://lore.kernel.org/oe-kbuild-all/202604071606.asPgJ8Fk-
  lkp@intel.com/)
- **1.3 Record:** The body says `strscpy()` can return a size or an
  errno. It gives no affected version, runtime symptom, crash trace, or
  reproducer. The linked report identifies a static-analysis finding.
- **1.4 Record:** The type correction is explicit. Its memory-safety
  significance becomes clear in the diff, where the return value
  controls two indexed writes.

### Phase 2 — Diff

- **2.1 Record:** One file, `fs/orangefs/orangefs-debugfs.c`, with six
  insertions and four deletions. Only `orangefs_kernel_debug_init()` and
  `orangefs_client_debug_init()` change. [Kernel
  initializer](/home/sasha/linux-cve/fs/orangefs/orangefs-debugfs.c:238)
  · [Client initializer](/home/sasha/linux-cve/fs/orangefs/orangefs-
  debugfs.c:337)
- **2.2 Record:** The two edits in each initializer are parallel.
  Changing `len` to `ssize_t` sends a negative result to the existing
  `none\n` fallback. Guarding `pr_info()` with `len < 0` lets an empty
  successful copy use the same fallback silently. Positive lengths still
  get a newline and NUL.
- **2.3 Record:** This is a signedness error with a conditional out-of-
  bounds write. `strscpy()` returns `-E2BIG` on truncation. Conversion
  to `size_t` makes that value positive, so the old `len > 0` check
  accepts it for both `buffer[len]` and `buffer[len + 1]`. [API
  contract](/home/sasha/linux-cve/include/linux/string.h:89) ·
  [Implementation](/home/sasha/linux-cve/lib/string.c:98)
- **2.4 Record:** With a 2,048-byte array and a copy count of 2,047, the
  largest successful length is 2,046. Both stores then fit. The signed
  local preserves this behavior and handles the documented error.
  Regression risk is low. The only diagnostic change suppresses an
  incorrect overflow message on a zero return.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes both unsigned assignments and both
  `len > 0` checks to `30f5059dba163`, “debugfs: take better advantage
  of strscpy.” It replaced `strlen()` and an explicit fit check. Release
  ancestry places its first mainline release in v7.1. It is an ancestor
  of this checkout.
- **3.2 Record:** There is no `Fixes` trailer to follow. Inspection of
  the blame-identified commit independently establishes the
  introduction. The only subsequent file change through local `HEAD` was
  `d410cd5303ec5`, which adjusted leading-space parsing in a different
  function.
- **3.3 Record:** Earlier file history includes `9e835108a9ae1`, which
  introduced the newline and terminator assignments, and
  `31720a2b109b3`, which supplied the static buffers. Both structures
  are present locally. The candidate stands alone.
- **3.4 Record:** `MAINTAINERS` lists author Mike Marshall as OrangeFS
  maintainer. His scoped history includes the introducing change and
  `dbd6a823057a7`, an earlier fix to kernel debug-keyword parsing.
  [OrangeFS maintainer entry](/home/sasha/linux-cve/MAINTAINERS:20579)
- **3.5 Record:** The patch calls no new helper and references no
  prerequisite commit. The local file is byte-identical to its upstream
  parent’s file, and the patch passes `git apply --check`.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the patch by exact patch ID. It found
  one revision, v1, posted September 15. The thread has two messages.
  Christian Brauner’s September 25 reply records upstream acceptance.
  Neither message contains a NAK, requested revision, stable nomination,
  or test result. [Patch thread](https://lore.kernel.org/linux-
  fsdevel/20260915163027.500798-1-hubcap@kernel.org/) · [Maintainer
  reply](https://lore.kernel.org/linux-fsdevel/20260925-duldung-
  klarzukommen-lunte-8eaf4302024f@brauner/)
- **4.2 Record:** `b4 dig -w` and the original headers identify `linux-
  fsdevel` as the destination, with Marshall and the kernel test robot
  copied. The OrangeFS maintainer authored it and a listed VFS
  maintainer accepted it. [VFS maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:10061)
- **4.3 Record:** The linked LoongArch report and a second m68k report
  flag both initializers. Both concern development commit
  `30b7c30781f0`, whose unsigned `len >= 0` comparison was always true.
  The local version uses `len > 0`. That changes the zero case, but a
  converted negative errno still passes. Both reports came from the same
  robot. Neither documents a runtime failure or an affected end user.
  [LoongArch report](https://lore.kernel.org/oe-kbuild-
  all/202604071606.asPgJ8Fk-lkp@intel.com/) · [m68k
  report](https://lore.kernel.org/oe-kbuild-all/202604071457.uNO3HzCt-
  lkp@intel.com/)
- **4.4 Record:** Revision and subject searches found a single-patch
  submission and its acceptance reply. The `1/6` in the robot report
  identifies the earlier development change it analyzed.
- **4.5 Record:** Targeted stable-archive searches by subject,
  identifiers, and function names found no relevant stable nomination,
  objection, or deferral.

### Phase 5 — Code semantics

- **5.1 Record:** The kernel and client debug initializers are the only
  modified functions. Both prepare the initial contents of a debugfs
  file.
- **5.2 Record:** Each has one direct caller. `orangefs_debugfs_init()`
  calls the kernel initializer during `orangefs_init()`.
  `orangefs_debugfs_new_client_string()` calls the client initializer
  when processing the client’s debug-keyword information. [Module
  initialization](/home/sasha/linux-cve/fs/orangefs/orangefs-mod.c:133)
  · [Client initialization](/home/sasha/linux-cve/fs/orangefs/orangefs-
  debugfs.c:994)
- **5.3 Record:** Both functions call `strscpy()`, conditionally call
  `pr_info()`, and pass the prepared buffer to
  `debugfs_create_file_aux_num()`. The patch changes which copy results
  reach the writes and diagnostic.
- **5.4 Record:** Userspace reaches the client initializer through the
  OrangeFS device ioctl and `ORANGEFS_DEV_CLIENT_STRING`. The handler
  copies into a separate keyword-table buffer and renders
  `client_debug_string` from the mask before initializing the file. Thus
  ioctl reachability is verified, while direct userspace control of the
  initializer’s copy length is unverified. [Ioctl
  dispatch](/home/sasha/linux-cve/fs/orangefs/devorangefs-req.c:688) ·
  [Client string handler](/home/sasha/linux-cve/fs/orangefs/orangefs-
  debugfs.c:952)
- **5.5 Record:** The two initializers are the matching unsigned-index
  pattern in `fs/orangefs`. A nearby symlink-copy path already checks
  the signed result for `-E2BIG`. [Symlink error
  handling](/home/sasha/linux-cve/fs/orangefs/orangefs-utils.c:338)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` gives **v7.3.6**, commit
  `1a0388846138`. The Makefile agrees. The unsigned assignments are
  present at lines 241 and 340. The local build configuration has
  OrangeFS disabled, so exposure requires a kernel built with
  `CONFIG_ORANGEFS_FS`. [Version](/home/sasha/linux-cve/Makefile:2) ·
  [OrangeFS configuration](/home/sasha/linux-cve/fs/orangefs/Kconfig:2)
- **6.2 Record:** The local file and candidate preimage have the same
  Git blob ID, `9f94919a6bc62`. The working copy matches `HEAD`. The
  patch applies cleanly without adjustments.
- **6.3 Record:** Scoped history and direct inspection found no
  equivalent correction. The intervening parser fix leaves both unsigned
  assignments intact.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT**, with filesystem-specific exposure. The
  affected code belongs to OrangeFS debug support. Ordinary VFS reads
  and writes do not call these initializers. [OrangeFS build
  rules](/home/sasha/linux-cve/fs/orangefs/Makefile:6)
- **7.2 Record:** The latest 20 scoped commits show active maintenance,
  including debug-keyword parsing, directory error recovery, xattr
  validation, and readahead bounds. Blame identifies the specific
  regression independently of that activity.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is systems that build and
  initialize OrangeFS. The client path additionally requires access to
  its request device.
- **8.2 Record:** The initializers run at filesystem-module
  initialization and client debug setup. In ordinary sequential
  formatting, the keyword builders keep the intermediate string below
  2,048 bytes, then remove its trailing comma. The resulting string fits
  the copy. Short fallback and aggregate names also fit. I did not
  verify a live truncation or an unprivileged trigger. The device open
  path checks the initial user namespace and enforces a single open.
  [String builders](/home/sasha/linux-cve/fs/orangefs/orangefs-
  debugfs.c:710) · [Device open](/home/sasha/linux-
  cve/fs/orangefs/devorangefs-req.c:121)
- **8.3 Record:** **HIGH conditional severity** for the invalid writes
  if `strscpy()` returns `-E2BIG`. **LOW** for the false overflow
  diagnostic on an empty successful copy. The archive establishes static
  warnings. Runtime corruption, a crash, and exploitability remain
  unverified.
- **8.4 Record:** The benefit is correcting a definite error-handling
  defect at two memory-write sites. The normal producer bounds limit the
  expected frequency. The risk is low because the successful path,
  buffer sizes, registration, and interfaces are identical. That balance
  favors the backport.

### Phase 9 — Decision

- **9.1 Record:** Evidence for backporting includes the documented
  signed return, the invalid index on error, exact local applicability,
  maintainer authorship, and passing boundary tests. The strongest
  counterweight is that normal completed strings fit. End-to-end
  truncation and field impact remain unresolved.
- **9.2 Record:**

  | Stable criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Signedness matches the API.
  Eight focused cases passed across the two patched functions. |
  | Fixes a real bug | PASS | Both local initializers mishandle a
  documented error and label an empty successful copy as overflow. |
  | Important issue | PASS | The error-handling mistake admits an
  invalid index at two kernel-buffer writes. Runtime incidence is
  unverified. |
  | Small and contained | PASS | One file, two functions, six insertions
  and four deletions. |
  | No new feature or API | PASS | Only local types and diagnostic
  guards change. |
  | Applies to this tree | PASS | Exact preimage and successful dry run.
  |

- **9.3 Record:** No exception category is needed. This is a type and
  memory-safety correction. The robot reported static-analysis warnings,
  and neither report establishes a build failure.
- **9.4 Record:** The verified error-path behavior and low regression
  risk justify taking the patch for v7.3.6.

### Verification

- **Phase 1.** Read the supplied message and `git show -s
  --format=fuller 0129ac825a377`. Compared the upstream trailers with
  the original archived submission.
- **Phase 2.** Compared the preimage and postimage blobs, checked `git
  show --numstat`, and read the local `strscpy()` contract and
  `sized_strscpy()` implementation. Confirmed the copy bound, return
  values, branch conditions, and two stores.
- **Phase 3.** Blamed both changed ranges, inspected `30f5059dba163` and
  `d410cd5303ec5`, checked release and `HEAD` ancestry, and searched the
  file, author, and function histories. The initial lookup on local
  `master` missed the candidate. A file-scoped lookup on a named
  upstream tag found the exact object.
- **Phase 4.** Ran `b4 dig -c`, `-a`, and `-w`, retrieved the submission
  thread and both robot reports with `b4 mbox`, and searched the stable
  and general archives through public-inbox. The web viewer failed and
  direct HTTP requests returned 403. The b4 retrievals succeeded. Exact
  stable searches returned no matches, and a broader search returned
  unrelated older release announcements.
- **Phase 5.** No semcode tool was available. Scoped `rg`, `git grep`,
  and source reads established the callers, ioctl dispatch, callees,
  shared string producers, and sibling error check.
- **Phase 6.** Verified `HEAD`, the version, `.config`, both file blob
  IDs, the working-copy comparison, file history, and `git apply
  --check`. Initial sandbox startup failed because `/tmp` had exhausted
  its inodes. The checkout checks succeeded on retry. The project-
  specific memory directory had no `memory/` index.
- **Phase 7.** Read `MAINTAINERS`, OrangeFS Kconfig and Makefiles, and
  the latest 20 `fs/orangefs` history entries.
- **Phase 8.** Traced the 2,048-byte limit, append checks, delimiter
  removal, fallback strings, and device-open conditions. These establish
  the sequential bound and the conditional failure mode. No runtime
  crash or unprivileged trigger was verified.
- **Phase 9.** Read the checkout’s stable rules and syntax-checked the
  complete patched translation unit against its kernel headers. The
  initial compile omitted the anonymous-structure compiler flag. The
  corrected check passed. An isolated test then exercised the actual
  patched initializer bodies and local `sized_strscpy()`, with logging
  and debugfs registration stubbed. An initial link pulled in unrelated
  `_ctype` references. Isolating the string routine resolved it. Both
  functions passed empty, ordinary, maximum-fitting, and truncating
  inputs, including output and log-count checks. No kernel was booted
  for this review. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

**YES**

 fs/orangefs/orangefs-debugfs.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/fs/orangefs/orangefs-debugfs.c b/fs/orangefs/orangefs-debugfs.c
index 9f94919a6bc62..fec7c1e864d2c 100644
--- a/fs/orangefs/orangefs-debugfs.c
+++ b/fs/orangefs/orangefs-debugfs.c
@@ -238,7 +238,7 @@ void orangefs_debugfs_init(int debug_mask)
 static void orangefs_kernel_debug_init(void)
 {
 	static char k_buffer[ORANGEFS_MAX_DEBUG_STRING_LEN] = { };
-	size_t len =
+	ssize_t len =
 		strscpy(k_buffer, kernel_debug_string, sizeof(k_buffer) - 1);
 
 	if (len > 0) {
@@ -246,7 +246,8 @@ static void orangefs_kernel_debug_init(void)
 		k_buffer[len + 1] = '\0';
 	} else {
 		strscpy(k_buffer, "none\n");
-		pr_info("%s: overflow 1!\n", __func__);
+		if (len <0)
+			pr_info("%s: overflow 1!\n", __func__);
 	}
 
 	debugfs_create_file_aux_num(ORANGEFS_KMOD_DEBUG_FILE, 0444, debug_dir, k_buffer,
@@ -337,7 +338,7 @@ static int help_show(struct seq_file *m, void *v)
 static void orangefs_client_debug_init(void)
 {
 	static char c_buffer[ORANGEFS_MAX_DEBUG_STRING_LEN] = { };
-	size_t len =
+	ssize_t len =
 		strscpy(c_buffer, client_debug_string, sizeof(c_buffer) - 1);
 
 	if (len > 0) {
@@ -345,7 +346,8 @@ static void orangefs_client_debug_init(void)
 		c_buffer[len + 1] = '\0';
 	} else {
 		strscpy(c_buffer, "none\n");
-		pr_info("%s: overflow! 2\n", __func__);
+		if (len <0)
+			pr_info("%s: overflow! 2\n", __func__);
 	}
 
 	client_debug_dentry = debugfs_create_file_aux_num(
-- 
2.53.0

