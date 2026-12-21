Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874741;
	b=f62mC9IySLibJ9QUkw0ZK92t0HhmoNWkBk0e/gSyIEdDzfRe9ZPwXPChS1wog0hBnLNJ
	 XH0OAdhPXNC7IX4Z21kOwzBpjJGWi83xHk9VFy4iZ/kFIOaZegYSB2wfDi1STa1bWQGS0
	 arEPbdYoT9PflCQ1urWbYVBkqUcZW0/VAdiqGLYCprIuECsS+jp/rBXWjY5NaNSZBwLbB
	 Fhbt/4l6RjHfIAP3N+4j+TVKF61uZvIuq9EM/7VEWtneU8k5JEgjHgX9Lk0RgGnyhLruH
	 vBaRyffXVXXrqmN2QlfXdM90Qofh/MIc+gPLYUG/iL2dj/Yb19VyuN1Xanmpp9jWKog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874741;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=cVdrxPQHxVGdhJu9oV4KQhRBwFUE/1hB8LzcwNREngc=;
	b=IMMO5Lts0MKlQsJ1BJypIZnTLeMMJkUYt/tjqkkhd0/y/fgwKVNQc3P9pDYRfRl4rI1z
	 oAARWgzq2bi3lzktMfFgoUvaZc4QhqWC6R937ecgBta6mYiC4xhXIX83dML9wKSruHatI
	 7u4kOGhT+sp8yXbtPiGM5nTS8Po76YUQf+aQN3zJXRY51HQ2MCAz4Vj03+Q/yyA353efG
	 dEu6vqx6ziABAnVJGmL74P6Rm0XswwcD/teH0vfjDMkayeXXeQE3020VzxIBJ8gb6mC23
	 w0nFlftr/W/cxMVJQaz2tmKxvKtkDjQJKNYjAR/12TMG4StMvHDY3cEozxla0ieqhYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qmlj5FXW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F03606B9B5;
	Mon, 21 Dec 2026 17:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qmlj5FXW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E0441F000E7;
	Mon, 21 Dec 2026 17:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874741;
	bh=cVdrxPQHxVGdhJu9oV4KQhRBwFUE/1hB8LzcwNREngc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qmlj5FXWhTL4FxoL7T+Rkr7qNK/J6Fgu32v57AdAuJablepHOIEJ9JMorPUy4yRhg
	 yQ1/ZtEjmbx6X7MRLrE3oFd8S7wAJ+o6I1ZXA2ugJMA0g6+rrlxHCFAlykO7HC14ZP
	 FBW+KRPlwWDh1W9QgPdn2UAnHEgttOLOIPBwkcSe/dis2efB2/p5kHpieXrLHkeg7c
	 6ItBCWmwFp+zjKTnk9ANb3y3HWG+S6oFfhkHkd6iBN2takC5EI7RtJEJahM+qKV3wR
	 g2wVlLiVptDPbBqaiFG9RV3hO9KTuvwjrvQJd6QX+1VTviBn6WkVl1m/VItErkHYZ7
	 GgXaRCRbtZNkg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Lincoln Wallace <locnnil0@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] doc: fix LSM ordering description for /sys/kernel/security/lsm
Date: Mon, 21 Dec 2026 12:02:30 -0500
Message-ID: <20261221171316.1184659-835-sashal@kernel.org>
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

From: Lincoln Wallace <locnnil0@gmail.com>

[ Upstream commit 7dfacee94c9cac9e62149791f91ce7777d6d870e ]

The LSM usage document states that the capability module will always
be first in /sys/kernel/security/lsm, followed by any "minor" modules
and then the one "major" module.

This does not match the current LSM infrastructure:

 - When CONFIG_SECURITY_LOCKDOWN_LSM_EARLY is enabled, lockdown is
   initialized as an early LSM, before all other modules including
   capability, and appears first in the list.

 - The integrity modules (e.g. IMA and EVM) register with
   LSM_ORDER_LAST and are always placed at the end of the list,
   regardless of the position of the major module.

 - The relative order of the remaining modules is not fixed by the
   framework; it follows CONFIG_LSM or the "lsm=" kernel command
   line parameter.

Rewrite the paragraph to describe the actual ordering: lockdown
first when early lockdown is enabled, capability otherwise,
integrity modules at the end, and the remaining modules in the
configured order.

