Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874832;
	b=3PxILEpMTc/XENh0YJETlp+3tCBL32xYD3AshlgeB1SoI/cOgLou0TDoNqR3Fo5fivCZ
	 eVWcU/HaWD+KHNOnas6dj6zkY29FwebXXa8NdfG3ue5/4DHWB4aUXe3KWsOr/95pLfHFX
	 SjTG5JFLz7r6pfANgSv5zyzP1zipUf+nj2skjj2Q056Ky08TuujM3ZlYbJzVD8GbmljTv
	 HXuKm7Z850xrw2k0bYoj9aUSrTjTzD8OObJntOFoHwnUXIHxJBlfQlL8/GqBt1DiKZnt2
	 92sM2pJFMhiUdWR9Xf5dGA6APtPrJXnbaICM4BPAvrWlVahKgfsPx40+WM3gnVbQjQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Ep5+R8DS/Rqt+KNgtAfoARM2YNcBEt6iCtGAu5sdPNU=;
	b=2vpoT9jVBPFoY0VC2EJKGiDirOxJ1OoNKBO8M08hfz9nEcNA1ixpnZ6G8oiAO/JspTaI
	 jURZIaG4YUmg7kQQXzLA578vHBfASr1rYw/qRRMtyQFNTHCEcMXdLfZWrMALHaJQfNjLt
	 xdXPQ8ddPpdx5taM+Bzs41ze2Td1IiLl/UJWYLIVm0X/1DVyRhtRdDCyFvTXNxipSMZhL
	 1RNS55JEgL0eMJzHWITETofhO+1hbkrnBUPRx+Y5D6Fhr8oHAZGLR63MK8yCU+eSlnhKl
	 EhFaUEq/LF/HNln4uLeF6h9bbUKR7iK5dFHKKHkLc1Rp/GZFOyx3q6kj1aK+rBwzE8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFkOfUjM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C178060BD4C4;
	Mon, 21 Dec 2026 17:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFkOfUjM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A92D1F000DB;
	Mon, 21 Dec 2026 17:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874832;
	bh=Ep5+R8DS/Rqt+KNgtAfoARM2YNcBEt6iCtGAu5sdPNU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fFkOfUjMvihZRb/TAEprBwbYuPvHYhMC4IUGjIIPtWukZd4Cem2mxmr6/D8A7445s
	 pgYkOqxXzMB36dlGOxMpq8Do+rqoDt1qJqnt5jv3sMv/X1eqBu4hw0gQ2hkrbYKHlK
	 iBKS1q388Y7tY0sxvwjpt5n2LWFb0SVWAygnqqVgDvlH771NEjyN9/G8FkJbRyGfBp
	 wiMAiGGO450PaK9YeHjMfaSEx0v8BZYKw1lDS1VK6+v/K2fjkzVb7AREUGSbqs9peN
	 c6O/ji4R7DXooLivO2u1jPKu9xQui9PNABLFzdd5fOf9sMKO9RF1YgvS7iR78a8BB9
	 ht9DUr9jO6nxw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Michal Simek <michal.simek@amd.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Sasha Levin <sashal@kernel.org>,
	michal.simek@xilinx.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] docs: ABI: TMR manager: use literal blocks for console I/O
Date: Mon, 21 Dec 2026 12:03:21 -0500
Message-ID: <20261221171316.1184659-886-sashal@kernel.org>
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

[ Upstream commit cfb2e42aed6e71fcf05bb42e6d2639f4d8dac909 ]

Use literal blocks so that the console commands and their output
are not joined together on one line.

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Reviewed-by: Michal Simek <michal.simek@amd.com>
Signed-off-by: Jonathan Corbet <corbet@lwn.net>
Message-ID: <20260921044912.97843-1-rdunlap@infradead.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

