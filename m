Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873213;
	b=wjNV0ZVnT5Kgpx3LbRPgwLWSdLMH9fZ4QyabyD8qp7ll9QoObiGEFrjSDLSrgAGy+mki
	 wKTTIgFmym9gjW1sEdq91sPZ+WPAK6OH0q8Jm0UFXT1UzzggT8Ou46MWdmGDZp8QO87qd
	 70qI63y0u46haCc2uY0GcFgiJL9RmtGsbrN2FjzNgM1z588348QFWHEvbVymcrJyQh85m
	 8GwlbLHKsZ86zudaKSBbBx3K2rhUoNX1dtmDpeLXsEXbNcdjMfKuYppjh6I3VzWiLKrL3
	 ZyvdFOVkcsiX42hsUNG+C2WvRGI3bh59ZmPZr/7dVcflyiiI9/tIlgbza9EikrX99Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873213;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=zt8kIcyhHuKAq9rgrJ1qqc0mK+Gr1C+2EqQXyMb4pG0=;
	b=A0hq6V+5lJkyX4PYzldUxiOZWpm2vmgrNHC4UhekYUSSzc3x9APwmLnpOmqnprzkSbfM
	 KfjjVP4OvYTyfqYYKjd78Xovr4SRlu5z/XuAL3bAHHPnyyyco/d45b5JaCuyieEtOw1GR
	 mM1iLki6wuoWJc7/xAZhIY8IPblE4AxzNbVmY2yNgdhN3wHXmUKJ+9YypPqsFVBglNHwb
	 1C+TBg59iPcklZ3laLn8pqbKgQ5tWfXJll7N6g7gv7M26M9sszdfuLzzBrm8ZxfV8EfWu
	 qcn0WOXUCF/BP5yiYIj7IbtpQvn2WVapFYp+olZLeUwXIi3rOWBTt6Tg1rJI6E8Hm4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+IR27Rp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB1C1606A339;
	Mon, 21 Dec 2026 17:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+IR27Rp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AF361F00AE7;
	Mon, 21 Dec 2026 17:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873212;
	bh=zt8kIcyhHuKAq9rgrJ1qqc0mK+Gr1C+2EqQXyMb4pG0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i+IR27RpWGfxiL/v15j9Nu2IBCeIqzXhGVIpNJdY3h4PjxIVFPq4rCHk4yskiIPoG
	 nGlNG2sAN7Ueo4WxUp+vUsOpDLdNrmH8WzrsxVLOaR9eTPaf0k4z42uJrZUsXdbdI9
	 VwDlngh/Yy/qZMXi2eYMI9ltmtdN1VVUwXVDy3uw65/VQQUbOJ4JrZOgLmgNxQr529
	 HrYCl7dwmJpYmjMQEZSM8v5rrq3YCEIa7ICDCcBmvPiIMz9lREsLutA+YlacDKVMYW
	 j+90qcLD3xfuuxXhVG51ePj5mwH08cw2C9JzqknIcwhh0LELDfDxwWJHDcUnOrJeGI
	 DkbINLORpJhqg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Sasha Levin <sashal@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] docs: kernel-doc: inform that '@' applies to other fields
Date: Mon, 21 Dec 2026 11:48:45 -0500
Message-ID: <20261221171316.1184659-10-sashal@kernel.org>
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

[ Upstream commit 5fccf2b932d6bfbf5340d9087b533f6821d6d9bc ]

The '@' sign applies to struct members, union members, and enum
values as well as function parameters. Document that.

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Signed-off-by: Jonathan Corbet <corbet@lwn.net>
Message-ID: <20260911184213.4143776-1-rdunlap@infradead.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The documentation correction in `5fccf2b932d6` should be backported to
the checked-out **Linux v7.3.6** tree. Its guide says `@name` denotes a
function parameter. I ran this tree’s kernel-doc on four examples and
verified that it also formats struct members, union members, and enum
values exactly as the patch describes. The patch applies cleanly and
changes one sentence.

### Phase 1 · Commit message

- **1.1 Record:** Subsystem `docs: kernel-doc`. The action verb is
  “inform.” The stated intent is to document the other meanings of `@`
  in kernel-doc descriptive text.
- **1.2 Record:** The complete trailer list is `Signed-off-by: Randy
  Dunlap <rdunlap@infradead.org>`, `Signed-off-by: Jonathan Corbet
  <corbet@lwn.net>`, and `Message-ID:
  <20260911184213.4143776-1-rdunlap@infradead.org>`. There are no other
  trailers.
- **1.3 Record:** The author identifies an omission in the guide and
  names the three missing cases. The message reports no crash, build
  failure, affected release, or user incident.
- **1.4 Record:** This is an explicit documentation correction. The diff
  contains no hidden implementation fix.

### Phase 2 · Diff

- **2.1 Record:** One file, `Documentation/doc-guide/kernel-doc.rst`,
  with two lines added and one removed. One prose hunk changes. No
  function is modified.