Signed-off-by: Lincoln Wallace <locnnil0@gmail.com>
[PM: subject tweak]
Signed-off-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport the ordering correction to the checked-out v7.3.6 tree.** Its
administrator guide says capability always comes first and a major LSM
comes last. Both claims are demonstrably wrong here. Early lockdown
precedes capability, and built-in IMA and EVM occupy the final group.
The commit applies independently and changes one documentation
paragraph. I would tighten its last sentence to cover two cases verified
in this checkout.

### Phase 1 · Commit message

- **1.1 Record:** `doc` is the prefix and `fix` is the verb. Commit
  `7dfacee94c9c` corrects the description of `/sys/kernel/security/lsm`.
- **1.2 Record:** The complete trailers are `Signed-off-by: Lincoln
  Wallace <locnnil0@gmail.com>` and `Signed-off-by: Paul Moore
  <paul@paul-moore.com>`. `[PM: subject tweak]` is an editorial note.
  There are no other trailers.
- **1.3 Record:** The author identifies three discrepancies involving
  early lockdown, the final integrity modules, and the configured order
  of the intervening modules. The symptom is an observable list that
  contradicts the guide. The message gives no affected version, crash,
  or user incident.
- **1.4 Record:** This is an explicit documentation fix. The diff
  contains no hidden change to enforcement or initialization.

### Phase 2 · Diff

- **2.1 Record:** One file, `Documentation/admin-guide/LSM/index.rst`,
  one hunk, nine lines added and three removed. No function changes.
- **2.2 Record:** The old paragraph promises capability → minor modules
  → major module. The replacement describes early lockdown when
  configured, capability, modules in configured order, and the final
  integrity group.
- **2.3 Record:** The bug is incorrect documentation of an existing
  userspace-readable interface. The correction matters when someone
  compares a running system’s list with the guide.
- **2.4 Record:** The first and last groups match the local
  registrations. The final sentence has two qualifications. With
  `security=` and no `lsm=`, the parser can append an otherwise unlisted
  legacy module just before the integrity group. Also, TOMOYO carries
  `LSM_FLAG_LEGACY_MAJOR` without `LSM_FLAG_EXCLUSIVE`, so it can appear
  alongside SELinux. I would describe “the remaining active modules” and
  mention the legacy append case. [Local ordering
  code](/home/sasha/linux-cve/security/lsm_init.c:198) · [TOMOYO
  registration](/home/sasha/linux-cve/security/tomoyo/tomoyo.c:614)

### Phase 3 · Git history

- **3.1 Record:** Blame traces the old ordering claim to `d69dece5f5b6`,
  which introduced the interface and its documentation in v4.11. The
  prose went stale as the implementation evolved. `c91d8106b370` brought
  major LSMs into configured ordering in v5.1, `000d388ed3bb` added
  early lockdown in v5.4, and `cd3cec0a02c7` and `923831117611`
  registered IMA and EVM individually in v6.9. All are ancestors of this
  checkout.
- **3.2 Record:** There is no `Fixes:` target. Blame, path-limited
  history, and release-tag ancestry establish the chronology above.
- **3.3 Record:** The immediately preceding upstream change to the file,
  `5a06263597a8`, corrects the selection-mechanism paragraph near the
  top. The local file history contains neither paragraph correction.
- **3.4 Record:** Wallace also authored the companion documentation
  patch and an IMA fix, `5ff232d31106`. The local `MAINTAINERS` file
  lists Moore as a security subsystem maintainer. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:24772)
- **3.5 Record:** The companion changes surrounding context only. The
  candidate’s normal Git diff applies directly to the local file without
  it.

### Phase 4 · Mailing-list review

- **4.1 Record:** `b4 dig` matched the exact patch ID to Wallace’s July
  2026 submission, patch 2 of 2. The revision search found v1, and the
  newer-revision check found no successor. Casey Schaufler raised a
  possible Kconfig simplification on the cover letter. Wallace explained
  why the documentation correction stood independently. Moore
  subsequently confirmed the upstream merge. The seven-message thread
  contains no objection to patch 2 or stable nomination. [Original patch
  and discussion](https://lore.kernel.org/linux-security-
  module/20260714013832.977443-3-locnnil0@gmail.com/) · [Moore’s reply](
  https://lore.kernel.org/r/7af3da1c32e9b388771aa7406dd42098@paul-
  moore.com)
- **4.2 Record:** `b4 dig -w` confirmed that Moore, Jonathan Corbet, and
  the LSM, documentation, and kernel mailing lists were included.
  Moore’s reply establishes maintainer involvement. The commit carries
  no formal `Reviewed-by` or `Tested-by`.
