Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875288;
	b=Nd/mD2ZAdBWOj6v9xuZ1GhVFsGPQ8kUfW90YiS/1a38+gYxYHpJzZbXiFnbPeQQV1D/O
	 xh1k5ageKtnLPKv+VIWd1Rctt35R/Nk1Zb6Ca0xi2sITmW64EXpEkj7s1kxi1aVjrkDUT
	 rXzsGXv6o7TGlb3/LmsUVj9vCH15hWPCpy41A3CL2I67cjX7ikzvI181UqwKmEXLUEVjx
	 8KykU7h1OB+DLGPb+bfUyh94C04ziGOKSpVln/4ZZ/xC6p8YZ7zG2DMexdnbDHsL4XmLn
	 dvBk73gCtSdYnA8X+oo6eL9OHe+PaVVrqPknx+6VurCa0USkP1hPfaDGVpULGC7TYEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Dsq7LqsyJGBxGnQ//tyjAwMvzbbCCz+//wXJXiN7SSY=;
	b=1S0zIhy2LQfLJ9HKy/8TnumP7o9BshD1intLwfxPN8v18OfkS9MZXgNiQuH+OfrBmXuR
	 oaXgoHA7Z4S8MMKiIIm6qbUGBJ8MOaI0JZqrYjZk9XMnpHWP5ILWcRgKP0fAKaabV08FY
	 rQrJbWsS1WtL7x9pIynCjtz9S7slJaN4+2rpBng6/XK0WQlGDPyVLR/Naxtm1+tThlojC
	 xtig73l9TAjNcLQ1Djin444hILUvISP1rxJ7EHbvPZ/89ti0e/QhhpwASf4j6fuCXV3sx
	 uHS0bqv5tVCuCr9FAct+Z2VNKDONciP4cKceLIhaXOTKnYgx5DQ6A5XunfHerIgechA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTYTwQ4p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2054160D4CD7;
	Mon, 21 Dec 2026 17:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTYTwQ4p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AB1B1F00AC4;
	Mon, 21 Dec 2026 17:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875287;
	bh=Dsq7LqsyJGBxGnQ//tyjAwMvzbbCCz+//wXJXiN7SSY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VTYTwQ4p0xM069dIK86t5hde/KSmh0EqCdRGGY4TgzF38jf4fXR/Aw3YKRYvfzKUg
	 8m9jhGO4EXS1+vthAB77WtIae0H4LWr8nm2Z73kyEU47eCSpLldYGOVD7wTGQWVWHo
	 QnSongibDuOo2OjOT33usTmYdizpVnBDZFO4JpZYVUDnDdRgwzaFAH/CcrhX6bpi38
	 CrwSLkAlC9G5LnvYlVOCWh08dpqtFD9UJKJSf8fqEIfhClzilHpS4cI5AqxMA68VSO
	 vOFizOs11lIQbZG6KDBwj4tvHDNX8K4TIEqQVA9exSDCyApeOFrOSSglfS3iPhLeM1
	 D+UYu1CS8DFxQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Sasha Levin <sashal@kernel.org>,
	markpearson@lenovo.com,
	divya.bharathi@dell.com,
	prasanth.ksr@dell.com,
	platform-driver-x86@vger.kernel.org,
	Dell.Client.Kernel@dell.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] docs: ABI: sysfs-class-firmware-attributes: use literal blocks for console commands
Date: Mon, 21 Dec 2026 12:07:32 -0500
Message-ID: <20261221171316.1184659-1137-sashal@kernel.org>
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

[ Upstream commit af10d9c17a4836830d834bab67ce1e802e836eec ]

Use a literal block for console I/O so that the lines aren't merged
together in the produced output.

