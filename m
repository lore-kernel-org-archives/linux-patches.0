Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873346;
	b=YIfeIre4JEWGqSOlfKo2P5iwBcTzV6dLOXnRxNPruyFkchXK6xOzAUrwC8HDdbNgI4GA
	 z/1FuMHK8OAKDUmyXqfvzJFpwLN7YXppnv9l+aQOf5y1rNZMu/A8zfZNw2zlmoVTVvCwp
	 I+VnfMTdglA4msH/yBjKYywf5Gmkoz/cH5peeBWgLE2XUfvKAJECJS1kv0oSHBnVVMiHX
	 oZLoxjO6SW1Fe7Pke361SkIjnESBWj8tkNbYUkgaC0vt56XAcTLKsx8EiAqdjf6ucaeM6
	 5yOgruOFX/EYdB9gdCSLQYhVkhvYvq7HI5YpnzAu5LAsARGCIO+ggwk8eLITikn14gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873346;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=mmYzP1Ov7GhNGQ2QvsgJjrHqLARpNdmHHxykH9wnqq8=;
	b=Rm5HqO2c3S6e7GlYmNHcsFkkR2k0lxbsGnzri/FwpKr2TMNyZgvDQAx9nHJOt6mD7y24
	 XHaLYmFxnhNpuXPscCI/2wTeVEvEzquRdN1+5HcapemVjagf5ta1MVWL0MkAI3RKONfWE
	 FUf0UwJ3YzPI29FrIDfcIQv3AXEUXiJEzE6FuYEPwl9G/Mwj6q/npt2OIi65N0l1NXCw1
	 M/urXVEKKL3lDhIdIlDemPjhdnkPefwsX4wIA9j/N/igN0xuSbbeVgcQAwDqbGp+9tsis
	 o2KTjBG0gP4Lx6IdJKRX7ywDwHgMNrhhJk4u4fu2RGHtGg/MdzlbQFTAFHhSpGK9WVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ck6KOzaE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE177607350E;
	Mon, 21 Dec 2026 17:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ck6KOzaE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4EB41F000E7;
	Mon, 21 Dec 2026 17:15:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873346;
	bh=mmYzP1Ov7GhNGQ2QvsgJjrHqLARpNdmHHxykH9wnqq8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ck6KOzaEec3v4wXU5ZsuZJuoLFIR70zmu3llKC4JGL91izpHmPnrZZxYvbfUYo7fT
	 kDT2D9ZFIceYlzJ8h9SHBDbdbQ1mjFR61bAHFyRe83KKk2LlxNMLFWSXtgCXJLttFO
	 Bei23PuS9FRfs79x1+c99gzCvZ7HJ0ZA5+QqVQ4CUDQ12B75OT7b9Axw6LpVRcMCSC
	 dL53r3NhrloensSwOGYtkR1aprcuDf6+44hkKFpmlqLGxgXr/fDUZHSiqfEDEx2k0/
	 WKJG6Fp3nF2ZKaMXpWcNndUtLjNZNtIOYv2sKWp1/WO/iJ2FB2JvibaKp03TXfT01r
	 4vQ0tar0T+WFg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] docs: ABI: auxdisplay: use literal blocks for commands
Date: Mon, 21 Dec 2026 11:49:57 -0500
Message-ID: <20261221171316.1184659-82-sashal@kernel.org>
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

[ Upstream commit f63dc0eea92d07c5bb799a406571b555cd2bbd97 ]

Use literal blocks for console I/O to separate it from the
surrounding text. Otherwise the lines run together, without any
clear break before or after the commands.

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `f63dc0eea92d` to the checked-out **v7.3.6** tree. Its
generated ABI documentation shows the `num_chars` return value as
`“16n”`. With the patch, it shows `"16\n"` as intended. The same fix
preserves straight shell quotes and command boundaries in the other two
examples. The patch applies cleanly and changes only documentation.

## Verification

### Phase 1 — Commit message

- **1.1 Record:** The subject prefix is `docs: ABI: auxdisplay` and the
  verb is `use`. The stated intent is to render console commands and
  output as literal blocks.
- **1.2 Record:** `git show` identified exactly two trailers, `Signed-
  off-by: Randy Dunlap <rdunlap@infradead.org>` and `Signed-off-by: Andy
  Shevchenko <andriy.shevchenko@linux.intel.com>`.
- **1.3 Record:** The author describes command lines running together in
  the rendered documentation because the examples lack literal-block
  markup. The message gives no affected release, crash trace, or
  separate bug report.
