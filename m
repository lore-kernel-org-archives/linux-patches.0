Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874025;
	b=wOSzhqWUD6ll/KbsjtFlKxWfBAxmukS/W8kJsgzCQsdYMSRNiILah+G6Kkwj59PE2/oy
	 btPGL/1VUBtjuU/hDZK8p7D029mcoC8C7jqjrXnsfLlaWX0yTF0K7LEbw5GurKk//CuWG
	 cca9LVvc/vmL8yHjSe70V2EVQCC7n0u2Dy20SAOOFRbip9RMq0+tAyiUEt9HoqBJM3qPO
	 L+Hkrm278VDbynFo0ao8hrK8g7g8EUoGiBXdlBLYI5GuM8XEXVIiuYfM/ByfHogjze4er
	 z/+IAdcFFoAVNoYd2JNynlCPPLf9VSQFbSvR9V/r5LgDcFWzfosmSp2EYoUkYZCVXXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874025;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=6ksFAEYr4v/X5ofPGVxdM4i/x2OPnRmxUnMWi7Afvo8=;
	b=3+o3/ZYYAgE0uty3wf0oxELBFXtsrAY7xcbyBEZJzw9y+PYPDlzW1lzIpMOe6i27TBQj
	 l1rWnu1oZXRmd/3ic41ep/3ss8Bw+L4k+5zXrDHbW22eSH4EkNHz+/iyppv0YLzphI1hw
	 LenhPzmJvsTnkloomB5yVqRAPiIqx0gLacD0JLmx/pCWCbJeyd4RZ4e7Wo/jgMe8fQKvV
	 5V9qt3yU8m48SCjbE5kgTI4MDj1X0oPoJIHKAxygYPfIXqIYTPVphnx5hNoHR68oBAaql
	 Z9KkRHqqsFT1+gPr6eBSlkuN/n0NmcB4qwyF4tpzgwmZ1tJOE6kzRWoR/2k9NRX/92g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUIFogh0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658D460D8AEB;
	Mon, 21 Dec 2026 17:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUIFogh0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 534A61F008B5;
	Mon, 21 Dec 2026 17:27:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874025;
	bh=6ksFAEYr4v/X5ofPGVxdM4i/x2OPnRmxUnMWi7Afvo8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IUIFogh0Y0GUnIeUa8dFgFd5bn1wZL75NITJW4fv3AkZOrsdyW50A0Jki2yyESQ7+
	 PmyS55yPJbu2OCGxPiBJUuxdOcZ3Ne7HS0mCfmxZK1xtIznlqEl7ZDPGeBkYBAZ5HO
	 5RimcON3uLuE2NfIWcX/SgIPw+VZFPv4E/LT0QXNF1oPNy2WDlCPrLc50zCaZidsOE
	 NYqX+JjvEe6mp+rdoAA6R39Pvpzu/6EKTvVXKTp5G37C6d9GoMTeTUObvq/Is+7rw0
	 wwWJDqjoZ/RZrV0aWXNvYy6E6QG50P/2t69V3G65KVPTji/pIYDqVuIoRlMUvi5VLS
	 a4J9ndjwVxITw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ABI: sysfs-bus-pci: use literal blocks for commands
Date: Mon, 21 Dec 2026 11:55:53 -0500
Message-ID: <20261221171316.1184659-438-sashal@kernel.org>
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

[ Upstream commit c6a6c48034b99bcb1a9cb016d5aa601e68a3eb91 ]

