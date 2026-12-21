Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874570;
	b=RsftCrpsn9ZWoswPt5UkSUH8rcBn/hjR/O+ifEcs/5zyodQBC57aHB8zHras00AskBfM
	 SU830lJXqTyBB6BYJAoLzodKuaWgWh/1hlF13I0qIjB2mSwAsxgOvlFFx1xWdQZbtKB2o
	 25M8GiNsqLbRbICWtFg8g23+PLO61BI9/CrZ4UDMRG9SnvBkd/pKut2yG6RzZBog/B/lF
	 MoxjPfAL9UAyjT/8+gfYmNVwr+3Se3uefSdupogE6soYqgnPQs7dypxu1E0qfCuU7qDht
	 QyvCJnxNUvDXUWEuL4B8klJjs1b3e0q+EYoOoYUKXUsRno8v0yDBg9ijeKxd7zR6Qxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874570;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=+sTKHLJm25Hw2C/t44cGUQfVFB4BYzK8CYIcVXuSMAI=;
	b=AvKd4+13NcOPjLBBgGQKxUVxPVIgdj0+2Q3k1aoLiW5DnSuuKmwkXBc7vUtCI/rGEQ4B
	 V+Fywk1o8MAQ2GXzS8RxRsIJgk9r0ozEjC3x/AvujxT5K8IVIjtsP4nUKoV00TLG9GVP3
	 3gmxIOe48B1vhhevhR+AYwgkl0rDqR1nUpu/lr+leRBMju+AlCD9R4sPO0iDdSwUBNTE+
	 kXh9ibNRzeN87ay5eG5z14jfx4PW7B1isNutg2F1f3FQz9ihR1Vp7YcJ+atm4Dj8AoUGT
	 X3qTISZ6tc7ejIUR5eQaaqV+ZNUohWp+Siy1u1JxGQO2zxFEQq3RfosX7h8ZLulRaAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XOVvpphM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E555160AE6CB;
	Mon, 21 Dec 2026 17:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XOVvpphM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB56A1F000DA;
	Mon, 21 Dec 2026 17:36:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874569;
	bh=+sTKHLJm25Hw2C/t44cGUQfVFB4BYzK8CYIcVXuSMAI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XOVvpphMZo9H2X2kfElBvo+cVjOY7VC86SweaTgD53e2gZfpspaBlK54wHBFfQNBn
	 88+Oh4+4ax6ibJAPA+zdAV1U23dOOm+REHlZLCINeZTVXA5CQTWl9sEnRzAPgcsxjl
	 1Xx6+uBkc283qNvOAsBN3OKx1oINTOl76SZj6bbBAwMH8G/vFRdB8kE6TZjxikfAKA
	 vTiiEUAjDTCiZuwzVxRQ0ixbWyB+l2K5cSGlDQlaVdXynOMdl6eNHiEmcgtN54T0A4
	 blJVWWnpmhfLVFFRxieq3MO9hrLmFRGjW0uAvo6ySoyzHFkuXOYKycRoDlbLdjzw44
	 /gK/0Nmgf5eRw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Sasha Levin <sashal@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] docs: ioctl: fix stale NVMe registry entry and note N conflict
Date: Mon, 21 Dec 2026 12:00:56 -0500
Message-ID: <20261221171316.1184659-741-sashal@kernel.org>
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

From: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>

[ Upstream commit 322695d64f868da8d1091ea93c7c8f47bcc41220 ]

The NVMe row pointed at drivers/block/nvme.c, which no longer exists,
and ioctl numbers 0x80-0x83 overlap between ntsync.h and nvme_ioctl.h
without a conflict! marker.

Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Signed-off-by: Jonathan Corbet <corbet@lwn.net>
Message-ID: <20260831143125.151360-7-ivanrwcm25@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `322695d64f86` to the checked-out **Linux v7.3.6** tree. Its
ioctl registry points to a removed NVMe file and attributes the entire
`N:80–8F` block to ntsync. The local headers confirm that NVMe and
ntsync share exactly four sequence numbers, `0x80–0x83`. The patch
applies cleanly, and the corrected table passed a focused rendering
check.

