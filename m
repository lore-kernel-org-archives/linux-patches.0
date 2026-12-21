Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873466;
	b=PU18cSsEq0NnLAGCNXXGrgY5VrPeUSdiY94spfyiS1XpmvZGPibzfCKpvCtQKQ1mhwoC
	 v0sYQAkaOiuH+1Hjx7IRlLpajxS46qQrGaTEKOCzAljwWPtB0A5NbUrSss7R7AG5KzOe/
	 QhJJWrvzKz0Lpnqus6OtgEgYazc6kqCRcICqorWT/nbBO35BfnOhRsmsUol5CgaWSN9mt
	 3qRwZN9ROrlXMuGbOaCaHqRAPZ676wN7ygp1TOt77F5gX1r6dmamdHYSHMCxKNOXm5yfd
	 S88yKmIZdVYQWdCEl2dpCnmNJqfTdJQbHfmMbA7JSqXL1G2Z8eSxR3xkwaU4Fs4Mxhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873466;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=7tr+/Jr/Lyo5SVlkoDP64gz6pXxG5Tf5KLHqdR11CkA=;
	b=WQJZJzL1N7xQTuVp4gGrjmTSsUijifWXeETcsEKBzY+knP5S8GcRp+qd+Io9AS70zGVZ
	 /cn2fwz8/aKx6AeK9/fPxrLby90KaSpEQAOmn3T1tJTk1whiP+P3ZcFsHbHeippBl0/9y
	 figXjHpfmcFnnEHhmRjuvq2k64py2ljAONAw7MXBHtq0EviFa5XuXgxf2m8h9ONsBnmca
	 nG7XT//azfAHPk/irq8m7bLKkWOvoRgX8GLF3OAH1jdIhSGlw/3nm3Sl03rOol0xlf2dY
	 4PQvve2JhXw7LSVmx7CaVioqV7lNte1SVM6Jqb0PJB5a6dHis3bIKs5lK1jT060FdgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dy09Gvho;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4414606F9C2;
	Mon, 21 Dec 2026 17:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dy09Gvho
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 216EA1F000DA;
	Mon, 21 Dec 2026 17:17:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873466;
	bh=7tr+/Jr/Lyo5SVlkoDP64gz6pXxG5Tf5KLHqdR11CkA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dy09GvhoUIvcb2ggo5BVr64BDdDw4LglcowTvbYLi/9aHJxXjgK1oaRhckamj2A0x
	 OuZ22shnJVBo5JIvwla+6iMVtFhOJP750GlbTT6KQmmObLyCV6vXKWPrPiaS4OW3nn
	 SCki3aNF3ehmrHx4j11X3SmJaV0LmHbfXTtaaLbQ4eSsQvvEZfalg2oP2YO7URGfS4
	 QrNwJFPC4xi2XZim3qcyD3HAzUK+BMLtnWIqJ/3ERleGukcrO1UxOStW/bTY1zk5/b
	 O4CNdg/04KQLVMd4tBTp0XzGlvcBsxOIIF3P0/N6bXFX8jOsUFr1jEkOe8UIxhzDdN
	 KDaALSUs1i7Bw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Stephen Kitt <steve@sk2.org>,
	Daniel Pereira <danielmaraboo@gmail.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>,
	adilger.kernel@dilger.ca,
	corbet@lwn.net,
	linux-ext4@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] docs: ext4 filesystems can be converted to 64-bit
Date: Mon, 21 Dec 2026 11:50:59 -0500
Message-ID: <20261221171316.1184659-144-sashal@kernel.org>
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

From: Stephen Kitt <steve@sk2.org>

[ Upstream commit ed2c4b549a7191938f14fc0b5cef8d0c821dd75c ]

Since commit fe12931 ("resize2fs: convert fs to and from 64bit mode")
in e2fsprogs, which shipped in version 1.43, resize2fs can convert
filesystems from 32-bit to 64-bit and back, so the mention in the
checksum documentation that this is impossible is obsolete. This fixes
that.

