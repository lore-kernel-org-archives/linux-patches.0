Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873854;
	b=Z9Cp4feIhMd+DvXufI0ZWIMdqXUMRpgmTwypAtOdFpZukhOBDPBcIQ9Qo4wgwluWfcWC
	 NDLE6XQz4j0kVw6/h1VdsZSJnFNW67QZB2aHdnCJAYl7WC0yLq5y9fTm3g9Ed7Lt9CN+g
	 LeXirOYU8R47s9kvbDST/4qJVaFbrtZfXqU1nEALVG/NNUjZynAP9cwR43vmz7ZKBHuru
	 F2rS1bONc7IXSmiwzpzuh/CcdD9ppDSVWEqh/LpwXmltd9XG1UID0TIMB7UfipW6IvrBu
	 mgCEJCOXXNhtwOkjB4vVw4hnNOl1Bbr+ZZPvhndFvozo2ruMoGjcZbm+RwzDPB69U/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873854;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=sHq0wNqSmCd6+qBIrtEzUppelaF4AzBdCAz87G+8Rzg=;
	b=UsAPvDzjMSN5RGGvtv/NAMlvMqu+7DPiuK6WjItQf1Yq3FqeDFs8tNV2hTqQmKiLT4Mj
	 qp1P8+wLAahhWmQ/7kiCuD6KdQH3YdCPYYTdXsGorVqXGPLhykO2VRM+j/hIZslJftrkv
	 lys4ITBjqomHHQFDrENEJRXE8EmNzG+senSkbwiSNVblAELs+Rhm4jqYj4xRde73Kumqp
	 CbGBBWJE1Zscp9+ThpFfB+QEaBjtyQ9B5NUHABYH4I/FN8oH/xASwYNI4AK3nBNi57TBQ
	 zGPvwqo4jAMMgVRXvbsP7oMkcv2FiTjWcuYd4WmZXORKFEK0aMOYXyeyrr3snGDM7HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlmuFFyC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1B760730C5;
	Mon, 21 Dec 2026 17:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlmuFFyC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44BEA1F000DA;
	Mon, 21 Dec 2026 17:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873854;
	bh=sHq0wNqSmCd6+qBIrtEzUppelaF4AzBdCAz87G+8Rzg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LlmuFFyCaJt4RlMuM2Gyy69NNfDQw2eW/vF3jJEfewCAeA091JFD5N7sgrMwujWQh
	 aBpPVD2tUM5q8vXT2n9FqpoBNWvOq5Wf2SkMh6TDNo1rPThELnBsfHXwMFXO9EyLzL
	 KgdFj7tAjcYEqc0l3WnvtdB+epuirmtrkfjUfWjflQo1o0nTOyQcGwcM1Xq3RdbE4E
	 zbo7GVgj7dYHbZaXxCq7eXrc1XjmbT3l6uZXgGal5/Xe2ftxgkKe6n91PCpsy8RoFm
	 1A/O3IvrZz8D1CWuGZPVrqyYK0k0Ahhkyw6hGZEBB8vtndjDPJ0VggWAUuIvmd/g4o
	 BIxpJ12qkMSNw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Manuel Ebner <manuelebnerli@mailbox.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Sasha Levin <sashal@kernel.org>,
	dmitry.torokhov@gmail.com,
	usbb2k-api-dev@nongnu.org,
	linux-input@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] Input: yealink.rst: Fix wording, quotation and typo
Date: Mon, 21 Dec 2026 11:54:34 -0500
Message-ID: <20261221171316.1184659-359-sashal@kernel.org>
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

[ Upstream commit e0e7f6cc8d81ef39293fbe0d19141680ec414599 ]

