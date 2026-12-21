Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873345;
	b=HjGLu8n9UvlZC2Nnx0xkos02VpJiROvbgHcaRF98eat3c8GeJ5Joxs85vkFja4XySSvd
	 8PTrOU5dWiRUldrvjaPiTZiQwAyV6tfoOS46LNhyxdpzSaX0pMHyoBmFCqDAIsmPv3sJT
	 h1ZSFGKop4RqSDUa2UehtaMzRkDJlbx2vDIn9ZHccHBgiQA+74z5SI0SOr5XzS4h473cT
	 WtSCi1rAt/1rTbzHT/WRlmN7dYNn6VJ6LqEIph2cVEMEHrFcGhTrjOVJ2NG2q8kDb0h8K
	 v0SiIxEOu0oBYQPapSZxcsAas+A4GAdrCA7ATzuJ/V5FwlacrGBSVJ4rdmJW2/9K/7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873345;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=CfLqFCPdDgmT3mnIs+iihpiL0wYxbL/c9A5xqEFtyoA=;
	b=XxjiXFJ4f0aTa6dYJKrgCQOp2Mny8d7id5QPGOmNRm7J5r/TwO0O1mMTBq/hMUGTmxXV
	 aDyGHLqKLAOGY9VnXUABZdm+cd3aVJ4NTQ+Xfvm1C5eJpwvFVW/aH77tqdtNvm+hAA6Mi
	 8Nv1GEIVk4E4FSmSEftmhLvrVvW38htnX8h1T3cJht9GlAqPrLj0QhwV/LZPTviEeTY8L
	 /5PlMcUlJCkHoiEYmavPZRCbLkv4+YmH5+ofoHtDKFWHm7shZzuCCqH+UUrRoNPuNhHo0
	 kcvZyGSTUoKjrVkVXrewmpEg4gIKHl+rcaw8CBDg43kBZxCoNZwMJ6YziNIpN782tgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbuGcaOi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9353F60A262D;
	Mon, 21 Dec 2026 17:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbuGcaOi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D31F1F000DA;
	Mon, 21 Dec 2026 17:15:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873345;
	bh=CfLqFCPdDgmT3mnIs+iihpiL0wYxbL/c9A5xqEFtyoA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AbuGcaOirY2gY1j4HpmoSM9ZWU9WmuQ90PwKXhbHWdNaZ15qva7qP5cyPVrYOuWfB
	 QbJKfNACH1NonaQl+KBlB+u/LJbERkFcLCY4qF8tAJirNBf63vpbBNKRbmUzFfa8JA
	 qZQDzJtq6Yxe2tViFUX/lwx9lMYouPW3TH7oqYTp667UXNn3ybD540gdkiMfrtY8vT
	 G2xmQNFOsQqaLnNloimwTU+iYKGc6dsMCrWH73JCVk6DmuKXCwonvPZIaEvxWLLXLv
	 tEV4mrQxvfRkT0WzT7aod/VOwZNjv9VXVLpHqmU0CjgMu67DKBKBcpB68z4sNIH7B3
	 1P7W0qDS7z2Aw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] spi: spi-master: use literal blocks for commands
Date: Mon, 21 Dec 2026 11:49:56 -0500
Message-ID: <20261221171316.1184659-81-sashal@kernel.org>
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

[ Upstream commit 3c82e199d411af3a0fff00ca3c54baaf04abbbb3 ]

Use literal blocks for console I/O to separate it from the
surrounding text. Otherwise the lines run together, without any
clear break before or after the commands.

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Link: https://patch.msgid.link/20260921044713.93122-1-rdunlap@infradead.org
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `3c82e199d411` to the checked-out **v7.3.6** tree. I reproduced
the defect in the generated SPI ABI reference. The three `new_device`
commands render in one ordinary paragraph, and the `delete_device`
command runs into its example label. With the patch, Sphinx emits two
preformatted blocks and preserves all four commands exactly. The patch
applies cleanly.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `spi: spi-master`. The action is “use
  literal blocks” to preserve command boundaries in the rendered
  documentation.
- **1.2 Record:** The complete trailers are `Signed-off-by: Randy Dunlap
  <rdunlap@infradead.org>`, the `Link` to the submission, and `Signed-
  off-by: Mark Brown <broonie@kernel.org>`. There are no reporter,
  tester, reviewer, acknowledgment, `Fixes`, or stable-copy trailers.
  [Submission link](https://patch.msgid.link/20260921044713.93122-1-
  rdunlap@infradead.org)
- **1.3 Record:** The author describes a visible symptom and its cause.
  Ordinary paragraph formatting lets console lines run together. The
  message gives no affected version, crash, or runtime failure.
- **1.4 Record:** The subject describes the documentation fix directly.
  The diff contains no hidden kernel behavior change.

### Phase 2 — Diff and fix quality

