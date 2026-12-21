Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874409;
	b=D67lEVK9AIWi4cyR7gctFmIDRj4u7EGIOThhIgtF2nIw73LqL1NEbiq/hDj+NoRkCmVQ
	 M9LctOo4uLX43t/nBex9WWIVhhP5KsEuaKN1XHsghmbsgakIWvocFvrON2FtgkckfL9T9
	 w12MCwh+/8Va5Oqrzu+0UIRCd2Wco3cYuezY6qrXDKNr1vSTgsnWSfr7uQD5Fj/SnyXq9
	 Ro/ddbOeP+DG68tsKVZUMzJ4OmaTAMSw+NE98WKrP474C+gkKQm8E2OuVxvRWlnoEstI9
	 JQKKJWsXbUaYI6WNMa2hZbaIRmFRP0KejOP7mbVQRf1637xjvUhl8QvEQ+jI84GGmhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874409;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=p/vy+3t+ZBltwj35qToX7wICyajHIVhqPDWeDIxDIuM=;
	b=pSmc5i3ruYqWT+6Eg91Ndh7z2FS+4s9f4U3T0hMhSESioCf3lRmmvl1nRFcVCBdD9sol
	 NOdONeqzi3xtBmUeNUIspGWE0HXoh5JHY2nxKlU4luo8/vEHcEWpgj8916yz+hg5nrRha
	 qBYAOKj/RSdIs5fJ9ypH3CVbdYHGYJ+CDdRgA8q6eIuNQgESfJ7660X5sYB8iJ3sIANWb
	 d/Gi3nAgkQwruuoGF9l84uhR33j94MR7OFOZ5OzhsB9h8coHdXchx4/uDrTeHrlD7frmW
	 0xkNUbZ1Z4Wdva7WtCnb+sJMktDBY4EJgKTtrwOG3wdLp4AIDXojgnWtChqgDFN+B0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeF1VwAW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24DA61142E1;
	Mon, 21 Dec 2026 17:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeF1VwAW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 183381F008B4;
	Mon, 21 Dec 2026 17:33:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874408;
	bh=p/vy+3t+ZBltwj35qToX7wICyajHIVhqPDWeDIxDIuM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BeF1VwAWp5MkQpAW0sh45dmP2j3RuwY2I9MYyQXDCVNO/2IhMfjo4leUCbjpIwMUR
	 qOktRXlFv/maCh5rAoOB2X+DLWVxo1R9mpb7R2HiphPqdjnnS11rEhPpClQZzaffMm
	 xjFCWuyKJwCn02ldr1Eh1tWFyH0K/pzJ/YPISeIj3QDoIBBFmVLYDp3M5+D0jeQuTI
	 vgDxAhaZrL0yzqxWBFH89CE4vT/lPG+gmeXh/ti7KH7brFtnhcyBH5HCPFH9RyJ+2G
	 fJO9wvZetHL6T+ZUxxnUEc5F83tTGOkoWr+c5HomY/SPWfvkcuO5QVyfs5QM0VbFUk
	 EWONyim8wGuww==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] docs: ABI: OCP TimeCard: use literal blocks for commands
Date: Mon, 21 Dec 2026 11:59:20 -0500
Message-ID: <20261221171316.1184659-645-sashal@kernel.org>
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

[ Upstream commit dbb8d2dc0d2f3b7b64a8384db124e0fdc01fea10 ]

