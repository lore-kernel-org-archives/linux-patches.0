Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874970;
	b=A++OlgASdc310cc7QprNxD/RfwY7nGKiHIKz9fSSGdKQ+hWCYIirb9D0RCwmA2eFSZSL
	 NkNXVKwqX0CddG3hBfJLwZ+AVNtrAEz80TSxE7GLvHWJzHUSpoM4sEq7vX9ENagzO8How
	 ex32aD1jKPI/zN2nYrPiKNF3VA5KkuN5MyknGDq13+X1ypuDeMyVBwzz5gVLOuQYiI725
	 pdY0wEzXx33VhNjIh2/rGsvmuJm26PfTFy9LYodFtmWDn6g4ermk2KlP7lbqiaiLQdQM3
	 9eE57rpTYDvVDt2NIoTycLCm/py38zJ8c1ABlab5FXgzPIlPcc+d26+faiTHERbThTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874970;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=QLSWYytjsAtH3Q0zl1NW1aG1yTg5JZnT+snkUqRSMoo=;
	b=C4yzP2R+q+kVyjBrXRfoGLiHmUF+GSTY5NKjRJT05eaTzPtLIyTzHS5faOIwxAbAugik
	 lqKrqZnIU6ADtWhsFQxTBodeQXnEdIzGeXiCOA5TAAbWZecKV7Lkzl9iyTCQtOc6jsAKQ
	 jXoWpi3jOpokz84fZrCT8zR+srkDY33bJ+XB7yazZpey3AEQsjZRbysM7dD6q0lH9aQV7
	 jc/08vA3EDenaf/W/hrbLxR381ri5GFYRUigjKw5mMLiw65HN+e1HJeOi1frC6/RkpiSc
	 OcrXepiIhgE+4c+Uw11JTtPygiHqYHyp3TGU0feuI8BgG+LR1L4vTtzPLlYTcnjLTaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5n+RQqN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7847760730ED;
	Mon, 21 Dec 2026 17:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5n+RQqN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AD8A1F000E7;
	Mon, 21 Dec 2026 17:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874970;
	bh=QLSWYytjsAtH3Q0zl1NW1aG1yTg5JZnT+snkUqRSMoo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B5n+RQqNm3Pva0/4QkiAXL0OqB1DmGXJ1hXMT3PpZpvRKp78GVyakVY7+FtR9n8ZJ
	 TsIzMEbwPjjWZywQqRDSmuJHA5ZCC4ZtRaWQKKdmEVOvPJUuaegovbPEdBMVdqW/ff
	 BwhiZECN+5r1y3kEuFYEAfPXztBk3nmhWUGvjIJgWCD82j92tHujQjoEj6H1MqsOco
	 IRIlOlfB+gr/WRHyyDJrrCLOpWemk476LRb2OhiZcurbAs36a30ieiVooGLrdPKpna
	 iqPW3qMX3mQCpKUWluzr2QwCfBTLFYjGN//+lTRffR+SVXx1LAHsc/P9Qrj+os8z4z
	 ojkaKFR7Y9o2A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] docs: ABI: sysfs-driver-xdata: use literal blocks for console commands
Date: Mon, 21 Dec 2026 12:04:42 -0500
Message-ID: <20261221171316.1184659-967-sashal@kernel.org>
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

[ Upstream commit 4f041d7b65b8007403cce30ecf69ad42d48ec315 ]

Use a literal block for console I/O so that the lines aren't merged
together in the produced output.

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Signed-off-by: Jonathan Corbet <corbet@lwn.net>
Message-ID: <20260923025018.848769-1-rdunlap@infradead.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `4f041d7b65b80` to the checked-out **v7.3.6** tree. I
reproduced the defect in its generated ABI guide. The page displays `cat
/sys/class/misc/dw-xdata-pcie.<device>/write 204` on one line, making
the example throughput look like a second argument to `cat`. The same
happens with `199` in the read example. The patch puts both values on
their own output lines, applies cleanly, and touches one documentation
file.

