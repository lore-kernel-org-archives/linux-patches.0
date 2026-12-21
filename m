Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875389;
	b=I63Q9Nrfvxk4qlTxAnRs3OLdkMPMgsV4FY57dA29IehpRRkJg8LyQtS2t/sxVni0IjSO
	 aoI36Ci1K9JVnngIy7B9BoEa8jROUbp+DlQaXerVKaY4TkCOOx+KJllq9i88VTwS+i95K
	 32JB8RAwCQp3KREElnWdSzp1QzAXZHyJRTiEPbWH2SFcwOmTscjqYlnULZp7Ij/XGCrFz
	 vdzN3Lsj68MO1GcTUb6cvF7lSXLALb3rWC/gsen8WiLXLCkMU234a06nCvSwTUVK5+pKs
	 Ob7MsqImsMIBFO2Hi7jXALLdwmkjgUgMBIg12N0VwMCTMstLTv+SiJFyU/NSjOW9udg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875389;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=E01XJZG3uRf/ny8HIZNzCCMYd92dRXqg1Qz0rYhHqMs=;
	b=2v5NIyUs34Edla216rfhBA15VCQm+hdHNk91sgRZFVkmYRVBRS8HHerYBM1qb1ugqIGp
	 pzkWON0asIQVqk/aiD7aFkN27oM0GPh5uk1kWBotSg8F6VxWDmeCVPZoxtpVJurNVo0vL
	 3EKHHRKlpXh/LJkS9mG8CJp7B8kK4sjZH0ufxYVyo9T1xGwa3ACoxjBNsE0PSR0Hc8eMH
	 zH49U6DhdHsyLkGv4sQYKabEN8Ly4D8LSu/m0cl17cQLvYlnJODEz0MHIge9JQ+bDoPRj
	 aybb1oN93V5ogmWQb370QI9kRx2G7Pa/0v3tW42Tn3NqqaOzIY90MFwkS0e06v6EbrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LoosgQZ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9846261AA338;
	Mon, 21 Dec 2026 17:49:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LoosgQZ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C12FB1F000D9;
	Mon, 21 Dec 2026 17:49:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875389;
	bh=E01XJZG3uRf/ny8HIZNzCCMYd92dRXqg1Qz0rYhHqMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LoosgQZ8KuHdpjYkG5HBcdbkYALN2FPpDI690u1AGpROiaTXYAfXHMR0ksEEOJ0Zm
	 ah8/QXmqwR+hJ6R/E3gGuySULVrZQQNDTFkJx21oacJf6hx7N+isC0a3GiwXRWGtfx
	 uUgp7cB6ebWurDjnQh79nsZ/q/8zXpcnPF9GG2iFDqoCXDNelaIrvmgA9JbFPKIX1D
	 HCaKD8zb8KiDPMh5tanW+HwpNLd+y0KmGFr1UFh5XN4XVxg++eahgemAwhDMlszI4y
	 CcOJZtanKtLGi8DKm3EpAkCRTAkUiZrRAoaK1oJUI7Z2ox2DUCIuuT0sRvNg0lEMSD
	 ztiw2o0favlFA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ABI: sysfs-bus-usb: use literal block for console commands
Date: Mon, 21 Dec 2026 12:08:28 -0500
Message-ID: <20261221171316.1184659-1193-sashal@kernel.org>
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

[ Upstream commit 7b3bac2d0e530255f57eefc939450e8919f61421 ]

