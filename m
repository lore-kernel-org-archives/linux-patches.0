Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875344;
	b=l8RuHahM1Mk86+2RYLvJbkktO4v8koHtsSUd3F01YQGqoXaw+fkjOIDjf+5bcxL0nnPy
	 sek9UrafI400tEakodSyGuw9gUueiMr4Qyxssx1i4orsrYZTNup9M7GyMVovGBJVFxm6p
	 W4LFTF0aHKoO59ojG7HQ+rxGsdNQ5i6EXKfrjT2pwccMzPQLOa4WpsDeAVN31mIsMOa+J
	 TRbGwp+I00wuJiN30U4KCR4QVO9OBH0AnzHVqAwyV8xLXLjtRt5IG+WyB6oK+ndXriUxL
	 dPfkmh+zoIhjlBygjM+O5xW5e/pp9CrQSUGkwrfsXcH4F6VkPkPPqmpc2I0PO8wcaqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875344;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=fdyhcRCHiUIYEqaF8T8fYNU6trvRYL3rtevACIg7Kio=;
	b=EbIPGL6I1P+4bhYImZf2ZLa0I9xaWk1VBzKUCaFptlSQ3L6epN943TQ5QYXwwjpMvYiz
	 x0Bpe1HCl+MPk7nUTNnGiPsn5jGo7LFL13fa0Yn2e1jTZwFipMNArMjLCTfmPOGciOLeO
	 HN8mkQMi7xrVmDd1//nhKLGEoI5jG2nicjymcAneED7Gx4uAGbpaL2oPNWasXERrqIJ6o
	 1PajDOPofzQq8RYYRIAW6dJu8+JKZjvubi+w53O8U9/W9qMjNdsMorTzzsMzvISuoaP6b
	 im0xhGOOYkZqkoMVDu7+flm0/VXOyugjRfU2oHjJCW9oCXmI8xTYklqtynI3eRoSLmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQylwAoN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 787E761A5DA3;
	Mon, 21 Dec 2026 17:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQylwAoN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 764961F000DB;
	Mon, 21 Dec 2026 17:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875344;
	bh=fdyhcRCHiUIYEqaF8T8fYNU6trvRYL3rtevACIg7Kio=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WQylwAoNd2ZmaR7Wr+Leot5X/IN8IovMb4Ta4lrUk0FstPU112rJhpQkMlFC1gSKl
	 62FbCDXb6JrTszEcM0MMjxQ3wkzgD7zJe0jwdt90iRTCcBkiyMd6BjJ9xUURCrw7pF
	 2nj5oRLJoIKp0x6bxYFyk4wIa81wvryEMqgems7YQ0V5Gq8EcMd1/rLAqHcF5gIjKn
	 f+zWF05ggs4tmYDKxGNntgcZN1BsoTk27Hp7Arl85+6l+I3GWb89eA1AVqGTq+XtDQ
	 Pgu25ZvS55I2OBpGB/4gybIy+9MZ/Zyo9nhQUwXsP9lzG+7yUhceGoQ71nZq684g6g
	 VVDyR4fMm4blw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Ivan Vecera <ivecera@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] netlink: specs: dpll: drop the reference to DPLL_MODE_DETACHED
Date: Mon, 21 Dec 2026 12:08:04 -0500
Message-ID: <20261221171316.1184659-1169-sashal@kernel.org>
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

From: Jakub Kicinski <kuba@kernel.org>

[ Upstream commit 863da457b407f84beb8d60f8d13384e2b13e2b13 ]

The lock-status doc tells userspace that DPLL_LOCK_STATUS_UNLOCKED
can be forced by setting DPLL_A_MODE to DPLL_MODE_DETACHED.
But no such value has been defined so far. enum dpll_mode has only
MANUAL and AUTOMATIC. Let's make sure the doc reflects current
reality.