Also correct some punctuation.

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Signed-off-by: Jonathan Corbet <corbet@lwn.net>
Message-ID: <20260923024957.845198-1-rdunlap@infradead.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `af10d9c17a483` to the checked-out **v7.3.6** tree. I
reproduced the defect in its generated HTML. The `cat` command and its
output `single` run together, making the output look like another
argument. With the patch, the output appears on its own line and all
three examples render as console blocks. The patch applies cleanly and
changes one documentation file.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | The subsystem is `docs: ABI: sysfs-class-firmware-attributes`.
The action is “use literal blocks” to preserve console formatting. |
| 1.2 | The complete trailers are `Signed-off-by: Randy Dunlap
<rdunlap@infradead.org>`, `Reviewed-by: Mark Pearson <mpearson-
lenovo@squebb.ca>`, `Signed-off-by: Jonathan Corbet <corbet@lwn.net>`,
and `Message-ID: <20260923024957.845198-1-rdunlap@infradead.org>`. There
is no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, `Link`, or stable
`Cc` trailer. |
| 1.3 | The author says console lines merge in the produced output and
identifies missing literal-block markup as the cause. The body also
mentions punctuation. It gives no affected version, crash, or separate
bug report. |
| 1.4 | The formatting fix is explicit. Reading the complete diff found
no hidden driver or error-handling change. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One hunk changes [the firmware-attributes ABI
document](/home/sasha/linux-cve/Documentation/ABI/testing/sysfs-class-
firmware-attributes:387), with 12 insertions and 9 deletions. No
function changes. |
| 2.2 | Each `E.g:` becomes `E.g::` followed by a blank line and an
indented example. This separates `cat` from its output and presents
`echo bulk` and `echo save` as distinct command examples. Two prose
edits remove commas. The commands and sample output retain their
original text. |
| 2.3 | This is a documentation correctness bug. Ordinary paragraph
rendering collapses the whitespace that distinguishes shell input from
output. Literal blocks preserve that distinction. |
| 2.4 | The change is confined to the three examples and adjacent
punctuation. The neighboring `reset_bios` entry already uses the same
markup. I verified the result with the local renderer. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes the entire entry to Mark Pearson’s
`318d97849fc2c`, “platform/x86: think-lmi: Add bulk save feature.” The
entry says `KernelVersion: 6.6`, but it is absent from the v6.6 release
tag and present in v6.7-rc1. Its first mainline release was **v6.7**.
The introducing commit is an ancestor of local `HEAD`. |
| 3.2 | No `Fixes` trailer exists. I inspected the blame-identified
commit directly and confirmed that it introduced the attribute and
examples together. |
| 3.3 | Later file changes `c7842e69e4508` and `5dcb5ef125907` concern
certificate support. Blame still assigns the affected examples to the
original bulk-save commit. |
| 3.4 | `MAINTAINERS` lists Randy Dunlap as a documentation reviewer.
His path-limited history includes similar console-formatting fixes for
the USB, PCI, and IFS ABI documents. |
| 3.5 | The patch references no prerequisite commit. Its entire input
file matches the local blob byte for byte, and the fix works standalone.
|

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` recovered one v1 submission and two replies. Mark
Pearson supplied his review and Jonathan Corbet acknowledged application
upstream. The posted hunk matches the committed hunk. Neither reply
raised an objection, requested a revision, or nominated it for stable.
[Original discussion](https://lore.kernel.org/all/20260923024957.845198-
1-rdunlap@infradead.org/) |
| 4.2 | Original recipients included Pearson, Corbet, Hans de Goede,
Ilpo Järvinen, Shuah Khan, and the `linux-doc`, `platform-driver-x86`,
and `linux-kernel` lists. Pearson is the listed ThinkPad LMI maintainer
and Corbet the documentation maintainer. [ThinkPad LMI
entry](/home/sasha/linux-cve/MAINTAINERS:27200) · [Documentation
entry](/home/sasha/linux-cve/MAINTAINERS:7793) |
| 4.3 | No separate report is linked or identified in the thread. The
number of affected readers is unverified. |
| 4.4 | `b4 dig -a` found a single unnumbered patch. No companion patch
was needed for the local render test. |
| 4.5 | The archive-wide exact-subject search returned only the three
`linux-doc` messages. Stable-specific archive requests returned HTTP
errors, so a separate stable-list discussion remains unverified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | No functions were added or modified. |
| 5.2 | There are no changed runtime callers. The consumer of the edited
text is the admin guide’s `kernel-abi:: testing` directive. [ABI testing
guide](/home/sasha/linux-cve/Documentation/admin-guide/abi-
testing.rst:21) |
| 5.3 | There are no changed callees. The relevant rendering path uses
`AbiParser.doc()` and Sphinx’s nested reStructuredText parser.
[Renderer](/home/sasha/linux-cve/Documentation/sphinx/kernel_abi.py) |
| 5.4 | Building the guide produces the affected output. Reading the
page exposes the defect without executing a command or accessing
firmware. The driver’s `save_settings_show()` and
`save_settings_store()` are outside the diff. [Driver
handlers](/home/sasha/linux-cve/drivers/platform/x86/lenovo/think-
lmi.c:1295) |
| 5.5 | The adjacent `reset_bios` example already separates shell
commands and output with `::`, a blank line, and indentation. [Existing
example](/home/sasha/linux-cve/Documentation/ABI/testing/sysfs-class-
firmware-attributes:378) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6` at `1a0388846138`. All
three plain-paragraph examples are present in this checkout. |
| 6.2 | Local `HEAD` and the candidate’s parent have the same file blob,
`2713efa509b46`. `git apply --check --verbose` succeeded without
adjustment. |
| 6.3 | File history and the before-patch HTML confirm that the local
tree still exhibits the defect. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** for this change. Its scope is the user
documentation for Lenovo ThinkPad LMI firmware settings. |
| 7.2 | The last 20 changes under `Documentation/ABI` show active
maintenance, including corrections to documented power-supply and input
attribute names. The affected examples themselves retain their original
markup. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is readers using the rendered
`save_settings` instructions, particularly administrators configuring
Lenovo firmware attributes. |
| 8.2 | The defect appeared on an ordinary HTML render of the local
entry. Viewing it requires neither special privileges nor a timing
condition. |
| 8.3 | **LOW** severity. The verified failure is loss of the visual
boundary between a command and its output. Neither the diff nor the
discussion identifies a kernel or firmware failure. |
| 8.4 | The benefit is modest and demonstrated. Regression risk is very
low because the patch changes only markup and punctuation, and the
focused render test verified all three examples. |

