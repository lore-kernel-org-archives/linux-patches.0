Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874489;
	b=LcRLgO5K2K2+5poEHl8HWiKZ7Iw9S9Qj4YLMjR+kaTQ+Q4awDR2LoVotXAV4bqZUtE+K
	 t1b4vZzeO7cBSWtXIT+Aof8a7RzwY0eLBt2gtJy6IfJsAwR8OSsAsVGaodHWu4ajEqck2
	 90ZCIqH++cCxKdksd/dIy8Uge7aQoPnq14cWxJ0DgLCSpb/RPzpdv3z6ezwS6VtstdEXp
	 x8gMyZ0VgdG/FQgwTnaiL3ujY9JXQ5HEfwZHcEX574Pkwx9WTqQHciDAIB4uoAMLf2hNo
	 HDFVNKrd9723UpNXZZOwENgURpkXRhmVUv7etEJIfPHfocg4wI6ADnAu2j44Uq2aOpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874489;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=tz9GxtO5JS8v68hzLpZbbEn0DYG+rEojeZQ9Z4mDbEE=;
	b=leDoXTpxUHlwXpFVTMKm5N45p90Ax9Y7StzhWFR6+frB2iMDeP99qwZE9lcWQBt+xI69
	 Jh44mlqk6h223nOHf972WOxESG9s9nn1PQ9pDNzvej2r7eE3Iw6scX7KeFnJ5ZyVKarzl
	 Jf519bd2eKEEx4qdIjcrG8JQRGdgIQ069JCbVeBbhCGd3vuvVbYC5DEIEWs1tERk/wOLh
	 yZjcJrNGjiiOyoZFzaD13nKtesPZutGPpX2hD7WLY5LeyPRHGRPNvm+PLl/F7TqiIOIy7
	 aRC19ONIwkBrzY6S7BJEqEDpB162ka5ecJrxt8fQUhWRfGFWy6ZCkQmQDGaFQWCqacQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gap5OoAX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C272C60A9A7F;
	Mon, 21 Dec 2026 17:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gap5OoAX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8F0C1F000D9;
	Mon, 21 Dec 2026 17:34:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874489;
	bh=tz9GxtO5JS8v68hzLpZbbEn0DYG+rEojeZQ9Z4mDbEE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gap5OoAXEn0MVrf/OqeRyrh8ourXk80bVWosAWitgPgsr+l9I3PatcwfWnLQ0L+PC
	 WfbaKaDjrF9pP7CVTbpfEeooAXarGhQ6CJEvMYm5nz3hhYqkCTSiHFatMxzKf5Ha1B
	 ixoy8MwbHVpF+LcNXOcgrhyKzbfZkLBHz5yqNhwWfET+yzkOFW+kMkd2aLKN2hKJkf
	 atG2IUm64Wrbs7VkjTCR9NAmEVJDGYZaXxAO7CGtG+yUQbWqUcLE1XbxFqlbF6/aPX
	 Cvn5W6XDY3eytM7iYRh+ljhHpQ+Hpcd4IJ7K4SY7E3IDoLI3RDltykb0gGJKQWBydv
	 qpM2wMkHJC3eQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] docs: ABI: lefi: use literal blocks
Date: Mon, 21 Dec 2026 12:00:11 -0500
Message-ID: <20261221171316.1184659-696-sashal@kernel.org>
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

[ Upstream commit 26ec08290bbd777a6994f224272e463633413e2c ]

