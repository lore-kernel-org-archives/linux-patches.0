Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874633;
	b=StSfrUWw/DU2flV6x/WKxddycFfWylWiS6fZqqKPRt6usyUGY0Qe4JusGPrfq8CbisCZ
	 wt5meQIkDIAqVRd9TuoCjS5QIyPV3QxeOXrdD1twqjKcwgXU+aiQSY0mD1yOfbfxiP2Og
	 kkybMlyjcsDMKkksFvwtDxi+AfyosUcHeKbKtc+KHMCX1FA2HXzV4imNTJN5CLoPHLQya
	 h1miPXYZBjF5+2eVfBOx5HCP60aI25NL+f58H8EjF3aK7EwLOZuJgHxowDvaRW7lnY9Pv
	 yYXneio49UacgZg0yLFPEUSkU9xpA48taChytI8kSqJaCZ57tUgmeeUUvYBUAr1LMMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874633;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=OslHLB2buXpxiPQwxLZ/hx3hMExBlS6XUuwIEt5/CJo=;
	b=meB3O1r9+oYg7IsHMBYOO9fTqIeElDNnfj3HRBkazfNxtfON6YNlreEjQQI0yeenZarV
	 IeZeH8vdFr9ki9jEhToVCQx0sA3lC05RA2tEnHmMFwNmR5ZuyTQ0r0lUnletTY9eAnPba
	 2gAh6S16I0FHzEA/mvjyO+JKNtPB/3zvSs/nbo4vznMeoNz6ifpYe2pypvX7orLo1yCyn
	 IWnodc3nQXOouS51QdsnkCYqmqXR/Ey/VAweNIP9AJYgP00kH6Po8NM4ROkXwnCdksI2m
	 qf5NeI+maQuNg5NRfyEiJj6x0ZdcxGs0YkpeGD9lCX48cswuHH0af6jWvIIY1BL+h6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebZBz5iS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5156071445;
	Mon, 21 Dec 2026 17:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebZBz5iS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56B9C1F000E7;
	Mon, 21 Dec 2026 17:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874633;
	bh=OslHLB2buXpxiPQwxLZ/hx3hMExBlS6XUuwIEt5/CJo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ebZBz5iStOyS1qDtGfNnXs/5iCyrxZdBc6s/mOCvc5LannIRNwK8ZgCMZez3c8ay1
	 7gN0GhVDet8Pv1fEFhpVJq0to11nEvwoePj/BDydLWEYxm+d2rAzN+8yR1cSYf+mGE
	 H4oZk3YNFHIDrkk9vkvauHyX9BM0Lmd/AodzJlfpr2/lSRhvVyaH9WHhUzwbAc8XzE
	 04wPYz53IOGSVpfD2d0K1QqzKFvrkV5lvChS07DfV1wGdPiTRZcBup46D4FfETUTbV
	 eFtKOECq7xMOBk3lM9l+PtskYS9HnnoZyhUsQTTz10b068Vz4Aat2sydD/ft9OSRjq
	 fS3qTF9qlfPsw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] docs: TPMI: use literal block for commands
Date: Mon, 21 Dec 2026 12:01:30 -0500
Message-ID: <20261221171316.1184659-775-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Randy Dunlap <rdunlap@infradead.org>

[ Upstream commit c6ac4b226d44cc208987f3f8ec8a2ecc4d611268 ]

