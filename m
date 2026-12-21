Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874199;
	b=JMpoSG1rI6wxgP13cGmARvp4dnuDfzVEeRoTu0L7L5esgHtwHLU3JQqdFerQXhYue9kn
	 xmv1HANzK1x/PxPDTJw9quBYn+5XXEAzOzXObVtFiZGDaz09clRkpw9NCzRyxnifE+OyZ
	 VZrpy3/W7qgCS5xbx7KlMkj2F7Hvn+9neD1BglQcvVMsCJ4mp/O4BMvcheGSMHw2GxHkZ
	 XNaKysoA1gIjdfVkfsT0YKLVVxrlRzuhQtUf00RJ3xmvgrB5pCWp3gFuWwVP0r4l+S2ko
	 i9edC8l1wZnEn5fcdU7F8dbMxX86EvLjYj/OL//C2IkWo2ci7FHJxXTVchp15rZ4dpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874199;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=bErnNxYGlYA/TgTNr7YSghB77PHW5qeg1MfDsQsF6c4=;
	b=m2cbRLnNS65YGnR7Zhk9HnPZW6Omi7EHBlk0/2V7welLUHTUpjLJ0WHPjBLBUZwX8nmy
	 Q6iTHl1ueOEFoTnir/N1pCssyWZBnNrmpflBZZndhzJo26R7jQyxgh7E6F6wKJ+PrMx1e
	 9alKrXmfGVshF+245iVNixmP/i91OK2Zd2S2Doqwms2hOh421RTptaRZSFgoMukJdzbvS
	 i9GfSfmQ0oRZThXCoutFprlFVNs7yUgu6M4Z8i54bkK/iIhqinEk+Z+S/zHsijZMrIvVx
	 X1qn3uAC+UxfQAo9y50ollFlvD6i8/eOGi/r+LytfAEPgSz9fs6sxwNn4Xx3n4IJtTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQq0ClwQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70416095136;
	Mon, 21 Dec 2026 17:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQq0ClwQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA46C1F000DD;
	Mon, 21 Dec 2026 17:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874198;
	bh=bErnNxYGlYA/TgTNr7YSghB77PHW5qeg1MfDsQsF6c4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FQq0ClwQgOlQqdmMLODzh6f4/gWN5QM/DAzaGdJJbSCUuU6hCXNJnfz10UnebKBWF
	 0NQMiQfHE2hTymgFbBikIxnu8iMiBAWz9rXse6g+DlSl4wagIaepZHehFxW7J68tYf
	 +yDBbXHpR8VwDNk+ZKOYHDSogrGZJ2TSVsi1gkVPAzbmjDiBeMpc8qYBdf/aWHksw0
	 4IqauO/IvV0W146egngolKNSTAM9Vzoeiy5pB4fqsY7pzjktcgrlRxA2cMdFW2gg/m
	 2iAEDx+1QXvX2aFhSXA0NcPtAmDxbtATU+EdEW8pmP/5vSJYlGR+74NnRw3LWHzxEy
	 mWgjhQfk5rdQw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] selftests/fs/mount-notify: fix the indentation in the fsmount test
Date: Mon, 21 Dec 2026 11:57:27 -0500
Message-ID: <20261221171316.1184659-532-sashal@kernel.org>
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

[ Upstream commit add39877a72564523c8eb8b18201fbb0f3ea286f ]

A few lines in the fsmount test are indented with spaces instead of a
tab. That puts them deeper than the ASSERT_*() in front of them, which
ends in a for loop with an empty body, so clang warns:

  mount-notify_test.c:338:18: warning: for loop has empty body [-Wempty-body]

Indent them with tabs.

