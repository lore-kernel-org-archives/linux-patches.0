Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874453;
	b=Vm1y6f4OMQYAc5eJDC0yDIm/C95Iq7hkaG0Y9HZLWmG0lGjQSn5VaDIM1nJntJSOq0+1
	 1hj0zWZXs6wvM1krY5UHcy8rRB6cmqyrIUEMMWtQbeSZRW9WVSVvxNoVrLftZRUp/bslF
	 fgKJiZYkdY3dA9aQLKWLcb0f3jToS/HKxrCHm6dc+y2KYT2vc7tFauiOASS8RA4Cez68M
	 LSytHhe13VnYUmmRSTNdZL7lE6s6aoNbDCZrykhOOEY8/24962bRpC735hfXQ0bgW5BEk
	 UT2tUCkH8PrSofQL3Sfhf/4lP1XopbmI9ROp0jUO07IcrHF/G5bQPAAUp1V7A5njCNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874453;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=3T2GT+RLTzTnZjhPXm2fSIseaQwcar8VkeF0xTex5c0=;
	b=5CyvmZIeS/WZCtZney+0FYtoeSaES4CP132ow2IpNkBACAx92IK0clr6tB7lNok0gQXo
	 nRXs2aB7Z4kkhfj1Dx9TipIMm68h44LotCrMBT1vqLsj362OJoYmP6xmO3QJgYe4+6rqF
	 AuRCu6VdkQItdvTTkhIFLeulCU/cJEwryv0ly4Tpw73qKMsyYOpxJtj5BGk13h2EIf+8N
	 ZIHpB3pJtrcAADHwZ7k0dW5Fv2tioATdbxzlm9h5BrPXcvLxCrhp6Z7U1MAFOsH0Gzr1c
	 jVG+ssd8HzgtmF1cQ+EfBBtJV4EHDSSAL7PAYVBd6gk2FnhrTo6iWp7++pl/dguXrdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkDehAnK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34AD96119399;
	Mon, 21 Dec 2026 17:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkDehAnK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48C8C1F000DE;
	Mon, 21 Dec 2026 17:34:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874453;
	bh=3T2GT+RLTzTnZjhPXm2fSIseaQwcar8VkeF0xTex5c0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fkDehAnK10gwfFXtJ2aI3utlZR0spCJCuoNxjcGCqUHvpFPlVfT55eyk/Q5gpf5Az
	 wgR7wKme3OWglw2b6AIYEwWJBOrDH52nfUQsMQSXEg7XcS0RcSfCa11/ZYpiKgOpDi
	 QGAfNWO1EVhW+eiOuLX8DGcvniS3g3PkZibQLnhc88oTvKTaQwOQC+Bjn29BKJw+HT
	 azx1qIOzL1Iz5wSIayki9L01KkuIiyxNX1+r0jtj01nmi4uEQycl67brc0U8Fyml0s
	 Q6SNJfkWEWt5upNcEk/nkVZonIlFtzLKPoCOK49k5u7D9HyzVRpnMCRo4hGY1VUimM
	 2VE1K4Gy5p8hw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Sasha Levin <sashal@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] docs: kernel-doc: include "define" as an identifier type
Date: Mon, 21 Dec 2026 11:59:47 -0500
Message-ID: <20261221171316.1184659-672-sashal@kernel.org>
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

From: Randy Dunlap <rdunlap@infradead.org>

[ Upstream commit 213a1765719d462808cdf923f14f4982a1c68975 ]

Update the list of identifier types to include "define", which was
added in 2014 in commit
cbb4d3e6510b ("scripts/kernel-doc: handle object-like macros")

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Signed-off-by: Jonathan Corbet <corbet@lwn.net>
Message-ID: <20260912055202.103573-1-rdunlap@infradead.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checkout is **Linux v7.3.6** at `1a0388846138`. Its `:identifiers:`
documentation omits `define`, even though the local tool accepts an
object-like macro by name. I verified this by building a Sphinx page
that selected `DRM_GEM_VRAM_DRIVER` from an in-tree header. The proposed
two-line correction applies unchanged and qualifies under the
documentation-fix exception.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `docs: kernel-doc`. Action `include`. Commit
  `213a1765719d` adds `define` to the list of identifier types.
- **1.2 Record:** The committed trailers are `Signed-off-by: Randy
  Dunlap <rdunlap@infradead.org>`, `Signed-off-by: Jonathan Corbet
  <corbet@lwn.net>`, and `Message-ID:
  <20260912055202.103573-1-rdunlap@infradead.org>`. The posted version
  also carried a `Fixes:` trailer, examined below.
- **1.3 Record:** The author describes an omission in the guide and
  cites `cbb4d3e6510b`, which added object-like macro handling in 2014.
  The message reports no crash, build failure, or affected release.
- **1.4 Record:** The correction is explicit. A reader consulting the
  list cannot tell that it includes object-like macros.