### Phase 1 — Commit message

| Step | Record: finding |
|---|---|
| 1.1 Subject | Subsystem `docs: ABI: sysfs-driver-xdata`. The action
verb is “use.” The intent is to preserve console formatting with
reStructuredText literal blocks. |
| 1.2 Tags | `Signed-off-by: Randy Dunlap <rdunlap@infradead.org>` ·
`Signed-off-by: Jonathan Corbet <corbet@lwn.net>` · `Message-ID:
<20260923025018.848769-1-rdunlap@infradead.org>`. These are the complete
trailers. |
| 1.3 Body | The author identifies merged lines in the produced
documentation as the symptom and missing literal-block markup as the
cause. The message gives no affected kernel version, crash trace, or
separate bug report. |
| 1.4 Hidden fix | The subject describes a formatting change. The body
identifies a reader-visible defect, which the before-and-after render
confirms. |

### Phase 2 — Diff

| Step | Record: finding |
|---|---|
| 2.1 Inventory | The sole file is [Documentation/ABI/testing/sysfs-
driver-xdata](/home/sasha/linux-cve/Documentation/ABI/testing/sysfs-
driver-xdata). The diff has two hunks, 14 insertions, six deletions, and
no modified functions. |
| 2.2 Before and after | The first hunk formats the write attribute’s
enable command, disable command, and throughput example. The second
makes the same change for the read attribute. Each `echo` command gets
its own literal block. Each `cat` command shares a block with its output
on the following line. |
| 2.3 Mechanism | The original HTML put each `cat` command and its
result in an ordinary paragraph, where the renderer collapsed the
newline. The `::` markers and blank lines produce preformatted HTML that
preserves it. |
| 2.4 Quality | Both versions built successfully. The patched page
contains all six intended literal blocks. The diff changes markup and
spacing only, so regression exposure is confined to presentation. |

### Phase 3 — Git history

| Step | Record: finding |
|---|---|
| 3.1 Blame | All affected examples trace to Gustavo Pimentel’s
`177260a705a9c`, which added the document. The path is absent at v5.12
and present with the original contents at v5.13. This dates the source
markup. The rendering defect was directly tested on v7.3.6. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow. Blame
independently identified `177260a705a9c`, and an ancestry check
confirmed it is in local `HEAD`. |
| 3.3 File history | Local path history contains only the document’s
introduction. The upstream path history contains the introduction and
this correction. There is no intervening file change to carry as a
prerequisite. |
| 3.4 Author | `MAINTAINERS` lists Randy Dunlap as a documentation
reviewer and Jonathan Corbet as maintainer. Dunlap’s path-limited
history includes similar console-example fixes for the USB and firmware-
attributes ABI documents. [Documentation maintainers](/home/sasha/linux-
cve/MAINTAINERS:7793) |
| 3.5 Dependencies | The candidate references no prerequisite,
introduces no helper or directive, and applies and renders successfully
on the local sources by itself. |

### Phase 4 — Mailing list

