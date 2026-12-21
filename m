Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874059;
	b=fAvfIGQq3QkH4As8zkMe/dXWeyxUBz1nCy9Eo7/PyGpXE1WSv2uQ+9FqeyHgPS2l0bbu
	 sOMPdgCMYha2D31Tur5rFwfEXkQdqdlEArA56+UlQozRgW0rG5NDv4zrPMKTNFuTaOUoG
	 s0abekz7/6Nlxq6hPemlU70FckfEDhhrF5UsyleKQXodHJa9nrP0r1UxtR1RMFSRt0j3y
	 619Uxg4IlBOJagTsPbvNJ6sVoEctRS7kmP6nVa484C1ejrnRaDYtjg/Bxmer0xVDKgkXi
	 fUGGSig6x87vDIMpPXu7iQjRT1XkDB2YRZkW10XUTooagfxp39m1+rzmvpy+qMoTsQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874059;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=SOJkJkM0w0H3T7AjfnzH5jn5rTHHGM10BPkOqggLGNc=;
	b=PDLJn+dx+Lx/ewhzIt0jvnd29vRfoyktxFqr0Z3jiNvlAlH3hURpfES70xBYqBcqHRkk
	 dhj7y3M3P2QPfULEe+yzGyIdjib3cVsqEFMtjFZLJ1WwmW+zdSo5mMACOzobBUNiZz274
	 HQ9cqp2bhIfUoHiP9rj8Z7DgOUo9ynf1j/mrNpASNw7x6xCk5WmcSyU4mFCo0KtV9TCNS
	 Io6OWU6IJNMY/VWHcYqbDtR6NFjsbiV81CTQtcnk8w5bnP6B+pSGFSgB1AYbkhsmxNc5P
	 nsO2IMwS9706me/i+p+jPHwMUNs429MH70TPvcPfUNSJjE5XUqY8p6de6ildCD/0LVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxJ2rYqt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 435B4608FD1B;
	Mon, 21 Dec 2026 17:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxJ2rYqt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15E001F000D9;
	Mon, 21 Dec 2026 17:27:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874059;
	bh=SOJkJkM0w0H3T7AjfnzH5jn5rTHHGM10BPkOqggLGNc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VxJ2rYqtP9HeeWfluanRzDNTt5sr4+4gkcb2r7XmnievxY9QByfU4zr418L/G60N0
	 nyp9UdM7vvj8Gwt9rpV/cky2WBIMnw4bEcF2M1JH394H8OcuVIFACwHp8JFlBErT0p
	 xl573O+xWxRvxbjP7mNsg8pjA9FXe3uOOJq/PJgKFrajmVRiynxnIjFlF2f1WzVc97
	 EdNDosOzIdptDCjx6b7epe3bQxlz0veEgmeTQIHz7k9buMJwKg0idRBHa0U91iNdc3
	 lstfSNUXr9xvqWRtB3YiK59af8Fip0YprVhE40ROM3l+gEamWIGw8fXBVOpIpb/Q+f
	 Go31PRD+aPGIQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Michael Schmitz <schmitzmic@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Sasha Levin <sashal@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] docs: kernel-parameters: Drop the atarimouse= entry
Date: Mon, 21 Dec 2026 11:56:12 -0500
Message-ID: <20261221171316.1184659-457-sashal@kernel.org>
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

From: Karl Mehltretter <kmehltretter@gmail.com>

[ Upstream commit 11d447e9f26cd84f9a2478f4eb5bdfedb6b9722d ]

Nothing in the tree parses atarimouse=. drivers/input/mouse/atarimouse.c
only takes a module parameter, and git log -S finds no __setup() for the
boot parameter anywhere in the git history, so the entry has been stale
since before it.

Drop the entry.

Assisted-by: LLM
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Reviewed-by: Michael Schmitz <schmitzmic@gmail.com>
Acked-by: Arnd Bergmann <arnd@arndb.de>
Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
Signed-off-by: Jonathan Corbet <corbet@lwn.net>
Message-ID: <20260910013245.8619-2-kmehltretter@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `11d447e9f26c` to the checked-out v7.3.6 tree.** Its
administrator guide lists `atarimouse=`, but the kernel has no handler
for that spelling. The Atari mouse driver exposes `mouse_threshold`
instead. Removing the obsolete entry corrects advice a reader could act
on, and the two-line deletion applies with standard Git context. [Local
guide](/home/sasha/linux-cve/Documentation/admin-guide/kernel-
parameters.txt:590) · [Driver parameter](/home/sasha/linux-
cve/drivers/input/mouse/atarimouse.c:54)

