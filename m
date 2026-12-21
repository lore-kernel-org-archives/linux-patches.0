Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874252;
	b=J15z4S1sC5RjmDSzS6LGIpySgqaTOhRmVrMfOemI0WuSgXOReXBh7fCqXNC1DT4VU/Zd
	 HE72wdAr+RQrzsjrdBcoJ4PTgrOveAJENnLpgp6nywWdfEGiLjnE//9TOKXaxh4O6RIx8
	 dY+3auflygvi74kJY2+DcbYMIXeixeZCV+lE8rPjCHJhciE8NlAjgCRoOTStqdRz0Rcz+
	 YKpJ2iVyRt31zaY4C4CmGPQIz0xzbnIqv1rKmit4sMau5hKszI9cfcbUADZBBwr249ut0
	 mMWmCJur9v2KSeA/VieZi7XmmsVSFXzYm1V+tUhu/w3Y0bEmMm77eC8d9Mi88XPMLSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874252;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=1kQbLOMqxRZYObZmsoywKvGxMozbas5MAZB0uWlli2I=;
	b=EXl1z/6oHg8+72N6I29wfmTtZaz7lhXVjStVwOWb5hZWMGbcMNYuImDV24BqhlqwttTZ
	 sdy9EMgETcqd0FYzYOzf3ytt5tC9qo4rNmJamVqJazqF2a2rypbpv5TIn5y3a94BG0+2r
	 OgC3uyHmAP02eoy+/lrNrchxJuFMOxsq2c/aXvMdJb9Hl2kZwEkD2j+Hkm7X70jW433OZ
	 5qQXUagx+W7t5qwbAd18gyDiWOzKlRBL2nux0ZvR+Le3S2BIxLjhfjfH4CTXgBfvq389B
	 6bHxJbdjjhyNl9KvlyFkIPNFQGRFjqf3eW/P5XLh0oBopVMPF7VPaJBYEKHPtIjjN8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJRrr9pq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DDE66098ACD;
	Mon, 21 Dec 2026 17:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJRrr9pq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E59251F000D9;
	Mon, 21 Dec 2026 17:30:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874251;
	bh=1kQbLOMqxRZYObZmsoywKvGxMozbas5MAZB0uWlli2I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BJRrr9pq33vftsa7YCUHV1zMGtJEW3Z7+4g77Om6mP/WLf8Jc/KAMndjcbNHB+bXZ
	 wGsld7sxW8V5+GaaiY1HzPGQ/zhIAviFDi5CmQUGN6V0Ognd6r9B3BlvVXkqnQF4rH
	 VLJR0XHrRb77x9tLYoCUAdO0SkojxkGw2D2GeVxzAc0cw8Lcf1hkcKxWplW9cF5s9k
	 YpMxUqI7IGmcgXlLItAHNkAEmT2RKgGKDTxytuy2mAkh8ZpT6fl/um+uo6jzq2vaIN
	 fb7mRtDZrvQj/8cGZrZPVzoiKXe81u+QIHChR93QmFC8jEHgmCezpjIXbaXbJP0t1b
	 vIFD4SDDVmjJQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Lincoln Wallace <locnnil0@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] doc: describe CONFIG_LSM and lsm= as the selection mechanism
Date: Mon, 21 Dec 2026 11:57:58 -0500
Message-ID: <20261221171316.1184659-563-sashal@kernel.org>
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

From: Lincoln Wallace <locnnil0@gmail.com>

[ Upstream commit 5a06263597a8b7b528d92999cf654667f61d92a7 ]

The LSM usage document states that security modules are selectable at
build time via CONFIG_DEFAULT_SECURITY and can be overridden at boot
time via the "security=..." kernel command line argument.

CONFIG_DEFAULT_SECURITY no longer exists: LSMs are enabled via
CONFIG_LSM, an ordered list of the LSMs to initialize, which can be
overridden at boot time with the "lsm=" parameter. The "security="
parameter remains as a deprecated way to choose a legacy "major"
security module, and is ignored when "lsm=" is specified; see commit
89a9684ea158 ("LSM: Ignore "security=" when "lsm=" is specified").

Update the paragraph to describe CONFIG_LSM and "lsm=" as the current
selection mechanism, keeping "security=" documented as the deprecated
legacy option, matching the wording in kernel-parameters.txt.