Use literal blocks for console I/O to separate it from the
surrounding text. Otherwise the lines run together, without any
clear break before or after the commands.

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Signed-off-by: Jonathan Corbet <corbet@lwn.net>
Message-ID: <20260921044637.91089-1-rdunlap@infradead.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `c6a6c48034b9` to the checked-out Linux v7.3.6 tree.** I
reproduced the defect in the generated PCI ABI guide. For example, a
text browser displays `# cat doe_features/doe_discovery 0001:00` on one
line, making the output look like an argument to `cat`. With the patch,
`0001:00` appears on its own line. All four examples render as literal
blocks, and the patch applies cleanly. This qualifies under the
requested documentation-fix exception. [Original HTML](/tmp/pci-abi-
review.rKVyitaG/before/html/abi-testing.html) · [Patched HTML](/tmp/pci-
abi-review.rKVyitaG/after/html/abi-testing.html)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ABI: sysfs-bus-pci`. Action verb `use`. The
stated intent is to separate console examples from the surrounding
prose. |
| 1.2 Tags | `Signed-off-by: Randy Dunlap <rdunlap@infradead.org>` ·
`Signed-off-by: Jonathan Corbet <corbet@lwn.net>` · `Message-ID:
<20260921044637.91089-1-rdunlap@infradead.org>`. These are the complete
trailers. |
| 1.3 Body | The author describes console lines running together in
rendered documentation and attributes that to missing literal-block
markup. The message gives no affected release, crash report, or build
error. |
| 1.4 Hidden fix | The subject states the formatting change directly.
Its reader-visible effect is concrete: three transcripts lose the line
break between a command and its output. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `Documentation/ABI/testing/sysfs-bus-pci`,
with 7 insertions and 7 deletions. The changes are confined to two ABI
descriptions. No function is modified. |
| 2.2 Hunks | The Resizable BAR hunk adds `::` to two introductions and
indents the read command, its output, and the write command. The two DOE
hunks each add `::` before an already-indented transcript, one for
discovery and one for the directory listing. |
| 2.3 Mechanism | Before the change, Sphinx emits ordinary paragraphs
for the BAR examples and quoted paragraphs for DOE. Paragraph rendering
collapses command/output line breaks and the spacing in the directory
listing. The patch produces four HTML `<pre>` blocks. |
| 2.4 Quality | Both focused Sphinx builds succeeded. I checked the text
of all four patched blocks against the expected commands and output,
including spacing in the directory listing. The diff changes only markup
and indentation. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `91fa127794ac1` introduced the BAR examples in the v6.1
development cycle. `2311ab1820fed` introduced the DOE examples in the
v6.15 development cycle. Both commits are ancestors of local `HEAD`. |
| 3.2 Fixes target | The message has no `Fixes:` trailer. Blame and
release ancestry independently identify the origins of the affected
text. |
| 3.3 File history | Two recent changes in this file concern an ACPI
device-name description (`261f2027a643b`) and a spelling correction in
the bridge rescan description (`e290be3134994`). Neither edits these
examples. |
| 3.4 Author | `MAINTAINERS` lists Randy Dunlap as a documentation
reviewer and Jonathan Corbet as the maintainer. Dunlap also made a
similar literal-block correction in the separate ZynqMP firmware ABI
document (`227c6bd8d3639`). |
| 3.5 Prerequisites | The candidate references no prerequisite. Both ABI
entries exist locally, and the unmodified patch applies and renders
correctly on this checkout. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` found one revision, v1. All 14
added and removed lines match the commit. Corbet confirmed application,
and the automated Sashiko reply reported no issue. The retrieved thread
contains no objection, requested revision, or stable nomination. [Submis
sion](https://lore.kernel.org/r/20260921044637.91089-1-
rdunlap@infradead.org/) · [Maintainer
reply](https://lore.kernel.org/r/874ifc3ttq.fsf@trenco.lwn.net/) |
| 4.2 Recipients | The original recipients included PCI maintainer Bjorn
Helgaas, documentation maintainer Jonathan Corbet, documentation
reviewer Shuah Khan, and the `linux-kernel`, `linux-pci`, and `linux-
doc` lists. The thread records no formal `Reviewed-by` or `Tested-by`
from those recipients. |
| 4.3 Bug report | The submission itself describes the symptom. It has
no `Reported-by:` or bug-report link. An independent reporter and
affected-user count are unverified. |
| 4.4 Series | `b4 dig -a` returned one unnumbered `[PATCH]`. The thread
and diff identify no companion patch. |
| 4.5 Stable discussion | Targeted stable-archive searches for the
subject and the underlying formatting issue returned no matches. A
control query for the local release returned results from the same
archive. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The diff modifies no functions. The affected entries
document `resourceN_resize` and `doe_features`. |
| 5.2 Callers | There are no kernel call sites for the changed lines.
The consumer is the admin guide’s `kernel-abi:: testing` directive.
[Guide source](/home/sasha/linux-cve/Documentation/admin-guide/abi-
testing.rst:21) |
| 5.3 Callees | The directive obtains the generated reStructuredText
from `AbiParser.doc()` and passes it to Sphinx’s nested parser.
[Directive implementation](/home/sasha/linux-
cve/Documentation/sphinx/kernel_abi.py) |
| 5.4 Reachability | Building the ABI guide and opening the HTML reaches
the defect. The focused build and browser comparison required neither
PCI hardware nor execution of the example commands. |
| 5.5 Similar patterns | The same file already uses `::` and indented
commands for driver bind, unbind, `new_id`, and `remove_id`. [Existing
examples](/home/sasha/linux-cve/Documentation/ABI/testing/sysfs-bus-
pci:11) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. All four original examples are present. The working
file’s blob hash matches `HEAD`. [BAR entry](/home/sasha/linux-
cve/Documentation/ABI/testing/sysfs-bus-pci:488) · [DOE
entry](/home/sasha/linux-cve/Documentation/ABI/testing/sysfs-bus-
pci:593) |
| 6.2 Backport difficulty | `git apply --check --verbose` accepted all
three Git hunks at a six-line offset. The earlier ACPI documentation
edit accounts for the offset. No adjustment is needed. |
| 6.3 Equivalent fix | The current source still has the single-colon
introductions, and the unpatched build reproduces the failure. No
equivalent correction is present in these entries. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. Its scope is the
presentation of two PCI sysfs interfaces in the ABI guide. |
| 7.2 Activity | The latest 20 changes under `Documentation/ABI` show
ongoing maintenance across PCI, LEDs, power supply, input, and other
interfaces. Blame shows these particular examples retain their original
markup. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Readers consulting the rendered guide for PCIe
Resizable BAR sizing or Data Object Exchange features. |
| 8.2 Trigger | Opening the affected generated documentation is
sufficient. The effect was reproducible in an ordinary text-browser
session without privileges, hardware, timing conditions, or a kernel
configuration dependency. |
| 8.3 Severity | **LOW.** Three examples display output as a
continuation of the command. The fourth, a write command with no output,
gains consistent literal formatting. Both documentation builds
succeeded. |
| 8.4 Trade-off | The benefit is modest and verified: readers can
distinguish what to type from what the device returns. Regression risk
is very low because the patch changes one documentation file and the
resulting output was checked directly. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the reproduced reader-
visible defect, clean application, verified rendering, and lack of
prerequisites. The argument against is low severity. The number of
affected readers and any independent field report remain unverified and
carry no weight in the decision.

**9.2 Record:** The local stable rules exclude trivial changes *without
user benefit*. The browser comparison establishes a benefit here. [Local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Both focused builds succeeded,
and all four patched transcripts matched expectations. |
| Fixes a real user-visible bug | PASS | The browser reproduced
command/output line collapse. |
| Fixes an important runtime or build issue | FAIL | Severity is low and
both versions build. |
| Small and contained | PASS | One file, +7/−7, and 47 diff lines
including headers and context. |
| No new feature or API | PASS | All changes are punctuation or
indentation in existing descriptions. |
| Applies to this checkout | PASS | The exact patch passed the local dry
run and applied to the copy used for testing. |

**9.3 Record:** The applicable exception is a **documentation fix**. It
restores information conveyed by transcript layout, including which text
is command output.

**9.4 Record:** The verified readability benefit and clean, tested
backport justify inclusion in v7.3.6 under that exception.

### Verification

- **Phase 1.** Checked the repository root, detached `HEAD`, release
  tag, and Makefile version. A path-limited subject search located the
  candidate on `origin/master` and `v7.4-rc1`. `git show
  --format=fuller` supplied the subject, body, authorship, and complete
  trailers.
- **Phase 2.** Inspected the complete patch and `git diff-tree
  --numstat`. Applied it to a temporary copy of the local file. Built
  both copies with Sphinx 9.2.0, the checkout’s `kernel_abi` extension,
  and its ABI guide pages. Inspected the HTML elements and asserted the
  exact content of each patched block.
- **Phase 3.** Ran line-limited `git blame`, path-limited file and
  author histories, and `git show` on the related changes. `git merge-
  base --is-ancestor` placed each originating commit between the
  preceding release and the following `-rc1`, and confirmed both in
  `HEAD`. Checked the documentation and PCI entries in `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. The
  patch-ID lookup returned a server error, but the author/subject
  fallback retrieved the three-message thread. Compared the mailed diff
  with Git. Direct web fetches failed, including HTTP 403 responses. The
  lore client recovered the thread and completed the targeted stable-
  list searches and positive control.
- **Phase 5.** Semcode was unavailable. Inspected the directive, ABI
  parser, guide entry point, and sibling examples directly. The focused
  builds exercised that same rendering path.
- **Phase 6.** Compared the working file’s hash with the committed blob,
  inspected the local lines and recent file history, and ran `git apply
  --check --verbose`. Each hunk succeeded. The before-build confirmed
  the defect still exists locally.
- **Phase 7.** Inspected the changed path and the latest 20 commits
  under `Documentation/ABI` to establish scope and activity.
- **Phase 8.** Compared both HTML pages with `lynx -dump`. Before
  patching, the BAR bitmap, DOE discovery value, and DOE directory
  listing each shared a line with their command. After patching, each
  output started on its own line and the listing retained its spacing.
- **Phase 9.** Read the checkout’s stable rules, counted the contextual
  diff, and verified mainline ancestry. Testing covered the affected ABI
  guide pages. A full kernel documentation build and independent user
  impact figures remain unverified.

**YES**

 Documentation/ABI/testing/sysfs-bus-pci | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-pci b/Documentation/ABI/testing/sysfs-bus-pci
index c4ff6b5382334..be9126e568940 100644
--- a/Documentation/ABI/testing/sysfs-bus-pci
+++ b/Documentation/ABI/testing/sysfs-bus-pci
@@ -492,19 +492,19 @@ Description:
 		These files provide an interface to PCIe Resizable BAR support.
 		A file is created for each BAR resource (N) supported by the
 		PCIe Resizable BAR extended capability of the device.  Reading
-		each file exposes the bitmap of available resource sizes:
+		each file exposes the bitmap of available resource sizes::
 
-		# cat resource1_resize
-		00000000000001c0
+		  # cat resource1_resize
+		  00000000000001c0
 
 		The bitmap represents supported resource sizes for the BAR,
 		where bit0 = 1MB, bit1 = 2MB, bit2 = 4MB, etc.  In the above
 		example the device supports 64MB, 128MB, and 256MB BAR sizes.
 
 		When writing the file, the user provides the bit position of
-		the desired resource size, for example:
+		the desired resource size, for example::
 
-		# echo 7 > resource1_resize
+		  # echo 7 > resource1_resize
 
 		This indicates to set the size value corresponding to bit 7,
 		128MB.  The resulting size is 2 ^ (bit# + 20).  This definition
@@ -606,7 +606,7 @@ Description:
 
 		As all DOE devices must support the DOE discovery feature,
 		if DOE is supported you will at least see the doe_discovery
-		file, with this contents:
+		file, with this contents::
 
 		  # cat doe_features/doe_discovery
 		  0001:00
@@ -614,7 +614,7 @@ Description:
 		If the device supports other features you will see other
 		files as well. For example if CMA/SPDM and secure CMA/SPDM
 		are supported the doe_features directory will look like
-		this:
+		this::
 
 		  # ls doe_features
 		  0001:01        0001:02        doe_discovery
-- 
2.53.0