### Phase 9 — Stable decision

**9.1 Record:** The case for backporting rests on the reproduced reader-
visible defect, a successful before-and-after test, review by the driver
maintainer, and an exact match to the local source. The limiting factor
is low severity. Readership and any separate stable-list discussion
remain unverified and carry no weight in the decision.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — both focused Sphinx builds
succeeded, and the resulting HTML verified the intended change. |
| Fixes a real user-visible bug | **PASS** — before the patch, `single`
renders inline with the command that prints it. |
| Important crash, security, corruption, or deadlock issue | **FAIL** —
the demonstrated impact is documentation readability. |
| Small and contained | **PASS** — one hunk, one documentation file, 12
insertions and 9 deletions. |
| No new feature or API | **PASS** — the commands, attribute, and driver
behavior are unchanged. |
| Applies to this checkout | **PASS** — identical preimage and clean
apply check. |

**9.3 Record:** The requested documentation-fix exception applies. The
local stable rules exclude trivial edits without user benefit.
Preserving the boundary between a command and its output provides a
concrete reader benefit beyond the comma edits. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9)

**9.4 Record:** Backport the patch to v7.3.6 as written.

### Verification

- **Phase 1.** A path-limited subject search located `af10d9c17a483`. I
  compared its full commit message and trailers with the supplied
  candidate.
- **Phase 2.** `git diff-tree --numstat` and `git show` verified the
  complete file inventory, line counts, single hunk, and unchanged
  command text.
- **Phase 3.** Range-limited `git blame`, `git show 318d97849fc2c`,
  ancestry tests, and direct tag-content checks established the origin
  and release boundary. Path-limited file and author logs checked
  related work. `MAINTAINERS` verified the review roles.
- **Phase 4.** `b4 dig -c`, `-a`, `-w`, and `-m` recovered the
  submission, revisions, recipients, and three-message thread. The
  patch-ID search returned a server error, but the author/subject
  fallback succeeded and a direct hunk comparison matched. I read both
  replies. Direct web and stable-archive searches were inconclusive.
- **Phase 5.** Source searches traced the admin-guide directive through
  the local ABI renderer, located the driver handlers, and confirmed the
  neighboring literal-block precedent.
- **Phase 6.** `git describe HEAD`, the Makefile version, blob
  comparison, working-file diff, file history, and `git apply --check
  --verbose` verified the target and clean applicability.
- **Phase 7.** The last 20 path-limited ABI commits and the ThinkPad LMI
  maintainer entry verified subsystem activity and ownership.
- **Phase 8.** I built the affected ABI file in isolation with the
  checkout’s `kernel_abi` Sphinx extension before and after the patch.
  Both builds exited successfully without diagnostics. HTML inspection
  found the three examples in prose paragraphs before the change and in
  three `<pre>` blocks afterward, with a preserved newline before
  `single`.
- **Phase 9.** I compared those results with the checkout’s stable rules
  and the requested documentation exception. The test covered the
  affected ABI file; a full documentation build was not performed.

**YES**

 .../testing/sysfs-class-firmware-attributes   | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-class-firmware-attributes b/Documentation/ABI/testing/sysfs-class-firmware-attributes
index 2713efa509b46..40e35fe97a7d8 100644
--- a/Documentation/ABI/testing/sysfs-class-firmware-attributes
+++ b/Documentation/ABI/testing/sysfs-class-firmware-attributes
@@ -397,22 +397,25 @@ Description:
 		unlimited attributes.
 
 		Read the attribute to check what save mode is enabled (single or bulk).
-		E.g:
-		# cat /sys/class/firmware-attributes/thinklmi/attributes/save_settings
-		single
+		E.g::
+
+		  # cat /sys/class/firmware-attributes/thinklmi/attributes/save_settings
+		  single
 
 		Write the attribute with 'bulk' to enable bulk save mode.
-		Write the attribute with 'single' to enable saving, after every attribute set.
+		Write the attribute with 'single' to enable saving after every attribute set.
 		The default setting is single mode.
-		E.g:
-		# echo bulk > /sys/class/firmware-attributes/thinklmi/attributes/save_settings
+		E.g::
+
+		  # echo bulk > /sys/class/firmware-attributes/thinklmi/attributes/save_settings
 
 		When in bulk mode write 'save' to trigger a save of all currently modified attributes.
-		Note, once a save has been triggered, in bulk mode, attributes can no longer be set and
+		Note, once a save has been triggered in bulk mode, attributes can no longer be set and
 		will return a permissions error. This is to prevent users hitting the 48+ save limitation
 		(which requires entering the BIOS to clear the error condition)
-		E.g:
-		# echo save > /sys/class/firmware-attributes/thinklmi/attributes/save_settings
+		E.g::
+
+		  # echo save > /sys/class/firmware-attributes/thinklmi/attributes/save_settings
 
 What:		/sys/class/firmware-attributes/*/attributes/debug_cmd
 Date:		July 2021
-- 
2.53.0