Signed-off-by: Lincoln Wallace <locnnil0@gmail.com>
[PM: subject tweak, dropped refs to earlier rejected revisions]
Signed-off-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `5a06263597a8` to the checked-out Linux v7.3.6 tree.** Its
LSM usage guide directs administrators to `CONFIG_DEFAULT_SECURITY`, a
symbol this tree does not define. The proposed paragraph correctly
identifies `CONFIG_LSM` as the default ordered list, `lsm=` as its boot-
time override, and `security=` as the legacy major-module selector. The
exact patch applies cleanly, and the corrected paragraph renders without
warnings. [Current guide](/home/sasha/linux-cve/Documentation/admin-
guide/LSM/index.rst:9) · [Kconfig definition](/home/sasha/linux-
cve/security/Kconfig:268) · [Boot-time selection](/home/sasha/linux-
cve/security/lsm_init.c:433)

## Verification

### Phase 1 — Commit message

| Step | Record: finding and verification |
|---|---|
| 1.1 Subject | `git describe HEAD` returned `v7.3.6` at `1a0388846138`.
The Makefile independently gives 7.3.6. A path-limited subject search
found `5a06263597a8`. Prefix `doc`, verb `describe`, intent to correct
the LSM selection instructions. |
| 1.2 Tags | `git show` found exactly two trailers: `Signed-off-by:
Lincoln Wallace <locnnil0@gmail.com>` and `Signed-off-by: Paul Moore
<paul@paul-moore.com>`. Moore’s bracketed note records a subject edit
and removal of references to earlier rejected revisions. There are no
`Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, `Link`,
or `Cc` trailers in the commit. |
| 1.3 Body | The author identifies an obsolete configuration symbol and
explains the precedence of the two boot parameters. The body cites
`89a9684ea158`. It gives no affected release, crash trace, reproducer,
or report of a deployed system failure. |
| 1.4 Hidden fix | The documentation defect is explicit. The diff
confirms that the entire change is in the administrator guide. |

### Phase 2 — Diff and fix quality

| Step | Record: finding and verification |
|---|---|
| 2.1 Inventory | `git show --numstat` and the patch show one hunk, **5
additions and 3 deletions**, in `Documentation/admin-
guide/LSM/index.rst`. No function changes. |
| 2.2 Before and after | The old paragraph names
`CONFIG_DEFAULT_SECURITY` and presents `security=` as the override. Its
replacement names the ordered `CONFIG_LSM` list, gives `lsm=` as the
override, and retains the narrower purpose of `security=`. |
| 2.3 Mechanism | The defect is incorrect configuration guidance. The
similar-looking `CONFIG_DEFAULT_SECURITY_*` choices still exist, but
their Kconfig help explains their role in supplying a default during
configuration migration. The actual list is `CONFIG_LSM`. [Compatibility
choice](/home/sasha/linux-cve/security/Kconfig:234) · [Ordered list and
help](/home/sasha/linux-cve/security/Kconfig:268) |
| 2.4 Quality | The replacement agrees with both parameter-reference
entries and the implementation. `git diff --check` passed. I rendered
the edited heading and paragraph with Docutils, checked all three
command-line literals, and got no warnings. The patch changes no
executable code. [Parameter reference for `lsm=`](/home/sasha/linux-
cve/Documentation/admin-guide/kernel-parameters.txt:3747) · [Entry for
`security=`](/home/sasha/linux-cve/Documentation/admin-guide/kernel-
parameters.txt:6938) |

### Phase 3 — Git history

| Step | Record: finding and verification |
|---|---|
| 3.1 Blame and first affected release | `git blame -L 5,11` traces the
wording to `e163bc8e4a0c`, first released in v3.3, with RST formatting
from `504f231cda56`. The wording became obsolete in **v5.1**. Path-
limited history found `13e735c0e953` introducing `CONFIG_LSM`,
`79f7865d844c` introducing `lsm=`, and `70b62c25665f` removing `config
DEFAULT_SECURITY`. Ancestry checks place all three in v5.1 and outside
v5.0. The v5.1 guide still contained the old wording. |
| 3.2 Referenced commit | There is no `Fixes:` target. I inspected the
body reference `89a9684ea158`. Its diff explicitly gives `lsm=`
precedence over `security=`, and `git merge-base --is-ancestor
89a9684ea158 HEAD` succeeded. |
| 3.3 File history and series | Local path history since `89a9684ea158`
shows IPE and Landlock documentation additions. Upstream companion
`7dfacee94c9c` edits a different paragraph about
`/sys/kernel/security/lsm` display order. Its diff confirms that it is
independent of the selection correction. |
| 3.4 Author | Path-limited author logs show Wallace also authored the
companion correction and the IMA fix `5ff232d31106`. `MAINTAINERS` lists
signatory Paul Moore as a security subsystem maintainer. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:24772) |
| 3.5 Prerequisites | All four implementation commits identified above
are ancestors of local `HEAD`. A function-name history search found
later LSM initialization renames and reorganization. The proposed prose
uses no internal function names, and the current implementation verifies
the same behavior. |

### Phase 4 — Mailing-list review

| Step | Record: finding and verification |
|---|---|
| 4.1 Submission and revisions | `b4 dig -c 5a06263597a8` matched the
exact patch ID. `-a` returned v1, patch 1/2. The author-and-subject
archive search found no later revision. Casey Schaufler raised a
possible Kconfig simplification, Wallace treated it as separate work,
and Moore accepted the documentation patch. I found no objection to this
wording or stable nomination in the seven-message thread. [Submission
and discussion](https://lore.kernel.org/all/20260714013832.977443-2-
locnnil0@gmail.com/) · [Moore’s reply](https://lore.kernel.org/all/81cbd
4589373304334c7df4c1eba3660@paul-moore.com/) |
| 4.2 Recipients | `b4 dig -w` and the message headers confirm the patch
went to Moore and documentation maintainer Jonathan Corbet, with the
security, documentation, and kernel lists copied. Shuah Khan, Tetsuo
Handa, and Randy Dunlap were also copied. Moore’s reply verifies his
involvement. [Submission headers](https://lore.kernel.org/all/2026071401
3832.977443-2-locnnil0@gmail.com/) · [Documentation
maintainers](/home/sasha/linux-cve/MAINTAINERS:7793) |
| 4.3 Original problem | The posted version links an earlier proposal by
Dunlap. In that thread Handa and Moore explained why direct substitution
changes the selected modules. Moore gave a concrete example:
`security=apparmor` can preserve Yama from the built-in list, while
`lsm=apparmor` omits Yama. This documents real confusion over the
instructions. The number of affected installations is unknown. [Earlier
discussion](https://lore.kernel.org/all/20250114225156.10458-1-
rdunlap@infradead.org/) |
| 4.4 Companion patch | The cover letter and patch 2 confirm that the
companion corrects the *display order* of active modules. Patch 1 stands
on its own. [Series cover letter](https://lore.kernel.org/all/2026071401
3832.977443-1-locnnil0@gmail.com/) |
| 4.5 Stable discussion and retrieval limits | Stable-archive searches
by subject and by the two configuration symbols found no matching
discussion. Direct web access to the lore pages failed. `b4 -m` and
`lei` successfully retrieved the review thread, and `lei` retrieved all
five messages in the earlier discussion. Two searches initially used an
unsupported `lei` output option and succeeded when retried with JSONL. |

### Phase 5 — Code semantics

`semcode` was unavailable. I checked the following paths with `git
grep`, `rg`, and direct source reads.

| Step | Record: finding and verification |
|---|---|
| 5.1 Modified functions | None. The hunk is entirely prose. |
| 5.2 Callers | For the behavior being documented, the `__setup`
registrations connect `security=` to `lsm_choose_security()` and `lsm=`
to `lsm_choose_lsm()`. Both run during boot argument processing.
[Handler registrations](/home/sasha/linux-cve/security/lsm_init.c:67) ·
[Boot argument parsing](/home/sasha/linux-cve/init/main.c:1025) |
| 5.3 Callees | The handlers save separate values. `security_init()`
clears the legacy choice when `lsm=` is present and passes the command-
line list to `lsm_order_parse()`. Otherwise it parses the built-in list
initialized from `CONFIG_LSM`. [Built-in value](/home/sasha/linux-
cve/security/lsm_init.c:25) · [Precedence branch](/home/sasha/linux-
cve/security/lsm_init.c:433) |
| 5.4 Reachability | `start_kernel()` processes the boot arguments and
later calls `security_init()`. The parser matches list entries to built-
in mutable LSMs and handles fixed-order modules separately. The
documented choice concerns kernel configuration and boot, with no
syscall trigger for the documentation defect. [Boot call
site](/home/sasha/linux-cve/init/main.c:1169) · [List
parser](/home/sasha/linux-cve/security/lsm_init.c:198) |
| 5.5 Similar guidance | An exact-symbol search found the obsolete name
in the guide and in Kconfig’s migration explanation. The local AppArmor
guide already describes `CONFIG_LSM` as controlling order and selection.
[AppArmor guide](/home/sasha/linux-cve/Documentation/admin-
guide/LSM/apparmor.rst:23) |

### Phase 6 — Applicability to this checkout

| Step | Record: finding and verification |
|---|---|
| 6.1 Defect present | Line 9 of the v7.3.6 guide still names the
removed symbol. The local file, its `HEAD` blob, and the candidate’s
parent blob have the same object ID, `b44ef68f6e4da…`. [Affected
paragraph](/home/sasha/linux-cve/Documentation/admin-
guide/LSM/index.rst:8) |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` passed. Applying the exact diff to a temporary copy produced
a byte-for-byte match with upstream blob `c24310c709dcd…`. The checkout
remained unmodified. |
| 6.3 Equivalent local fix | A path-limited history search found no
equivalent correction. The identical preimage and the text at `HEAD`
independently establish that the defect remains. |