Use literal blocks for 'echo' commands to separate them from
the surrounding text. Otherwise the lines run together, without any
clear break before or after the commands.

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Link: https://patch.msgid.link/20260921044830.95981-1-rdunlap@infradead.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `dbb8d2dc0d2f` to the checked-out **v7.3.6** tree. I reproduced
the defect in its generated ABI guide. A text browser displayed all
three TimeCard commands on one line. When I pasted that line into Bash
against a temporary file, the first `#` commented out the second and
third commands, including `echo 0 > signal`. With the patch, the guide
displayed three separate lines and Bash executed all three. The patch
applies cleanly. [Affected ABI entry](/home/sasha/linux-
cve/Documentation/ABI/testing/sysfs-timecard:146)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `docs: ABI: OCP TimeCard`. Action verb `use`.
The stated intent is to preserve command boundaries with a
reStructuredText literal block. |
| 1.2 Trailers | `Signed-off-by: Randy Dunlap <rdunlap@infradead.org>`,
`Link:
https://patch.msgid.link/20260921044830.95981-1-rdunlap@infradead.org`,
`Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. These are the
complete trailers. |
| 1.3 Body | The author describes commands running together in the
rendered text and identifies the missing literal block as the cause. The
message names no affected version and reports no kernel failure. |
| 1.4 Hidden fix | The documentation defect is explicit. The shell-
comment consequence was independently verified in this review. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `Documentation/ABI/testing/sysfs-timecard`,
one hunk, five insertions and three deletions. No function changes. |
| 2.2 Before and after | The three `echo` lines were ordinary paragraph
text. The patch inserts `::` and a blank line, then indents the
commands. Their arguments, redirections and comments are identical. |
| 2.3 Mechanism | The original HTML put the commands in one `<p>`,
allowing their line breaks to collapse. The patched HTML puts them in
one `<pre>` that preserves each line break. |
| 2.4 Quality | The change is confined to the affected example. Both
versions passed the focused Sphinx build with warnings treated as
errors. The browser check verified the intended difference. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | On both local `HEAD` and the candidate’s parent, all three
commands trace to Jonathan Lemon’s `ff1d56cb2653e`, “docs: ABI: Document
new timecard sysfs nodes.” Ancestry checks place their introduction in
the v5.18 merge window, present by v5.18-rc1. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow. The
introducing commit identified by blame is an ancestor of local `HEAD`. |
| 3.3 File history | The local path has four commits. The latest,
`40bec579d4c71`, updated other TimeCard ABI content. Blame still assigns
the examples to their 2022 introduction. |
| 3.4 Author | The local `MAINTAINERS` lists Randy Dunlap as a
documentation reviewer. His ABI history includes other rendering fixes,
including table-border repair `b056f21a38276`. [Documentation
maintainers](/home/sasha/linux-cve/MAINTAINERS:7793) |
| 3.5 Dependencies | The patch references no prerequisite. Applying and
rendering it against the local file verified that it works
independently. |

### Phase 4 — Mailing-list review

| Step | Record: |
|---|---|
| 4.1 Original discussion | `b4 dig` recovered the submission by author
and subject after its patch-ID lookup returned a server error. It found
one revision, v1. The retrieved thread contained the submission and an
automated application notice. Neither message raised an objection,
requested a revision or nominated it for stable. [Original submission](h
ttps://patch.msgid.link/20260921044830.95981-1-rdunlap@infradead.org) ·
[Thread reply](https://lists.openwall.net/linux-kernel/2026/09/24/133) |
| 4.2 Review recipients | `b4 dig -w` confirmed that TimeCard maintainer
Vadim Fedorenko, ABI contact Jonathan Lemon, Jakub Kicinski, Jonathan
Corbet, Shuah Khan, and the netdev, linux-doc and linux-kernel lists
were included. The thread records no independent `Reviewed-by` or
`Tested-by`. |
| 4.3 Bug report | The commit link leads to the patch itself. The thread
contains the author’s report of the rendering defect. The number of
affected readers is unknown. |
| 4.4 Series | The TimeCard change was submitted as a standalone
`[PATCH]`. Dunlap posted similar edits for other ABI documents the same
day. The isolated build confirms those edits are unnecessary for this
backport. [Mailing-list index](https://lists.openwall.net/linux-
kernel/2026/09/21/) |
| 4.5 Stable discussion | The web search found no separate stable
discussion. Direct stable-archive queries returned HTTP 403, and mirror
attempts did not resolve the question. Any discussion outside the
retrieved thread remains unverified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The diff changes the description of
`/sys/class/timecard/ocpN/genX/signal`. It modifies no function. |
| 5.2 Callers | Runtime callers are inapplicable. The consumer of the
changed text is the admin guide’s `kernel-abi` directive. [Guide entry
point](/home/sasha/linux-cve/Documentation/admin-guide/abi-
testing.rst:21) |
| 5.3 Callees | The documentation extension reads entries through
`AbiParser.doc()` and passes their reStructuredText to `nested_parse()`.
[Sphinx extension](/home/sasha/linux-
cve/Documentation/sphinx/kernel_abi.py:171) |
| 5.4 Reachability | Building the testing ABI guide and viewing the
resulting page reproduced the defect without TimeCard hardware or
privileges. |
| 5.5 Similar patterns | The three affected lines are the only `echo`
examples in the local TimeCard file. The neighboring PCI ABI
documentation also uses literal blocks for examples. [PCI ABI
example](/home/sasha/linux-cve/Documentation/ABI/testing/sysfs-bus-
pci:11) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe --exact-match HEAD` returned `v7.3.6`,
at `1a0388846138`. The original commands are present at lines 159–161.
[Local commands](/home/sasha/linux-cve/Documentation/ABI/testing/sysfs-
timecard:159) |
| 6.2 Application | `git apply --check --verbose` succeeded at a
−29-line offset. Comparison with the candidate’s parent accounted for
the offset with an unrelated `cpld_status` entry earlier in the file. No
backport edit is needed. |
| 6.3 Equivalent fix | The local file history contains no literal-block
fix for this entry. Rendering local `HEAD` directly confirmed the defect
persists. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. The affected
material is the userspace ABI guide for one OpenCompute PTP TimeCard
attribute. [Driver configuration](/home/sasha/linux-
cve/drivers/ptp/Kconfig:211) |
| 7.2 Activity | The ABI documentation directory has changes through
November 2026. The most recent local change to the TimeCard file itself
was in September 2024. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Readers consulting the rendered TimeCard signal-
generator instructions. |
| 8.2 Trigger | Viewing the original HTML collapses the command
boundaries in the tested browser. Copying that displayed line into Bash
also reproduces the command loss. Neither test requires privileged
access. |
| 8.3 Severity | **LOW**. The verified consequence is misleading
operational documentation. The temporary-file test demonstrated that the
final stop command is skipped when the collapsed line is pasted. No
hardware outcome was tested or reported. |
| 8.4 Balance | The benefit is narrow and demonstrated. Regression risk
is very low because the patch changes only example markup, preserves the
command text, and passes the focused rendering test. |