- **1.4 Record:** The formatting change fixes a reader-visible error.
  Rendering both revisions also exposed a consequence beyond the stated
  line-break problem: ordinary prose processing changes the quotation
  marks and consumes the backslash in the expected output.

### Phase 2 — Diff and rendering

- **2.1 Record:** `git show --stat` and the blob diff verified one file,
  six insertions, three deletions, and three changed example headings.
  No function changes. [Local ABI file](/home/sasha/linux-
  cve/Documentation/ABI/testing/sysfs-auxdisplay-linedisp:14)
- **2.2 Record:** Each edit changes `Example:` to `Example::` and adds a
  blank line. For `message`, the `echo` and `cat` commands become a two-
  line literal block. For `num_chars`, the single `cat` command retains
  the literal `"16\n"` in its annotation. For `scroll_step_ms`, the
  write and read commands become a two-line block and the annotation
  retains `"250\n"`.
- **2.3 Record:** The failure is in documentation rendering. Inspection
  of the generated HTML found all three examples in ordinary `<p>`
  elements before the patch and in `<pre>` elements afterward. The
  original HTML contained typographic quotation marks and omitted the
  backslashes in all three examples.
- **2.4 Record:** Focused Sphinx builds using this checkout’s ABI
  extension and both ABI guide pages passed with warnings treated as
  errors before and after the change. Inspection confirmed the corrected
  text and line counts. An initial symbols-only build warned about
  missing file-index references, which the companion page supplied in
  the final test.

### Phase 3 — Git history

- **3.1 Record:** `git blame` attributed the `message` and
  `scroll_step_ms` examples to `1cdaf601ef2e3`, and `num_chars` to
  `e25063466d6d3`. Ancestry checks placed both documentation changes
  after v6.18 and in v6.19-rc1. The earlier `KernelVersion` fields
  describe the interfaces themselves.
- **3.2 Record:** There is no `Fixes:` trailer to follow. `git show` and
  ancestry checks independently confirmed both introducing commits are
  in local `HEAD`.
- **3.3 Record:** The file-limited log showed only those two commits at
  `HEAD`. The candidate’s file history showed the literal-block patch
  immediately after them, with no intervening edit to the file.
- **3.4 Record:** `MAINTAINERS` lists Randy Dunlap as a documentation
  reviewer and Andy Shevchenko as the auxdisplay maintainer. Author-
  scoped history also showed Dunlap’s prior ABI documentation fixes,
  including `a888754e51e91` and `72f4d6fca699a`. [Documentation
  maintainers](/home/sasha/linux-cve/MAINTAINERS:7793) · [Auxdisplay
  maintainers](/home/sasha/linux-cve/MAINTAINERS:4391)