| Step | Record: finding |
|---|---|
| 4.1 Submission and revisions | `b4 dig` found one unnumbered v1
submission. Its posted hunks match the commit. The three-message thread
contains the patch, an automated Sashiko reply reporting no issues, and
Corbet’s acceptance. Neither reply raised an objection, requested a
revision, or nominated it for stable. [Original thread](https://lore.ker
nel.org/all/20260923025018.848769-1-rdunlap@infradead.org/) |
| 4.2 Recipients | `b4 dig -w` identified Randy Dunlap, Bjorn Helgaas,
Jonathan Corbet, Shuah Khan, and the linux-kernel, linux-pci, and linux-
doc lists. Corbet’s reply confirms maintainer acceptance. The commit
carries no formal `Reviewed-by` or `Tested-by` trailer. [Maintainer
reply](https://lore.kernel.org/all/87jyo82evg.fsf@trenco.lwn.net/) |
| 4.3 Bug report | There is no `Link:` or `Reported-by:` trailer. The
exact-subject archive search returned the submission and its two
replies. The number of affected readers is unknown. |
| 4.4 Series | The author posted similar fixes for other ABI pages
around the same time. The XData submission stands alone, and the local
render test required none of the others. |
| 4.5 Stable discussion | Stable-archive searches by subject and by
changed path plus “literal” returned zero matches. That finding is
limited to those queries. |

### Phase 5 — Semantic analysis

| Step | Record: finding |
|---|---|
| 5.1 Modified functions | None. Both hunks edit ABI description text. |
| 5.2 Consumer | The admin guide’s `kernel-abi:: testing` directive
consumes these descriptions when building the ABI testing symbols page.
[Guide source](/home/sasha/linux-cve/Documentation/admin-guide/abi-
testing.rst:21) |
| 5.3 Rendering calls | The directive obtains reStructuredText from
`AbiParser.doc()` and passes it through nested parsing. This is where
the literal-block markup takes effect. [Sphinx
extension](/home/sasha/linux-cve/Documentation/sphinx/kernel_abi.py:127)
|
| 5.4 Reachability | Building and viewing the guide reaches the defect.
The reproduction required neither XData hardware nor a sysfs operation.
|
| 5.5 Sibling patterns | The local PCI bind and unbind examples already
use `For example::` followed by an indented command. [PCI ABI
examples](/home/sasha/linux-cve/Documentation/ABI/testing/sysfs-bus-
pci:11) |

### Phase 6 — Local applicability

| Step | Record: finding |
|---|---|
| 6.1 Affected tree | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The working file, the `HEAD` blob, and the candidate’s
preimage all match `f574e8e6dca21`. Both affected examples are present.
|
| 6.2 Backport difficulty | `git apply --check --verbose` succeeded. The
unchanged upstream patch also applied to the isolated copy used for
rendering. No adjustments are needed. |
| 6.3 Equivalent fix | Local file history contains no later edit, and
the unpatched v7.3.6 render still exhibits both merged output lines. |

### Phase 7 — Subsystem context

| Step | Record: finding |
|---|---|
| 7.1 Criticality | **PERIPHERAL.** The affected page documents the
Synopsys DesignWare XData PCIe traffic generator. Its audience is
readers consulting this hardware-specific ABI. [Driver
description](/home/sasha/linux-cve/drivers/misc/Kconfig:406) |
| 7.2 Activity | The latest 20 local `Documentation/ABI/` commits
include changes across PCI, LEDs, power supply, input, and filesystems.
The XData document itself has had only its original addition in this
tree. |

### Phase 8 — Impact and risk

| Step | Record: finding |
|---|---|
| 8.1 Population | Readers of the generated XData ABI examples. |
| 8.2 Trigger | An ordinary documentation build followed by viewing the
HTML reproduced both cases. Viewing the examples needs no privilege,
hardware, or timing condition. |
| 8.3 Severity | **LOW.** The displayed throughput values look like
command arguments. The demonstrated failure is misleading documentation.
|
| 8.4 Trade-off | The benefit is modest and directly observable. Risk is
very low because the edit is confined to one document, and the generated
output was checked on this tree. |

### Phase 9 — Stable criteria and decision

**9.1 Record:** The case for backporting rests on the reproduced
ambiguity, exact preimage match, clean application, and verified
correction. The case against is its low severity and narrow audience.
Affected readership is unquantified, and the verdict does not depend on
it.

**9.2 Record:** The requested criteria evaluate as follows. The local
rules exclude trivial edits *without user benefit*. Here the rendered
command acquires an apparent extra argument, which establishes that
benefit. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Targeted Sphinx builds and text-
browser output verify both examples. |
| Fixes a real user-facing bug | PASS | Both sample values appear on the
command line before the patch and on their own output lines afterward. |
| Important runtime issue | FAIL | Low-severity documentation defect. |
| Small and contained | PASS | One file, two hunks, +14/−6. |
| No new feature or API | PASS | Only literal-block markup and spacing
change. |
| Applies to the local tree | PASS | Identical preimage and successful
application check. |

**9.3 Record:** The documentation-fix exception in the requested rubric
applies. The targeted builds passed on both sides, so this is a
correction to generated output rather than a build failure.

**9.4 Record:** Backport the patch unchanged to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the complete Git commit object with `git show -s` and matched
its subject, body, and three trailers against the supplied candidate. |
| 2 | Inspected `git diff-tree`, `git show --numstat -p`, and both
hunks. Built the local ABI symbols page before and after applying the
patch to a temporary copy. HTML inspection found zero XData literal
blocks before and six after. |
| 3 | Ran line-limited `git blame`, inspected the introducing commit,
compared the path at v5.12 and v5.13, and checked ancestry with `git
merge-base --is-ancestor`. Path-limited local and upstream logs
established the file history. Author-filtered logs and `MAINTAINERS`
established contributor roles and related work. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. The patch-ID
lookup reported a server error, but author/subject matching recovered
the thread. Compared the posted hunks with Git and read all three
messages. Direct web access failed, and direct archive queries returned
HTTP 403. `lei q --no-save` completed the subject, related-patch, and
stable-list searches. |
| 5 | Semcode was unavailable. Inspected the local guide directive, its
Python implementation, and neighboring PCI and USB ABI examples. |
| 6 | Checked `git describe HEAD`, the Makefile version, and the
working-file, `HEAD`, and parent blob hashes. Ran `git apply --check`,
local path history, and a path-limited search for earlier literal-block
fixes. |
| 7 | Read the driver’s Kconfig description, the documentation
maintainers entry, and the latest 20 local ABI-directory commits. |
| 8 | Rendered both generated HTML pages with Lynx. Before the patch, it
displayed `…/write 204` and `…/read 199`. Afterward it displayed each
value on the next line. The initial isolated build warned about the
omitted ABI file-index page. Including that companion page produced
warning-free before-and-after builds with `sphinx-build -W`. |
| 9 | Compared the diff, clean application, and rendered output against
the local stable rules and the requested documentation exception.
Testing covered the affected ABI pages. The number of readers who
encountered the defect remains unverified. |

**YES**

 Documentation/ABI/testing/sysfs-driver-xdata | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-driver-xdata b/Documentation/ABI/testing/sysfs-driver-xdata
index f574e8e6dca21..5bcdcba3a5c95 100644
--- a/Documentation/ABI/testing/sysfs-driver-xdata
+++ b/Documentation/ABI/testing/sysfs-driver-xdata
@@ -9,15 +9,19 @@ Description:	Allows the user to enable the PCIe traffic generator which
 
 		Write y/1/on to enable, n/0/off to disable
 
-		Usage e.g.
+		Usage e.g.::
+
 		 echo 1 > /sys/class/misc/dw-xdata-pcie.<device>/write
-		or
+
+		or::
+
 		 echo 0 > /sys/class/misc/dw-xdata-pcie.<device>/write
 
 		The user can read the current PCIe link throughput generated
 		through this generator in MB/s.
 
-		Usage e.g.
+		Usage e.g.::
+
 		 cat /sys/class/misc/dw-xdata-pcie.<device>/write
 		 204
 
@@ -34,15 +38,19 @@ Description:	Allows the user to enable the PCIe traffic generator which
 
 		Write y/1/on to enable, n/0/off to disable
 
-		Usage e.g.
+		Usage e.g.::
+
 		 echo 1 > /sys/class/misc/dw-xdata-pcie.<device>/read
-		or
+
+		or::
+
 		 echo 0 > /sys/class/misc/dw-xdata-pcie.<device>/read
 
 		The user can read the current PCIe link throughput generated
 		through this generator in MB/s.
 
-		Usage e.g.
+		Usage e.g.::
+
 		 cat /sys/class/misc/dw-xdata-pcie.<device>/read
 		 199
 
-- 
2.53.0