Use a literal block for console I/O so that the lines aren't merged
together in the produced output.

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Signed-off-by: Jonathan Corbet <corbet@lwn.net>
Message-ID: <20260923024946.842697-1-rdunlap@infradead.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `7b3bac2d0e53` to the **local v7.3.6 tree**. I reproduced a
defect that matters to someone using the guide. The current HTML puts
the `remove_id` command inside a prose paragraph and renders its shell
quotes as `“046d c315”`. Copying those characters into a shell produces
input that the USB attribute rejects. With the patch, the command
renders on its own line with the correct ASCII quotes. The patch applies
cleanly, and both versions passed a focused Sphinx build with warnings
treated as errors.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ABI: sysfs-bus-usb`. Action `use`. The
  stated intent is to preserve the console example as a distinct block
  in the generated documentation.
- **1.2 Record:** The complete commit trailers are `Signed-off-by: Randy
  Dunlap <rdunlap@infradead.org>`, `Signed-off-by: Jonathan Corbet
  <corbet@lwn.net>`, and `Message-ID:
  <20260923024946.842697-1-rdunlap@infradead.org>`. There are no
  reporter, tester, reviewer, acknowledgement, `Fixes`, `Link`, or
  stable trailers.
- **1.3 Record:** The author describes console lines merging into the
  surrounding text during rendering. The message gives no affected
  version, crash, or separate user report. [Original
  submission](https://lore.kernel.org/linux-
  doc/20260923024946.842697-1-rdunlap@infradead.org/)
- **1.4 Record:** The formatting fix is explicit. The before-and-after
  render also revealed a practical consequence absent from the message.
  Literal markup preserves the shell’s quotation marks.

### Phase 2 — Diff analysis

- **2.1 Record:** One file, one hunk, two insertions and one deletion.
  No function changes. [USB ABI entry](/home/sasha/linux-
  cve/Documentation/ABI/testing/sysfs-bus-usb:76)
- **2.2 Record:** The hunk changes `For example:` to `For example::` and
  inserts a blank line. The command itself is identical. In the original
  HTML it belongs to a `<p>` containing the preceding prose. In the
  patched HTML it occupies its own `<pre>`. The paragraph following the
  example renders separately in both builds.
- **2.3 Record:** The defect is in reStructuredText markup. The leading
  `#` is a valid quotation character for an unindented literal block,
  which explains why the patch works with the existing indentation.
  [Docutils specification](https://docutils.sourceforge.io/docs/ref/rst/
  restructuredtext.html#quoted-literal-blocks)
- **2.4 Record:** The rendered result verifies the fix directly. The
  hunk changes only the example’s presentation and has no kernel
  execution path.

### Phase 3 — Git history

- **3.1 Record:** `git blame` traces the example to CHENG Renquan’s
  `0c7a2b72746a`, present by v2.6.33-rc1. The rendering defect has a
  distinct origin. At `50865d041eead`, present by v5.10-rc2, the ABI
  guide enabled reStructuredText source parsing. Running the historical
  generator on that commit and its parent showed the command changing
  from a literal block to a paragraph.
- **3.2 Record:** There is no `Fixes` trailer to follow. Both commits
  identified from source history are ancestors of local `HEAD`.
- **3.3 Record:** `34433332841d` fixed the neighboring `new_id`
  examples. The latest local change to this file, `62481c924443`,
  corrected punctuation in a different entry. Neither changed the
  `remove_id` example.
- **3.4 Record:** `MAINTAINERS` lists Randy Dunlap as a general
  documentation reviewer and Jonathan Corbet as documentation
  maintainer. The general entry excludes `Documentation/ABI/`. Dunlap’s
  path-limited history independently shows related ABI fixes for PCI,
  Aspeed UART routing, and other interfaces. [Maintainer
  entries](/home/sasha/linux-cve/MAINTAINERS:7793)
- **3.5 Record:** The patch is standalone. The local file matches its
  parent blob exactly, and the existing local renderer recognizes the
  markup.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` found one revision, v1. Its posted hunk
  matches the commit. The retrieved thread contains the submission and
  Corbet’s acceptance reply, with no objection, requested revision, or
  stable nomination. [Submission](https://lore.kernel.org/linux-
  doc/20260923024946.842697-1-rdunlap@infradead.org/) · [Maintainer
  reply](https://lore.kernel.org/linux-
  doc/87pky02exk.fsf@trenco.lwn.net/)
- **4.2 Record:** The original mail went to `linux-kernel` and copied
  Greg Kroah-Hartman, `linux-usb`, Jonathan Corbet, Shuah Khan, `linux-
  doc`, and Dunlap. Corbet replied. The thread establishes receipt or
  inclusion for the others, with no review endorsement from them
  recorded.
- **4.3 Record:** The submission links no bug report, and the retrieved
  thread contains none. The number of users who encountered the problem
  is unverified.
- **4.4 Record:** The submission was a single `[PATCH]`. The archive
  also returned Dunlap’s separate Aspeed UART formatting patch. The USB
  change has no dependency on it.
- **4.5 Record:** Stable archive searches for the exact subject and for
  the `remove_id` literal-block issue both returned “No results found.”

### Phase 5 — Code semantics

- **5.1 Record:** No functions were added or modified.
- **5.2 Record:** There are no changed kernel callers. The consumer of
  the edited text is the admin guide’s `kernel-abi:: testing` directive.
  [Guide source](/home/sasha/linux-cve/Documentation/admin-guide/abi-
  testing.rst:21)
- **5.3 Record:** During a docs build, `KernelCmd.run()` obtains the ABI
  parser’s generated text and passes it to Sphinx for nested parsing.
  [Directive implementation](/home/sasha/linux-
  cve/Documentation/sphinx/kernel_abi.py:99)
- **5.4 Record:** A reader can encounter the defect simply by opening
  the generated guide. A shell preserves the typographic quote bytes
  when copying the original example. The existing `remove_id_store()`
  requires two hexadecimal conversions and returns `-EINVAL` when fewer
  succeed. I verified the shell bytes and the kernel parsing condition
  without writing to a live device. [USB handler](/home/sasha/linux-
  cve/drivers/usb/core/driver.c:160) · [Hexadecimal
  conversion](/home/sasha/linux-cve/lib/vsprintf.c:3674)
- **5.5 Record:** The three nearby `new_id` examples already use literal
  blocks for shell commands or output. [Neighboring
  examples](/home/sasha/linux-cve/Documentation/ABI/testing/sysfs-bus-
  usb:46)

### Phase 6 — Local applicability

- **6.1 Record:** `HEAD` is `1a0388846138`, tagged **v7.3.6**. The
  Makefile agrees. The affected source is present at lines 86–87, and
  the local build reproduced the defect. [Affected
  lines](/home/sasha/linux-cve/Documentation/ABI/testing/sysfs-bus-
  usb:86)
- **6.2 Record:** `git apply --check --verbose` succeeded. The candidate
  parent, local `HEAD`, and working file all have blob ID
  `baf4bf6d32ee37fee8f0cb7522ae08fc27a47895`. No backport adjustment is
  needed.
- **6.3 Record:** The local file history contains the neighboring
  `new_id` correction. Inspection and rendering confirm that this
  `remove_id` defect persists.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** for this change. Its scope is one
  example in the generated USB sysfs ABI reference.
- **7.2 Record:** The last 20 commits under `Documentation/ABI/testing`
  show ongoing activity across several subsystems. File-specific blame
  shows that this particular example retained its original markup.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is readers of the generated
  USB ABI documentation, particularly administrators who copy the
  example.
- **8.2 Record:** Ordinary HTML rendering triggers the presentation
  defect. Reading it requires no privilege or USB hardware. The
  malformed-input consequence arises when someone uses the rendered
  quotation marks in a shell.
- **8.3 Record:** **LOW** severity. The example loses its visual
  boundary, and copying it can produce a rejected sysfs write. The
  evidence establishes no crash, corruption, or security impact.
- **8.4 Record:** The benefit is modest and verified. Regression risk is
  very low because a single documentation hunk fixes the command, and
  the focused render confirms the following paragraph stays intact.

### Phase 9 — Stable rules and decision

- **9.1 Record:** Evidence for backporting includes a reproducible
  reader-facing defect, corrected shell syntax, a matching local
  preimage, a clean applicability check, and a successful rendering
  test. The evidence against is limited impact and low severity. User
  incidence is unknown.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Before-and-after Sphinx builds
verified the HTML structure and exact quote characters. |
| Fixes a real user-facing bug | PASS | The published example merges
into prose and acquires invalid shell quotation marks. |
| Fixes a serious failure | FAIL | The demonstrated consequence is a
rejected example command. |
| Small and contained | PASS | One documentation file, one hunk,
`+2/−1`. |
| No new features or APIs | PASS | Only reStructuredText markup changes.
|
| Applies to the local tree | PASS | Exact preimage match and successful
`git apply --check`. |

- **9.3 Record:** The requested documentation-fix exception applies. The
  local stable rules exclude trivial edits without user benefit.
  Preserving a usable shell command supplies a concrete benefit here.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:11)
- **9.4 Record:** For v7.3.6, the demonstrated correction and very low
  regression risk justify the backport.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit by subject in path-limited Git history. `git
show` verified the author, committer, message, and complete trailers. |
| 2 | Inspected the full patch, file inventory, and `--numstat`.
Compared Sphinx doctrees and HTML before and after. Checked the quoted-
literal-block rule against the Docutils specification. |
| 3 | Ran line-range blame, path-limited file and author logs, targeted
`git show`, and ancestry checks. Ran the historical ABI generator on
both sides of `50865d041eead` and verified the resulting node types. |
| 4 | Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes. Its patch-ID
search returned a server error, but author/subject lookup recovered the
thread. Compared the mailed hunk with Git and read both messages. Direct
web fetches failed, so I used the archive’s mbox search endpoint to
verify the related submission and both stable-search results. |
| 5 | Traced the guide directive, ABI parser, and Sphinx nested parse in
source. Checked neighboring examples, shell output bytes,
`remove_id_store()`, and the kernel hexadecimal scanner. |
| 6 | Checked the exact tag, `HEAD`, Makefile, blob hashes, file status,
recent path history, and patch applicability. The working file was
clean. |
| 7 | Read the documentation and USB maintainer entries and inspected
the last 20 commits to the testing ABI directory. |
| 8 | Built the affected guide with Sphinx 9.2.0 and Docutils 0.23. The
initial isolated build lacked reference targets. After including the
companion ABI file index and the tree’s quote setting, both `sphinx-
build -W` runs exited successfully with zero warnings. Inspected the
resulting paragraph, literal block, and following prose. |
| 9 | Checked the local stable rules against the diff, applicability
result, and rendering evidence. The test covered the relevant guide
pages. A full manual build, live USB write, and field incidence were
unverified and did not drive the decision. |

**YES**

 Documentation/ABI/testing/sysfs-bus-usb | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-usb b/Documentation/ABI/testing/sysfs-bus-usb
index baf4bf6d32ee3..5213117fd957e 100644
--- a/Documentation/ABI/testing/sysfs-bus-usb
+++ b/Documentation/ABI/testing/sysfs-bus-usb
@@ -83,7 +83,8 @@ Description:
 		idVendor idProduct.	After successfully
 		removing an ID, the driver will no longer support the
 		device.  This is useful to ensure auto probing won't
-		match the driver to the device.  For example:
+		match the driver to the device.  For example::
+
 		# echo "046d c315" > /sys/bus/usb/drivers/foo/remove_id
 
 		Reading from this file will list the dynamically added
-- 
2.53.0