Signed-off-by: Sasha Levin <sashal@kernel.org>
Link: https://patch.msgid.link/20261103165419.687806-1-sashal@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `add39877a725` to the checked-out Linux v7.3.6 tree.** Clang
21.1.8 emitted four `-Wempty-body` warnings when I built `mount-
notify_test`. With `-Werror=empty-body`, the target failed before the
patch and linked successfully afterward. The ordinary builds produced
byte-identical executable code. That gives these four indentation
changes a measurable build benefit at very low regression risk.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `selftests/fs/mount-notify` · `fix` · correct
indentation in the `fsmount` test to silence Clang’s empty-loop
diagnostic. |
| 1.2 Tags | `Signed-off-by: Sasha Levin <sashal@kernel.org>` and
`Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>`. The
sign-offs carry no weight in the stable verdict. There are no `Fixes`,
`Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc`
trailers. The `Link` trailer points to the [original submission](https:/
/patch.msgid.link/20261103165419.687806-1-sashal@kernel.org). |
| 1.3 Body | The author reports a compiler warning at line 338. Four
space-indented statements follow assertions whose macro expansion ends
in a `for` loop. Clang flags the apparent indentation of the following
statement. The message identifies no affected release or runtime
failure. |
| 1.4 Hidden fix | The build issue is explicit. Comparing the code and
compiled output found no change to assertion handling, mount operations,
or cleanup. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `tools/testing/selftests/filesystems/mount-
notify/mount-notify_test.c`, with four additions and four deletions in
`TEST_F(fanotify, fsmount)`. |
| 2.2 Before and after | The single hunk replaces eight leading spaces
with one tab on `fsconfig(...)`, `fsmount(...)`, `close(fs)`, and
`close(mnt)`. All four statements retain their order and arguments on
the normal test path. |
| 2.3 Mechanism | `ASSERT_GE` and `ASSERT_EQ` expand through `__EXPECT`
to `OPTIONAL_HANDLER`, a `for` loop that supports an optional assertion
handler. The semicolon at each assertion supplies its empty body.
Changing the next statement’s indentation removes the warning while
preserving that behavior. [Assertion harness](/home/sasha/linux-
cve/tools/testing/selftests/kselftest_harness.h:759) |
| 2.4 Quality | Ignoring whitespace yields an empty diff. The `.text`
sections of the before and after binaries were identical across all
21,780 bytes. Runtime regression risk is very low. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | All four lines came from Miklos Szeredi’s `e1c24b52adb22`,
“selftests: add tests for mount notification.” Ancestry checks place the
introduction in the v6.15 development cycle and confirm it is in local
`HEAD`. |
| 3.2 `Fixes` target | No `Fixes` trailer to follow. Blame and the
introducing commit independently establish provenance. |
| 3.3 File history | The six local file-history entries include
`e51bd0e595476`, which fixed a separate `__kernel_fsid_t` redefinition,
and `e6fbd1759c9ec`, which changed the harness include path. Both leave
these four statements space-indented. |
| 3.4 Author | Sasha Levin has other filesystem selftest contributions,
including `de48f2a93e4f2`, a statmount format-warning fix. `MAINTAINERS`
lists Shuah Khan for kselftest and Christian Brauner as a VFS
maintainer. |
| 3.5 Prerequisites | The patch introduces no symbol or dependency. The
candidate’s parent and local `HEAD` contain the exact same source blob,
and the patch passes a standalone application check. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the patch by patch ID.
The exact-subject archive search found the submission and Brauner’s
reply accepting it into `vfs.fixes`. Neither message contains a stable
nomination, objection, or requested revision. [Submission](https://lore.
kernel.org/all/20261103165419.687806-1-sashal@kernel.org/) · [Maintainer
reply](https://lore.kernel.org/all/20261105-vielzahl-visier-denunziant-
eea115f62537@brauner/) |
| 4.2 Recipients | `b4 dig -w` identified Brauner, Jan Kara, Amir
Goldstein, Szeredi, Khan, and Nathan Chancellor, along with the
filesystem, kselftest, LLVM, and kernel lists. Brauner’s reply verifies
his involvement. The recipient list alone establishes no other review. |
| 4.3 Bug report | The author reported finding the warnings with Clang
21 and seeing them in KernelCI builds. I reproduced them locally. I
found no independent KernelCI job log, separate reporter, or affected-
user count. [Author’s report](https://lore.kernel.org/all/20261103165419
.687806-1-sashal@kernel.org/) |
| 4.4 Series | `b4 dig -a` grouped several different subjects as
apparent revisions. The archived messages show separate changes to other
tests and helpers. Brauner identified this patch as `[1/1]`. The author
also mentioned a pending file move, which the local backport does not
require. |
| 4.5 Stable discussion | Targeted stable-list searches found no
technical discussion specific to these diagnostics. Broader searches
returned release and review messages. No selection inference was used. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Function | The only edited function is the userspace fixture test
`fanotify_fsmount`, generated by `TEST_F(fanotify, fsmount)`. [Test
body](/home/sasha/linux-cve/tools/testing/selftests/filesystems/mount-
notify/mount-notify_test.c:332) |
| 5.2 Callers | `TEST_F` registers a fixture wrapper. The selftest
runner invokes that wrapper, which runs fixture setup and then calls
`fanotify_fsmount` in a test process. [Fixture
wrapper](/home/sasha/linux-
cve/tools/testing/selftests/kselftest_harness.h:406) |
| 5.3 Callees | The test uses `fsopen`, `fsconfig`, `fsmount`,
`move_mount`, `close`, and `umount`. It checks attach and detach
notifications with `expect_notify_mask` and checks mount IDs with
`check_mounted`. |
| 5.4 Reachability | Compiling the test is sufficient to trigger the
warning. Running the fixture or performing a privileged mount is
unnecessary to reproduce it. |
| 5.5 Similar code | The sibling `mount-notify_test_ns.c` already uses
tabs on the corresponding four statements. A directory search found the
eight-space pattern on precisely the four edited lines. [Sibling
test](/home/sasha/linux-cve/tools/testing/selftests/filesystems/mount-
notify/mount-notify_test_ns.c:359) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | Local `HEAD` is `1a0388846138e`, tagged `v7.3.6`. The
four affected statements are at lines 340, 343, 346, and 351. |
| 6.2 Application | The checkout, `HEAD`, and the candidate’s parent all
have source blob `6381af6a40e30`. `git apply --check --verbose`
succeeded. No adjustment is needed. |
| 6.3 Equivalent fixes | The local file history and the reproduced
warnings confirm that the earlier build fixes left this diagnostic
present. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **Peripheral** for this decision. The changed file
builds a filesystem selftest executable. The patch touches no VFS or
fanotify kernel implementation. [Target Makefile](/home/sasha/linux-
cve/tools/testing/selftests/filesystems/mount-notify/Makefile:3) |
| 7.2 Activity | Filesystem selftests are active. The latest 20 local
subsystem entries include overlayfs, epoll, and mount-namespace test
changes. Blame shows these four lines survived from the original test. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Builders of the `mount-notify_test` userspace target
with an affected Clang. The selftests Makefile includes
`filesystems/mount-notify` in `TARGETS`. |
| 8.2 Trigger | An unprivileged build with Clang 21.1.8 and the target’s
ordinary `-Wall` flags reproduced all four diagnostics. Promoting
`empty-body` to an error made the build fail. |
| 8.3 Severity | **Low** for the ordinary build, which still links.
**Medium** for a build enforcing `-Werror=empty-body`, which loses this
test executable. With blanket `-Werror`, a separate unused `list_del()`
in `../utils.c` still prevents linking after the patch. |
| 8.4 Trade-off | The benefit is narrow and demonstrated. The patch
removes four repeatable diagnostics and restores the targeted strict
build, applies cleanly, and yields identical machine code. |

