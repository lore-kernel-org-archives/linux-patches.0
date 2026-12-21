Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874779;
	b=jb5c7tyLZ04VUGJz4cL1ON8kJkMvlObt8kl4QfhV0cfbCfi/n2QIeEowiG9fDoVlI6Sj
	 hylRTtKtn3tL8kT0kbiXJ+28YiHHBNKfZdK/jNCb4nXyUkmd9DSx9lubjLY6sD74JkCLq
	 qoDLIB3k4Q95u7XVgtuoF0mCrtZEmQnyPm8ZD1PxHAb1Y2UOpOx+Ix8Vi3SmN4J1IZCOM
	 E0FIGVG3uX5A4dmgP5KsQGY+6Avk+46npe5HSD2C63tkZKYso878WTQGNtZEqez9JzYLN
	 dufuDMTmgrtERuQDBr3deokdrjT6k9OXAlLbUCktRDjn3v6IHxlQWE7OE4fKpIy7YOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874779;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=DF2IebqlrVAnc92W78GFWLUeePedNCujoltGWgza1K4=;
	b=OSzR88hS4vc8XBBWbndG2YMb23tT96MsKYsJMhugsRbStwREgVDTanhklwNK0290g0VW
	 7hXWAKHR1iCc29TbRZJxS939gnE0OMysy7IvMqW8uguLugMEHtK3nBsOFygqyonIcr2il
	 b9w5PCVi0BaPMwd1aSBLndDBN9xt7tUW+p6gvJIPkdwSLG3PUtqk3AF5WS4mamIUarK82
	 04Hm+lwJYq7vxMr4qDwHkgfobj54m1Q4rYAJhvqLJtoIF+3CS5F1Um6FUxDYcMqA4s1sC
	 R85ecGusgQiroUlJOrcXlMgvkjVqBffK36+F5MsL1bsd55zHaA1WIZV3faOl4Jwfutw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CO214DvD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED1C60BAE84;
	Mon, 21 Dec 2026 17:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CO214DvD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57CFB1F000E4;
	Mon, 21 Dec 2026 17:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874779;
	bh=DF2IebqlrVAnc92W78GFWLUeePedNCujoltGWgza1K4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CO214DvDg/TCjhq7VCGWK+6Yb+3C0A8NQ3TFDPomIG43KOxAm5zOBIpMNNGA++ym+
	 AHVbgf6i8rLIuEtH6XcUeBdx7gfTrYAT2g8xuUvJspwmxQtMgx23i/FkQznchu4e/2
	 lMZ398KJ/LN2udKAZoxm7BhEm+M23SYaoYB02zkBi3mTaPOv12qdEGAMk7bdG3ELVI
	 QcT/AEuY5xGwjNKFcLDPG2ldaAjE6GZS622ydLFrFSHap7sWG6pIIvsEgQt9g9T2gs
	 Ns+R/HirA4Siou91Fa1ZFAtrRsoNyAvyBIkfPy0PIZDMkicFHGoR2iB2GW9i7CtEag
	 zDh+qrew9VO5g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zenghui Yu <zenghui.yu@linux.dev>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	dhowells@redhat.com,
	linux-cachefs@redhat.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] cachefiles: Fix path of the "debug" module parameter in help paragraph
Date: Mon, 21 Dec 2026 12:02:52 -0500
Message-ID: <20261221171316.1184659-857-sashal@kernel.org>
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

From: Zenghui Yu <zenghui.yu@linux.dev>

[ Upstream commit f26fefffe8b54028c1d4a2975fee5374f6419095 ]

The correct path of the "debug" module parameter should be
/sys/module/cachefiles/parameters/debug. Fix it.