### Phase 1 — Commit message

| Step | Finding |
|---|---|
| 1.1 | Record: Subsystem `docs: kernel-parameters`. Action `Drop`. The
subject proposes removing the `atarimouse=` entry. |
| 1.2 | Record: `Assisted-by: LLM`; `Signed-off-by: Karl Mehltretter
<kmehltretter@gmail.com>`; `Reviewed-by: Michael Schmitz
<schmitzmic@gmail.com>`; `Acked-by: Arnd Bergmann <arnd@arndb.de>`;
`Reviewed-by: Randy Dunlap <rdunlap@infradead.org>`; `Signed-off-by:
Jonathan Corbet <corbet@lwn.net>`; `Message-ID:
<20260910013245.8619-2-kmehltretter@gmail.com>`. No `Fixes`, `Reported-
by`, `Tested-by`, `Link`, or stable `Cc` trailer. |
| 1.3 | Record: The author says the guide retained a boot option after
its parser disappeared. The practical symptom is that supplying the
documented option cannot configure the mouse. The message gives no
affected release, crash trace, or user incident. |
| 1.4 | Record: This is a documentation correctness fix. The subject
describes a deletion, and the body identifies the false claim that
deletion corrects. |

### Phase 2 — Diff

| Step | Finding |
|---|---|
| 2.1 | Record: One file, `Documentation/admin-guide/kernel-
parameters.txt`, +0/−2. One hunk, no functions. |
| 2.2 | Record: Before the change, the guide lists `atarimouse=` between
`ataflop=` and `atkbd.extra=`. The patch deletes the Atari mouse entry
and its following blank line. |
| 2.3 | Record: The defect is a documented parameter name with no
registration. The patch corrects the list readers consult. |
| 2.4 | Record: The candidate’s complete file postimage equals its
parent with exactly those two lines removed. The same deletion preserves
both neighboring entries locally. Runtime regression risk is negligible
because the patch changes only guide text. |

### Phase 3 — Git history

| Step | Finding |
|---|---|
| 3.1 | Record: Blame traces the entry to the initial Git import,
`1da177e4c3f41` (`Linux-2.6.12-rc2`). At that revision, the guide is the
only tracked file containing `atarimouse=`. This is the earliest
verified occurrence. The exact pre-Git introduction and removal dates
are unverified. |
| 3.2 | Record: There is no `Fixes` target. I checked the initial import
directly and verified that it is an ancestor of local `HEAD`. |
| 3.3 | Record: Local file history includes comparable corrections, such
as `a19d4f9b8befd`, which removed documentation for obsolete
`pata_legacy` parameters. The candidate belongs to a series of
independent entry removals. |
| 3.4 | Record: Karl Mehltretter has other documentation corrections in
local history, including `00ceb9d0a16a3`, which removed obsolete AMD
P-state documentation. Local `MAINTAINERS` lists Jonathan Corbet as
documentation maintainer and Randy Dunlap as a reviewer. |
| 3.5 | Record: No prerequisite surfaced. The Atari input driver was
added by `c04cb856e20a8` with a `mouse_threshold` parameter. Blame
attributes its current `module_param_array` declaration to
`82547e9074a23`, an ancestor of local `HEAD`. The documentation deletion
needs no driver change. |

### Phase 4 — Mailing-list evidence

