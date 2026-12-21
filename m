Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874907;
	b=xlz6B/RUh0Mrs+HlKBhChRLqma94cQq4GMqZGu/Kg+cEE9Zpvc3hhvY+E1RSDOLNPOcz
	 sjkBV7fRmZY8APErdDl7/3O+dXRa+LoKhrO9IsLp+r8BhYmDlOSLeCDo6stPeSrCV+CwJ
	 NWSUcgGBvz3+L4QeXlWdwbEuzMnVSZal+Cnk7TkBQFYU7JOGVQI3ggUIBsHn32sumRuOK
	 9qUljcIPiXsAc4paunw2yV+/NiUIqUMm6MFQLRig2o0GW1YLz3cTm3vu7FXX/ORoPoL4M
	 i1QdU2TO0efwTvW2ccylHNarkxzFCja9BlGLdgjMnbYqh1nFV0OA8VbSwEIcvhT42Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874907;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=6SKDCj4Ac70bb8tWDhsSOaCBF/JBJiMFFYTbRkwej0Q=;
	b=xq/dcxES58ychlJQJPvYkn0xrErqLML5dUIHzvQ1yutEGuB4RDagNL236uOpLnq5FY29
	 4GlsvKnfFHjsteaTv7b9NzLFigAUTY0cmShqcv2C/mTnTCpbwhUJ0ZPS8Zvb/Obzio/lt
	 +0PMlmP1bSxjt7N+Fi4xbm27zRnBgRrflsjrdABaB0QTPNbsRYh/k0EhCPx9LRJBm7e4I
	 uBkp/hZMXOf6jeYtIHgnFkfwkHTs4PwZ6T7/nuDU2oDzrVEhB+Zpl9iiFspqeK2x2elkI
	 ojhD0Zgo4nNmk1hgngwCMhjZXoN1J+EA7M4Ba9RpFRbdkH57sF/tYCKYyyOIo4rjblA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ky6bEXE+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B51608555B;
	Mon, 21 Dec 2026 17:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ky6bEXE+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5EB11F008B4;
	Mon, 21 Dec 2026 17:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874907;
	bh=6SKDCj4Ac70bb8tWDhsSOaCBF/JBJiMFFYTbRkwej0Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ky6bEXE+waguCQqMB63WUNtZ6lU1IBRoOsp8T2kgzC8o/8Ic1uPJdOvtS86YrTbi8
	 1KkyPOJCCJD8JHeB8+Gy7h2EDBdIZ/XzcYT5xhOZB1jUN3TnV7XdmbvsegUzO96uZf
	 /l1U24QsPmExyi0p1JYIcrzqhNprh1eds+6rNr4ZKLzFr3awE/EViKZfdfi71QXD+l
	 /1V99hefCyNvHViczWQ9rm/6ngeclrWql6Wjz54jNHQJ2lLBQ8FYXxlygGYMmNNqvg
	 5nn5vpfX31btLQ3NHtyWD/bzXYPb/ZOJMz9JgjYm+cVbFQHzO8yyHC1PuIhIz0nEtM
	 JVbyn0jA97eLg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Manuel Ebner <manuelebnerli@mailbox.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	corbet@lwn.net,
	netdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] docs: networking: radiotap: Fix bracket
Date: Mon, 21 Dec 2026 12:04:05 -0500
Message-ID: <20261221171316.1184659-930-sashal@kernel.org>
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

From: Manuel Ebner <manuelebnerli@mailbox.org>

[ Upstream commit 49969c37035bb6c22cd9d0b32a4e2bfa4b2c86fc ]

Remove needless ')' from code.

Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
Acked-by: Randy Dunlap <rdunlap@infradead.org>
Link: https://patch.msgid.link/20260916123458.314458-8-manuelebnerli@mailbox.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `49969c37035b` to the checked-out **Linux v7.3.6** tree. The
radiotap guide contains an unmatched `)` in the antenna assignment. I
extracted that statement and checked it with a C compiler. The local
version fails, the corrected version passes, and the upstream patch
applies cleanly. The benefit is modest and concrete for developers using
the example. The change affects one character in documentation and
qualifies under the requested documentation-fix exception. [Local
example](/home/sasha/linux-cve/Documentation/networking/radiotap-
headers.rst:136)