Improve readability.

Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
Tested-by: Randy Dunlap <rdunlap@infradead.org>
Signed-off-by: Jonathan Corbet <corbet@lwn.net>
Message-ID: <20260908115551.1345764-2-manuelebnerli@mailbox.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `e0e7f6cc8d81` to the checked-out **Linux
v7.3.6** tree. Its rendered Yealink manual shows `‘t’and ‘n’` where it
should identify the tab (`\t`) and newline (`\n`) characters. I
reproduced the error in an HTML build and verified that the patch
corrects it. The distinction matters because the driver preserves an LCD
position for tab or newline, while ordinary `t` and `n` take the
character-update path. The patch applies cleanly and changes one
documentation file. [Yealink manual](/home/sasha/linux-
cve/Documentation/input/devices/yealink.rst:125) · [Driver
implementation](/home/sasha/linux-cve/drivers/input/misc/yealink.c:129)
· [Reviewer’s HTML finding](https://lore.kernel.org/all/06cc9fc4-28ba-
4076-917e-5ac30336806a@infradead.org/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `Input`, document `yealink.rst`, verb `Fix`.
The stated intent is to improve wording, quotation, and a typo. |
| 1.2 Tags | `Signed-off-by` Manuel Ebner `<manuelebnerli@mailbox.org>`
and Jonathan Corbet `<corbet@lwn.net>`. `Reviewed-by` and `Tested-by`
Randy Dunlap `<rdunlap@infradead.org>`. `Message-ID`
`<20260908115551.1345764-2-manuelebnerli@mailbox.org>`. These are all
the trailers. |
| 1.3 Body | The entire description is “Improve readability.” It
provides no affected version, failure mechanism, or crash report. |
| 1.4 Hidden fix | The quotation change fixes a reader-visible error.
Ordinary reStructuredText consumes the backslashes. Inline literals
preserve them. Both the reviewer and the local HTML build confirmed the
difference. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `Documentation/input/devices/yealink.rst`, **4
insertions, 3 deletions**, two hunks. No functions changed. |
| 2.2 Before and after | The `lineX` hunk changes “less” to “fewer,”
names newline explicitly, and renders both character escapes literally.
The troubleshooting hunk closes the bracket after the HID device name. |
| 2.3 Mechanism | The first hunk corrects how the manual represents
sysfs input. The second makes the example agree with the HID log format
`[%s]`. [HID log statement](/home/sasha/linux-cve/drivers/hid/hid-
core.c:2395) |
| 2.4 Quality | Both versions built successfully in an isolated Sphinx
HTML build. Inspection of the output confirmed the correction. The
grammar edit is incidental, and the patch has no kernel runtime
regression surface. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Origins | `git blame` traced the LCD wording to `aca951a22a1d9`,
first released in v2.6.14. The later ReST conversion, `1ad1473f65da8`,
first appeared in v4.12. Blame attributed the current troubleshooting
line to the 2017 documentation move, but its predecessor shows that
`af64a5ebb8175` introduced the missing bracket, first released in
v2.6.15. |
| 3.2 `Fixes` target | No `Fixes` trailer. The origins above were
verified from the historical files, diffs, and release-tag ancestry. |
| 3.3 File history | Rename-following history shows the text-to-ReST
conversion and subsequent documentation move. Local history at the
current path contains only the move, `b08c118cde9df`. |
| 3.4 Author | Upstream history shows other documentation corrections by
Manuel Ebner, including `2bed2f6564752` in
`Documentation/input/notifier.rst`. The local `MAINTAINERS` names Henk
Vergonet for Yealink, Jonathan Corbet for documentation, and Randy
Dunlap as a documentation reviewer. [Yealink entry](/home/sasha/linux-
cve/MAINTAINERS:30087) · [Documentation entry](/home/sasha/linux-
cve/MAINTAINERS:7793) |
| 3.5 Prerequisites | The final patch needs no companion change. Its
parent’s Yealink file and the local file are byte-identical, and the
patch passes an application check. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched v4 by patch ID. Its `-a` output
listed v4 alone, but the posting linked v1–v3 and all three threads were
retrieved. Dunlap checked the HID bracket against source, questioned
unrelated whitespace, then reported the missing backslashes in HTML and
recommended inline literals. V4 incorporated that feedback. Corbet
acknowledged applying it. The reviewed threads contained no outstanding
objection or stable nomination. [V1 bracket review](https://lore.kernel.
org/all/1969e90f-1286-4ad7-9bbc-8f3800a44353@infradead.org/) · [V3
literal-markup review](https://lore.kernel.org/all/a488363b-d60e-4570-
a4cd-e6df82252909@infradead.org/) · [V4 thread](https://lore.kernel.org/
all/20260908115551.1345764-2-manuelebnerli@mailbox.org/) |
| 4.2 Recipients | `b4 dig -w` identified Ebner, Vergonet, Dmitry
Torokhov, Corbet, Shuah Khan, Dunlap, and the `linux-input`, `linux-
doc`, and `linux-kernel` lists. Dunlap supplied the review and testing
trailers. |
| 4.3 Bug report | Dunlap directly observed the rendering error during
review. The number of affected readers and any incident involving a
physical phone are unverified. [Rendering report](https://lore.kernel.or
g/all/06cc9fc4-28ba-4076-917e-5ac30336806a@infradead.org/) |
| 4.4 Series | V1 was patch 20/32. V4 was posted individually. Its two
hunks apply independently of the original series. [V1 posting](https://l
ore.kernel.org/all/20260904121026.759218-3-manuelebnerli@mailbox.org/) |
| 4.5 Stable history | I found no stable-specific discussion in the
retrieved results. The narrow archive queries returned HTTP 404. A
broader stable-list Yealink search succeeded, and screening its 1,195
returned messages found no matching discussion. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | No function is added or modified. `store_line()` and
`setChar()` establish what the documentation should say. |
| 5.2 Callers | The `line1`, `line2`, and `line3` sysfs attributes use
`store_line1()`, `store_line2()`, and `store_line3()`. Each wrapper
calls `store_line()`. [Attribute definitions](/home/sasha/linux-
cve/drivers/input/misc/yealink.c:728) |
| 5.3 Callees | `store_line()` limits the loop to the smaller of the
write count and line length, then calls `setChar()` for each supplied
position. `setChar()` returns before updating the LCD map for `'\t'` and
`'\n'`. This verifies both statements in the revised `lineX` paragraph.
[Write loop](/home/sasha/linux-cve/drivers/input/misc/yealink.c:615) ·
[Character handling](/home/sasha/linux-
cve/drivers/input/misc/yealink.c:122) |
| 5.4 Reachability | A userspace write to one of those attributes
reaches the documented behavior. Reading the rendered manual is
sufficient to encounter the defect. |
| 5.5 Similar patterns | A search of nearby input documentation found
the malformed quotation on this page. The driver’s own `store_line()`
comment also identifies tab and newline as placeholders. [Driver
comment](/home/sasha/linux-cve/drivers/input/misc/yealink.c:608) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local tree | `HEAD` is `1a0388846138`, tagged `v7.3.6`, consistent
with the Makefile. Both affected passages are present at lines 123–125
and 208. [LCD instructions](/home/sasha/linux-
cve/Documentation/input/devices/yealink.rst:123) · [Troubleshooting
example](/home/sasha/linux-
cve/Documentation/input/devices/yealink.rst:208) |
| 6.2 Application | Local `HEAD` and the candidate parent both use blob
`bb5a1aafeca2a` for the page. `git apply --check --verbose` succeeded.
No backport adjustment is needed. |
| 6.3 Equivalent fix | The local HTML build still exhibits the error.
Path-limited history shows no intervening correction. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** — the user manual for the Yealink
USB-P1K input driver. Its Kconfig help directs users to this page for
the keyboard and LCD features. [Kconfig](/home/sasha/linux-
cve/drivers/input/misc/Kconfig:472) |
| 7.2 Activity | The latest 20 local `Documentation/input` commits
include interface and documentation work. The Yealink page itself has
had no local commit at its current path since the documentation move. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Readers using the Yealink USB-P1K manual,
particularly those writing to the LCD through sysfs. |
| 8.2 Trigger | Rendering the local page reproduced the error
deterministically. Any reader can encounter it without device access or
privileges. |
| 8.3 Severity | **LOW.** The manual misidentifies the characters that
preserve an LCD position. The evidence establishes a documentation
defect only. |
| 8.4 Trade-off | The benefit is narrow and verified. Regression risk is
very low because both hunks affect prose, the corrected description
matches the implementation, and the page builds cleanly. |

### Phase 9 — Synthesis

**9.1 Record:** The strongest evidence for backporting is the reproduced
HTML error, confirmed independently in review and checked against the
driver. Clean application and the absence of executable changes keep the
cost low. The case against is limited severity and readership. How often
readers acted on the erroneous text is unknown.

**9.2 Record:** The six requested criteria give the following results.

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Reviewer testing, independent
before-and-after HTML builds, and agreement with driver source. |
| Fixes a real user-facing bug | PASS | The published form loses both
backslashes and displays the wrong character notation. |
| Important crash, security, corruption, or comparable issue | FAIL |
Severity is low and confined to documentation. |
| Small and contained | PASS | One `.rst` file, +4/−3. |
| No new feature or API | PASS | The edit describes existing behavior. |
| Applies to the local tree | PASS | Exact preimage and successful `git
apply --check`. |

**9.3 Record:** The supplied **documentation-fix exception** applies.
The local stable rules exclude trivial edits without user benefit.
Restoring the characters that identify sysfs input gives this change a
demonstrable benefit beyond the grammar correction. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:15)