- **2.1 Record:** One ABI document changes, with four insertions and two
  deletions across two hunks. No function changes. [Affected
  file](/home/sasha/linux-cve/Documentation/ABI/testing/sysfs-class-spi-
  master:20)
- **2.2 Record:** Each hunk changes `Example:` to `Example::` and
  inserts a blank line. The first applies to three device-creation
  examples, the second to one removal example.
- **2.3 Record:** The defect is in documentation rendering. Before the
  change, the HTML puts each label and its commands in a `<p>`.
  Afterward, the label has its own paragraph and the commands occupy a
  `<pre>` block.
- **2.4 Record:** A focused before-and-after Sphinx build verified the
  intended output. Both versions built successfully with warnings
  treated as errors, and all four rendered command strings matched the
  source. The edit is confined to the two example labels and their
  spacing.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes both labels and their command lines
  to `036d4b059be01`, “docs: spi: add documentation for userspace device
  instantiation.” That commit entered with v7.3 and was present by
  v7.3-rc1.
- **3.2 Record:** There is no `Fixes` trailer to follow. An ancestry
  check independently confirmed that the introducing commit is in local
  `HEAD`.
- **3.3 Record:** The file’s local history contains only its creation.
  The upstream file history shows the candidate as the next change.
- **3.4 Record:** `MAINTAINERS` lists Randy Dunlap as a documentation
  reviewer. His history includes an SPI documentation formatting fix,
  `afd2a4ae296d5`, and a contemporaneous PCI ABI literal-block fix,
  `c6a6c48034b99`. [Documentation maintainers](/home/sasha/linux-
  cve/MAINTAINERS:7793)
- **3.5 Record:** The documented sysfs interface was introduced by
  `e0db3f62dbe6b`, which is in `HEAD`. The formatting change is
  standalone and needs no parser or driver prerequisite.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` found the submission by author and subject
  after its patch-ID lookup returned a server error. It found one
  revision, v1. The retrieved thread contains the patch and Mark Brown’s
  acceptance reply, with no objection, requested revision, or stable
  nomination. [Original submission](https://lore.kernel.org/linux-
  spi/20260921044713.93122-1-rdunlap@infradead.org/) · [Maintainer
  reply](https://lore.kernel.org/linux-
  spi/178998119672.153388.4193614944500459208.b4-ty@b4/)
- **4.2 Record:** Recipients included SPI maintainer Mark Brown,
  original ABI author Vishwaroop A, Jonathan Corbet, Shuah Khan, and the
  kernel, SPI, and documentation lists. Brown’s reply confirms
  maintainer acceptance. [SPI maintainers](/home/sasha/linux-
  cve/MAINTAINERS:25838)
- **4.3 Record:** The commit links to the patch submission. The issue
  search found the same two-message thread. An independent user report
  and affected-user count are unverified.
- **4.4 Record:** The maintainer identified the submission as `[1/1]`.
  The revision and SPI-list searches found no companion patch.
- **4.5 Record:** Stable-archive searches by subject and by filename
  plus symptom returned no matches. The verdict does not depend on
  mailing-list nomination.

### Phase 5 — Code semantics

- **5.1 Record:** No kernel or documentation-tool function is modified.
- **5.2 Record:** No changed function has callers to trace. The consumer
  of the edited text is the admin guide’s `kernel-abi:: testing`
  directive. [ABI reference](/home/sasha/linux-cve/Documentation/admin-
  guide/abi-testing.rst:21)
- **5.3 Record:** The directive obtains the ABI parser’s generated
  reStructuredText and passes it to Sphinx’s nested parser. This is the
  rendering path exercised by the test. [Sphinx
  extension](/home/sasha/linux-
  cve/Documentation/sphinx/kernel_abi.py:127)
- **5.4 Record:** Readers encounter the defect by opening the generated
  ABI reference. Executing a command, accessing hardware, or entering a
  kernel syscall path is unnecessary.
- **5.5 Record:** The local SPI device-instantiation guide already uses
  `Examples::` for commands addressing these same sysfs files. [SPI
  guide](/home/sasha/linux-cve/Documentation/spi/instantiating-
  devices.rst:56)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138e`. Both affected labels are present at lines 20 and 33.
  [Local ABI entry](/home/sasha/linux-
  cve/Documentation/ABI/testing/sysfs-class-spi-master:20)
- **6.2 Record:** The local file and the candidate’s parent have the
  identical blob ID `0a524fcd96d25`. `git apply --check` succeeded
  without adjustment.
- **6.3 Record:** The file history has no intervening fix, and the local
  HTML render independently confirms that the defect persists.

### Phase 7 — Subsystem context

- **7.1 Record:** SPI userspace ABI documentation is subsystem-specific.
  Its criticality is **PERIPHERAL** for this change because the affected
  output is a reference page.