Signed-off-by: Zenghui Yu <zenghui.yu@linux.dev>
Link: https://patch.msgid.link/20260620131425.8210-1-zenghui.yu@linux.dev
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `f26fefffe8b5` to the checked-out **v7.3.6** tree. Its
`CONFIG_CACHEFILES_DEBUG` help sends administrators to a path the kernel
does not create. The patch points them to the existing debug control,
applies cleanly, and passed a before-and-after test of the rendered
Kconfig help. [Local help text](/home/sasha/linux-
cve/fs/cachefiles/Kconfig:20) · [CacheFiles debugging
guide](/home/sasha/linux-
cve/Documentation/filesystems/caching/cachefiles.rst:466)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `cachefiles`, verb `Fix`. The stated intent
  is to correct the debug module parameter’s path in configuration help.
- **1.2 Record:** The complete trailers are `Signed-off-by: Zenghui Yu
  <zenghui.yu@linux.dev>`, `Link:
  https://patch.msgid.link/20260620131425.8210-1-zenghui.yu@linux.dev`,
  and `Signed-off-by: Christian Brauner (Amutable)
  <brauner@kernel.org>`. There are no reporter, tester, reviewer,
  acknowledgement, `Fixes`, or stable trailers. [Original submission](ht
  tps://patch.msgid.link/20260620131425.8210-1-zenghui.yu@linux.dev)
- **1.3 Record:** The author identifies the correct path. The message
  gives no affected version, observed command failure, or crash report.
- **1.4 Record:** This is an explicit documentation fix. The incorrect
  string is an instruction a reader can act on.

### Phase 2 — Diff

- **2.1 Record:** One file, `fs/cachefiles/Kconfig`, with one insertion
  and one deletion in the help paragraph for `CACHEFILES_DEBUG`. No
  functions are modified.
- **2.2 Record:** The only hunk changes
  `/sys/modules/cachefiles/parameter/debug` to
  `/sys/module/cachefiles/parameters/debug`. It corrects both directory
  names.
- **2.3 Record:** The defect is an incorrect pathname. CacheFiles
  registers an unsigned parameter named `debug`. The kernel creates the
  `module` kset and the `parameters` attribute group. [Parameter
  declaration](/home/sasha/linux-cve/fs/cachefiles/main.c:27) · [Kset
  creation](/home/sasha/linux-cve/kernel/params.c:953) · [Attribute
  group](/home/sasha/linux-cve/kernel/params.c:641)
- **2.4 Record:** The replacement matches the implementation and the
  CacheFiles manual. A focused Kconfig test confirmed that the displayed
  pathname was the only output difference. Runtime regression risk is
  negligible.

### Phase 3 — Git history

- **3.1 Record:** `git blame` attributes the current line to David
  Howells’s driver rewrite, `77443f6171f3`, first released in v5.17. A
  path-limited string search traced the identical typo to the original
  CacheFiles driver, `9ae326a69004`, first released in v2.6.30. Both
  commits are ancestors of local `HEAD`.
- **3.2 Record:** The candidate has no `Fixes` trailer to follow. The
  history above was established independently.
- **3.3 Record:** Recent changes to this Kconfig include removal of on-
  demand mode (`949eb95d5bcc`) and the netfs/FS-Cache combination
  (`915cd30cdea8`). Neither corrected this line. The candidate is
  standalone.
- **3.4 Record:** The author-filtered CacheFiles history found only this
  change through the upstream candidate, and no commits by Zenghui Yu on
  the local branch. The checkout lists David Howells as CacheFiles
  maintainer and Christian Brauner as a VFS maintainer. [CacheFiles
  maintainership](/home/sasha/linux-cve/MAINTAINERS:5751) · [VFS
  maintainership](/home/sasha/linux-cve/MAINTAINERS:10061)
- **3.5 Record:** No prerequisite is needed. The local Kconfig file is
  byte-for-byte identical to the candidate’s parent version.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the original submission by patch ID
  and found one revision, v1. The three-message thread contains the
  patch, an author follow-up, and Brauner’s upstream application reply.
  It contains no requested changes, objection, or stable nomination.
  [Original thread](https://lore.kernel.org/netfs/20260620131425.8210-1-
  zenghui.yu@linux.dev/T/)
- **4.2 Record:** `b4 dig -w` identified David Howells,
  `netfs@lists.linux.dev`, and `linux-kernel@vger.kernel.org` among the
  recipients. Howells received the patch. The thread records no formal
  review from him.
- **4.3 Record:** The commit link leads to the submission. Karl
  Mehltretter independently posted the identical one-line correction and
  identified the same pathname mismatch. Neither submission gives an
  affected-user count or reports a runtime incident. [Independent submis
  sion](https://lore.kernel.org/netfs/20260822075005.74963-1-
  kmehltretter@gmail.com/)
- **4.4 Record:** Brauner’s reply identifies the patch as `1/1`.
  Mehltretter’s patch duplicates the correction and adds no dependency.
  [Maintainer reply](https://lore.kernel.org/netfs/20260904-dahin-
  zeitfaktor-deckname-e614210965bc@brauner/)
- **4.5 Record:** Stable-list searches for both patch subjects and the
  erroneous pathname found no matching discussion. A control query
  returned CacheFiles messages from that archive. This establishes the
  search result only.

### Phase 5 — Code semantics

- **5.1 Record:** The diff changes Kconfig help text. It adds or
  modifies no callable function.
- **5.2 Record:** The relevant consumers are configuration front ends.
  `conf`, `mconf`, and `nconf` call `menu_get_ext_help()` to obtain
  option help. [Help renderer](/home/sasha/linux-
  cve/scripts/kconfig/menu.c:797)
- **5.3 Record:** The renderer reads `menu->help` and prints it. The
  separate module-parameter declaration grants owner write access, and
  the `CONFIG_CACHEFILES_DEBUG` macros consult the debug mask.
  [Parameter permissions](/home/sasha/linux-cve/fs/cachefiles/main.c:27)
  · [Debug mask use](/home/sasha/linux-cve/fs/cachefiles/internal.h:334)
- **5.4 Record:** `fs/Kconfig` sources the CacheFiles Kconfig.
  Requesting help for the debug option displays the erroneous string in
  userspace. I exercised that path with `conf --helpnewconfig`. [Kconfig
  inclusion](/home/sasha/linux-cve/fs/Kconfig:137)
- **5.5 Record:** The old spelling occurred only in this help paragraph
  within the searched CacheFiles, netfs, and filesystem-documentation
  paths. The CacheFiles manual uses the correct spelling three times.
  [Manual example](/home/sasha/linux-
  cve/Documentation/filesystems/caching/cachefiles.rst:116)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. Line 20 of the checked-out Kconfig contains the
  defective instruction. [Local Kconfig](/home/sasha/linux-
  cve/fs/cachefiles/Kconfig:20)
- **6.2 Record:** `git apply --check --verbose` succeeded with the
  unmodified candidate diff. Local `HEAD`, the working file, and the
  candidate’s parent all have blob `afb25b6af5aa`. No backport
  adjustment is required.
- **6.3 Record:** A path-limited history search found no equivalent
  help-path correction. Direct inspection and the rendered-help test
  confirmed the defect remains.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT**, filesystem-specific. CacheFiles
  provides a mounted-filesystem cache for other filesystems. The
  affected interface is its debug configuration help. [Subsystem
  description](/home/sasha/linux-cve/fs/cachefiles/Kconfig:3)
- **7.2 Record:** The last 20 local CacheFiles commits show active
  maintenance, including file-reference, locking, and error-handling
  fixes in 2026. Blame establishes that this particular text predates
  that activity.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is kernel builders and
  administrators who consult the CacheFiles debug option’s help to
  locate the runtime control.
- **8.2 Record:** Displaying the help is sufficient to encounter the
  typo and requires no privilege. Following the printed path cannot
  reach the registered parameter. Writing the actual parameter requires
  owner write permission under its declared mode. The frequency of use
  is unverified.
- **8.3 Record:** **LOW** severity. The consequence is a failed
  debugging instruction. The manual already provides a working path.
- **8.4 Record:** The benefit is narrow and concrete. The correction
  makes the control discoverable from Kconfig itself. The one-line prose
  change and successful rendering test make the trade-off favorable.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the locally
  reproduced help defect, agreement between implementation and manual,
  independent identification of the typo, and exact applicability. The
  limiting factors are low severity and an existing correct reference in
  the manual. Field incidence and independent runtime testing are
  unverified and carry no weight in the decision.
- **9.2 Record:** The six requested checks give the following results.

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The implementation confirms the
path. Kconfig rendered the expected correction in a focused test. |
| Fixes a real user-facing bug | PASS | Local option help directs
readers to the wrong sysfs path. |
| Important runtime issue | FAIL | The demonstrated impact is limited to
debugging guidance. |
| Small and contained | PASS | One help line in one file. |
| No new feature or API | PASS | The named parameter and its permissions
already exist. |
| Applies to this tree | PASS | Identical source blob and successful
clean-apply check. |

- **9.3 Record:** The requested documentation-fix exception applies. The
  local stable rules exclude trivial spelling changes *without user
  benefit*. Correcting the location of a writable control has a
  verifiable user benefit. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:30)