For the checked-out **Linux v7.3.6** tree, this qualifies for the
documentation-fix exception. I reproduced the defect in the generated
ABI guide. It displays `cat …/errcnt 1` on one line, which makes the
returned count look like a second argument to `cat`. With the patch, `1`
appears on its own output line. The patch applies cleanly and changes
one documentation file.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `docs: ABI: TMR manager` is the subsystem prefix. The
action is “use literal blocks” to preserve console input and output. The
upstream commit is `cfb2e42aed6e`. |
| 1.2 Tags | `Signed-off-by: Randy Dunlap <rdunlap@infradead.org>` ·
`Reviewed-by: Michal Simek <michal.simek@amd.com>` · `Signed-off-by:
Jonathan Corbet <corbet@lwn.net>` · `Message-ID:
<20260921044912.97843-1-rdunlap@infradead.org>`. These are all the
trailers. |
| 1.3 Body | The author identifies the visible symptom directly.
Ordinary paragraph rendering joins the console command and its output.
The message gives no affected version, crash report, or runtime symptom.
|
| 1.4 Hidden fix | The documentation defect is explicit. The diff
contains no driver change. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, [sysfs-driver-xilinx-tmr-
manager](/home/sasha/linux-cve/Documentation/ABI/testing/sysfs-driver-
xilinx-tmr-manager), with 8 insertions and 6 deletions in one hunk. No
functions changed. |
| 2.2 Before and after | For `errcnt`, the patch puts the `cat` command
and its sample output in a literal block. For `dis_block_break`, it puts
the `echo` command in its own block and corrects a comma splice in the
preceding sentence. |
| 2.3 Mechanism | Both examples used `Example:` followed immediately by
text at the same indentation. `Example::`, a blank line, and additional
indentation cause the renderer to preserve the console layout. |
| 2.4 Quality | A targeted before-and-after HTML build passed with
warnings treated as errors. The resulting page preserves both examples
as intended. The diff changes neither command text nor sysfs
implementation. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | All 16 original lines trace to `f5ec7f54fdba7`, “drivers:
misc: Add Support for TMR Manager.” Ancestry checks place its first
mainline release in v6.3 and confirm it is an ancestor of this checkout.
|
| 3.2 Fixes target | No `Fixes:` trailer. Blame independently identified
the originating commit. |
| 3.3 File history | The local file history contains only the
introducing commit. Its upstream history through the candidate contains
the introduction and this correction. |
| 3.4 Author | `MAINTAINERS` lists Randy Dunlap as a documentation
reviewer. His nearby ABI commits include equivalent literal-block
corrections for PCI (`c6a6c48034b99`) and IFS (`d03ceacf648c1`). |
| 3.5 Prerequisites | The patch references no prerequisite, changes no
function, and uses markup already present in local ABI documentation. It
applies standalone. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` recovered the submission by
author and subject after its patch-ID lookup returned a server error.
The Message-ID matches the commit. `b4 dig -a` found one revision, v1.
The three-message thread contains Simek’s review and Corbet’s
acceptance, with no objection, change request, or stable nomination.
[Original submission](https://lore.kernel.org/all/20260921044912.97843-
1-rdunlap@infradead.org/) |
| 4.2 Recipients and review | Original recipients included TMR Manager
maintainer Appana Durga Kedareswara rao, MicroBlaze maintainer Michal
Simek, documentation maintainer Jonathan Corbet, Shuah Khan, Greg Kroah-
Hartman, and the kernel, ARM, and documentation lists. Simek supplied
the review. [Review reply](https://lore.kernel.org/all/cf2ecbdb-0816-
441b-bccd-152ffe800aee@amd.com/) |
| 4.3 Bug report | The commit has no `Reported-by:` or `Link:` trailer.
The thread documents the author’s observation. An affected-reader count
is unverified. |
| 4.4 Series | The submission was a standalone `[PATCH]`. The mailing-
list search found separate PCI and IFS submissions for similar markup.
Neither is needed here. |
| 4.5 Stable discussion | Targeted stable-list searches found no
relevant discussion, nomination, or objection. This search result
carries no weight in the verdict. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | No function was added or modified. The two documented
attributes are `errcnt` and `dis_block_break`. |
| 5.2 Callers | A runtime caller analysis is inapplicable. The consumer
of the changed text is the `kernel-abi` directive in the [ABI testing
guide](/home/sasha/linux-cve/Documentation/admin-guide/abi-
testing.rst:21). |
| 5.3 Callees | The directive uses `AbiParser` and passes its generated
reStructuredText to Sphinx for parsing. In the driver, `errcnt_show()`
emits a newline-terminated count, and `dis_block_break_store()` handles
the write-only attribute. [Renderer](/home/sasha/linux-
cve/Documentation/sphinx/kernel_abi.py) · [Driver](/home/sasha/linux-
cve/drivers/misc/xilinx_tmr_manager.c:83) |
| 5.4 Reachability | Building and viewing the ABI guide exercises the
defect. The targeted build reproduced it without TMR hardware, device
access, or elevated privileges. |
| 5.5 Similar pattern | The local `/sys/dev` ABI entry already uses
`Example::` and indentation to distinguish a `readlink` command from its
output. [Sibling example](/home/sasha/linux-
cve/Documentation/ABI/testing/sysfs-dev:12) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Defect present | `git describe HEAD` returned `v7.3.6`, confirmed
by the Makefile. Both original examples are present at lines 6–8 and
15–16. [Local ABI entry](/home/sasha/linux-
cve/Documentation/ABI/testing/sysfs-driver-xilinx-tmr-manager:6) |
| 6.2 Backport difficulty | The working file, `HEAD` blob, and upstream
parent blob all match `57b9b68a73ee9`. `git apply --check --verbose`
passed without adjustment. |
| 6.3 Equivalent fix | File history and a path-limited subject search
found no intervening correction. Rendering the local file confirmed that
the defect persists. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Scope | **PERIPHERAL.** This is the ABI reference for the
MicroBlaze TMR Manager. Its driver uses `CONFIG_TMR_MANAGER`, which
depends on `MICROBLAZE && MB_MANAGER`. Reading the documentation has no
such dependency. [Kconfig](/home/sasha/linux-
cve/drivers/misc/Kconfig:478) |
| 7.2 Activity | The local `Documentation/ABI/testing` history shows
ongoing maintenance, including corrections to the MP2629 and TrackPoint
ABI descriptions. The specific TMR document has had no local edit since
introduction. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected population | Readers consulting the rendered TMR Manager
ABI examples, particularly the fault-count read example. |
| 8.2 Trigger | Ordinary rendering of the existing page consistently
folds the output into the command paragraph. There is no timing or
privilege condition. |
| 8.3 Severity | **LOW.** The displayed command is ambiguous. The
observed failure is confined to documentation. |
| 8.4 Trade-off | The benefit is modest and verified. The regression
risk is very low because the change is confined to two examples and
punctuation, applies against an identical source file, and passes the
targeted render test. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the reproduced
ambiguity, verified corrected output, clean applicability, and
independent review. The case against is limited impact and low severity.
The number of affected readers is unknown and is not needed to establish
the defect.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Both targeted Sphinx builds
passed. Inspection of the rendered pages confirmed the intended change.
|
| Fixes a real issue affecting users | PASS | The local guide displays
the returned count as apparent command input. |
| Fixes an important crash, security, corruption, or comparable issue |
FAIL | The verified impact is low-severity documentation ambiguity. |
| Small and contained | PASS | One documentation file, 8 insertions and
6 deletions. |
| No new feature or API | PASS | The two documented attributes and their
implementations are unaffected. |
| Applies to this tree | PASS | Identical preimage and successful `git
apply --check`. |

**9.3 Record:** The requested documentation-fix exception applies. The
local stable rules exclude trivial edits *without user benefit*.
Separating a command from its returned value supplies a concrete reader
benefit. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15)

**9.4 Record:** Backport `cfb2e42aed6e` to the checked-out v7.3.6 tree
as written.

### Verification

- **Phase 1.** Located the candidate with a file-limited subject search
  and read the full Git commit message. Its subject, body, four
  trailers, author, and committer match the supplied candidate.
- **Phase 2.** `git show --numstat --patch` established the file count,
  line count, and exact edits. `git diff --check` passed.
- **Phase 3.** Ran line-limited blame, inspected the introducing commit,
  and checked ancestry against `HEAD` and release tags. It is absent
  from v6.2 and present in v6.3-rc1 and v6.3. File-limited local and
  upstream logs, author-limited ABI logs, and `MAINTAINERS` established
  the document history, related work, and contributor roles.
- **Phase 4.** Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m` and read all
  three messages in the downloaded thread. Direct web access failed, but
  the mbox verified the submission, recipients, review, and maintainer
  reply. Unsaved `lei` queries found the related standalone submissions
  and no relevant stable-list discussion. [Maintainer
  reply](https://lore.kernel.org/all/87y0co2f53.fsf@trenco.lwn.net/)
- **Phase 5.** Semcode was unavailable. Inspected the driver attribute
  handlers, guide directive, Sphinx extension, ABI parser, and sibling
  `sysfs-dev` example directly. A broader Kconfig search resolved the
  symbol as `TMR_MANAGER`.
- **Phase 6.** Checked the checkout root, `git describe HEAD`, Makefile
  version, file contents, blob identities, path-limited history, and
  working-file diff. The forward application check passed.
- **Phase 7.** Read the MicroBlaze, TMR Manager, and documentation
  `MAINTAINERS` entries, driver Kconfig and Makefile, and the latest 20
  local ABI-testing history entries.
- **Phase 8.** Built the local and patched entries in isolation with
  Sphinx 9.2.0, the checkout’s `kernel-abi` extension, and warnings
  treated as errors. Inspected the HTML and rendered both pages with
  Lynx. Before the patch, Lynx displayed `…/errcnt 1` on one line.
  Afterward, it displayed the command and `1` on separate lines and the
  `echo` command separately from its prose.
- **Phase 9.** Compared the verified scope, rendering result, and
  applicability with the local stable rules and the requested
  documentation exception. The test covered the affected ABI pages. A
  full documentation-tree build and an affected-reader count remain
  unverified.

**YES**

 .../ABI/testing/sysfs-driver-xilinx-tmr-manager    | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-driver-xilinx-tmr-manager b/Documentation/ABI/testing/sysfs-driver-xilinx-tmr-manager
index 57b9b68a73ee9..8d07c982d125f 100644
--- a/Documentation/ABI/testing/sysfs-driver-xilinx-tmr-manager
+++ b/Documentation/ABI/testing/sysfs-driver-xilinx-tmr-manager
@@ -3,14 +3,16 @@ Date:          Nov 2022
 Contact:       appana.durga.kedareswara.rao@amd.com
 Description:   This control file provides the fault detection count.
                This file cannot be written.
-               Example:
-               # cat /sys/devices/platform/amba_pl/44a10000.tmr_manager/errcnt
-               1
+               Example::
+
+                 # cat /sys/devices/platform/amba_pl/44a10000.tmr_manager/errcnt
+                 1
 
 What:          /sys/devices/platform/amba_pl/<dev>/dis_block_break
 Date:          Nov 2022
 Contact:       appana.durga.kedareswara.rao@amd.com
-Description:   Write any value to it, This control file enables the break signal.
+Description:   Write any value to it. This control file enables the break signal.
                This file is write only.
-               Example:
-               # echo <any value> > /sys/devices/platform/amba_pl/44a10000.tmr_manager/dis_block_break
+               Example::
+
+                 # echo <any value> > /sys/devices/platform/amba_pl/44a10000.tmr_manager/dis_block_break
-- 
2.53.0