### Phase 1 — Commit message

| Step | Record: findings |
|---|---|
| 1.1 | **Subsystem:** `docs: ioctl`. **Actions:** `fix` and `note`.
Correct the NVMe header reference and identify the shared allocation. |
| 1.2 | The complete trailers are `Signed-off-by: Iván Ezequiel
Rodriguez <ivanrwcm25@gmail.com>`, `Signed-off-by: Jonathan Corbet
<corbet@lwn.net>`, and `Message-ID:
<20260831143125.151360-7-ivanrwcm25@gmail.com>`. There are no reporter,
tester, reviewer, acknowledgment, `Fixes`, `Link`, or stable-copy
trailers. |
| 1.3 | The author describes two symptoms for registry readers.
Following the NVMe entry leads to a nonexistent file, and looking up
`N:80–83` gives only one of its two users. The commit body names no
affected release and reports no runtime failure. |
| 1.4 | The documentation defect is explicit. The diff contains no
hidden runtime fix. |

### Phase 2 — Diff analysis

| Step | Record: findings |
|---|---|
| 2.1 | One hunk in `Documentation/userspace-api/ioctl/ioctl-
number.rst`, **3 insertions and 2 deletions**. No functions change. |
| 2.2 | The `40–7F` row now points to `uapi/linux/nvme_ioctl.h`. The
former ntsync-only `80–8F` row becomes a shared `80–83` row marked
`conflict!` and an ntsync `84–8F` row retaining the Wine contact. |
| 2.3 | This fixes an allocation-table error. The shared fields are the
type letter and sequence number. The NVMe definitions in this range are
`NVME_URING_CMD_*` operations dispatched through `io_uring`. The headers
and dispatch code support the registry correction without implying that
an ordinary ntsync ioctl can execute an NVMe operation. |
| 2.4 | The hunk agrees with both headers. Docutils parsed all four
columns and placed the conflict marker and contact in their intended
cells. The change has no kernel runtime regression surface. |

### Phase 3 — Git history

| Step | Record: findings |
|---|---|
| 3.1 | `b60503ba432b1` added the original NVMe row in v3.3.
`729dd1bd802ac` renamed the file in v3.10, making the path stale.
`b46271ec40a05` registered `N:80–8F` for ntsync in v6.10, when NVMe
already used numbers in that range. The four-way sequence overlap was
present by v6.14. |
| 3.2 | There is no `Fixes:` target to follow. Direct inspection of the
introducing commits and ancestry checks confirmed that the driver
rename, ntsync registration, and later wait command are in local `HEAD`.
|
| 3.3 | Blame also identifies `08536105d93fe`, the ReST conversion, and
`15afd5def819e`, a column-width change. Neither originated the
underlying defects. The nearby upstream correction `8fccf18973891`
concerns the separate `0xEC` row. |
| 3.4 | Rodriguez previously corrected the ntsync documentation in
`2fded3140d606`, which is in this tree. The local `MAINTAINERS` file
lists Corbet as documentation maintainer. |
| 3.5 | The hunk requires the two UAPI allocations to exist. Both do.
The other patches in the submission are unnecessary for this change, as
confirmed by applying this diff alone in the applicability check. |

### Phase 4 — Mailing-list evidence

