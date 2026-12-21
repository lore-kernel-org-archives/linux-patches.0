Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874984;
	b=0FHJcpphyF9VcB9WLhxue5NDuSuJ5gKwda+ZQbsuarc+dY1beygejBTgx2IRr6O05tpY
	 WfXa9DzAndhuD1Me2ru8bUqsIG0DguYqUEt8LTfQOSxj5MeIfs/eysb1p2x65OiEwS6fn
	 0U0HUe5O0K/zLPQtYe+MtYo4ecNU7kMOMQpFdMNlstwzlRgGliHXQLEVcJwVujyaHEePr
	 7f6Df/110spb2ECvSpKhuasgUA2PGXvBhKyR+smY/YahVEAXu3SVhevZJZGlgcC3R4aM9
	 7QYlwvKH0j4Q227Z5DROwF937BNXYXWfEZ+DbQSGDeHYjeCWEyI7QeKwCllIt3nxgYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874984;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=CLvZoWONCR3cs3Lnp9k3eOUTCxV+0AUhZz6YPC5O4ig=;
	b=Sd/H0ObgAIMl2yFXacOtEUBrol1qK1mqMLjFEg74f4wpTcETGyj6IEuRiFP7mvE6xMNU
	 tke8h4ddySgN1TrUerfKKVK1lQbeAGYHPAiIW5G2mdKC7us+nYK82rksqlnCqtXHZjcEJ
	 2dlEQohS8S6q51PmnWVjVFH9o8EJ9a3Uo4YyeVnUnusKMpshsq0uRSluqJ1dgKqbVIsPu
	 TEZD4tu/IBtWVzg0QPgQbSK8U2lyrcLq/3AEsm+WTqn5jWcDfpbOVn83FAd9DC7asHp42
	 KBcCt8yThFX73ur/cy4zRHMbqvMFqJosTz74gBWk0VS4BWObO9eAaERFq8m/dIU20GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsywC7m6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1B06085E0A;
	Mon, 21 Dec 2026 17:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsywC7m6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A75871F000DB;
	Mon, 21 Dec 2026 17:43:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874983;
	bh=CLvZoWONCR3cs3Lnp9k3eOUTCxV+0AUhZz6YPC5O4ig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GsywC7m6oviyN8zXlHoiBiGfS0nRRXAQpNIezrxQDxfChDVGLV/1RfURQVtjgMg9k
	 BkuD3vx3ZtS3pURWUmemj9OAn9oOhPtXntIs84yful4tBrLNqwpunWLg067BgSmNps
	 g+dKg2wNnm3jUmEHD88BaFF2lszQPvKspqlwhnQH79gVVQx/QB4J4sZqDUQU8sM/p+
	 +Fqb3F11c4SC1HBNC8sq+Gls4HHQMLf6RNSt0LRZrEEr5AkkYnQ6GgO//Q+TQw2QwG
	 ZuCR/WDspLnVkSBHYwEayQXSLVVvX+4lRY+s7pGQbZHDSViCcuwkMV/lQQ3DYdwaaL
	 4pei+++/kJ5ng==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Andy Shevchenko <andy@kernel.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] docs: iio: backend: use literal block for commands
Date: Mon, 21 Dec 2026 12:04:50 -0500
Message-ID: <20261221171316.1184659-975-sashal@kernel.org>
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

[ Upstream commit 39b53621ca8c5f2ad444000272554ad6f2e2e3b9 ]

Use literal blocks for 'cat' and 'echo' commands to separate them from
the surrounding text. Otherwise the lines run together, without any
clear break before or after the commands.