## Verification

### Phase 1 — Commit message

- **1.1 Record:** A path-limited subject search identified
  `49969c37035b`. `git show` gives the subsystem as `docs: networking:
  radiotap`, the action as “Fix,” and the intent as removing a stray
  closing parenthesis.
- **1.2 Record:** The complete trailers are `Signed-off-by: Manuel Ebner
  <manuelebnerli@mailbox.org>`, `Acked-by: Randy Dunlap
  <rdunlap@infradead.org>`, the `Link` below, and `Signed-off-by: Jakub
  Kicinski <kuba@kernel.org>`. There are no `Fixes`, `Reported-by`,
  `Tested-by`, `Reviewed-by`, or stable `Cc` trailers. [Commit’s Link tr
  ailer](https://patch.msgid.link/20260916123458.314458-8-
  manuelebnerli@mailbox.org)
- **1.3 Record:** The body identifies the extra `)` as the cause. It
  gives no affected version, user report, or crash. The compiler
  diagnostic was verified independently in Phase 2.
- **1.4 Record:** The subject describes the defect directly. Inspection
  of the full diff found only the documentation correction.

### Phase 2 — Diff and correctness

- **2.1 Record:** `git show --stat --patch` and `git diff --numstat`
  show one hunk in `Documentation/networking/radiotap-headers.rst`,
  **+1/−1**. It edits the illustrative `MyFunction()` under “Using the
  Radiotap Parser.”
- **2.2 Record:** In the `IEEE80211_RADIOTAP_ANTENNA` switch case,
  `antenna = *iterator.this_arg);` becomes `antenna =
  *iterator.this_arg;`. The example still reads the antenna value and
  breaks from the case. [Switch case](/home/sasha/linux-
  cve/Documentation/networking/radiotap-headers.rst:134)
- **2.3 Record:** This is a C syntax error. I extracted the assignment
  from `HEAD` and from the candidate into otherwise identical minimal
  functions. `cc -fsyntax-only` returned **1** for `HEAD`, reporting
  `expected ‘;’ before ‘)’ token`, and **0** for the candidate.
- **2.4 Record:** The correction also matches the field semantics.
  `this_arg` is an `unsigned char *`, and the parser defines the antenna
  field as one byte. The test establishes correctness of the edited
  statement. The surrounding example independently passes three
  arguments to an initializer whose local prototype requires four, so
  the full example still needs adaptation. [Iterator
  declaration](/home/sasha/linux-cve/include/net/cfg80211.h:7657) ·
  [Antenna field size](/home/sasha/linux-cve/net/wireless/radiotap.c:29)
  · [Example call](/home/sasha/linux-
  cve/Documentation/networking/radiotap-headers.rst:109) · [Local
  prototype](/home/sasha/linux-cve/include/net/cfg80211.h:7670)

### Phase 3 — Git history and prerequisites

- **3.1 Record:** Plain `git blame` attributes the current line to the
  2020 reStructuredText conversion, `66d495d0a5aec`. `git blame -w`
  traces the typo through that conversion to Andy Green’s
  `179f831bc3310`, “cfg80211: Radiotap parser.” `git show` confirms the
  original added line already had the `)`. Ancestry checks place the
  introduction after v2.6.22, by v2.6.23-rc1, and in the local `HEAD`.
  Its first final release was **v2.6.23**.
- **3.2 Record:** There is no `Fixes` target to follow. The original
  diff and ancestry check independently establish the introducing
  commit.
- **3.3 Record:** Path-limited `git log -20` and rename-following
  history show the parser example’s introduction and the later markup
  conversion. The local `.rst` history contains no intervening
  correction to the assignment.