- **4.3 Record:** The candidate has no `Reported-by` or bug-report link.
  The thread documents the discrepancy directly. The number of affected
  readers is unknown.
- **4.4 Record:** Patch 1 concerns `CONFIG_LSM`, `lsm=`, and deprecated
  `security=` selection. Its reference to a previously rejected wording
  change concerns patch 1. [Series cover letter](https://lore.kernel.org
  /r/20260714013832.977443-1-locnnil0@gmail.com)
- **4.5 Record:** I could not verify the wider stable-list history.
  Direct requests returned HTTP 403, alternate archive queries returned
  HTTP 404, and a web search returned no matches. This uncertainty
  carries no weight in the verdict.

### Phase 5 · Code semantics

- **5.1 Record:** No functions are modified. The relevant implementation
  is `early_security_init()`, `security_init()`, `lsm_order_parse()`,
  `lsm_order_append()`, and `lsm_read()`.
- **5.2 Record:** `start_kernel()` calls early security initialization
  before regular security initialization. `security_init()` chooses the
  boot-supplied or built-in ordering string. On the read side,
  securityfs registers `lsm_read()` as the file’s `.read` callback.
  [Boot sequence](/home/sasha/linux-cve/init/main.c:1014) · [Securityfs
  file operations](/home/sasha/linux-cve/security/inode.c:356)
- **5.3 Record:** The early path appends lockdown when built as an early
  LSM. The regular parser appends `FIRST`, configured `MUTABLE` entries,
  any outstanding legacy selection, then `LAST`. `lsm_order_append()`
  records the IDs in that order. `lsm_read()` walks the same array from
  index zero and emits comma-separated names. [Append
  operation](/home/sasha/linux-cve/security/lsm_init.c:186) · [Read
  implementation](/home/sasha/linux-cve/security/inode.c:315)
- **5.4 Record:** An ordinary userspace read reaches this code when
  securityfs is accessible. The file is created with mode `0444`. The
  in-tree LSM selftest provides a concrete consumer that compares the
  file’s sequence with `lsm_list_modules()`. [File
  creation](/home/sasha/linux-cve/security/inode.c:375) · [Selftest
  comparison](/home/sasha/linux-
  cve/tools/testing/selftests/lsm/lsm_list_modules_test.c:85)
- **5.5 Record:** Capability uses `LSM_ORDER_FIRST`. IMA and EVM both
  use `LSM_ORDER_LAST`. Lockdown’s Kconfig help independently specifies
  that early lockdown precedes every other LSM.
  [Capability](/home/sasha/linux-cve/security/commoncap.c:1517) ·
  [IMA](/home/sasha/linux-cve/security/integrity/ima/ima_main.c:1395) ·
  [EVM](/home/sasha/linux-cve/security/integrity/evm/evm_main.c:1230) ·
  [Lockdown](/home/sasha/linux-cve/security/lockdown/Kconfig:9)

### Phase 6 · Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The checked-out guide contains the erroneous
  paragraph, and the implementation contains all the ordering mechanisms
  relevant to the correction. [Affected paragraph](/home/sasha/linux-
  cve/Documentation/admin-guide/LSM/index.rst:25)
- **6.2 Record:** `git apply --check --verbose` accepted the commit’s
  normal diff at line 25, with a two-line offset. The pasted 20-line-
  context form fails because its leading context includes patch 1’s
  rewritten introduction. Using the commit’s normal diff resolves that
  mismatch without a prerequisite.
- **6.3 Record:** The local file, blame, and path-limited history show
  no equivalent correction. The existing Kconfig help accurately
  describes initialization order, but the administrator guide still
  gives the conflicting account. [Kconfig help](/home/sasha/linux-
  cve/security/Kconfig:276)

### Phase 7 · Subsystem

- **7.1 Record:** **CORE** for the LSM framework being described. The
  patch scope is its administrator guide.
- **7.2 Record:** The latest 20 local `security/` commits include LSM
  core, AppArmor, IMA, and IPE work. The guide’s own history shows that
  the ordering paragraph survived those implementation changes.

### Phase 8 · Impact and risk

- **8.1 Record:** The affected population is readers interpreting active
  LSMs on systems with the securityfs interface. The output they see
  depends on the build and boot configuration.
- **8.2 Record:** The discrepancy is deterministic. An early-lockdown
  build puts `lockdown` before `capability`. With SELinux and Yama
  active, the configured list can put `selinux` before `yama`. An
  unprivileged reader can observe the result where mount and access
  policy permit.