Use literal blocks for console I/O examples so that the lines
aren't run together in the produced html.

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Signed-off-by: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `26ec08290bbd` to the checked-out **v7.3.6** tree. I reproduced
the defect with this tree’s documentation tools. Before the patch,
Sphinx renders the `cat` command and board information as ordinary
paragraphs, so the field boundaries disappear in HTML. With the patch,
the command and output occupy one preformatted block that preserves
every line and the blank line before `BIOS Info`. The patch applies
cleanly. Its benefit is limited to documentation readers, and it
qualifies under the requested documentation-fix exception.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `docs: ABI: lefi` is the subsystem prefix. The verb is
**use**. The stated intent is to preserve the layout of console output
in HTML. |
| 1.2 Tags | The complete trailer list is `Signed-off-by: Randy Dunlap
<rdunlap@infradead.org>` and `Signed-off-by: Thomas Bogendoerfer
<tsbogend@alpha.franken.de>`. |
| 1.3 Body | The author identifies a visible symptom: the generated HTML
runs the lines together. The message gives no affected version, crash,
or separate bug report. |
| 1.4 Hidden fix | The rendering defect is explicit. The diff confirms
that its scope is the `cat /sys/firmware/lefi/boardinfo` example. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in one ABI document, 11 insertions and 11
deletions. No function is modified. [Local ABI entry](/home/sasha/linux-
cve/Documentation/ABI/testing/sysfs-firmware-lefi-boardinfo:15) |
| 2.2 Before and after | The hunk changes `For example:` to `For
example::` and indents ten nonblank transcript lines by one additional
space. Sphinx renders the two former paragraphs together as one `<pre>`
block. |
| 2.3 Mechanism | The original reStructuredText gave the transcript the
same indentation as the surrounding prose. The literal-block marker and
indentation preserve newlines and field alignment. |
| 2.4 Quality | The focused HTML test preserved the complete transcript
line for line. The hunk changes only markup and indentation. Both
versions built without warnings. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | All affected lines trace to Tiezhu Yang’s `673a8c4f8517`,
which introduced the document. Ancestry checks place its first mainline
release in **v5.11**. That dates the markup. The rendering defect itself
was tested on v7.3.6. |
| 3.2 Introducing commit | The candidate has no `Fixes:` trailer to
follow. The original documentation commit is an ancestor of local
`HEAD`. |
| 3.3 File history | Local history shows only the original addition.
Upstream, `591639aba745` follows the candidate and removes the obsolete
`ROM Size` field in a separate change. |
| 3.4 Author | Randy Dunlap has previously fixed ABI documentation
warnings, including `a888754e51e9` and `72f4d6fca699`. `MAINTAINERS`
lists him as a general documentation reviewer, with `Documentation/ABI/`
excluded from that entry. |
| 3.5 Prerequisites | The formatting change stands alone. The local file
matches the upstream preimage byte for byte, and the isolated render
test passed without the `ROM Size` follow-up. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` identified patch 1/2, and `-a`
found only v1. Thomas Bogendoerfer replied that he had applied it to
`mips-next`. The retrieved thread contains no requested revision,
objection, or stable nomination. [Original submission](https://patch.msg
id.link/20260921032048.4060710-1-rdunlap@infradead.org) · [Maintainer
reply](https://lists.openwall.net/linux-kernel/2026/09/27/286) |
| 4.2 Recipients | `b4 dig -w` identified Randy Dunlap, Kexy Biscuit,
Tiezhu Yang, Loongson64 maintainers Huacai Chen and Jiaxun Yang, MIPS
maintainer Thomas Bogendoerfer, and the `linux-kernel` and `linux-mips`
lists. Thomas’s reply confirms maintainer involvement. [Submission
headers](https://lists.openwall.net/linux-kernel/2026/09/21/181) |
| 4.3 Bug report | The commit has no `Reported-by:` or `Link:` trailer.
The author describes the symptom in the submission. The number of
affected readers is unverified. |
| 4.4 Series | Patch 2/2 deletes the `ROM Size` line to reflect an
earlier driver change. It serves a separate purpose and is unnecessary
for the literal block to work. [Second
patch](https://lists.openwall.net/linux-kernel/2026/09/21/179) |
| 4.5 Stable discussion | Direct stable-archive requests returned HTTP
403. The archive mirror returned no match for the formatting subject. A
broader search found the earlier `ROM Size` discussion. [Related stable-
list thread](https://lore-
kernel.gnuweeb.org/stable/20250111-loongson64-boardinfo-no-
size-v1-0-e9f26fcd069e@aosc.io/) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | No kernel or documentation-tool function changes. |
| 5.2 Callers | The consumer is the admin guide’s `kernel-abi:: testing`
directive. [ABI testing page](/home/sasha/linux-cve/Documentation/admin-
guide/abi-testing.rst:21) |
| 5.3 Callees | `KernelCmd.run()` obtains the entries from
`AbiParser.doc()` and passes the resulting reStructuredText to Sphinx
through `do_parse()`. [Directive implementation](/home/sasha/linux-
cve/Documentation/sphinx/kernel_abi.py:98) |
| 5.4 Reachability | Building and reading the HTML exposes the issue.
Reading the actual sysfs attribute uses `boardinfo_show()`, whose format
string already emits newlines. [Runtime
implementation](/home/sasha/linux-
cve/arch/mips/loongson64/boardinfo.c:17) |
| 5.5 Similar patterns | The neighboring QEMU firmware ABI document uses
`For example::` with an indented block. The LEFI document’s later
`dmidecode` transcript still renders as an ordinary paragraph in both
test builds. [QEMU example](/home/sasha/linux-
cve/Documentation/ABI/testing/sysfs-firmware-qemu_fw_cfg:68) |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 Local defect | `git describe HEAD` returned `v7.3.6` at
`1a0388846138e`. Both the committed file and the working copy match
preimage `5e3f6148c52e1`. The before-patch HTML reproduced the defect. |
| 6.2 Backport difficulty | `git apply --check --index` passed on the
upstream diff. No adjustment is required. |
| 6.3 Equivalent fixes | File history, blob identity, and the rendered
result establish that the local tree still has the original formatting.
The local driver already omits `ROM Size`, which explains the separate
documentation follow-up. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this decision. The affected
artifact is the HTML documentation for one Loongson64 firmware
attribute. |
| 7.2 Activity | A path-limited 20-entry log shows ongoing changes under
`Documentation/ABI/testing/`. This particular file has had no local
edits since its introduction. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Readers consulting the rendered Loongson64 board-
information example. |
| 8.2 Trigger | An ordinary HTML documentation build produces the
affected markup. The test required neither Loongson hardware nor
privileged access. |
| 8.3 Severity | **LOW.** The command and field values remain present,
but the HTML loses their line boundaries and column alignment. |
| 8.4 Trade-off | **Modest benefit, very low risk.** The test
demonstrates a concrete readability improvement. The entire diff is
confined to one documentation example. |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on the reproduced defect,
exact preimage match, clean application, and successful render test. The
limiting factors are low severity and coverage of only the first
transcript. The number of affected readers and any stable discussion
beyond the searched archive remain unverified. Neither is needed to
establish the defect.

**9.2 Record:** The requested criteria give the following results. The
local stable rules distinguish whitespace cleanups without user benefit
from changes that solve a visible problem. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | Before-and-after Sphinx
builds and line-by-line HTML assertions passed. |
| 2. Real user-facing bug | PASS | The generated page loses the
structure of the displayed console output. |
| 3. Important issue | FAIL | Severity is low and confined to
documentation readability. |
| 4. Small and contained | PASS | One hunk, one file, 11 lines replaced.
|
| 5. No new feature or API | PASS | Only the markup of an existing
example changes. |
| 6. Applies to this tree | PASS | Exact preimage match and successful
`git apply --check --index`. |

**9.3 Record:** The documentation-fix exception applies. The changed
whitespace has a verified effect on the published example.

**9.4 Record:** The visible improvement and clean, independently tested
backport justify inclusion in v7.3.6 under that exception.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Used path-limited history to identify `26ec08290bbd`. Read its
full commit message and matched the subject, author, intent, and both
trailers. |
| 2 | Inspected `git show --numstat --patch`, both Git blobs, and `git
diff --check`. Confirmed the single hunk, counts, exact content, and
clean whitespace check. |
| 3 | Ran line-range blame, file and author histories, path-limited
subject searches, and ancestry checks. The introduction is absent from
v5.10 and present in v5.11-rc1 and local `HEAD`. Inspected the follow-up
diff, its parent, and `MAINTAINERS`. |
| 4 | Ran `b4 dig` in default, revision, recipient, and mbox modes. The
patch-ID search errored, but author-and-subject matching recovered the
two submissions and two replies. Read the mbox and cross-checked indexed
mailing-list copies. Direct web fetches failed. The stable-archive
mirror supplied the search results reported above. |
| 5 | Traced the local directive, ABI parser, and runtime output
function. Compared the neighboring QEMU example and inspected the HTML
for both LEFI transcripts. |
| 6 | Checked `git describe`, Makefile version fields, committed and
working-copy blob hashes, local file history, and `git apply --check
--index`. All applicability checks passed. |
| 7 | Read the subsystem and maintainer entries and compared the
20-entry ABI-directory history with the single-entry local file history.
|
| 8 | Built the affected admin-guide pages before and after with Sphinx
9.2.0, the checkout’s ABI extension, and warnings treated as errors.
Both builds passed. HTML assertions confirmed two ordinary paragraphs
before and one `<pre>` matching every transcript line after. This was a
focused documentation build. |
| 9 | Compared the verified scope and rendering results with the
checkout’s stable rules and the requested documentation exception. |

**YES**

 .../ABI/testing/sysfs-firmware-lefi-boardinfo | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-firmware-lefi-boardinfo b/Documentation/ABI/testing/sysfs-firmware-lefi-boardinfo
index 5e3f6148c52e1..c4de1338db583 100644
--- a/Documentation/ABI/testing/sysfs-firmware-lefi-boardinfo
+++ b/Documentation/ABI/testing/sysfs-firmware-lefi-boardinfo
@@ -12,19 +12,19 @@ Description:
 		requirement and specific for Loongson64, so only add a new
 		boardinfo.c file in arch/mips/loongson64.
 
-		For example:
+		For example::
 
-		[loongson@linux ~]$ cat /sys/firmware/lefi/boardinfo
-		Board Info
-		Manufacturer            : LEMOTE
-		Board Name              : LEMOTE-LS3A4000-7A1000-1w-V01-pc
-		Family                  : LOONGSON3
+		 [loongson@linux ~]$ cat /sys/firmware/lefi/boardinfo
+		 Board Info
+		 Manufacturer            : LEMOTE
+		 Board Name              : LEMOTE-LS3A4000-7A1000-1w-V01-pc
+		 Family                  : LOONGSON3
 
-		BIOS Info
-		Vendor                  : Kunlun
-		Version                 : Kunlun-A1901-V4.1.3-20200414093938
-		ROM Size                : 4 KB
-		Release Date            : 2020-04-14
+		 BIOS Info
+		 Vendor                  : Kunlun
+		 Version                 : Kunlun-A1901-V4.1.3-20200414093938
+		 ROM Size                : 4 KB
+		 Release Date            : 2020-04-14
 
 		By the way, using dmidecode command can get the similar info if there
 		exists SMBIOS in firmware, but the fact is that there is no SMBIOS on
-- 
2.53.0