Reviewed-by: Ivan Vecera <ivecera@redhat.com>
Link: https://patch.msgid.link/20260924231211.568213-4-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `863da457b407` to the checked-out **Linux v7.3.6** tree. Its
DPLL Netlink specification and exported header both tell userspace to
select `DPLL_MODE_DETACHED`, a constant the header does not define. A C
compiler confirmed the documented name is undeclared. The patch applies
independently, and regenerating the header from the corrected
specification reproduced the patched header byte for byte.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `netlink: specs: dpll`. Action `drop`. The
stated intent is to remove an invalid mode reference from the lock-
status documentation. |
| 1.2 Trailers | `Reviewed-by: Ivan Vecera <ivecera@redhat.com>` ·
`Signed-off-by: Jakub Kicinski <kuba@kernel.org>` · `Link:` [original su
bmission](https://patch.msgid.link/20260924231211.568213-4-
kuba@kernel.org). These are the complete trailers. |
| 1.3 Body | The author identifies a contradiction. The description of
`DPLL_LOCK_STATUS_UNLOCKED` says userspace can force that status by
setting `DPLL_A_MODE` to `DPLL_MODE_DETACHED`. The mode enum defines
only `MANUAL` and `AUTOMATIC`. The message gives no affected version,
crash trace, or user incident. |
| 1.4 Hidden fix | The documentation bug is explicit. Both diff hunks
correct that same instruction. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | `Documentation/netlink/specs/dpll.yaml` **+1/−2** and
`include/uapi/linux/dpll.h` **+1/−2**. Total **+2/−4**. Two
documentation hunks, zero functions modified. |
| 2.2 Before and after | The YAML hunk removes the purported way to
force `unlocked` and retains the description that the DPLL has not yet
locked to a valid input. The header hunk makes the corresponding edit to
the kernel-doc comment. The `unlocked` value remains `1`. |
| 2.3 Mechanism | Incorrect userspace API documentation. The instruction
names a nonexistent enumerator. Compiling a declaration that uses that
name against the local header produces an undeclared-identifier error. |
| 2.4 Quality | The correction is limited to the inaccurate clause in
both published forms. Parsed YAML differs in one `doc` field.
Preprocessed headers, including macros, are identical before and after.
|

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both incorrect passages trace to `3badff3a25d81`, “dpll:
spec: Add Netlink spec in YAML,” dated September 13, 2023. It added both
files with the mismatch already present. Ancestry checks place its first
mainline release at **v6.7** and confirm it is in this checkout. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow. Blame
independently identified the introducing commit, whose original header
already lists the two valid modes. |
| 3.3 File history | Subsequent changes include `e3f6c65192fe4`, which
added a device operation to set the working mode. The incorrect
instruction survived that change. The candidate was submitted as patch 3
of 3. |
| 3.4 Author | Jakub Kicinski is listed as a YAML Netlink and general
networking maintainer. His local history includes DPLL work such as
`d798162eb364d`, which checks reference-sync pin membership. [YAML
Netlink maintainers](/home/sasha/linux-cve/MAINTAINERS:30079) |
| 3.5 Prerequisites | The other series members address pin-frequency
validation and padding in nested attributes. Neither supplies anything
this text edit needs. Applying patch 3 alone and regenerating its header
succeeded. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID. It
found one revision, v1, submitted September 24, 2026. Ivan Vecera
replied with `Reviewed-by`. The retrieved thread contains no objection,
requested revision, or stable nomination for this patch. [Submission](ht
tps://patch.msgid.link/20260924231211.568213-4-kuba@kernel.org) · [Revie
w](https://lore.kernel.org/netdev/c8628f3c-03d6-47df-8f37-
3dda11123460@redhat.com/) |
| 4.2 Recipients | `b4 dig -w` confirmed that netdev, DPLL maintainers
Vadim Fedorenko, Arkadiusz Kubalewski and Jiri Pirko, listed DPLL
reviewer Ivan Vecera, and YNL maintainer Donald Hunter were included.
Vecera supplied the recorded review. [DPLL maintainers and
reviewer](/home/sasha/linux-cve/MAINTAINERS:7914) |
| 4.3 Bug report | The cover letter attributes discovery to an LLM scan
of the specification. The commit link leads to the patch submission. The
archive subject search located the submission and review. A separate
user incident and the number of affected users remain unverified. [Cover
letter](https://lore.kernel.org/netdev/20260924231211.568213-1-
kuba@kernel.org/) |
| 4.4 Series | Patch 1 widens a pin-frequency check. Patch 2 declares
padding in nested attributes. Patch 3 corrects the lock-status prose.
The local standalone application confirms their independence for this
backport. [Series](https://lore.kernel.org/netdev/20260924231211.568213-
1-kuba@kernel.org/) |
| 4.5 Stable discussion | Searches of the stable archive for
`DPLL_MODE_DETACHED` in the subject and as a general term returned no
hits. No stable-specific rationale entered the decision. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | Neither hunk modifies a function. The header hunk sits
in the comment introducing `enum dpll_lock_status`. |
| 5.2 Callers | Inapplicable. The changed text has no kernel callers. |
| 5.3 Callees | Inapplicable. Neither edited passage executes or calls
anything. |
| 5.4 Reachability | The relevant path is specification → generated UAPI
header → userspace developer. Regeneration verified the first link. A
compiler check against the exported header demonstrated the consequence
of following the instruction. |
| 5.5 Similar references | A scoped search of documentation, headers,
DPLL drivers, and YNL tools found the invalid name only in the two
edited passages. The DPLL driver guide describes manual and automatic
operation. [Driver guide](/home/sasha/linux-cve/Documentation/driver-
api/dpll.rst:78) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local defect | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The Makefile agrees. Both files at this revision contain
the incorrect instruction. [Specification](/home/sasha/linux-
cve/Documentation/netlink/specs/dpll.yaml:32) · [Exported
header](/home/sasha/linux-cve/include/uapi/linux/dpll.h:32) |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` accepted both hunks. The exact patch also applied to
temporary copies of the two files from `HEAD`. No adjustments were
needed. |
| 6.3 Equivalent fixes | A path-limited literal history search found
only the introduction of `DPLL_MODE_DETACHED` in these files. Direct
inspection confirms the defect persists in both. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. It affects readers
of the DPLL Generic Netlink interface documentation. The common Netlink
implementation is outside the diff. |
| 7.2 Activity | The latest 20 path-limited DPLL commits include
reference-sync validation and several `zl3073x` driver fixes. The
subsystem is active, while blame dates this particular wording to the
original specification. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected population | Userspace developers and other readers
consulting the DPLL specification or generated header for the meaning of
`UNLOCKED`. |
| 8.2 Trigger | A reader follows the documented instruction and uses the
named constant. The compiler failure is deterministic and requires
neither hardware nor kernel privileges. How often anyone encounters it
in practice is unverified. |
| 8.3 Severity | **LOW.** The verified consequence is incorrect
programming guidance and an undeclared identifier in code that follows
it. The patch changes no executable kernel path. |
| 8.4 Risk and benefit | **Modest benefit, very low regression risk.**
The change removes an impossible instruction from both sources users
consult. The generated-header and preprocessing comparisons verify that
the correction preserves the C interface. |

### Phase 9 — Synthesis

**9.1 Record:** The local defect, compiler diagnostic, subsystem review,
clean standalone application, and exact header regeneration favor
backporting. The limiting factor is severity. The observed failure
concerns source code written to follow incorrect documentation. User
incidence is unknown.

**9.2 Record:** The six requested criteria evaluate as follows. The
local stable rules distinguish trivial edits without user benefit from
corrections with a concrete benefit. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | **PASS** | The enum contradicts the
removed instruction. Local compiler, parsed-YAML, and header-generation
checks passed. |
| 2. Fixes a real user-facing bug | **PASS** | The exported
documentation directs readers to use an identifier the exported header
cannot resolve. |
| 3. Fixes a serious runtime issue | **FAIL** | Low-severity
documentation defect. |
| 4. Small and contained | **PASS** | Two hunks, +2/−4, covering one
description and its generated copy. |
| 5. No new features or APIs | **PASS** | The sole parsed YAML
difference is prose. The preprocessed C interface is identical. |
| 6. Applies to the local tree | **PASS** | Both hunks apply cleanly to
`v7.3.6` without the sibling patches. |

**9.3 Record:** The requested **incorrect-documentation exception**
applies. The benefit is concrete because the removed text specifies an
operation userspace cannot express with the documented constant.

**9.4 Record:** Backport the standalone correction to `v7.3.6`.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the candidate by path-limited subject search. Read its
complete commit message and trailers with `git log` and `git show`. |
| 2 | Inspected `git show --numstat --patch` and both local enum
definitions. Confirmed the two hunk counts, the retained numeric value,
and the absence of function changes. |
| 3 | Blamed both passages, inspected the introducing commit and its
original header, and ran `git merge-base --is-ancestor` against release
tags and `HEAD`. Examined path-limited file, author, and subject
histories, sibling commit stats, and `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the eight-message
thread and checked the review reply. Direct browser access failed and
raw HTTP returned 403. `b4` retrieved the thread, and `lei`
independently found the submission and review. Exact-term stable archive
searches returned no matches. |
| 5 | Inspected hunk boundaries, the header’s generation notice, YNL
generation code, and the driver guide. Scoped `git grep` and `rg`
searches found the two incorrect references. |
| 6 | Checked `git describe HEAD`, the Makefile, both files at `HEAD`,
path-limited literal history, and `git apply --check`. Applied the patch
to temporary copies. A final diff confirmed both checkout files remained
untouched. |
| 7 | Read the DPLL and YNL ownership entries and the most recent 20
commits scoped to the DPLL subsystem and specification. |
| 8 | Compiled a reference to `DPLL_MODE_DETACHED` and confirmed the
undeclared-identifier diagnostic. Compared parsed YAML and preprocessed
headers including macros. Ran the checkout’s YNL generator against the
patched spec and compared its output byte for byte with the patched
header. |
| 9 | Read the checkout’s stable rules, verified mainline ancestry, and
applied the requested documentation exception. Real-world incident
frequency and the existence of discussion under unrelated search terms
remain unverified and did not determine the verdict. |