Use shell comment style to go along with the shell commands.

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Reviewed-by: Andy Shevchenko <andy@kernel.org>
Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `39b53621ca8c5` to the checked-out **v7.3.6** tree. I
reproduced two user-visible problems in the IIO backend documentation.
The generated HTML runs the commands together as prose, and a shell
given the example tries to execute `Reading` as a command. The patch
fixes both, applies cleanly, and changes one documentation file.
[Affected ABI entry](/home/sasha/linux-
cve/Documentation/ABI/testing/debugfs-iio-backend:11)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `docs: iio: backend`. Action verb `use`. The
stated intent is to format the register-access commands as a literal
block. |
| 1.2 Tags | `Signed-off-by: Randy Dunlap <rdunlap@infradead.org>` ·
`Reviewed-by: Andy Shevchenko <andy@kernel.org>` · `Reviewed-by: Nuno Sá
<nuno.sa@analog.com>` · `Signed-off-by: Jonathan Cameron
<jonathan.cameron@oss.qualcomm.com>`. These are all four commit
trailers. |
| 1.3 Body | Dunlap describes a rendering defect. The command lines run
together because the example is ordinary paragraph text. He also changes
its annotations to shell comments. The message gives no affected
release, crash trace, or separate bug report. |
| 1.4 Hidden fix | The rendering fix is explicit. The comment change has
a second observable benefit. With `/bin/sh -e`, the old example stops at
its first annotation, before reaching the first `echo`. |

