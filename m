Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874848;
	b=n8fxsS+J2tHf8JD/QkmIEkM/sgNTczYOGHhuA003BT50omLuFgfnOzg0zJ+THbqCW1dw
	 Dos0MF/HarLRDvtRvG9MVuRosEnH5zLGMcbSXlahGcUFDZoiSkideTRsIW6xXhIZOPMx+
	 zntSv+ndIDmVSpDapZISTNR2mGdLZMy20tCRPxQj6f8zluWp/2q8ppi5axWN2lmytWeV0
	 CtVGQtFoVyKY6nu04kfM9XsPPtJvl5hhctkYV/L0SIBhfgsLtvnKiADeiXBU4hvuFuoV+
	 NpXSNtLz7IkXBRJnCsQGdS4zkX5WzfAdC1Mcnq71CuhhFOvM18+HatQpARyWv/UOJgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874848;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=gL5MTZoUI4HTRjq1V4llJTXUTmpgOJaRm7ae9vKxevw=;
	b=HYFgmp9pXWr/74E45uRKm69j3NdkmNnN2xOZJpzc7hVflYyP2am97oSKZeM4beFfOarj
	 5gcpViY4BgrWHJO6b98CAHzKACyLOCVmAixOmWYchnD9P+hp5xLd9jeNEapxc9Yc6vMu0
	 ZDYOhvh0XvM3yV3HqayJAEfCE++NCSTDIFwcLXKbmeCRQpWF7/FRe9P1dhoGE40UgNrpq
	 Ag6uhnTjd53BAUm+gGHzbUsacXvSIM+LuSH+dP+bAMixkQZUNIPUPxuBCNPVm5F7zT8M3
	 BuiNCnLfoksyjnItMxiCjjwtGlQpmHMHuI+ptd2bt4+oiNIboqDL6SlC/vRnsv6Bccg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+HxMVG7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3649D615465C;
	Mon, 21 Dec 2026 17:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+HxMVG7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C22611F008B5;
	Mon, 21 Dec 2026 17:40:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874847;
	bh=gL5MTZoUI4HTRjq1V4llJTXUTmpgOJaRm7ae9vKxevw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W+HxMVG7s3i8KyqZ7r4NbbWlKHK7xoH9YSFm1h6FYyuoaCNh+PK7Cz3vH6D+uh/ud
	 Zyx6anMb6D1mNpN0+A9y+Bvq+hJHUmgDO5gmjGlsLLKkD41Py8wf+Ok/3lMI6+PUia
	 emATv/wziaHPvb9QYgDyf+1fcC/84ud2tJijGKL8g4e/bJdSupRCBjzEs3ZzTdFhD6
	 VncY9LA9WERLLNkKZXI/74HD0aQEWUnbanSSxK7+PePxJaoyF+E+JS0/vwYNVgzf6q
	 FwA0GFj2tXdaQzXEvpUA2cRx8ntqTWtt+o8zTb1wWsVAVt7ziQhMZPFR1MGAIi9Zym
	 c/Ag0q3m/IPLw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Li Jun <lijun01@kylinos.cn>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	rafael@kernel.org,
	len.brown@intel.com,
	pavel@ucw.cz,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] PM: hibernate: docs: update swsusp.txt references to swsusp.rst
Date: Mon, 21 Dec 2026 12:03:30 -0500
Message-ID: <20261221171316.1184659-895-sashal@kernel.org>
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

From: Li Jun <lijun01@kylinos.cn>

[ Upstream commit 3b8650f2e8810f0baa48608c8dfe4f44120de123 ]

The swsusp.txt documentation file has been renamed to swsusp.rst.
Update the references in the Documentation/power/userland-swsusp.rst
comments to use the correct filename.

Signed-off-by: Li Jun <lijun01@kylinos.cn>
[ rjw: Subject adjustment ]
Link: https://patch.msgid.link/20260827123256.2548946-1-lijun01@kylinos.cn
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `3b8650f2e8810` to the checked-out v7.3.6 tree.** Its
userland hibernation guide twice directs readers to a file that does not
exist. The replacement file contains both the disk-safety warnings and
the FAQ named by the guide. I verified that the patch applies cleanly
and produces the upstream document byte-for-byte. [Local
guide](/home/sasha/linux-cve/Documentation/power/userland-swsusp.rst:7)
· [Warnings](/home/sasha/linux-cve/Documentation/power/swsusp.rst:5) ·
[FAQ](/home/sasha/linux-cve/Documentation/power/swsusp.rst:130)

### Phase 1 — Commit message

- **1.1 Record:** `PM: hibernate: docs:` is the subsystem prefix. The
  verb is “update.” The stated intent is to correct two references after
  a file rename.