- **3.4 Record:** Path-limited author searches found Manuel Ebner’s
  contemporaneous ethtool and DSA documentation corrections,
  `35a4b983c5112` and `a0afc297a048c`. The local `MAINTAINERS` file
  identifies Randy Dunlap as a documentation reviewer and Jakub Kicinski
  as a networking maintainer. Ebner is the patch contributor.
  [Documentation reviewers](/home/sasha/linux-cve/MAINTAINERS:7793) ·
  [Networking maintainers](/home/sasha/linux-cve/MAINTAINERS:19014)
- **3.5 Record:** A path-limited history search for the sample function,
  iterator, and bracket fix found no prerequisite. The candidate changes
  no declaration or implementation. The identical file contents and
  clean application check in Phase 6 establish that it can stand alone.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig -c 49969c37035b` matched the submitted patch
  by patch ID. `b4 dig -a` grouped differently titled DSA, ethtool,
  radiotap, and SCSI postings as apparent revisions. Checking message
  IDs, subjects, the author’s archive results, and the `b4 dig -m`
  mailbox identified one radiotap submission. Its direct replies were
  Randy Dunlap’s acknowledgment and the netdev patchwork notification.
  Neither raised an objection or requested stable inclusion. [Submission
  ](https://lore.kernel.org/all/20260916123458.314458-8-
  manuelebnerli@mailbox.org/) · [Dunlap’s
  acknowledgment](https://lore.kernel.org/all/239ec20e-103b-4dbe-
  add5-61241fad7e19@infradead.org/)
- **4.2 Record:** `b4 dig -w` lists networking maintainers David Miller,
  Eric Dumazet, Jakub Kicinski, and Paolo Abeni, along with Simon
  Horman, Jonathan Corbet, Shuah Khan, Randy Dunlap, and the `netdev`,
  `linux-doc`, and `linux-kernel` lists. The mailbox verifies Dunlap’s
  acknowledgment specifically.
- **4.3 Record:** The commit link leads to the patch submission. The
  matched thread contains no separate bug report, test report, or
  affected-user count. The number of readers who encountered the typo is
  **unverified**.
- **4.4 Record:** The archive search and `b4` output identify sibling
  documentation edits in other files. The radiotap mail contains its
  complete one-line correction. No sibling patch is needed to apply it.
- **4.5 Record:** Direct web fetches were inaccessible, and direct HTTP
  searches returned 403. `b4` recovered the thread. Independent `lei`
  searches found the original submission in the general archive and
  returned no stable-list matches for the radiotap/bracket subject or
  the filename plus “bracket.” No stable-specific discussion was found
  in those searches.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** Semcode was unavailable. Hunk and source inspection
  identified one edited example function, `MyFunction()`.
- **5.2 Record:** `git grep` across tracked C sources, headers, and
  networking documentation found `MyFunction` only in the guide. There
  is no compiled caller of the edited example.
- **5.3 Record:** The sample calls `ieee80211_radiotap_iterator_init()`
  and `ieee80211_radiotap_iterator_next()`. The edited assignment itself
  has no callee. The parser implementation explicitly directs readers to
  this document for example code. [Parser’s example
  reference](/home/sasha/linux-cve/net/wireless/radiotap.c:85)
- **5.4 Record:** Following the sample shows iterator initialization,
  advancement, field-index dispatch, then the antenna assignment. The
  defect is encountered when compiling code copied from the guide. There
  is no syscall, interrupt, or packet-processing path into the
  documentation.
- **5.5 Record:** The neighboring transmit-power case already uses `pwr
  = *iterator.this_arg;`. An exact-pattern search found the malformed
  antenna assignment only in the guide among the networking
  documentation, wireless core, and mac80211 paths searched.
  [Neighboring case](/home/sasha/linux-
  cve/Documentation/networking/radiotap-headers.rst:139)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, `HEAD` is
  `1a0388846138`, and the Makefile confirms version 7.3.6. Line 136
  contains the original defective assignment. [Local
  version](/home/sasha/linux-cve/Makefile:2) · [Affected
  line](/home/sasha/linux-cve/Documentation/networking/radiotap-
  headers.rst:136)
- **6.2 Record:** `git rev-parse` returned the identical blob
  `1a1bd1ec065002df5a0f58b741046955ab060db0` for the local file and the
  candidate’s parent file. Piping the upstream diff to `git apply
  --check --verbose` succeeded. **Clean application, no adjustments
  required.**
- **6.3 Record:** The path-limited related-fix search returned no match.
  Direct inspection of the line rules out an equivalent local
  correction. The path-specific worktree status was clean before and
  after verification.

### Phase 7 — Subsystem context

- **7.1 Record:** The networking documentation index includes the guide,
  and `MAINTAINERS` covers the path under networking and documentation.
  **PERIPHERAL** for this change’s impact, which is confined to
  developers consulting the wireless parser example. [Networking
  index](/home/sasha/linux-cve/Documentation/networking/index.rst:103)
- **7.2 Record:** `git log -20 HEAD -- Documentation/networking` shows
  recent activity through November 23, 2026. The history of this
  specific guide is sparse, with the 2020 conversion its latest local
  edit.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is developers reading or
  reusing the radiotap example. The documentation index and the
  reference from the parser establish how readers encounter it.
- **8.2 Record:** Compiling the copied assignment triggers the
  diagnostic deterministically. This requires no privileges, hardware,
  kernel configuration, or timing condition. Frequency of real-world
  encounters is **unverified**.
- **8.3 Record:** **LOW severity.** The demonstrated failure is a
  compiler error in a copied example. The one-file diff and caller
  search establish that the installed kernel has no runtime exposure to
  this typo.
- **8.4 Record:** **Modest benefit, negligible regression risk.** The
  patch removes a verified obstacle for readers of the example. Its one-
  character scope, correct field type, and identical local file context
  make the trade-off favorable.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting is the local defect, the
  before-and-after compiler result, the documentation reviewer’s
  acknowledgment, and clean standalone application. The limiting factors
  are low severity and the example’s separate outdated initializer call.
  Reader incidence and independent testing by a submitter or reviewer
  remain unverified. Neither is needed to establish the syntax error.
- **9.2 Record:** The checklist below uses the local stable rules and
  the requested documentation exception. The local rules exclude trivial
  edits without user benefit. The compiler result establishes a specific
  benefit here. An ancestry check also verified the candidate in a
  mainline release-candidate tag. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | The extracted statement fails
  before the edit and passes afterward. |
  | Fixes a real user-facing defect | PASS | The guide publishes invalid
  C in the antenna case. |
  | Fixes a serious stability issue | FAIL | Low-severity documentation
  defect with no runtime failure. |
  | Small and contained | PASS | One character in one line of one `.rst`
  file. |
  | No new feature or API | PASS | Only punctuation in an example
  changes. |
  | Applies to this checkout | PASS | Identical preimage and successful
  `git apply --check`. |

- **9.3 Record:** The applicable exception is **correction of incorrect
  documentation**. The edit repairs C syntax in an example that the
  parser source directs developers to use.
- **9.4 Record:** The verified documentation benefit and clean, one-
  character change justify backporting to **v7.3.6** under that
  exception.

**YES**

 Documentation/networking/radiotap-headers.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/networking/radiotap-headers.rst b/Documentation/networking/radiotap-headers.rst
index 1a1bd1ec06500..aadc7bc6b43b8 100644
--- a/Documentation/networking/radiotap-headers.rst
+++ b/Documentation/networking/radiotap-headers.rst
@@ -133,7 +133,7 @@ its prototypes available in include/net/cfg80211.h.  You use it like this::
 
 		    case IEEE80211_RADIOTAP_ANTENNA:
 			    /* radiotap uses 0 for 1st ant */
-			    antenna = *iterator.this_arg);
+			    antenna = *iterator.this_arg;
 			    break;
 
 		    case IEEE80211_RADIOTAP_DBM_TX_POWER:
-- 
2.53.0