**YES**

 Documentation/netlink/specs/dpll.yaml | 3 +--
 include/uapi/linux/dpll.h             | 3 +--
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/Documentation/netlink/specs/dpll.yaml b/Documentation/netlink/specs/dpll.yaml
index 64a45088c0273..16cf8a7561cf7 100644
--- a/Documentation/netlink/specs/dpll.yaml
+++ b/Documentation/netlink/specs/dpll.yaml
@@ -31,8 +31,7 @@ definitions:
       -
         name: unlocked
         doc: |
-          dpll was not yet locked to any valid input (or forced by setting
-          DPLL_A_MODE to DPLL_MODE_DETACHED)
+          dpll was not yet locked to any valid input
         value: 1
       -
         name: locked
diff --git a/include/uapi/linux/dpll.h b/include/uapi/linux/dpll.h
index 85b898b1db5ee..8c71fc3f98634 100644
--- a/include/uapi/linux/dpll.h
+++ b/include/uapi/linux/dpll.h
@@ -29,8 +29,7 @@ enum dpll_mode {
 /**
  * enum dpll_lock_status - provides information of dpll device lock status,
  *   valid values for DPLL_A_LOCK_STATUS attribute
- * @DPLL_LOCK_STATUS_UNLOCKED: dpll was not yet locked to any valid input (or
- *   forced by setting DPLL_A_MODE to DPLL_MODE_DETACHED)
+ * @DPLL_LOCK_STATUS_UNLOCKED: dpll was not yet locked to any valid input
  * @DPLL_LOCK_STATUS_LOCKED: dpll is locked to a valid signal, but no holdover
  *   available
  * @DPLL_LOCK_STATUS_LOCKED_HO_ACQ: dpll is locked and holdover acquired
-- 
2.53.0