- **3.5 Record:** The diff uses only reStructuredText syntax. The file
  history, exact preimage match, and successful local render establish
  that it needs no prerequisite patch.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig -c` recovered the submission by author and
  subject after its patch-ID query returned a server error. `b4 dig -a`
  found one revision, v1. The downloaded thread contained the submission
  and Shevchenko’s upstream acceptance naming the exact commit. It
  contained no objection, requested revision, or stable nomination. [Sub
  mission](https://lore.kernel.org/all/20260921044555.90187-1-
  rdunlap@infradead.org/) · [Maintainer reply](https://lore.kernel.org/a
  ll/179027746188.869200.10514116524330264859.b4-ty@b4/)
- **4.2 Record:** `b4 dig -w` listed Dunlap, `linux-
  kernel@vger.kernel.org`, Jean-François Lessard, Shevchenko, and
  auxdisplay reviewer Geert Uytterhoeven. The thread records a reply
  from Shevchenko.
- **4.3 Record:** There is no `Reported-by:` or `Link:` trailer. The
  submission describes the symptom directly. The number of affected
  readers is unverified.
- **4.4 Record:** The maintainer’s reply identifies this as `[1/1]`. The
  revision search and thread showed a standalone patch.
- **4.5 Record:** Initial web fetches failed. Direct archive access then
  succeeded, and stable-list searches for the subject and for the
  filename with “literal blocks” both explicitly returned no results. No
  stable-specific discussion was found by those searches.

### Phase 5 — Code semantics

- **5.1 Record:** No kernel or documentation-tool function is modified.
  Semcode was unavailable, so I inspected the diff and traced the
  documentation consumer in source.
- **5.2 Record:** The admin guide includes these descriptions through
  `.. kernel-abi:: testing`. This is a documentation-build path. [ABI
  guide directive](/home/sasha/linux-cve/Documentation/admin-guide/abi-
  testing.rst:21)
- **5.3 Record:** `KernelCmd.run()` consumes `AbiParser.doc()` output
  and passes it to `do_parse()`, which invokes the nested
  reStructuredText parser. [Sphinx extension](/home/sasha/linux-
  cve/Documentation/sphinx/kernel_abi.py:98)
- **5.4 Record:** Building the guide reached that path and reproduced
  the defect. Reading or writing a device’s sysfs attributes does not
  execute the changed text.
- **5.5 Record:** A nearby ABI document uses the same `Example::`, blank
  line, and indented example pattern. [IIO ABI
  example](/home/sasha/linux-cve/Documentation/ABI/testing/sysfs-bus-
  iio-distance-srf08:15)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, confirmed by
  the Makefile. All three affected headings exist at lines 14, 26, and
  38. The initial sandbox command failed because `/tmp` had exhausted
  its inodes. The retried checkout checks succeeded. The matching
  project directory had no memory index.
- **6.2 Record:** The local file and the candidate’s parent both resolve
  to blob `55f1b559e84ebe015d1b837366b9c54c848ea3e5`. `git apply --check
  --verbose` passed without adjustments.
- **6.3 Record:** The file-limited log and subject search found no
  intervening correction. The before-build independently confirmed the
  defect is present at `HEAD`.

### Phase 7 — Subsystem context

- **7.1 Record:** **Peripheral.** The affected material is the ABI
  reference for auxdisplay character line displays.
- **7.2 Record:** The last 20 `drivers/auxdisplay` history entries
  showed ongoing driver maintenance. The specific ABI file had only its
  two originating commits in this checkout.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is readers of the rendered
  line-display ABI reference, particularly those using its commands and
  expected outputs.
- **8.2 Record:** Rendering the affected page reproduced the problem
  without hardware, privileges, or a timing condition.
- **8.3 Record:** **Low severity.** The page presents shell syntax and
  expected output inaccurately. The diff has no kernel runtime effect.
- **8.4 Record:** The benefit is narrow and demonstrated. Regression
  risk is very low because the edits are confined to three example
  headings and the corrected HTML was verified.

### Phase 9 — Stable decision

- **9.1 Record:** The evidence favoring backport is the reproduced
  output error, exact local preimage, clean apply, and successful
  rendering test. The limiting factor is the low severity. Reader
  incidence remains unverified and does not drive the decision.
- **9.2 Record:** The six requested checks are assessed below. The local
  rules exclude trivial edits without user benefit. Preserving the
  actual shell syntax and return values gives this edit a concrete
  benefit. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Before-and-after Sphinx builds
and HTML inspection |
| Fixes a real user-facing bug | PASS | All three rendered examples lost
literal characters |
| Important crash, security, corruption, or deadlock issue | FAIL | Low-
severity documentation defect |
| Small and contained | PASS | One ABI file, six insertions and three
deletions |
| No new feature or API | PASS | Only example markup changes |
| Applies to the local tree | PASS | Identical preimage and successful
apply check |

- **9.3 Record:** The requested documentation-fix exception applies. The
  fix restores the literal content readers need to use the examples.
- **9.4 Record:** For this v7.3.6 checkout, the verified correction
  justifies the small backport.

**YES**

 Documentation/ABI/testing/sysfs-auxdisplay-linedisp | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-auxdisplay-linedisp b/Documentation/ABI/testing/sysfs-auxdisplay-linedisp
index 55f1b559e84eb..ac9e96448b960 100644
--- a/Documentation/ABI/testing/sysfs-auxdisplay-linedisp
+++ b/Documentation/ABI/testing/sysfs-auxdisplay-linedisp
@@ -11,7 +11,8 @@ Description:
 
 		Writing an empty string clears the display.
 
-		Example:
+		Example::
+
 		  echo "Hello World" > message
 		  cat message			# Returns "Hello World\n"
 
@@ -23,7 +24,8 @@ Description:
 		Read-only attribute showing the character width capacity of
 		the line display device. Messages longer than this will scroll.
 
-		Example:
+		Example::
+
 		  cat num_chars		# Returns "16\n" for 16-char display
 
 What:		/sys/.../scroll_step_ms
@@ -35,7 +37,8 @@ Description:
 
 		Setting to 0 disables scrolling. Default is 500ms.
 
-		Example:
+		Example::
+
 		  echo "250" > scroll_step_ms	# 4Hz scrolling
 		  cat scroll_step_ms		# Returns "250\n"
 
-- 
2.53.0