**9.4 Record:** The verified correction and clean application justify
the backport to v7.3.6 under that exception.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | The initial sandbox failed before execution because `/tmp` had
exhausted its inodes. Read-only checks were rerun successfully. Checked
project-memory guidance, identified the checkout, located the candidate
by a path-limited subject search on `origin/master`, and read its full
message and trailers. |
| 2 | `git show --numstat`, the full diff, and `git show --check`
confirmed one file, two hunks, +4/−3, and no whitespace warning.
Docutils parsed both pages without diagnostics. Isolated Sphinx HTML
builds with warnings treated as errors succeeded and displayed the
before-and-after text reported above. |
| 3 | Ran line-limited blame, path-limited file and author history,
rename-following history, historical blob and diff inspection, and `git
merge-base --is-ancestor` checks against release tags. These
distinguished the original text, the added troubleshooting example, and
the ReST conversion. Checked maintainer roles against local
`MAINTAINERS`. |
| 4 | Ran `b4 dig`, `-a`, and `-w`. Direct web fetches failed, raw HTTP
returned 403, and `lei` could not create temporary files. An initial b4
library call lacked configuration. After initialization, b4 retrieved
the four revision threads. Archive title searches, a broader stable-list
search, and screening of its results produced the findings above. |
| 5 | Semcode was unavailable. Source searches and direct reads verified
the sysfs registrations, all three write wrappers, the bounded loop, the
early return for tab and newline, and the bracketed HID log format. |
| 6 | Checked the exact HEAD tag and Makefile version, compared the
local and parent blob IDs, inspected file history, and ran the patch
application check. The documentation file’s working-copy status was
clean. |
| 7 | Read the Yealink Kconfig entry, Makefile entry, documentation
index, maintainer entries, and the latest 20 commits under
`Documentation/input`. |
| 8 | Compared the actual rendered text with the driver’s handling of
control characters. This verifies exposure and bounds severity. Reader
counts and physical-device incidents remain unverified and carry no
weight in the verdict. |
| 9 | Compared the verified effect and patch scope with the checkout’s
stable rules and the requested documentation exception. |