Use a literal block for 'echo' commands to separate them from
the surrounding text. Otherwise the lines run together, without any
clear break before or after the commands.

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Link: https://patch.msgid.link/20260916054942.2054730-1-rdunlap@infradead.org
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `c6ac4b226d44` to the checked-out **Linux v7.3.6** tree. I
reproduced the defect with the tree’s Sphinx ABI renderer. The current
HTML puts both `mem_write` commands in the same paragraph as the
instructions. With the patch, the HTML preserves both commands on
separate lines in a literal block. The patch applies cleanly, and its
only change is to the documentation.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **Subsystem** `docs: TPMI`. **Action** `use`. The stated intent
is to separate two shell commands from the surrounding prose. |
| 1.2 | **Signed-off-by** Randy Dunlap `<rdunlap@infradead.org>`.
**Link** [original submission](https://patch.msgid.link/20260916054942.2
054730-1-rdunlap@infradead.org). **Reviewed-by** Ilpo Järvinen
`<ilpo.jarvinen@linux.intel.com>`. **Signed-off-by** Ilpo Järvinen
`<ilpo.jarvinen@linux.intel.com>`. These are all four trailers. |
| 1.3 | The author describes a visible symptom and its cause. Without
literal-block markup, the rendered command lines run together with the
text. The message specifies no affected kernel version and reports no
runtime failure. |
| 1.4 | This is an explicit documentation fix. The diff contains no
hidden driver change. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, one hunk, **5 additions and 3 deletions**. The hunk
changes the `mem_write` description. It modifies no function. [Local ABI
entry](/home/sasha/linux-cve/Documentation/ABI/testing/debugfs-tpmi:20)
|
| 2.2 | Before, `Example:` and both unindented commands render in one
`<p>` with the preceding instructions. After, `Example::`, a blank line,
and indentation produce a `<pre>` containing the two commands. Their
text and order match exactly. |
| 2.3 | The defect is loss of command boundaries during reStructuredText
rendering. Both versions build successfully, so a successful build alone
would miss it. |
| 2.4 | The fix is surgical. Both focused HTML builds passed with
warnings treated as errors, and inspection of their output verified the
intended effect. Runtime regression risk is negligible because the patch
changes only the ABI document. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes all three original example lines to
`40e6c3956b15`, *doc: TPMI: Add debugfs documentation*. Ancestry checks
place that commit in v6.6-rc1, v6.6, and local `HEAD`, and outside v6.5.
The first released version containing the text was v6.6. |
| 3.2 | There is no `Fixes:` trailer. I inspected the introducing commit
directly and verified that it created the example in its present form. |
| 3.3 | The only later change to this file in the local history was
`0da7a954480c`. It appended the Performance Limit Reasons entry below
`mem_write` and left the example intact. |
| 3.4 | Randy Dunlap is a recurring ABI documentation contributor. The
path-limited author history includes `a888754e51e9` and `72f4d6fca699`,
both documentation-warning fixes. The tree names Srinivas Pandruvada as
TPMI maintainer and Ilpo Järvinen as an x86 platform-drivers maintainer.
[TPMI maintainers](/home/sasha/linux-cve/MAINTAINERS:13515) · [x86
platform maintainers](/home/sasha/linux-cve/MAINTAINERS:29629) |
| 3.5 | The patch has no prerequisite. Its parent’s entire `debugfs-
tpmi` file is byte-for-byte identical to the local `HEAD` version, and
the change uses markup the local renderer already supports. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` found the original submission by author and subject
after its patch-ID search returned a server error. I compared the posted
diff hunk with the commit and verified an exact match. `b4 dig -a` found
one TPMI revision, v1. The retrieved thread contained the submission and
Ilpo’s reply, with no objection, requested change, or stable nomination.
[Original thread](https://lore.kernel.org/all/20260916054942.2054730-1-
rdunlap@infradead.org/T/) |
| 4.2 | `b4 dig -w` confirmed that Srinivas Pandruvada, Hans de Goede,
Ilpo Järvinen, Jonathan Corbet, Shuah Khan, and the kernel, platform-
driver-x86, and linux-doc lists were included. Ilpo supplied the
recorded review. |
| 4.3 | The `Link` points to the patch submission. The author describes
the rendering defect there. The thread provides neither a separate bug
report nor an affected-user count. |
| 4.4 | The TPMI submission was standalone. Randy also posted a
similarly titled IIO documentation patch. The v2 found by the archive
search belongs to IIO. [IIO v2 submission](https://lore.kernel.org/all/2
0260916180739.2296401-1-rdunlap@infradead.org/) |
| 4.5 | Stable-archive searches by subject phrase and by `debugfs-tpmi`
plus `literal block` both returned “No results found.” No stable-
specific discussion was verified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | No kernel or documentation-tool function changes. |
| 5.2 | The consumer is the admin guide’s `kernel-abi` directive for
testing interfaces. There are no affected kernel callers. [Admin-guide
directive](/home/sasha/linux-cve/Documentation/admin-guide/abi-
testing.rst:21) |
| 5.3 | The existing directive obtains the ABI parser, calls
`AbiParser.doc()`, and passes the generated text to Sphinx’s nested
parser. [Directive implementation](/home/sasha/linux-
cve/Documentation/sphinx/kernel_abi.py:98) · [ABI
generator](/home/sasha/linux-cve/tools/lib/python/abi/abi_parser.py:463)
|
| 5.4 | The affected path is ABI source → documentation build → reader.
The separate debugfs write handler is outside the diff. Reading the
affected page requires no TPMI access. [Driver file
operations](/home/sasha/linux-
cve/drivers/platform/x86/intel/vsec_tpmi.c:530) |
| 5.5 | The adjacent AMD IOMMU debugfs documentation already uses
`Example::` and indented shell commands for the same purpose.
[Comparable example](/home/sasha/linux-
cve/Documentation/ABI/testing/debugfs-amd-iommu:9) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, at `1a0388846138`. The
defective example is present at lines 28–30. [Local
example](/home/sasha/linux-cve/Documentation/ABI/testing/debugfs-
tpmi:28) |
| 6.2 | The candidate diff passed `git apply --check --verbose` against
the checkout. No adjustment is needed. |
| 6.3 | The file history and the before-patch HTML confirm that no
equivalent correction is present locally. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** for this change. Its scope is one Intel TPMI
debugfs documentation entry. |
| 7.2 | The broader testing-ABI directory has recent changes. This
particular file has only two commits in local history, its introduction
and the later addition of a separate entry. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is readers of the rendered TPMI
`mem_write` instructions. The ABI entry identifies debugging and
userspace test suites as its intended uses. |
| 8.2 | The defect appears whenever the current entry is rendered as
HTML. An ordinary reader encounters it without executing either command.
|
| 8.3 | **LOW severity.** The verified failure is loss of visible
command boundaries. No failed hardware operation, incorrect write, or
crash was reported or demonstrated. |
| 8.4 | **Modest benefit, negligible regression risk.** Readers can
distinguish two separate writes. The change preserves the commands,
touches one document, and passed a direct rendering test. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 | **For** — reproduced reader-visible defect, verified correction,
maintainer review, clean application, and no dependency. **Against** —
narrow audience and low severity. **Unresolved** — the number of
affected readers and whether anyone acted on the ambiguous rendering.
Neither is needed to establish the defect. |
| 9.2 | **1. Correct and tested — PASS** (before/after HTML). **2. Real
user-facing bug — PASS** (command boundaries lost). **3. Serious failure
— FAIL** (readability only). **4. Small and contained — PASS** (one
hunk, +5/−3). **5. No new feature or API — PASS** (markup only). **6.
Applies locally — PASS** (clean apply check). |
| 9.3 | The applicable exception is **documentation correction** under
the supplied review criteria. The local stable rules exclude trivial
edits without user benefit. Here the rendered output demonstrates a
concrete benefit. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15) |
| 9.4 | The verified documentation benefit and clean, dependency-free
application justify backporting this commit to v7.3.6. |

### Verification

- **Phase 1.** Located the exact subject on `origin/master` using a
  file-limited history search. Read the commit body, author, and all
  trailers with `git show`.
- **Phase 2.** Inspected the complete diff and numstat. Built focused
  before/after HTML pages with the local `kernel-abi` extension and
  `sphinx-build -W`. Checked the HTML element types and asserted that
  both command strings and their order matched.
- **Phase 3.** Ran line-limited blame, inspected both historical file
  changes, checked introduction ancestry against release tags and
  `HEAD`, searched path-limited author history, and checked the relevant
  `MAINTAINERS` entries.
- **Phase 4.** Ran `b4 dig` in default, revision, recipient, and mbox
  modes. Read both archived messages and compared the submitted hunk
  with Git. Direct web fetches failed, and one `lei` query timed out.
  Direct archive POST searches subsequently returned explicit no-result
  responses for both stable queries and matches for positive controls.
- **Phase 5.** Inspected the admin-guide directive, local ABI parser,
  Sphinx extension, driver file operations, and a sibling debugfs
  example. These establish the rendering path and its separation from
  kernel execution.
- **Phase 6.** Checked the tag, Makefile version, local file contents,
  file history, and Git blob IDs. The local blob and candidate-parent
  blob both resolve to `c493a1403d2f`. The apply check exited
  successfully.
- **Phase 7.** Compared the last 20 testing-ABI history entries with the
  complete local history of `debugfs-tpmi` and checked its subsystem
  ownership.
- **Phase 8.** Checked the entry’s `Users` field, the focused HTML
  output, the patch scope, and the original thread. Actual readership
  and operational incidents remain unverified.
- **Phase 9.** Compared the verified scope, user benefit, rendering
  test, and applicability with the checked-out stable rules and the
  supplied documentation exception.

**YES**

 Documentation/ABI/testing/debugfs-tpmi | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/Documentation/ABI/testing/debugfs-tpmi b/Documentation/ABI/testing/debugfs-tpmi
index c493a1403d2f3..09212978fc411 100644
--- a/Documentation/ABI/testing/debugfs-tpmi
+++ b/Documentation/ABI/testing/debugfs-tpmi
@@ -25,9 +25,11 @@ Description:
 Allows to write at any offset. It doesn't check for Read/Write access
 as hardware will not allow to write at read-only memory. This write is
 at offset multiples of 4. The format is instance,offset,contents.
-Example:
-echo 0,0x20,0xff > mem_write
-echo 1,64,64 > mem_write
+Example::
+
+  echo 0,0x20,0xff > mem_write
+  echo 1,64,64 > mem_write
+
 Users:		Debugging, any user space test suite
 
 What:		/sys/kernel/debug/tpmi-<n>/plr/domain<n>/status
-- 
2.53.0