Signed-off-by: Stephen Kitt <steve@sk2.org>
Reviewed-by: Daniel Pereira <danielmaraboo@gmail.com>
Link: https://patch.msgid.link/20261014162921.450235-1-steve@sk2.org
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `ed2c4b549a71` to the checked-out **Linux v7.3.6** tree. Its
ext4 checksum guide tells administrators that converting an existing
filesystem to 64-bit requires experimental patches. Released e2fsprogs
has supported that operation since 1.43. The correction applies cleanly,
and I verified both conversion directions on a temporary ext4 image.
[Local checksum guide](/home/sasha/linux-
cve/Documentation/filesystems/ext4/checksums.rst:13) · [e2fsprogs 1.43
release notes](https://github.com/tytso/e2fsprogs/blob/v1.43/RELEASE-
NOTES)

## Verification

### Phase 1 — Commit message

- **1.1 Record:** `git show` confirmed the subject prefix is `docs`. The
  operative phrase is “can be converted.” The intent is to correct the
  ext4 checksum guide.
- **1.2 Record:** The complete trailers are `Signed-off-by: Stephen Kitt
  <steve@sk2.org>`, `Reviewed-by: Daniel Pereira
  <danielmaraboo@gmail.com>`, `Link:
  https://patch.msgid.link/20261014162921.450235-1-steve@sk2.org`, and
  `Signed-off-by: Theodore Ts'o <tytso@mit.edu>`. There are no `Fixes`,
  `Reported-by`, `Tested-by`, `Acked-by`, or `Cc` trailers. [Commit](htt
  ps://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe/linux/+/ed
  2c4b549a7191938f14fc0b5cef8d0c821dd75c)
- **1.3 Record:** The body identifies e2fsprogs commit `fe12931` as the
  change that made the warning obsolete. The version given is
  **e2fsprogs 1.43**. The symptom is incorrect administrative guidance.
  The message reports no kernel failure or affected kernel version.
  [e2fsprogs commit](https://github.com/tytso/e2fsprogs/commit/fe12931f8
  fa1f896d576c9a3065d1050956a2e04)
- **1.4 Record:** The diff confirms an explicit factual correction. It
  contains no hidden runtime fix.

### Phase 2 — Diff

- **2.1 Record:** `git show --stat --patch` found one hunk in
  `Documentation/filesystems/ext4/checksums.rst`, with three lines added
  and three removed. It changes no function.
- **2.2 Record:** The old paragraph says conversion requires
  experimental `resize2fs` patches. The replacement identifies the
  released tool, its minimum version, and the options: `-b` enables
  `64bit` and `-s` disables it. [Version 1.43 manual](https://github.com
  /tytso/e2fsprogs/blob/v1.43/resize/resize2fs.8.in)