### Phase 2 — Diff

- **2.1 Record:** One hunk in `Documentation/doc-guide/kernel-doc.rst`,
  with two lines added and two removed. No function changes. [Local
  guide](/home/sasha/linux-cve/Documentation/doc-guide/kernel-
  doc.rst:562)
- **2.2 Record:** The enumeration previously ended with `var`. The
  replacement adds `define` and adjusts the punctuation and line break.
- **2.3 Record:** The defect is an incomplete list of supported
  identifier types. The directive already accepts the macro’s name.
- **2.4 Record:** The hunk is confined to prose. A focused Sphinx build
  rendered both the corrected paragraph and a selected macro
  successfully with warnings treated as errors.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the current two lines to
  `b580fa304c85`, which added `var`. The omission dates to
  `9e6c5870bb44`, which introduced the enumeration in the v6.13
  development cycle. Both commits are ancestors of local `HEAD`.
- **3.2 Record:** The committed message has no `Fixes:` trailer. The
  original submission named `91a3d6be99e6`, which is in this tree and
  added a guide section showing `define object_name`. The identifier
  enumeration came later. The separate 2014 commit cited in the body
  changed the parser. [Original
  submission](https://lore.kernel.org/linux-
  doc/20260912055202.103573-1-rdunlap@infradead.org/)
- **3.3 Record:** Path-limited history shows the macro examples, the
  initial enumeration, and the later addition of `var`. None completed
  the list. The candidate is a standalone patch.
- **3.4 Record:** `MAINTAINERS` lists Dunlap as a documentation reviewer
  and Corbet as maintainer. Dunlap also authored the original
  enumeration and the object-like macro documentation. [Documentation
  maintainers](/home/sasha/linux-cve/MAINTAINERS:7793)
- **3.5 Record:** Macro parsing and ReST macro output are both present
  locally. The wording needs no prerequisite backport.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` found one revision, v1. Corbet replied
  “Applied, thanks.” The retrieved thread contained no objection, change
  request, or stable nomination. [Maintainer
  reply](https://lore.kernel.org/linux-
  doc/87eceu9w5b.fsf@trenco.lwn.net/)
- **4.2 Record:** The submission went to `linux-kernel`, with `linux-
  doc`, Corbet, Shuah Khan, Mauro Carvalho Chehab, and Dunlap copied.
  Corbet’s reply confirms maintainer involvement. [Submission
  headers](https://lore.kernel.org/linux-
  doc/20260912055202.103573-1-rdunlap@infradead.org/)
- **4.3 Record:** The submission and reply contain no separate bug
  report, test report, or affected-user count.
- **4.4 Record:** `b4 dig -a` identified a single-patch submission. The
  author’s nearby patch about `@` field notation was a separate posting.
- **4.5 Record:** Stable-list searches by subject and Message-ID
  returned no matches. A broader search found discussion of the earlier
  ReST macro-rendering change, a separate implementation fix. [Earlier
  rendering patch](https://lore.kernel.org/stable/20241203144748.7739193
  90@linuxfoundation.org/)

### Phase 5 — Code semantics

- **5.1 Record:** The diff modifies no functions. The relevant
  implementation is the Sphinx `KernelDocDirective` and the kernel-doc
  parser.
- **5.2 Record:** Sphinx registers `KernelDocDirective` for `kernel-doc`
  blocks. Its `run()` method calls `handle_args()`, which puts each name
  supplied to `:identifiers:` into the symbol filter. [Directive
  implementation](/home/sasha/linux-
  cve/Documentation/sphinx/kerneldoc.py:154)
- **5.3 Record:** `run_kdoc()` calls `KernelFiles.parse()` and
  `KernelFiles.msg()`. The parser accepts the optional `define` prefix
  in a documentation comment. [Sphinx call path](/home/sasha/linux-
  cve/Documentation/sphinx/kerneldoc.py:223) ·
  [Parser](/home/sasha/linux-
  cve/tools/lib/python/kdoc/kdoc_parser.py:65)
- **5.4 Record:** I exercised the documentation-build path with
  `:identifiers: DRM_GEM_VRAM_DRIVER`. The resulting HTML contained the
  macro’s C-domain anchor and description. The option takes the macro
  name itself.
- **5.5 Record:** The local guide already illustrates `define
  object_name`, and the tested DRM header uses that spelling in a real
  comment. [Guide example](/home/sasha/linux-cve/Documentation/doc-
  guide/kernel-doc.rst:381) · [Tested header](/home/sasha/linux-
  cve/include/drm/drm_gem_vram_helper.h:138)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`. The incomplete
  list is present at [lines 566–567](/home/sasha/linux-
  cve/Documentation/doc-guide/kernel-doc.rst:566).
- **6.2 Record:** The local guide and the candidate’s parent have the
  identical Git blob `1c148fe8e1f9c`. `git apply --check --verbose`
  succeeded. No adjustment is needed.