- **1.2 Record:** The complete trailers are `Signed-off-by: Li Jun
  <lijun01@kylinos.cn>`, `Link:` to the August submission, and `Signed-
  off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>`. The message
  also records `[ rjw: Subject adjustment ]`. It has no `Fixes`,
  `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or `Cc`
  trailer. [August submission](https://lore.kernel.org/all/2026082712325
  6.2548946-1-lijun01@kylinos.cn/)
- **1.3 Record:** The body identifies the rename as the cause. A reader
  following either filename literally cannot find the referenced
  document. The message gives no affected version, crash trace, or user
  incident.
- **1.4 Record:** The subject describes the defect directly. The diff
  contains only the two filename corrections.

### Phase 2 — Diff

- **2.1 Record:** One file, `Documentation/power/userland-swsusp.rst`,
  one hunk, two insertions and two deletions. No functions change.
- **2.2 Record:** Line 7 directs readers to the opening warnings. Line 9
  directs them to the FAQ. Both change `swsusp.txt` to `swsusp.rst`; the
  instructions themselves are identical.
- **2.3 Record:** This is a stale documentation reference. The local
  tree contains the `.rst` target and both named sections.
- **2.4 Record:** The edit is minimal and directly verifiable. It
  changes no executable code, interface, or build configuration. Runtime
  regression risk is negligible.

### Phase 3 — Git history

- **3.1 Record:** Blame traces both sentences to `6e1819d615f24` in
  v2.6.17, when `swsusp.txt` existed. Commit `151f4e2bdc7a0` made them
  stale by renaming the documentation while retaining the old
  references. Ancestry checks place that change after v5.2 and in
  v5.3-rc1.
- **3.2 Record:** There is no `Fixes:` target. Inspection of
  `151f4e2bdc7a0` independently establishes the origin of the defect,
  and that commit is an ancestor of local `HEAD`.
- **3.3 Record:** The subsequent local edit to this guide,
  `51995ff51231f`, corrected ioctl argument descriptions farther down
  the page. It left both introductory references intact.
- **3.4 Record:** Li Jun previously contributed hibernation comment
  correction `98da8a4aecf58`. Rafael J. Wysocki, the candidate’s
  committer and second signatory, is the listed hibernation maintainer.
  [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:11584)
- **3.5 Record:** The renamed document is the only prerequisite. It
  exists locally, and the local guide is byte-identical to the
  candidate’s parent version. The patch stands alone.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the August 27 submission by patch ID.
  Its revision listing identified that posting as v1. Lore also contains
  a July 24 posting with an identical message body and diff. Each
  retrieved thread contained only its submission. The searches found no
  later revision, requested change, objection, or reviewer nomination
  for stable. [July posting](https://lore.kernel.org/all/20260724080610.
  3487628-1-lijun01@kylinos.cn/) · [August posting](https://lore.kernel.
  org/all/20260827123256.2548946-1-lijun01@kylinos.cn/)
- **4.2 Record:** Both postings went to Li Jun, Rafael J. Wysocki, Len
  Brown, Pavel Machek, and `linux-pm`. Rafael’s sign-off and subject
  adjustment are documented. Neither thread contains a separate review
  or test endorsement.
- **4.3 Record:** The commit link leads to the patch submission. Neither
  posting reports a user incident or gives an affected-user count.
- **4.4 Record:** Both postings carry the unnumbered `[PATCH]` subject
  and contain the entire change. No companion patch was identified.
- **4.5 Record:** Stable-archive searches by subject and affected path
  returned no matching discussion. No stable-specific rationale was
  available from those searches.

### Phase 5 — Semantic analysis

- **5.1 Record:** The hunk changes two prose sentences. It adds or
  modifies no function.
- **5.2 Record:** Caller analysis is inapplicable. The documentation
  index lists the userland guide. [Power documentation
  index](/home/sasha/linux-cve/Documentation/power/index.rst:27)
- **5.3 Record:** Callee analysis is inapplicable. The filename is the
  only dependency expressed by either changed sentence.
- **5.4 Record:** The affected path is a reader consulting the guide and
  looking up the named file. There is no syscall, interrupt, or device-
  operation trigger.
- **5.5 Record:** Searching `Documentation/power` found exactly these
  two occurrences of `swsusp.txt`. The sibling dm-crypt guide already
  uses `Documentation/power/swsusp.rst`. [Sibling
  reference](/home/sasha/linux-cve/Documentation/power/swsusp-
  dmcrypt.rst:12)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, commit
  `1a0388846138`. The Makefile independently reports `7.3.6`. Both stale
  references are present at lines 7 and 9.
- **6.2 Record:** `git apply --check --whitespace=error` passed in the
  checkout. Applying the patch to a temporary copy of the `HEAD`
  document produced the exact upstream result. Both corrected references
  resolved to the intended sections. No backport adjustment is required.
- **6.3 Record:** Local file history and direct inspection found no
  equivalent correction. The ioctl documentation fix addresses different
  text.

### Phase 7 — Subsystem

- **7.1 Record:** Power management, specifically userland hibernation
  documentation. **PERIPHERAL** for this change’s impact, which is
  confined to readers of the guide.
- **7.2 Record:** Path-limited history shows active hibernation
  development, including `41112a787f918` on image preallocation. The
  guide itself has seen little churn since its 2019 conversion and 2020
  ioctl correction.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is people consulting the
  userland software-suspend interface documentation, including
  developers of suspend/resume utilities. [Guide
  introduction](/home/sasha/linux-cve/Documentation/power/userland-
  swsusp.rst:12)
- **8.2 Record:** The mismatch occurs whenever a reader looks up the
  printed filename in this tree. Reading it requires no kernel
  privileges or particular configuration. Reader frequency is
  unverified.
- **8.3 Record:** **LOW** severity. The demonstrated failure is a failed
  documentation lookup. The target contains warnings about disk changes
  between suspend and resume. No data-loss incident was attributed to
  the stale filename in the retrieved evidence.
- **8.4 Record:** The benefit is modest and concrete. Readers can locate
  the named safety guidance and FAQ directly. Two verified substitutions
  carry negligible regression risk.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes a demonstrably wrong
  filename, a verified replacement, maintainer sign-off, and a clean
  local application. The limiting factor is low severity. Reader
  frequency and independent testing remain unverified.
- **9.2 Record:** The six requested criteria are assessed below. The
  local rules exclude trivial fixes *without user benefit*. Correcting
  the location of explicitly referenced safety instructions provides
  that benefit. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:15)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Applied to a copy of `HEAD`,
  verified the resulting bytes and both target sections |
  | Fixes a real user-facing bug | PASS | Both printed filenames point
  to an absent file |
  | Important runtime issue | FAIL | Low-severity documentation lookup
  failure |
  | Small and contained | PASS | One hunk, one document, two
  substitutions |
  | No new features or APIs | PASS | Only filename text changes |
  | Applies to this tree | PASS | Clean application to v7.3.6 |

- **9.3 Record:** The requested documentation-correction exception
  applies. This fixes the destination of two instructions a reader is
  explicitly asked to follow.
- **9.4 Record:** The verified reader benefit and clean application
  justify inclusion in this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the candidate by path-limited Git history. `git show -s