### Phase 2 — Diff and behavior

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `Documentation/ABI/testing/debugfs-iio-
backend`, with 8 insertions and 8 deletions. It changes only the
`direct_reg_access` description. No functions are modified. |
| 2.2 Before and after | The patch changes the introductory `:` to `::`,
indents the example, and marks all three annotations with `#`. Both
`echo` commands, both `cat` commands, their arguments, and their order
are preserved. |
| 2.3 Mechanism | The local Sphinx build emitted two HTML `<p>` elements
containing the command sequences. With the patch it emitted one `<pre>`
element that preserved each command line and the blank line between
reading and writing. |
| 2.4 Quality | Both versions built with warnings treated as errors.
Only the patched output preserved the intended layout and passed the
shell example check. The diff contains no driver, ABI implementation, or
documentation-generator change. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | `git blame` attributes the example to
Nuno Sá’s `cdf01e0809a4c`, *iio: backend: add debugFs interface*. The
entry says `KernelVersion: 6.11`, but the file is absent at `v6.11`. The
introducing commit and file are present at `v6.12-rc1` and `v6.12`. The
first final release containing this example was **v6.12**. |
| 3.2 Fixes target | There is no `Fixes:` trailer. I checked the blame-
identified commit directly. It added the ABI file and is an ancestor of
local `HEAD`. |
| 3.3 File history | The introducing commit is the only change to this
file in the checkout’s history. The candidate’s file history contains
the introduction followed by this correction. |
| 3.4 Author context | `MAINTAINERS` lists Dunlap as a documentation
reviewer. His path-limited history includes other ABI documentation
corrections, including `a888754e51e91` and `72f4d6fca699a`. Nuno Sá, who
reviewed this patch and wrote the original entry, is the listed IIO
backend maintainer. [Backend maintainers](/home/sasha/linux-
cve/MAINTAINERS:12645) |
| 3.5 Prerequisites | The existing ABI entry is the only prerequisite.
The patch introduces no symbol or directive, and the checkout’s existing
renderer handles it. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | I found v1 and v2. Andy Shevchenko
asked for shell comments during v1 review. Dunlap made that change in
v2. Shevchenko and Sá then gave `Reviewed-by`, and Cameron acknowledged
applying it upstream. The v2 patch ID matches the commit exactly. The
seven retrieved messages contain no NAK, outstanding objection, or
stable nomination. [v1 review
exchange](https://lists.openwall.net/linux-kernel/2026/09/16/2453) · [v2
thread identified by b4](https://lore.kernel.org/linux-
iio/20260916180739.2296401-1-rdunlap@infradead.org/) |
| 4.2 Recipients | `b4 dig -w` confirmed distribution to `linux-kernel`,
`linux-iio`, and `linux-doc`, including Cameron, Sá, Shevchenko, Olivier
Moysan, David Lechner, Jonathan Corbet, and Shuah Khan. The actual
review replies came from Shevchenko and Sá. [Archived
submission](https://lists.openwall.net/linux-kernel/2026/09/16/2648) |
| 4.3 Bug report | The commit has no `Reported-by:` or `Link:` trailer.
The author describes the defect in the submission. I reproduced it
locally. The number of affected readers is unverified. |
| 4.4 Series | Each revision was a single patch. `b4 mbox -c` recovered
both revisions and their replies. A similarly titled TPMI submission was
separate. No companion patch is needed. |
| 4.5 Stable discussion | I found no stable-specific request or
objection in the retrieved threads. Direct stable-archive searches
returned access or search errors, so independent discussion elsewhere on
that list remains unverified and carries no weight in the decision. |

### Phase 5 — Semantic analysis

| Step | Record: |
|---|---|
| 5.1 Functions | The diff modifies no functions. |
| 5.2 Callers | The relevant consumer is the admin guide’s `kernel-abi::
testing` directive. There is no changed kernel caller. [Admin
guide](/home/sasha/linux-cve/Documentation/admin-guide/abi-
testing.rst:21) |
| 5.3 Callees | The directive obtains the ABI parser, iterates its
generated documentation, and passes the text to the reStructuredText
parser. The focused HTML test exercised this path. [Sphinx
directive](/home/sasha/linux-cve/Documentation/sphinx/kernel_abi.py:127)
|
| 5.4 Reachability | A reader encounters the defect by viewing the
rendered entry. The underlying debugfs read and write handlers are
separate. The driver creates `direct_reg_access` with mode `0600` when
the backend supports register access. [IIO backend
implementation](/home/sasha/linux-cve/drivers/iio/industrialio-
backend.c:231) |
| 5.5 Similar patterns | Other IIO ABI entries already use `::` and
indentation for examples. A scoped search found `//readback` only in the
affected entry. [Sibling example](/home/sasha/linux-
cve/Documentation/ABI/testing/sysfs-bus-iio-distance-srf08:15) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target and defect | `git describe HEAD` returned `v7.3.6`, and the
Makefile independently reports `7.3.6`. The checkout contains the
original example verbatim. |
| 6.2 Backport difficulty | The working file, the `HEAD` blob, and the
candidate’s parent blob all hash to `01ab94469432c…`. `git apply --check
--verbose` succeeded. No adjustment is needed. |
| 6.3 Equivalent fix | The file history contains only its introduction,
and rendering local `HEAD` reproduced the defect. An equivalent
correction is absent here. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL for this change.** The affected
material is a debugging example for Industrial I/O backend users. The
backend framework has a designated maintainer, who reviewed the
correction. |
| 7.2 Activity | The latest 20 local `drivers/iio/` commits include DAC,
ADC, accelerometer, and sensor fixes. The subsystem is active, while
this particular ABI file has had no intervening edits. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Readers of the IIO backend register-access
instructions, particularly those copying the example. |
| 8.2 Trigger | Rendering the current entry consistently produced the
malformed layout in the focused test. Any reader can encounter it
without device access. I tested the shell text against a temporary
regular file, without accessing hardware. |
| 8.3 Severity | **LOW.** The rendering obscures command boundaries. In
the shell test, the current example exited with status `127` at
`Reading`; the patched example ran all four commands and exited with
status `0`. There is no kernel execution failure in the diff. |
| 8.4 Trade-off | The benefit is narrow and demonstrated. Regression
risk is very low because the edit is confined to one tested example and
preserves every register command and operand. |

### Phase 9 — Synthesis and stable rules

| Step | Record: |
|---|---|
| 9.1 Evidence | **For inclusion:** reproduced HTML and shell defects,
verified correction, backend-maintainer review, exact preimage match,
and clean application. **Against inclusion:** low severity and a limited
audience. **Unresolved:** affected-reader count and independent stable-
list discussion. Neither is needed to establish the defect. |
| 9.2 Stable criteria | The six requested checks are recorded below. |
| 9.3 Exception | **Documentation correction.** The local stable rules
exclude trivial changes without user benefit. The rendering and shell
tests demonstrate a concrete benefit here. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:15) |
| 9.4 Decision | Include the patch in this checkout under the
documentation-fix exception. |

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | Focused Sphinx and shell
tests verified both intended effects. |
| 2. Fixes a real user-visible bug | PASS | The current HTML obscures
command boundaries, and the copied annotations cause a shell error. |
| 3. Fixes a serious runtime issue | FAIL | Severity is low. The
demonstrated impact is confined to the instructions. |
| 4. Small and contained | PASS | One documentation hunk, 8 additions
and 8 deletions. |
| 5. No new feature or API | PASS | Only the presentation and comments
in an existing example change. |
| 6. Applies to this tree | PASS | Identical preimage and successful
`git apply --check`. |