- **7.2 Record:** The local SPI subsystem history shows active driver
  maintenance, including DMA and interrupt fixes. The affected ABI file
  has had one local commit since creation.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is readers consulting the SPI
  `new_device` and `delete_device` ABI examples. The underlying sysfs
  handlers exist under `CONFIG_SPI_DYNAMIC`. [SPI
  implementation](/home/sasha/linux-cve/drivers/spi/spi.c:302)
- **8.2 Record:** Rendering and viewing the page exposes the issue
  deterministically. Reading it requires no device access or elevated
  privileges.
- **8.3 Record:** Severity is **LOW**. The demonstrated failure is loss
  of visual command boundaries. No runtime failure was reported in the
  submission or observed in the documentation test.
- **8.4 Record:** The benefit is modest and verified. Readers can
  distinguish three alternative creation commands and the separate
  removal command. Regression risk is very low given the exact preimage,
  unchanged command text, and successful render.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence favoring backporting is the reproduced
  defect, verified output correction, standalone diff, and exact
  applicability. The limiting factor is low severity. The number of
  readers affected is unknown and carries no weight in the decision.
- **9.2 Record:** The six requested criteria assess as follows. The
  local stable rules exclude trivial edits *without user benefit*. The
  render test establishes a concrete benefit here. [Stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:7)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Before-and-after Sphinx builds
  verified both blocks |
  | Fixes a real user-facing defect | PASS | Local HTML collapses
  command boundaries |
  | Important runtime or security issue | FAIL | Low-severity
  documentation defect |
  | Small and contained | PASS | One file, +4/−2 |
  | No new feature or API | PASS | Only example markup changes |
  | Applies to this tree | PASS | Identical preimage and successful
  apply check |

- **9.3 Record:** The documentation-fix exception applies. The change
  corrects how existing ABI instructions are presented to readers.
- **9.4 Record:** The verified readability improvement and very low
  regression risk justify inclusion in this checkout.

### Verification

- **Phase 1:** Read the upstream commit subject, body, author, and
  trailers with `git show` and compared them with the supplied message.
- **Phase 2:** Inspected `git show --numstat`, both hunks, and the
  numbered local file. Built isolated before-and-after HTML with the
  checkout’s ABI extension. An initial single-page build warned about
  the omitted ABI file index. Including both admin-guide pages resolved
  those warnings. The final `sphinx -W` builds passed and HTML
  inspection verified all four commands.
- **Phase 3:** Ran line-range blame, inspected the introducing commit,
  checked release and `HEAD` ancestry with `git merge-base --is-
  ancestor`, and searched path-limited file and author history. Checked
  Dunlap’s and Brown’s roles against `MAINTAINERS`.
- **Phase 4:** Ran `b4 dig` in default, revision, recipient, and mbox
  modes. Read both messages and compared the submitted hunks with the
  commit. Direct web fetches returned access errors. Archive queries
  through `liblore` recovered the SPI and issue-search results and
  returned no matches for the two stable-list searches.
- **Phase 5:** Semcode was unavailable. Inspected the directive, parser
  call sites, SPI handlers, and companion guide using scoped source
  searches.
- **Phase 6:** Checked the version tag, Makefile, `HEAD`, local file
  status, preimage blob, path history, `git diff --check`, and `git
  apply --check`. The target file was clean and the patch applied in
  check mode.
- **Phase 7:** Read the SPI and documentation maintainer entries and
  inspected the latest 20 path-limited SPI history entries alongside the
  target file’s history.
- **Phase 8:** Compared the actual HTML elements and command strings,
  then checked the diff scope and driver configuration guard to
  distinguish reader impact from runtime impact.
- **Phase 9:** Compared the verified findings with the checkout’s stable
  rules and the requested documentation exception. Independent user
  incidence remains unverified.

**YES**

 Documentation/ABI/testing/sysfs-class-spi-master | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-class-spi-master b/Documentation/ABI/testing/sysfs-class-spi-master
index 0a524fcd96d25..4e1e8a7ca83c6 100644
--- a/Documentation/ABI/testing/sysfs-class-spi-master
+++ b/Documentation/ABI/testing/sysfs-class-spi-master
@@ -17,7 +17,8 @@ Description:	(WO) Instantiate a new SPI device on bus B, where B
 		with delete_device; platform and DT devices are not
 		affected.
 
-		Example:
+		Example::
+
 		# echo spidev 0 > /sys/class/spi_master/spi0/new_device
 		# echo spidev 0 10000000 > /sys/class/spi_master/spi0/new_device
 		# echo spidev 0 10000000 3 > /sys/class/spi_master/spi0/new_device
@@ -30,5 +31,6 @@ Description:	(WO) Remove a SPI device previously created via
 		new_device. Takes a single parameter: the chip select
 		number of the device to remove.
 
-		Example:
+		Example::
+
 		# echo 0 > /sys/class/spi_master/spi0/delete_device
-- 
2.53.0