- **8.3 Record:** **LOW severity.** The guide can make a valid security
  configuration look incorrectly ordered. The evidence establishes a
  documentation defect and no enforcement failure.
- **8.4 Record:** The benefit is accurate interpretation of a security
  interface. Runtime regression risk is negligible because the patch
  changes only prose. The residual risk is the wording about legacy
  selection and the number of major modules.

### Phase 9 · Decision

- **9.1 Record:** The local mismatch, verified ordering logic,
  independent applicability, and narrow scope favor backporting. The two
  wording qualifications count against copying the last sentence
  verbatim. Wider stable-list discussion, independent boot testing, and
  incident counts remain unverified.
- **9.2 Record:** The six requested checks give the following results.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **FAIL as an exhaustive description** |
The central ordering correction passed focused checks. Two verified edge
cases qualify the final sentence. |
| Fixes a real user-facing bug | **PASS** | The guide contradicts the
list produced by this checkout. |
| Important runtime or security failure | **FAIL** | The demonstrated
impact is documentation accuracy. |
| Small and contained | **PASS** | One paragraph, +9/−3. |
| No new feature or API | **PASS** | Only an `.rst` file changes. |
| Applies to this tree | **PASS** | The normal commit diff applied to a
temporary copy of the local file. |

- **9.3 Record:** The documentation-correction exception applies. The
  edit corrects a factual claim about observable behavior.
- **9.4 Record:** The correction merits backporting to v7.3.6. The local
  implementation supports the substantive change, and the two
  qualifications require only a prose adjustment.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located `7dfacee94c9c` by path-limited subject search. `git show
-s --format=fuller` verified the message, author, committer, trailers,
and editorial note. |
| 2 | `git show --numstat --patch` verified the single hunk and +9/−3
scope. `git show --check` passed. A temporary copy of the patched
paragraph rendered to HTML with zero Docutils warnings. |
| 3 | Used targeted `git blame`, path-limited file and author histories,
historical diffs, and `git merge-base --is-ancestor` against release
tags and `HEAD`. These verified the prose origin, implementation
chronology, companion change, and author history. |
| 4 | Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`, read the seven-
message mbox, and checked for newer revisions. These recovered the exact
series, recipients, and review. The separate stable-archive searches
were inconclusive. |
| 5 | Traced callers, registrations, parser branches, list construction,
file operations, and the selftest in the checkout. A temporary userspace
harness compiled the local parser and append functions and passed four
cases covering ordinary ordering, early lockdown, an unlisted legacy
selection, and SELinux alongside TOMOYO. This was a parser test; no
v7.3.6 boot test was performed. |
| 6 | Checked the release tag, Makefile, local paragraph, file history,
and candidate-parent diff. Tested both normal and 20-line patch context,
then applied the normal diff to a temporary copy. |
| 7 | Read the local security maintainer entry and the latest 20 path-
limited `security/` commits. |
| 8 | Checked securityfs build selection, file mode, read callback, and
the userspace test consumer. The one-file diff establishes the runtime-
risk assessment. |
| 9 | Compared the verified findings with the checkout’s stable rules
and the requested documentation exception. |

**YES**

 Documentation/admin-guide/LSM/index.rst | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/LSM/index.rst b/Documentation/admin-guide/LSM/index.rst
index c24310c709dcd..9518495edfbc3 100644
--- a/Documentation/admin-guide/LSM/index.rst
+++ b/Documentation/admin-guide/LSM/index.rst
@@ -27,9 +27,15 @@ man-pages project.
 A list of the active security modules can be found by reading
 ``/sys/kernel/security/lsm``. This is a comma separated list, and
 will always include the capability module. The list reflects the
-order in which checks are made. The capability module will always
-be first, followed by any "minor" modules (e.g. Yama) and then
-the one "major" module (e.g. SELinux) if there is one configured.
+order in which checks are made. The capability module will be
+first, unless CONFIG_SECURITY_LOCKDOWN_LSM_EARLY is enabled, in
+which case the lockdown module will precede it. The integrity
+modules (e.g. IMA and EVM), if enabled in the kernel
+configuration, are always placed at the end of the list. Any
+other "minor" modules (e.g. Yama) and the one "major" module
+(e.g. SELinux), if there is one configured, appear in between,
+in the order given by CONFIG_LSM or the ``"lsm=..."`` kernel
+command line parameter.
 
 Process attributes associated with "major" security modules should
 be accessed and maintained using the special files in ``/proc/.../attr``.
-- 
2.53.0