### Phase 9 — Stable criteria and decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** reproducible loss of command boundaries, a
verified copy-and-paste consequence, a tested one-hunk repair and clean
local application. **Against:** low severity and a narrow readership.
**Unresolved:** affected-reader count and separate stable-list
discussion. Neither uncertainty drives the decision. |
| 9.2 Stable rules | **1. Correct and tested — PASS.** Sphinx, browser
and shell checks agree. **2. Real user-facing bug — PASS.** The
displayed example loses two commands when pasted as one line. **3.
Serious runtime issue — FAIL.** The established impact is limited to
documentation. **4. Small and contained — PASS.** One hunk, +5/−3. **5.
No new feature or API — PASS.** Only markup changes. **6. Local
applicability — PASS.** The unmodified patch applies and renders
correctly. |
| 9.3 Exception | The requested documentation-fix exception applies. The
local stable rules exclude trivial edits *without user benefit*.
Preserving the boundaries of executable examples supplies a concrete
benefit here. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15) |
| 9.4 Decision | Include the documentation fix in this v7.3.6 tree. |

### Verification

- **Phase 1.** Checked the Makefile, exact `HEAD` tag, scoped subject
  search and full commit message. The matching project had no memory
  directory. Initial sandbox startup failed because `/tmp` had exhausted
  its inodes. The checkout checks then completed with approved access.
- **Phase 2.** Inspected the complete `git show` diff and compared
  generated HTML. The initial one-page build warned about the omitted
  companion ABI index. Repeating the test with both index pages passed
  `sphinx-build -W` before and after.
- **Phase 3.** Ran line-range blame on both revisions, inspected the
  introducing commit, checked release and local ancestry, and read path-
  limited file and author histories. Confirmed the author’s role against
  `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig` with `-c`, `-a`, `-w` and `-m`, read the
  two-message thread, and checked the mailing-list index. Direct web
  fetches failed. The thread was recovered through `b4`; separate
  stable-list discussion remains unverified.
- **Phase 5.** Read the ABI guide directive, parser and Sphinx
  extension. Searched the TimeCard and nearby ABI files for command
  examples and literal-block syntax.
- **Phase 6.** Compared the local file with `HEAD` and the candidate’s
  parent, searched its history for an equivalent fix, and ran `git apply
  --check --verbose`. The only application difference was the verified
  line offset.
- **Phase 7.** Checked the driver’s Kconfig and maintainer entries, the
  last 20 ABI-directory commits, and the TimeCard file history.
- **Phase 8.** Inspected `<p>` and `<pre>` output and rendered both
  pages with Lynx. It displayed one command line before and three after.
  Bash tracing against an ordinary temporary file recorded one `echo`
  before and three after.
- **Phase 9.** Read the checked-out stable rules and confirmed the
  candidate is an ancestor of `origin/master`. The recommendation rests
  on the reproduced reader-facing defect and its tested local fix.

**YES**

 Documentation/ABI/testing/sysfs-timecard | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-timecard b/Documentation/ABI/testing/sysfs-timecard
index 3ae41b7634ac9..296324d798b39 100644
--- a/Documentation/ABI/testing/sysfs-timecard
+++ b/Documentation/ABI/testing/sysfs-timecard
@@ -156,9 +156,11 @@ Description:	(RW) Used to start the signal generator, and summarize
 
 		    period [duty [phase [polarity]]]
 
-		echo 500000000 > signal       # 1/2 second period
-		echo 1000000 40 100 > signal
-		echo 0 > signal               # turn off generator
+		::
+
+		  echo 500000000 > signal       # 1/2 second period
+		  echo 1000000 40 100 > signal
+		  echo 0 > signal               # turn off generator
 
 		Period and phase are specified in nanoseconds.  Duty cycle is
 		a percentage from 1-99.  Polarity is 1 or 0.
-- 
2.53.0