### Phase 7 — Subsystem context

| Step | Record: finding and verification |
|---|---|
| 7.1 Criticality | **IMPORTANT** for administrators configuring the
Linux Security Module framework. The changed file is its administrator-
facing usage guide. |
| 7.2 Activity | The last 20 changes under `security/` and the LSM
documentation include recent LSM, AppArmor, IPE, and LoadPin work. The
index file’s own history and blame show that its opening instructions
persisted across that activity. |

### Phase 8 — Impact and risk

| Step | Record: finding and verification |
|---|---|
| 8.1 Population | Kernel builders and administrators selecting LSMs are
the affected readers. The local `LSM` Kconfig entry depends on
`SECURITY`. [Kconfig dependency](/home/sasha/linux-
cve/security/Kconfig:268) |
| 8.2 Trigger | Consulting the guide to choose the build default or boot
override exposes the error. Any reader can encounter it. Changing the
selected list requires control over the configuration or boot arguments.
Frequency is unverified. |
| 8.3 Severity | **LOW** for the demonstrated failure: incorrect
administrative instructions. Reviewers established that choosing the
wrong form can change which optional LSMs initialize. I found no report
of a crash, data loss, or security incident attributable to this
paragraph. [Review discussion](https://lore.kernel.org/all/2025011422515
6.10458-1-rdunlap@infradead.org/) |
| 8.4 Risk and benefit | **Concrete benefit, very low regression risk.**
The correction tells readers how to select the intended LSM list and
preserves the legacy option for those who need it. The single prose hunk
applies exactly and changes no configuration default, parser, or ABI. |