### Verification

- **Phase 1.** Matched the exact subject in path-limited upstream
  history and read the commit object, body, author, and four trailers.
- **Phase 2.** Inspected the full patch and `--numstat`. Built the
  original and patched entry with the checkout’s `kernel_abi` Sphinx
  extension and inspected the resulting HTML elements and command text.
  An initial isolated build omitted the file’s cross-reference target.
  Including that target produced two warning-free builds with `sphinx-
  build -W`.
- **Phase 3.** Ran line-limited blame, inspected `cdf01e0809a4c`,
  checked tag trees and ancestry, and reviewed path-limited file,
  author, and related-change histories. Compared the results with
  `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes. Its
  exact-ID network query failed, but its author-and-subject fallback
  found v2. `b4 mbox -c` recovered seven messages across v1 and v2.
  Independent `git patch-id --stable` comparison matched only v2 to the
  commit. Web archive searches corroborated the submission and v1
  feedback. Direct stable-list searches were inconclusive.
- **Phase 5.** Semcode was unavailable. Scoped source searches and
  direct reads identified the documentation consumer, rendering path,
  separate debugfs handlers, and neighboring literal-block examples.
- **Phase 6.** Checked `git describe`, Makefile version fields, the
  working-file and Git blob hashes, path-limited history, and `git apply
  --check --verbose`. The target file remained unmodified.
- **Phase 7.** Read the IIO backend and subsystem maintainer entries and
  inspected the latest 20 local `drivers/iio/` commits.
- **Phase 8.** Ran both extracted examples under `/bin/sh -e` with a
  temporary file. After correcting a test assertion for the shell’s
  exact error wording, the original returned `127` and the revision
  returned `0`. This verifies shell behavior only.
- **Phase 9.** Read the checkout’s stable rules, confirmed the candidate
  is in upstream history, and ran `git diff --check` successfully. The
  decision rests on the verified documentation defect, clean
  application, and limited scope.

**YES**

 Documentation/ABI/testing/debugfs-iio-backend | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/Documentation/ABI/testing/debugfs-iio-backend b/Documentation/ABI/testing/debugfs-iio-backend
index 01ab94469432c..2a2f2e5508c05 100644
--- a/Documentation/ABI/testing/debugfs-iio-backend
+++ b/Documentation/ABI/testing/debugfs-iio-backend
@@ -8,13 +8,13 @@ What:		/sys/kernel/debug/iio/iio:deviceX/backendY/direct_reg_access
 KernelVersion:	6.11
 Contact:	linux-iio@vger.kernel.org
 Description:
-		Directly access the registers of backend Y. Typical usage is:
+		Directly access the registers of backend Y. Typical usage is::
 
-		Reading address 0x50
-		echo 0x50 > direct_reg_access
-		cat direct_reg_access
+		  # Reading address 0x50
+		  echo 0x50 > direct_reg_access
+		  cat direct_reg_access
 
-		Writing address 0x50
-		echo 0x50 0x3 > direct_reg_access
-		//readback address 0x50
-		cat direct_reg_access
+		  # Writing address 0x50
+		  echo 0x50 0x3 > direct_reg_access
+		  # readback address 0x50
+		  cat direct_reg_access
-- 
2.53.0