- **2.2 Record:** The `@parameter` entry formerly named only function
  parameters. The replacement also names struct members, union members,
  and enum values. It preserves the explanation that `@` provides
  formatting without creating a cross-reference. [Local
  guide](/home/sasha/linux-cve/Documentation/doc-guide/kernel-
  doc.rst:424)
- **2.3 Record:** The defect is incomplete reference documentation. A
  reader looking up inline markup receives an incomplete list of
  supported uses.
- **2.4 Record:** The change is minimal and matches the tested formatter
  output. It edits no parser, build rule, API, or running-kernel path.

### Phase 3 · Git history

- **3.1 Record:** Blame attributes the sentence to Jani Nikula’s
  `17defc282fe6`, “Documentation: add meta-documentation for Sphinx and
  kernel-doc.” Ancestry checks place it after v4.7 and in v4.8-rc1,
  v4.8, and local `HEAD`. The wording dates to v4.8.
- **3.2 Record:** There is no `Fixes:` target to follow. The origin
  above was established independently through blame.
- **3.3 Record:** File history includes `dd3e817e879c8`, which added
  nearby `%CONST` examples, and `213a1765719d4`, which documented
  `define` elsewhere in the guide. Neither is a prerequisite. The latter
  accounts for the **only** file difference between local `HEAD` and the
  candidate’s parent.
- **3.4 Record:** Randy Dunlap is a listed documentation reviewer and
  authored earlier guide corrections, including the `%CONST` examples.
  Jonathan Corbet, who signed off and committed the change, is the
  listed documentation maintainer. [MAINTAINERS](/home/sasha/linux-
  cve/MAINTAINERS:7793)
- **3.5 Record:** The commit cites no prerequisite. It uses existing
  markup, and its diff applies independently to the local file.

### Phase 4 · Mailing lists

- **4.1 Record:** `b4 dig` matched the submission by author and subject
  after its patch-ID query returned a server error. `b4 dig -a` found
  one revision, v1. The retrieved thread contains the patch and Corbet’s
  reply, “Applied, thanks.” Neither message raises an objection,
  requests changes, or nominates it for stable.
  [Submission](https://lore.kernel.org/linux-
  doc/20260911184213.4143776-1-rdunlap@infradead.org/) · [Maintainer
  reply](https://lore.kernel.org/linux-
  doc/87a4pi9w30.fsf@trenco.lwn.net/)
- **4.2 Record:** `b4 dig -w` identified Randy Dunlap, Jonathan Corbet,
  Shuah Khan, Mauro Carvalho Chehab, `linux-doc`, and `linux-kernel`.
  Corbet’s reply confirms his involvement. The thread contains no
  independent test report.
- **4.3 Record:** There is no `Reported-by:` or bug-report link, and the
  retrieved thread identifies no affected-user count.
- **4.4 Record:** The submission was a single unnumbered `[PATCH]`. `b4`
  found no companion patch or later revision.
- **4.5 Record:** A web search restricted to the stable archive returned
  no results. Direct archive queries were inaccessible, so separate
  stable-list discussion remains **unverified** and carries no weight in
  the decision.

### Phase 5 · Code semantics

- **5.1 Record:** No function changes. The relevant existing
  implementation is `RestFormat`, whose `type_param_ref` rule converts
  `@name` to reStructuredText strong emphasis. [Formatter
  rule](/home/sasha/linux-cve/tools/lib/python/kdoc/kdoc_output.py:291)
- **5.2 Record:** The kernel-doc command selects `RestFormat` for
  reStructuredText output. The Sphinx `kernel-doc` directive also
  invokes the documentation libraries to parse and render source
  comments. [Command](/home/sasha/linux-cve/tools/docs/kernel-doc:325) ·
  [Sphinx directive](/home/sasha/linux-
  cve/Documentation/sphinx/kerneldoc.py:223)
- **5.3 Record:** `output_highlight()` passes descriptive text to
  `highlight_block()`, which applies the substitutions. The `@name` rule
  emits `**name**` without a cross-reference target. [Highlighting
  implementation](/home/sasha/linux-
  cve/tools/lib/python/kdoc/kdoc_output.py:117)
- **5.4 Record:** I exercised the userspace command on a function,
  struct, union, and enum, each with an inline `@name` in its
  description. All four produced the expected emphasis. The command
  exited successfully with empty stderr.
- **5.5 Record:** The same guide already documents `@member:`
  declaration entries for structs, unions, and enums. It also shows
  inline member references such as `@bar2` and `@foo.bar2`. The
  correction makes the highlighting reference consistent with those
  examples. [Declaration syntax](/home/sasha/linux-
  cve/Documentation/doc-guide/kernel-doc.rst:178) · [Inline
  examples](/home/sasha/linux-cve/Documentation/doc-guide/kernel-
  doc.rst:318)

### Phase 6 · Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The Makefile independently reports `7.3.6`. The
  incomplete sentence is present at line 425. [Local
  passage](/home/sasha/linux-cve/Documentation/doc-guide/kernel-
  doc.rst:425)
- **6.2 Record:** `git apply --check` passed on the exact commit diff.
  No backport adjustment is needed.