- **6.3 Record:** Inspection of the current paragraph and its file
  history found no equivalent correction. The existing macro examples
  explain the syntax elsewhere in the guide.

### Phase 7 — Subsystem

- **7.1 Record:** Documentation tooling and its author guide. Runtime
  criticality is **PERIPHERAL** because the patch changes only the
  guide.
- **7.2 Record:** The last 20 commits under `Documentation/doc-guide`
  show ongoing maintenance, including parser guidance, examples, and the
  kernel-doc tool relocation.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is documentation authors and
  readers using `:identifiers:` to select material from source files.
- **8.2 Record:** The omission is visible whenever someone consults this
  list. Reading it requires no kernel privilege or special
  configuration. The frequency of actual confusion is unverified.
- **8.3 Record:** Severity is **LOW**. The guide understates a working
  capability. The local rendering test succeeded.
- **8.4 Record:** The benefit is modest and concrete: readers can
  discover macro selection at the point where the option is documented.
  Regression risk is very low given the prose-only diff, clean
  application, and successful rendering test.

### Phase 9 — Decision

- **9.1 Record:** Evidence for backporting includes the demonstrably
  incomplete local reference, working macro selection, maintainer
  acceptance, and exact patch applicability. The limiting factor is low
  severity. Actual reader impact is unquantified, and the decision does
  not depend on an assumed user count.
- **9.2 Record:** The six requested criteria are assessed below. The
  local rules exclude trivial changes *without user benefit*; this edit
  supplies missing technical information. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The local parser and focused
Sphinx build confirm the documented behavior. |
| Fixes a real user-facing bug | PASS | The local option reference omits
a supported identifier type. |
| Fixes an important operational issue | FAIL | Low-severity
documentation defect. |
| Small and contained | PASS | One prose hunk, +2/−2. |
| Introduces no feature or API | PASS | The existing directive already
selects the macro. |
| Applies to this checkout | PASS | Identical parent blob and successful
dry run. |

- **9.3 Record:** The applicable exception is **correction of inaccurate
  documentation**.
- **9.4 Record:** Backport the wording change to this checkout. It makes
  the v7.3.6 guide accurately describe behavior verified in v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Confirmed the repository root, `HEAD`, Makefile version, and tag.
Located the exact subject with path-limited Git history and read the
full commit message. Initial sandbox startup failed because `/tmp` had
exhausted its inodes. The retried checks succeeded. The matching project
directory had no memory index. |
| 2 | Inspected `git show`, `--numstat`, and the local paragraph.
Confirmed one prose hunk, +2/−2. The patch whitespace check passed. |
| 3 | Used bounded blame, path-limited file and author history,
historical diffs, release-tag ancestry checks, and `MAINTAINERS`. These
distinguished parser support, the macro examples, the first incomplete
list, and the later `var` wording. |
| 4 | Ran `b4 dig` with the default lookup, `-a`, `-w`, and `-m`. Its
patch-ID endpoint errored, but author-and-subject matching recovered the
two-message thread and exact Message-ID. Direct web opens failed. The
mailbox, raw reply, and lore search results supplied the discussion
evidence. A simpler stable search returned HTTP 403, while the subject
and Message-ID queries explicitly returned “No results found.” |
| 5 | Semcode was unavailable. Inspected the directive, parser, output
filter, and DRM header directly. The local CLI emitted `.. c:macro::
DRM_GEM_VRAM_DRIVER`. A temporary `sphinx-build -W` build exited 0 and
produced the new literal, macro anchor, and description. |
| 6 | Compared Git blob IDs, checked the guide for local edits, reviewed
path-limited history, and ran `git apply --check`. The guide matched the
candidate’s parent and the dry run succeeded. |
| 7 | Checked the documentation ownership entry and the last 20 guide
commits for subsystem scope and activity. |
| 8–9 | Compared the observed impact and tested diff with the local
stable rules and the requested documentation exception. **Unverified:**
the number of affected readers. Testing covered the changed paragraph
and a working directive in a focused build. |

**YES**

 Documentation/doc-guide/kernel-doc.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/doc-guide/kernel-doc.rst b/Documentation/doc-guide/kernel-doc.rst
index 1c148fe8e1f9c..8f4042be23104 100644
--- a/Documentation/doc-guide/kernel-doc.rst
+++ b/Documentation/doc-guide/kernel-doc.rst
@@ -563,8 +563,8 @@ identifiers: *[ function/type ...]*
   Include documentation for each *function* and *type* in *source*.
   If no *function* is specified, the documentation for all functions
   and types in the *source* will be included.
-  *type* can be a ``struct``, ``union``, ``enum``, ``typedef`` or ``var``
-  identifier.
+  *type* can be a ``struct``, ``union``, ``enum``, ``typedef``, ``var``,
+  or ``define`` identifier.
 
   Examples::
 
-- 
2.53.0