### Phase 9 — Stable rules and decision

**9.1 Record:** The evidence for backporting is the demonstrably wrong
symbol in this checkout, confirmed boot-parameter semantics, documented
reader confusion, maintainer acceptance, and exact patch applicability.
The limiting evidence is severity: the verified defect concerns
instructions. The incidence of deployment mistakes is unknown. Testing
covered the exact patch and the edited RST paragraph. I did not run a
kernel boot test or a full documentation build.

**9.2 Record:** I checked the six requested criteria against the local
rules, which require a real user benefit and exclude trivial edits
without one. [Local stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:7)

| Criterion | Result | Basis |
|---|---|---|
| Obviously correct and tested | PASS | Verified against Kconfig, both
boot handlers, the selection branch, and the parameter reference. The
edited paragraph rendered cleanly. |
| Fixes a real user-facing bug | PASS | The guide points readers to a
removed symbol and omits the ordered-list override. |
| Serious runtime issue | FAIL | No verified crash, corruption,
deadlock, or security incident. |
| Small and contained | PASS | One paragraph in one file, +5/−3. |
| No new feature or API | PASS | Documents existing behavior. |
| Applies to this tree | PASS | Dry run succeeded and an isolated
application reproduced the upstream file exactly. |

**9.3 Record:** The requested **documentation-fix exception** applies.
This corrects operational instructions for selecting security modules.

**9.4 Record:** Backport the patch unchanged to the checked-out v7.3.6
tree. It corrects a verified error for administrators and requires no
prerequisite backport.

**YES**

 Documentation/admin-guide/LSM/index.rst | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/LSM/index.rst b/Documentation/admin-guide/LSM/index.rst
index b44ef68f6e4da..c24310c709dcd 100644
--- a/Documentation/admin-guide/LSM/index.rst
+++ b/Documentation/admin-guide/LSM/index.rst
@@ -6,9 +6,11 @@ The Linux Security Module (LSM) framework provides a mechanism for
 various security checks to be hooked by new kernel extensions. The name
 "module" is a bit of a misnomer since these extensions are not actually
 loadable kernel modules. Instead, they are selectable at build-time via
-CONFIG_DEFAULT_SECURITY and can be overridden at boot-time via the
-``"security=..."`` kernel command line argument, in the case where multiple
-LSMs were built into a given kernel.
+CONFIG_LSM, an ordered list of the LSMs to enable, and can be
+overridden at boot-time via the ``"lsm=..."`` kernel command line
+argument. The ``"security=..."`` kernel command line argument remains
+available to choose a legacy "major" security module, but has been
+deprecated by the ``"lsm=..."`` parameter.
 
 The primary users of the LSM interface are Mandatory Access Control
 (MAC) extensions which provide a comprehensive security policy. Examples
-- 
2.53.0