- **9.4 Record:** The technical merits support backporting this one-line
  correction to v7.3.6.

### Verification

| Phase | Verification actions and results |
|---|---|
| 1 | Located the exact subject with a file-limited upstream log. `git
show --format=fuller` confirmed the author, committer, body, and
complete trailers. |
| 2 | `git show --numstat --patch` confirmed one help-line replacement.
Checked the parameter declaration, sysfs directory creation, and manual
examples. |
| 3 | Ran line-limited blame, file-limited `git log -S`, original-commit
inspection, and ancestry checks against `HEAD` and adjacent historical
release tags. Checked file history, author history, related subjects,
and `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m` and read the three-message
mbox. Direct web pages were inaccessible and a direct mbox fetch for the
duplicate returned HTTP 503. Archive queries recovered the duplicate and
its follow-up. The stable searches returned no matches, and the control
query succeeded. |
| 5 | Semcode was unavailable. Source searches traced Kconfig inclusion
and rendering, parameter registration, write permissions, debug-mask
use, and nearby pathname spellings. |
| 6 | Checked `git describe HEAD`, the Makefile version, the working
file, Git blob IDs, `git apply --check`, and local file history. Ran the
checkout’s `conf --helpnewconfig` before and after applying the patch to
a temporary copy. The pathname was the sole output difference. |
| 7 | Read the subsystem’s Kconfig and maintainer entry, then inspected
the last 20 local commits under `fs/cachefiles/`. |
| 8 | Compared the rendered help, sysfs setup, declared write mode, and
manual. They establish the failed lookup and its scope. No live
parameter write or field-frequency measurement was performed. |
| 9 | Checked the six criteria against the local stable rules, the
requested documentation exception, the diff, and the test results. |

**YES**

 fs/cachefiles/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/cachefiles/Kconfig b/fs/cachefiles/Kconfig
index afb25b6af5aa1..c9c168c7e0726 100644
--- a/fs/cachefiles/Kconfig
+++ b/fs/cachefiles/Kconfig
@@ -17,7 +17,7 @@ config CACHEFILES_DEBUG
 	help
 	  This permits debugging to be dynamically enabled in the filesystem
 	  caching on files module.  If this is set, the debugging output may be
-	  enabled by setting bits in /sys/modules/cachefiles/parameter/debug or
+	  enabled by setting bits in /sys/module/cachefiles/parameters/debug or
 	  by including a debugging specifier in /etc/cachefilesd.conf.
 
 config CACHEFILES_ERROR_INJECTION
-- 
2.53.0