| Step | Finding |
|---|---|
| 4.1 | Record: `b4 dig` matched the patch by patch ID to v3 1/8. The
retrieved threads establish v1, v2, and v3. The v3 cover letter confirms
the Atari diff was unchanged from v2. On v1, driver author Michael
Schmitz recalled that the parser disappeared during conversion to input
drivers and gave his review. I found no objection or stable nomination
for this entry in the retrieved threads. [Patch](https://lore.kernel.org
/r/20260910013245.8619-2-kmehltretter@gmail.com/) · [Schmitz’s review](h
ttps://lore.kernel.org/r/762382f0-87cd-2148-9846-
40448c7b1702@gmail.com/) |
| 4.2 | Record: `b4 dig -w` identified documentation maintainer Jonathan
Corbet, m68k maintainer Geert Uytterhoeven, input maintainer Dmitry
Torokhov, and their lists as recipients. Schmitz and Dunlap reviewed the
change. Bergmann acknowledged the series. [Dunlap’s review](https://lore
.kernel.org/r/f241beab-4c83-4f18-bb02-9d6e3fd5ecc3@infradead.org/) ·
[Bergmann’s acknowledgement](https://lore.kernel.org/r/693303da-350b-
4295-b008-6fee8bb4c591@app.fastmail.com/) |
| 4.3 | Record: The author found the discrepancy by auditing parameter
registrations. No separate bug report or affected-user count was
identified. |
| 4.4 | Record: V3 contains eight patches, one per obsolete entry. This
is the first. Its hunk does not depend on any of the other seven.
[Series cover letter](https://lore.kernel.org/r/20260910013245.8619-1-
kmehltretter@gmail.com/) |
| 4.5 | Record: A separate stable-list discussion remains
**unverified**. Direct archive queries failed and the indexed search
returned no result. The verdict does not rely on a prior nomination. |

### Phase 5 — Code semantics

| Step | Finding |
|---|---|
| 5.1 | Record: No function is added or modified. The guide includes the
edited text through an RST `include` directive. [Guide
source](/home/sasha/linux-cve/Documentation/admin-guide/kernel-
parameters.rst:134) |
| 5.2 | Record: There are no callers of changed code. For the underlying
configuration, `atamouse_init()` registers `atamouse_open()` as the
input device’s open callback. [Driver registration](/home/sasha/linux-
cve/drivers/input/mouse/atarimouse.c:135) |
| 5.3 | Record: `atamouse_open()` passes `mouse_threshold[0]` and `[1]`
to `ikbd_mouse_thresh()`. The module name and parameter registration
give the built-in command-line spelling `atarimouse.mouse_threshold=`.
[Open callback](/home/sasha/linux-
cve/drivers/input/mouse/atarimouse.c:89) · [Module
name](/home/sasha/linux-cve/drivers/input/mouse/Makefile:10) ·
[Parameter prefix](/home/sasha/linux-cve/include/linux/moduleparam.h:27)
|
| 5.4 | Record: At boot, `start_kernel()` calls `parse_args()`. For an
unrecognized, undotted `atarimouse=value`, the normal
`unknown_bootoption()` path places the assignment in init’s environment.
It does not set the driver threshold. This explains the consequence for
someone following the guide. [Boot parser](/home/sasha/linux-
cve/init/main.c:1026) · [Unknown-option handling](/home/sasha/linux-
cve/init/main.c:513) |
| 5.5 | Record: The obsolete spelling occurs once in local `HEAD`. The
neighboring `atkbd.extra=` and `atkbd.reset=` entries have matching
driver registrations. [Keyboard parameters](/home/sasha/linux-
cve/drivers/input/keyboard/atkbd.c:38) |

### Phase 6 — Local applicability

| Step | Finding |
|---|---|
| 6.1 | Record: `git describe HEAD` returned `v7.3.6`, at
`1a0388846138e`. The stale entry is present at line 590. |
| 6.2 | Record: The standard three-context-line patch passes `git apply
--check` with a four-line offset. The supplied 20-context-line form
fails a strict check because v7.3.6 has an extra `arm64.nowfxt` entry
nearby. That same hunk passes `git apply --check -C3`. No edit to the
substance of the patch is needed. |
| 6.3 | Record: The local guide still contains the entry, the literal
search found no parser, and path-limited documentation history found no
equivalent correction. |

### Phase 7 — Subsystem

| Step | Finding |
|---|---|
| 7.1 | Record: Administrator-guide documentation for the Atari mouse
driver. **PERIPHERAL** impact for this entry. `CONFIG_MOUSE_ATARI`
depends on `ATARI`. [Driver configuration](/home/sasha/linux-
cve/drivers/input/mouse/Kconfig:303) |
| 7.2 | Record: The latest 20 local admin-guide commits include
parameter corrections for AMD P-state, libata, and `pata_legacy`. The
guide is actively maintained, while blame establishes the age of this
particular line. |

### Phase 8 — Impact and risk