- **6.3 Record:** The local file still contains the original wording,
  and the path-limited local history search found no equivalent subject.
  The other examples in the guide leave this specific reference entry
  incomplete.

### Phase 7 · Subsystem

- **7.1 Record:** **PERIPHERAL for runtime criticality.** The affected
  file is the documentation authoring guide. Its audience is people
  writing or reviewing kernel-doc comments.
- **7.2 Record:** The latest 20 local commits under `Documentation/doc-
  guide/` show ongoing maintenance, including updates to markup, tooling
  locations, and build guidance. Blame establishes the age of this
  particular sentence independently of that activity.

### Phase 8 · Impact and risk

- **8.1 Record:** The affected population is readers of the v7.3.6
  kernel-doc guide, independent of hardware or kernel configuration.
- **8.2 Record:** The issue arises when a reader consults the inline
  highlighting entry for a member or enum value. The formatter test ran
  as UID 1000. No timing, privilege, or kernel runtime condition is
  involved. How frequently readers encounter the omission is unverified.
- **8.3 Record:** **LOW severity.** The demonstrated failure is
  inaccurate guidance. The existing formatter produces the correct
  output in all four cases.
- **8.4 Record:** The benefit is modest and concrete. Readers get an
  accurate reference for the tool shipped with this tree. Regression
  risk is very low because the tested change is confined to prose and
  applies without modification.

### Phase 9 · Stable decision

- **9.1 Record:** Evidence for backporting includes the verified local
  omission, four passing formatter examples, maintainer acceptance, and
  a clean standalone patch. The limiting consideration is low severity.
  Separate stable-list discussion and the number of affected readers
  remain unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. The
  local stable rules exclude trivial edits without user benefit. This
  correction supplies missing technical information. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:10)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | All four documented cases
  produced the claimed markup locally. |
  | Fixes a real user-facing bug | PASS | The local reference omits
  three supported uses. |
  | Important crash, security, corruption, or comparable issue | FAIL |
  The impact is limited to documentation accuracy. |
  | Small and contained | PASS | One guide, one hunk, +2/−1. |
  | No new feature or API | PASS | The formatter already implements the
  behavior. |
  | Applies to this tree | PASS | The exact patch passed `git apply
  --check`. |

- **9.3 Record:** The **documentation-fix exception** specified in the
  review criteria applies.
- **9.4 Record:** The verified documentation benefit and very low
  backport risk justify inclusion in v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | `git rev-parse`, `git describe HEAD`, and the Makefile established
the target. The matching project directory had no memory index. The
local `master` predates submission, so a path-limited search through
`v7.4-rc4` located the exact commit. `git show` verified its author,
body, and trailers. Initial sandbox commands failed at startup because
`/tmp` was full. The read-only checks succeeded outside it. |
| 2 | `git show --numstat --patch` verified the sole file, +2/−1 count,
and complete hunk. `rg` located the original wording in the checkout. |
| 3 | `git blame -L 424,426`, `git show`, and `git merge-base --is-
ancestor` established provenance and release boundaries. Path-limited
file, author, and `@parameter` history searches checked related work.
`MAINTAINERS` verified the reviewer and maintainer roles. |
| 4 | `b4 dig -c`, `-a`, `-w`, and `-m` recovered the submission,
revision, recipients, and two-message thread. Direct web retrieval
failed, direct HTTP and Atom requests returned 403, and the stable-
specific web search returned no results. `b4 --help` confirmed the mbox
option after an unsupported configuration-display option failed. |
| 5 | Inspected the local CLI, Sphinx directive, formatter, and guide
examples. Ran `tools/docs/kernel-doc -rst` against four in-memory
declarations and checked each descriptive output line. All assertions
passed. |
| 6 | Compared the relevant working files with `HEAD`, compared the
guide with the candidate’s parent, searched local file history, and ran
`git diff --check` and `git apply --check`. The sole parent-file
divergence is unrelated, and the patch passed both checks. |
| 7 | Read the `DOCUMENTATION` entry in `MAINTAINERS` and the latest 20
path-limited `Documentation/doc-guide/` commits. |
| 8 | Checked the test UID, actual output, and patch scope. These
establish unprivileged tool use, correct existing rendering, and
documentation-only impact. Reader frequency remains unverified. |
| 9 | Compared the evidence with the checked-out stable rules and the
requested documentation exception. The focused formatter test passed. A
full Sphinx build was not run. |

**YES**

 Documentation/doc-guide/kernel-doc.rst | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/doc-guide/kernel-doc.rst b/Documentation/doc-guide/kernel-doc.rst
index 8f4042be23104..48f62e59c455f 100644
--- a/Documentation/doc-guide/kernel-doc.rst
+++ b/Documentation/doc-guide/kernel-doc.rst
@@ -422,7 +422,8 @@ Domain`_ references.
   Function reference.
 
 ``@parameter``
-  Name of a function parameter. (No cross-referencing, just formatting.)
+  Name of a function parameter, struct member, union member, or
+  enum value. (No cross-referencing, just formatting.)
 
 ``%CONST``
   Name of a constant. (No cross-referencing, just formatting.)
-- 
2.53.0