### Phase 9 — Synthesis

**9.1 Record:** Evidence for backporting is the reproduced diagnostic,
the strict build restored by this patch alone, and the byte-identical
executable code. The case against is limited impact: the ordinary build
already succeeds, and blanket `-Werror` still encounters another
warning. Independent KernelCI job results and the number of affected
builders remain unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Before-and-after builds removed
all four reported diagnostics. |
| Fixes a real problem | PASS | The local compiler reproduced the
warning and the targeted strict-build failure. |
| Important issue | PASS | Qualifies under the requested build-fix
exception. The affected check can prevent generation of the test
executable. |
| Small and contained | PASS | Four indentation replacements in one test
function. |
| No new feature or API | PASS | The C tokens and compiled `.text` are
identical. |
| Applies to this tree | PASS | Exact source-blob match and successful
patch check. |

**9.3 Record:** The applicable exception is a **build fix**. The local
stable rules distinguish whitespace cleanup without user benefit from a
change that fixes a build error. The strict-build comparison establishes
that benefit here. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15)

**9.4 Record:** Include the candidate for v7.3.6 on its build merits.

### Verification

- **Phase 1.** Located the exact subject in path-limited upstream
  history and inspected `git show --format=fuller --numstat`. It
  confirmed the candidate hash, authorship, message, trailers, and four
  changed lines.