| Step | Finding |
|---|---|
| 8.1 | Record: The affected readers are administrators consulting the
guide to configure an Atari mouse. |
| 8.2 | Record: The discrepancy matters when someone supplies the listed
spelling on the boot command line. Reading the entry requires no driver
operation. No unprivileged runtime trigger or frequency of occurrence
was established. |
| 8.3 | Record: **LOW severity.** The documented assignment cannot
configure the driver. No crash, corruption, security issue, or hardware
failure was reported for this discrepancy. |
| 8.4 | Record: The benefit is modest and concrete: readers lose an
ineffective configuration instruction. Risk is negligible because only
the inaccurate entry and a blank line are deleted. |

### Phase 9 — Synthesis

**9.1 Record:** The local guide and parameter registration establish the
error. The driver author confirmed the history, two reviewers endorsed
the patch, and the deletion applies independently. The case for
backporting is limited by low severity and the absence of a documented
user incident. Historical user counts, exact pre-Git dates, and separate
stable-list discussion remain unverified.

**9.2 Record:** Against the six requested criteria and the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:6):

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Registration, exact resulting
text, and patch applicability were checked. Verification was textual; no
kernel build or hardware test was performed. |
| Fixes a real user-facing bug | PASS | The shipped administrator guide
advertises a spelling that cannot configure the driver. |
| Important runtime issue | FAIL | Severity is low. The verified
consequence is incorrect configuration guidance. |
| Small and contained | PASS | Two lines deleted from one guide. |
| No new feature or API | PASS | The entire diff is a text deletion. |
| Applies to this checkout | PASS | Standard-context dry run succeeded
on v7.3.6. |

**9.3 Record:** The requested documentation-fix exception applies.
Removing a nonexistent option gives readers a concrete benefit beyond
spelling or formatting.

**9.4 Record:** The verified documentation error, independent patch, and
negligible regression risk justify the backport to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked repository root, `HEAD`, `git describe HEAD`, and Makefile
version fields. Located the candidate with a date- and path-limited
subject search, then checked its Git message, author, and trailers.
Initial sandbox commands failed because `/tmp` had exhausted its inodes.
The read-only checks succeeded outside that sandbox. The matching
project directory had no memory directory. |
| 2 | Compared the supplied blob IDs, inspected the commit diff and
`--numstat`, and checked the neighboring lines. An in-memory comparison
reproduced the candidate postimage exactly and confirmed the intended
two-line local result. |
| 3 | Ran line-limited blame, inspected the initial import and driver
history, checked ancestry, and ran path-limited file, author, and
parameter-history searches. The current driver path did not exist in the
initial import; searching that snapshot directly found the literal only
in its guide. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`, then retrieved the three revision
threads and Schmitz’s reply with `b4 mbox`. Some archive requests
returned HTTP errors, but b4 recovered the review mail. The separate
stable-list query remained unresolved after direct, indexed, and b4
searches. |
| 5 | Semcode was unavailable. Used Git and source searches to inspect
the RST include, input callback, threshold setter, module prefix, boot
parser, and neighboring keyboard registrations. An initial search
included nonexistent paths; a corrected search located the Atari setter
and declaration. |
| 6 | Checked exact-string results at `HEAD`, local file history,
working-file differences, and patch whitespace. Tested normal context,
strict 20-line context, and reduced context. Only the strict long-
context check failed. |
| 7 | Read `MAINTAINERS`, Atari mouse Kconfig and Makefile entries, and
the latest 20 local admin-guide commits. |
| 8 | Traced the documented spelling through unknown-option handling and
the actual threshold through the driver. These establish the
configuration consequence. The retrieved reports establish no incident
count. |
| 9 | Compared the measured scope, local applicability, review evidence,
and user benefit with the checkout’s stable rules and the requested
documentation exception. |

**YES**

 Documentation/admin-guide/kernel-parameters.txt | 2 --
 1 file changed, 2 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 6a72d63f37819..1205d617acd74 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -587,8 +587,6 @@ Kernel parameters
 
 	ataflop=	[HW,M68k]
 
-	atarimouse=	[HW,MOUSE] Atari Mouse
-
 	atkbd.extra=	[HW] Enable extra LEDs and keys on IBM RapidAccess,
 			EzKey and similar keyboards
 
-- 
2.53.0