--format=fuller` confirmed its subject, body, author, committer, and
trailers. |
| 2 | Inspected the full patch and `--numstat`. `git ls-tree` and direct
section inspection confirmed the filename and contents. `git show
--check` passed. |
| 3 | Ran line-limited blame, inspected the original and rename commits,
checked release ancestry with `merge-base --is-ancestor`, and read path-
limited file and author histories. These established the distinction
between the original correct wording and the later rename. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. Direct web fetches were
unavailable. `lei` retrieved both full lore threads, confirmed identical
message-body hashes and recipients, and returned no hits for the stable
subject and path searches. |
| 5 | No semcode tool was available. Inspected the complete hunk and
used `git grep` on the local power documentation to verify the index
entries, sibling reference, and two obsolete filenames. |
| 6 | Checked the Git description, Makefile version, local blobs, and
file history. Ran a clean-apply check and applied the patch in a
temporary directory. The result matched the upstream blob, and both
destination-section checks passed. |
| 7 | Inspected `MAINTAINERS` and the latest 20 path-limited power-
management and documentation history entries to verify ownership and
activity. |
| 8 | Read the guide introduction, disk-safety warnings, and FAQ. They
establish the audience and purpose. Actual readership and downstream
incidents remain unverified. |
| 9 | Compared the findings with the checked-in stable rules and the
requested documentation exception. Testing covered the changed
references and patch application. No full documentation build or
independent test report was verified. |

**YES**

 Documentation/power/userland-swsusp.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/power/userland-swsusp.rst b/Documentation/power/userland-swsusp.rst
index 1cf62d80a9ca1..b00b850148b2c 100644
--- a/Documentation/power/userland-swsusp.rst
+++ b/Documentation/power/userland-swsusp.rst
@@ -4,9 +4,9 @@ Documentation for userland software suspend interface
 
 	(C) 2006 Rafael J. Wysocki <rjw@sisk.pl>
 
-First, the warnings at the beginning of swsusp.txt still apply.
+First, the warnings at the beginning of swsusp.rst still apply.
 
-Second, you should read the FAQ in swsusp.txt _now_ if you have not
+Second, you should read the FAQ in swsusp.rst _now_ if you have not
 done it already.
 
 Now, to use the userland interface for software suspend you need special
-- 
2.53.0