| Step | Record: findings |
|---|---|
| 4.1 | `b4 dig` matched the exact patch ID to **v1, patch 6/7**, dated
August 31, 2026. `b4 -a` found only v1. The retrieved thread contains no
objection or stable nomination specific to patch 6. [Original submission
](https://lore.kernel.org/r/20260831143125.151360-7-
ivanrwcm25@gmail.com/) |
| 4.2 | `b4 -w` confirmed that Corbet, `linux-doc`, and `linux-kernel`
received the patch. Corbet’s reply confirms he accepted patches 1–6
upstream. Bartosz Golaszewski’s `Reviewed-by` was on patch 3. No
independent review or test tag was found for patch 6. [Maintainer
reply](https://lore.kernel.org/r/87mrti70vy.fsf@trenco.lwn.net/) |
| 4.3 | The cover letter says the author found the discrepancies by
comparing documentation with the implementation on v7.3-rc1. The archive
search found the submission but no separate user incident. The number of
affected readers is unknown. [Cover letter](https://lore.kernel.org/r/20
260831143125.151360-1-ivanrwcm25@gmail.com/) |
| 4.4 | The series also covers futex2, Landlock, GPIO, DMA heaps, and
VDUSE. Patch 6 is the only one touching this registry. Corbet’s wording
concern concerned patch 5. [Series
discussion](https://lore.kernel.org/r/87mrti70vy.fsf@trenco.lwn.net/) |
| 4.5 | Targeted stable-archive searches for the subject and for the
underlying overlap returned no results. No stable-specific rationale for
or against this change was verified. |

### Phase 5 — Code semantics

| Step | Record: findings |
|---|---|
| 5.1 | No function or command definition is added or modified. |
| 5.2 | There are no callers of the changed rows. For context, the local
ntsync character-device and object ioctl handlers use the four ntsync
definitions, and NVMe dispatches its four definitions through
`ioucmd->cmd_op`. |
| 5.3 | Callee analysis is inapplicable to the ReST edit. |
| 5.4 | The affected path is a reader consulting the userspace API
documentation. Its ioctl index includes `ioctl-number`. No syscall,
device access, privilege, or kernel configuration is required to
encounter the error. |
| 5.5 | Nearby registry entries, including the shared `L` allocation,
use the same `conflict!` convention. [Local registry](
/home/sasha/linux-cve/Documentation/userspace-api/ioctl/ioctl-
number.rst:174) |

### Phase 6 — Local applicability

| Step | Record: findings |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6` at `1a0388846138`. Lines
184–185 contain both incorrect rows. `drivers/block/nvme.c` is absent.
The two UAPI headers are present, and their type-`N` sequence sets
intersect at exactly `80`, `81`, `82`, and `83` hexadecimal.
[Registry](/home/sasha/linux-cve/Documentation/userspace-
api/ioctl/ioctl-number.rst:184) · [NVMe definitions](/home/sasha/linux-
cve/include/uapi/linux/nvme_ioctl.h:97) · [ntsync
definitions](/home/sasha/linux-cve/include/uapi/linux/ntsync.h:43) |
| 6.2 | `git apply --check --verbose` accepted the exact upstream diff
against this checkout. No context adjustment or prerequisite patch is
needed. |
| 6.3 | The local rows still exhibit both defects, and the path-limited
history search found no equivalent correction. |

### Phase 7 — Subsystem context

| Step | Record: findings |
|---|---|
| 7.1 | **IMPORTANT** as a userspace API reference shared across
drivers. The registry instructs driver authors to consult it when
choosing an unused block. [Registry instructions](/home/sasha/linux-
cve/Documentation/userspace-api/ioctl/ioctl-number.rst:29) |
| 7.2 | The last 20 path-limited commits show ongoing maintenance,
including registrations, driver removals, and header-path corrections. |

### Phase 8 — Impact and risk

| Step | Record: findings |
|---|---|
| 8.1 | The affected population is developers and other readers looking
up these allocations in the stable tree. |
| 8.2 | Reading either inaccurate row exposes the defect every time. How
often readers consult these rows is unverified. |
| 8.3 | **LOW severity.** The demonstrated failure is a dead source
reference and incomplete allocation information. No crash, misdispatch,
corruption, or security incident was reported or established. |
| 8.4 | **Modest benefit, very low risk.** Stable readers gain the
correct declaration location and both owners of the shared range. The
complete change is five edited lines of documentation, with content and
table structure checked. |

### Phase 9 — Synthesis

**9.1 Record:** Both defects are directly observable in v7.3.6. The
corrected range is exact, the patch stands alone, and its formatting was
tested. The consideration against backporting is its low severity.
Reader incidence and independent testing remain unverified and do not
drive the decision.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Compared against both local
headers and parsed the patched table with Docutils. |
| Fixes a real user-facing defect | PASS | Readers encounter a removed
path and an incomplete allocation entry. |
| Fixes an important runtime issue | FAIL | The demonstrated impact is
documentation accuracy. |
| Small and contained | PASS | One ReST hunk, +3/−2. |
| No new feature or API | PASS | No header, driver, or command
definition changes. |
| Applies to this tree | PASS | The exact diff passed `git apply
--check`. |

**9.3 Record:** The requested documentation-fix exception applies. The
local stable rules exclude trivial edits *without user benefit*.
Correcting where to find the declarations and which interfaces use the
range provides a concrete benefit. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9)

**9.4 Record:** The verified documentation benefit and clean standalone
application justify backporting this commit to v7.3.6.

### Verification

- **Phase 1.** Identified the checkout with `git rev-parse`, `git
  describe HEAD`, and the Makefile. A path-limited subject lookup found
  `322695d64f86`. `git show --format=fuller` verified the subject, body,
  identities, and complete trailers. Initial sandbox commands failed
  because `/tmp` had exhausted its inodes. The read-only checks
  succeeded on retry.
- **Phase 2.** `git show --numstat --patch` verified the file, line
  counts, and single hunk. `git diff --check` passed. Docutils parsed
  the patched local `N` rows, and assertions verified the column count,
  both header names, conflict marker, and Wine contact.
- **Phase 3.** Range-limited `git blame`, whitespace-insensitive blame,
  path-limited `git log`, and `git show` distinguished content changes
  from formatting. `git merge-base --is-ancestor` verified the cited
  release boundaries and local ancestry. Author-filtered history and
  `MAINTAINERS` verified the contributor and maintainer roles.
- **Phase 4.** `b4 dig -c`, `-a`, `-w`, and `-m` verified the exact
  submission, revision, recipients, and replies. The web fetch failed,
  direct HTTP GETs returned 403, and initial `lei` searches were
  inconclusive. The `b4` mailbox supplied the thread. Exact public-inbox
  queries then returned the original posting from the general archive
  and “No results found” from the stable archive.
- **Phase 5.** No semcode tool was available. Scoped `git grep`, the
  headers, the two driver dispatch implementations, the documentation
  index, and adjacent registry entries verified the command usage,
  reader path, and marker convention. [ntsync
  dispatch](/home/sasha/linux-cve/drivers/misc/ntsync.c:1174) · [NVMe
  dispatch](/home/sasha/linux-cve/drivers/nvme/host/ioctl.c:695)
- **Phase 6.** `git ls-tree`, direct inspection of `HEAD`, and a
  computed intersection of the header definitions verified the missing
  file and exact overlap. The affected files matched `HEAD`. The patch
  dry-run passed, and the registry remained unmodified.
- **Phase 7.** Read the registry’s allocation instructions and inspected
  the last 20 commits under `Documentation/userspace-api/ioctl`.
- **Phase 8.** Assessed severity and risk from the documentation-only
  diff, actual command definitions, and retrieved thread. Reader
  frequency and the number of affected users remain unverified.
- **Phase 9.** Compared those results with the checked-out stable rules
  and confirmed upstream ancestry. Testing covered the affected table.
  No full documentation build or independent `Tested-by` was verified.

**YES**

 Documentation/userspace-api/ioctl/ioctl-number.rst | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
index 2fc53093752d1..bb7004e6043d1 100644
--- a/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -181,8 +181,9 @@ Code  Seq#    Include File                                             Comments
 'M'   01-03  drivers/scsi/megaraid/megaraid_sas.h
 'M'   00-0F  drivers/video/fsl-diu-fb.h                                conflict!
 'N'   00-1F  drivers/usb/scanner.h
-'N'   40-7F  drivers/block/nvme.c
-'N'   80-8F  uapi/linux/ntsync.h                                       NT synchronization primitives
+'N'   40-7F  uapi/linux/nvme_ioctl.h
+'N'   80-83  uapi/linux/ntsync.h and uapi/linux/nvme_ioctl.h           conflict!
+'N'   84-8F  uapi/linux/ntsync.h                                       NT synchronization primitives
                                                                        <mailto:wine-devel@winehq.org>
 'O'   00-06  mtd/ubi-user.h                                            UBI
 'P'   all    linux/soundcard.h                                         conflict!
-- 
2.53.0