**YES**

 Documentation/input/devices/yealink.rst | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/Documentation/input/devices/yealink.rst b/Documentation/input/devices/yealink.rst
index bb5a1aafeca2a..53191a3c83caf 100644
--- a/Documentation/input/devices/yealink.rst
+++ b/Documentation/input/devices/yealink.rst
@@ -120,9 +120,10 @@ Reading /sys/../lineX will return the format string with its current value.
 Writing to /sys/../lineX will set the corresponding LCD line.
 
  - Excess characters are ignored.
- - If less characters are written than allowed, the remaining digits are
+ - If fewer characters than allowed are written, the remaining digits are
    unchanged.
- - The tab '\t'and '\n' char does not overwrite the original content.
+ - The tab ``\t`` and newline ``\n`` characters do not overwrite the original
+   content.
  - Writing a space to an icon will always hide its content.
 
   Example::
@@ -205,7 +206,7 @@ Troubleshooting
 :Q: Module yealink compiled and installed without any problem but phone
     is not initialized and does not react to any actions.
 :A: If you see something like:
-    hiddev0: USB HID v1.00 Device [Yealink Network Technology Ltd. VOIP USB Phone
+    hiddev0: USB HID v1.00 Device [Yealink Network Technology Ltd. VOIP USB Phone]
     in dmesg, it means that the hid driver has grabbed the device first. Try to
     load module yealink before any other usb hid driver. Please see the
     instructions provided by your distribution on module configuration.
-- 
2.53.0