- **2.3 Record:** The bug is stale documentation. I checked the tagged
  option parser: v1.43 maps `-b` and `-s` to the enable and disable
  flags respectively. v1.42.13 has neither option case. [v1.43
  source](https://github.com/tytso/e2fsprogs/blob/v1.43/resize/main.c) ·
  [v1.42.13 source](https://github.com/tytso/e2fsprogs/blob/v1.42.13/res
  ize/main.c)
- **2.4 Record:** The release notes, manual, and implementation agree
  with the replacement. `git diff --check` passed. The qualification
  worth retaining in this assessment is that v1.43 rejects conversion on
  a mounted filesystem and requires extents when enabling `64bit`.
  [v1.43
  source](https://github.com/tytso/e2fsprogs/blob/v1.43/resize/main.c)

### Phase 3 — Git history

- **3.1 Record:** `git blame -L 9,15` traced the warning to
  `c09f3bac6d8c8`, Darrick J. Wong’s import of the ext4 design
  documentation from the wiki. The imported page is absent at v4.18 and
  contains the warning at v4.19, its first released appearance in this
  file. `git merge-base --is-ancestor` confirmed the import is in local
  `HEAD`.
- **3.2 Record:** There is no kernel `Fixes` target to follow. I checked
  the body’s `fe12931` reference directly in the e2fsprogs repository.
  It implements conversion in the userspace utility.
- **3.3 Record:** Path-limited `git log --follow` found the import,
  table-formatting work, the documentation move (`8a98ec7c7b390`), and
  an escaping cleanup (`3103084afcf23`). Blame confirms the warning
  survived those edits.
- **3.4 Record:** The Stephen Kitt author search over `fs/ext4` and
  `Documentation/filesystems/ext4` found only this candidate through its
  upstream commit and no match through local `HEAD`. The local
  `MAINTAINERS` entry names Theodore Ts’o as ext4 maintainer.
  [Maintainers](/home/sasha/linux-cve/MAINTAINERS:9852)
- **3.5 Record:** The file-scoped `resize2fs` and `64bit` history search
  found no kernel prerequisite. The userspace version qualifies the
  documented operation. The text change applies independently.

### Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig -c ed2c4b549a71` matched the submitted patch
  by patch ID. `-a` found one revision, v1, dated October 14, 2026. I
  read the thread saved with `-m`. Pereira verified the flags and
  release history, built the patched documentation with no new warnings,
  and suggested optionally saying “unmounted.” He retained his review.
  The retrieved thread contains no NAK or stable nomination. [Original s
  ubmission](https://patch.msgid.link/20261014162921.450235-1-
  steve@sk2.org) · [Pereira’s review](https://lists.openwall.net/linux-
  kernel/2026/10/25/545)
- **4.2 Record:** `b4 dig -w` listed Stephen Kitt, Theodore Ts’o,
  Andreas Dilger, Jonathan Corbet, and the `linux-ext4`, `linux-doc`,
  and `linux-kernel` lists. `MAINTAINERS` confirms the ext4 maintainer,
  ext4 reviewer, and documentation maintainer were included. Pereira
  supplied the human `Reviewed-by`. [Original
  recipients](https://lists.openwall.net/linux-kernel/2026/10/14/2492)
- **4.3 Record:** The `Link` leads to the patch submission. The thread
  and a wording search of the ext4 archive identified no separate user
  incident. The number of readers affected is **unverified**.
- **4.4 Record:** `b4 dig -a` and the maintainer’s `[1/1]` reply confirm
  a standalone patch. [Maintainer
  reply](https://lists.openwall.net/linux-kernel/2026/11/19/2067)
- **4.5 Record:** Direct stable-archive requests returned HTTP 403.
  Using b4’s lore search backend, I searched the stable list by subject
  and by the obsolete wording. Neither returned a match. A control query
  for the local release returned seven messages. I found no stable-
  specific nomination or objection in those searches.

### Phase 5 — Code semantics

- **5.1 Record:** Semcode was unavailable. The full diff identifies zero
  modified or added functions.
- **5.2 Record:** There are no kernel callers. The documentation
  reference is the `checksums` entry in the ext4 overview.
  [Overview](/home/sasha/linux-
  cve/Documentation/filesystems/ext4/overview.rst:25)
- **5.3 Record:** There are no callees. The option names are
  reStructuredText literals.
- **5.4 Record:** I traced the reader’s path from the filesystems index
  through the ext4 index and overview to the checksum page. Reading the
  erroneous advice requires no privilege or kernel operation.
  [Filesystems index](/home/sasha/linux-
  cve/Documentation/filesystems/index.rst:92) · [ext4
  index](/home/sasha/linux-
  cve/Documentation/filesystems/ext4/index.rst:12)
- **5.5 Record:** `git grep` found the obsolete experimental-patch
  wording only in this paragraph under `Documentation/filesystems/ext4`.

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The Makefile confirms `7.3.6`. Lines 13–15 of the
  checked-out page contain the warning. [Makefile](/home/sasha/linux-
  cve/Makefile:2) · [Affected paragraph](/home/sasha/linux-
  cve/Documentation/filesystems/ext4/checksums.rst:13)
- **6.2 Record:** The local `HEAD` file and the candidate’s parent have
  the identical blob `e232749daf5f3`. `git apply --check --verbose`
  passed against the checkout. No backport adjustment is required.
- **6.3 Record:** The local file history and direct inspection establish
  that the paragraph still needs correction. `git diff HEAD --
  Documentation/filesystems/ext4/checksums.rst` was empty.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT** subsystem, ext4. The affected artifact
  is its administrator-facing filesystem documentation.
- **7.2 Record:** A path-limited 20-commit log shows recent ext4 work,
  including block mapping and mount handling. The checksum page itself
  has had little churn, as shown by its file history.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is readers assessing
  conversion of an existing ext4 filesystem while consulting the
  checksum guide.
- **8.2 Record:** The guidance is wrong whenever a reader with a capable
  tool consults that paragraph. I tested `resize2fs` 1.47.4 as an
  unprivileged user on an owned, unmounted 64 MiB ext4 image. `dumpe2fs`
  showed `64bit` absent initially, present after `-b`, and absent again
  after `-s`. `e2fsck -fn` exited 0 after each conversion.
- **8.3 Record:** **LOW** severity. The verified failure is that the
  guide presents a supported operation as experimental. The submission
  and review document no crash, corruption, or failed conversion caused
  by the wording.
- **8.4 Record:** The benefit is concrete for readers deciding whether
  conversion is available. Backport risk is very low: the patch changes
  one paragraph, the options were verified, and the exact diff applies
  cleanly.

### Phase 9 — Decision

- **9.1 Record:** Evidence for backporting includes the false statement
  in local `HEAD`, the tagged e2fsprogs sources, the successful
  conversion test, independent documentation review, and exact
  applicability. The limiting factors are low severity and the omitted
  offline qualification. Reader incidence remains unverified and carries
  no weight in the decision.
- **9.2 Record:** I checked the six requested criteria against the local
  rules and the evidence above. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Tagged sources, reviewer’s
  documentation build, local conversion in both directions |
  | Fixes a real user-facing bug | PASS | The checked-out guide gives
  demonstrably incorrect advice |
  | Fixes a serious runtime issue | FAIL | Low-severity documentation
  error |
  | Small and contained | PASS | One paragraph, +3/−3 |
  | No new features or APIs | PASS | Documentation-only diff |
  | Applies to the local tree | PASS | Identical preimage and successful
  apply check |

- **9.3 Record:** The documentation-correction exception in the review
  criteria applies. The local stable rules exclude trivial edits without
  user benefit. This edit corrects an administrator’s understanding of
  an available filesystem operation.
- **9.4 Record:** The verified documentation benefit and clean
  application justify the backport to v7.3.6.

**YES**

 Documentation/filesystems/ext4/checksums.rst | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/filesystems/ext4/checksums.rst b/Documentation/filesystems/ext4/checksums.rst
index e232749daf5f3..51a2150a1bf8d 100644
--- a/Documentation/filesystems/ext4/checksums.rst
+++ b/Documentation/filesystems/ext4/checksums.rst
@@ -10,9 +10,9 @@ of October 2012 the only supported algorithm is crc32c. Some data
 structures did not have space to fit a full 32-bit checksum, so only the
 lower 16 bits are stored. Enabling the 64bit feature increases the data
 structure size so that full 32-bit checksums can be stored for many data
-structures. However, existing 32-bit filesystems cannot be extended to
-enable 64bit mode, at least not without the experimental resize2fs
-patches to do so.
+structures. ``resize2fs`` in ``e2fsprogs`` 1.43 or later can be used to
+convert filesystems from 32-bit to 64-bit and back (using the ``-b``
+and ``-s`` options).
 
 Existing filesystems can have checksumming added by running
 ``tune2fs -O metadata_csum`` against the underlying device. If tune2fs
-- 
2.53.0