- **Phase 2.** Inspected the full hunk and assertion macros. `git diff
  --ignore-all-space --exit-code` returned zero. Extracting and
  comparing both ordinary binaries’ `.text` sections confirmed byte
  equality.
- **Phase 3.** Ran line-limited `git blame`, inspected the introducing
  commit, and checked ancestry against v6.14, v6.15-rc1, v6.15, and
  `HEAD`. Read path-limited local, upstream, author, and `fsmount`
  histories and checked `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig` in default, revision, recipient, and mbox
  modes and read the original message and reply. Direct web fetches
  failed. `lei` retrieved the archived messages and completed the
  subject, diagnostic, and stable-list searches. An independent web
  search found no KernelCI job log.
- **Phase 5.** Semcode was unavailable. Traced the fixture declaration,
  registration, runner, wrapper, and callees in source using `git grep`
  and `rg`. Checked the namespace sibling and scanned the directory for
  the indentation pattern.
- **Phase 6.** Checked the exact tag, `HEAD`, Makefile version, working-
  file hash, and Git blob IDs. Ran `git apply --check` and searched
  local file history for related fixes.
- **Phase 7.** Read the selftest target and top-level Makefiles,
  maintainer entries, and the latest 20 path-limited filesystem selftest
  commits.
- **Phase 8.** Initial builds exposed stale generated UAPI headers in
  the workspace. Repeated every comparison using the tree’s tracked
  tools UAPI headers and identical inputs for each before-and-after
  pair. Ordinary builds succeeded both times. `-Werror=empty-body`
  failed before and succeeded after. Blanket `-Werror` failed both
  times, with only the unrelated `list_del()` diagnostic remaining
  afterward.
- **Phase 9.** Checked the local stable rules against the build results
  and patch scope. Verification covered compilation, linking, and
  generated code. The mount fixture itself was not run.

**YES**

 .../filesystems/mount-notify/mount-notify_test.c          | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/filesystems/mount-notify/mount-notify_test.c b/tools/testing/selftests/filesystems/mount-notify/mount-notify_test.c
index 6381af6a40e30..6c95c275b1629 100644
--- a/tools/testing/selftests/filesystems/mount-notify/mount-notify_test.c
+++ b/tools/testing/selftests/filesystems/mount-notify/mount-notify_test.c
@@ -337,18 +337,18 @@ TEST_F(fanotify, fsmount)
 	fs = fsopen("tmpfs", 0);
 	ASSERT_GE(fs, 0);
 
-        ret = fsconfig(fs, FSCONFIG_CMD_CREATE, 0, 0, 0);
+	ret = fsconfig(fs, FSCONFIG_CMD_CREATE, 0, 0, 0);
 	ASSERT_EQ(ret, 0);
 
-        mnt = fsmount(fs, 0, 0);
+	mnt = fsmount(fs, 0, 0);
 	ASSERT_GE(mnt, 0);
 
-        close(fs);
+	close(fs);
 
 	ret = move_mount(mnt, "", AT_FDCWD, "/a", MOVE_MOUNT_F_EMPTY_PATH);
 	ASSERT_EQ(ret, 0);
 
-        close(mnt);
+	close(mnt);
 
 	mnts[1] = expect_notify_mask(_metadata, self, FAN_MNT_ATTACH);
 	ASSERT_NE(mnts[0], mnts[1]);
-- 
2.53.0

