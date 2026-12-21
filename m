Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874492;
	b=Jgk4qBJXS+hKtRjSp3qObrYijXncEN5T1sMBysj3PXPLM7nK4EvXgmQzO0bv9OqWFT3o
	 s6/b3VoPVwhfRpAkJlU1sUVMZzTdl4rKgao2n1d0ZFsRa9/4PaBUYL9xOrRjFOyG1KA52
	 m+To0rE8r9aFcK+zT7gVU8UW12EojS1E4mD6ae5plSbzcSX1IRMOwS+mF+PA9IElB8g+B
	 ldrJAdx9se2l4buPHAClIC0ecUZh3jukq1eGBxWXvBk2U1Vu7EEioZ69HZrsaMmjYAc8n
	 +fpmehMPSnaCIbWi6Imdv5OQiv8TJBFutGud91w3DHSAHb9dFnAiqo+rdzd5x0XXDAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874492;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=bAOzKYDSgz7/kezIkiaol8jnLARF+CqrQF/ShcqkCyY=;
	b=GklD6c6OVsxW009D9AQeLjuzvAoZZQlNzGPbDYKMUW1TkgHSwymLZkOMYhYWAk/1iDgM
	 FVxBLUNzWq4O4A48xFsXdR8hJVKldrYZB1tYZnqzTPOedF3ZbPmLyh8xW6JS32vmctMgK
	 3U6UGeTLVb/ZcBRm+e1VemAgVRzrI3CwS76pVgXXPBufp3O8dJnrI+1o11bKCveOv4oCW
	 zuvAXFW+0G/aPN9mAAI3pKUby7nxNi07CPLp/evTvFbtHtlALmv+KiBlR3MFHlKPQ0qgb
	 8UUomprpgNAoD/tRYzrfr1YoA7/HlSowgLx69WUkYXsmjliShe801xB/bcwVuQPkdMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpV0wecI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF8C611FDC8;
	Mon, 21 Dec 2026 17:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpV0wecI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 630DD1F000DE;
	Mon, 21 Dec 2026 17:34:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874492;
	bh=bAOzKYDSgz7/kezIkiaol8jnLARF+CqrQF/ShcqkCyY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YpV0wecI5lukMmfMkdE3pP0ECwjICkQcwo3kPOT5PCg0w8tF/JTTK4aCkC6awxglV
	 Ve6yMKM/BLVbXYyDoW6sA8WQCr4+VXRjAv7VwIar9MJ5VU07JEohfPLpdbgmzhQDTg
	 FHHOLUcejKo+22WqTq4ajMTJ0Pujz52mkCrJxkWVXVr+6gz1VpO8H76OfMy2LvyEaa
	 YnTHYV2gqs9oWABNQhc7grkFl/4jRdUO3K9Yqe/RlxCosF2dnmXH4TN8NLoortT29o
	 VQ+/sHC/GnUD6dts4JhQBgORNC71o23EJTuzG/75XjbBTNNNMfs8IvaMaZ+fJp30oN
	 fjeq/xlAWT/tA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Ali=20Ahmet=20Memi=C5=9F?= <aliamemis@disroot.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] nls: fix the Unicode to charset tables of iso8859-14
Date: Mon, 21 Dec 2026 12:00:13 -0500
Message-ID: <20261221171316.1184659-698-sashal@kernel.org>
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

From: Ali Ahmet Memiş <aliamemis@disroot.org>

[ Upstream commit 8e17b922aff03487816b467ddd871f5440d57e14 ]

page01 and page1e in nls_iso8859-14.c are identical, so the U+01xx
table is incorrectly replaced by the U+1Exx table. Both are used by
page_uni2charset, causing uni2char() to map 29 code points to the wrong
bytes.

charset2uni() is unaffected and matches the Unicode 8859-14 mapping.

For example:

U+010A -> 0xa6 -> U+1E0A
U+010B -> 0xab -> U+1E0B
U+1E20 -> 0xb2 -> U+0120

22 code points that are not part of ISO 8859-14 are also incorrectly
accepted instead of being rejected.

Regenerate page01 and page1e from charset2uni. glibc iconv agrees with
the resulting mappings, and a full BMP round trip is now lossless.

Signed-off-by: Ali Ahmet Memiş <aliamemis@disroot.org>
Link: https://patch.msgid.link/20260909121032.76647-1-aliamemis@disroot.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `8e17b922aff0` to the checked-out **Linux
v7.3.6** tree. Its ISO-8859-14 encoder can return the same filename byte
for two distinct, representable letters. The patch applies cleanly and
corrects every discrepancy found in an exhaustive test.

One detail in the commit message needs correction. **29 code points are
affected in total**. Two representable letters encode to the wrong byte,
and **27** unsupported code points are falsely accepted. The message
gives 22 for the latter count. The patch itself handles all 29
correctly.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `nls`, verb `fix`. The stated intent is to
correct the Unicode-to-ISO-8859-14 tables. |
| 1.2 Tags | `Signed-off-by: Ali Ahmet Memiş <aliamemis@disroot.org>` ·
`Link:
https://patch.msgid.link/20260909121032.76647-1-aliamemis@disroot.org` ·
`Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>`.
These are the complete commit trailers. |
| 1.3 Body | The author describes duplicate reverse tables, gives three
incorrect round trips, and reports checking the regenerated tables
against glibc `iconv`. The message specifies no affected kernel version
or crash. I reproduced all three examples. |
| 1.4 Hidden fix | The subject explicitly identifies a fix. Its user-
visible consequence is that filesystem callers can return incorrect
filename bytes after the encoder reports success. |

## Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `fs/nls/nls_iso8859-14.c`, with 12 lines
added and 14 removed. Only the initializers for `page01` and `page1e`
change. |
| 2.2 Hunks | In the standard three-line-context diff, hunk 1 corrects
U+010A/U+010B and clears 18 false mappings in `page01`. Hunk 2 clears
U+01F2/U+01F3. Hunk 3 clears U+1E20/U+1E21. Hunk 4 clears U+1E74 through
U+1E78. Two blank lines are also removed. |
| 2.3 Mechanism | `uni2char()` selects a page with the high byte and
indexes it with the low byte. The old pages contain identical data. A
wrong nonzero entry therefore reports a successful one-byte conversion.
Clearing an unsupported entry activates the existing `-EINVAL` return. |
| 2.4 Quality and risk | I compiled both versions of the actual
conversion callbacks and tested all 65,536 BMP inputs. The candidate
matches strict glibc `iconv` and the Unicode mapping throughout the
module’s domain. All 255 nonzero bytes round-trip. Both callbacks retain
their existing rejection of NUL. [Conversion code](/home/sasha/linux-
cve/fs/nls/nls_iso8859-14.c:295) · [Unicode
mapping](https://www.unicode.org/Public/MAPPINGS/ISO8859/8859-14.TXT) |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Local blame traces the table contents to `1da177e4c3f41`,
the `v2.6.12-rc2` Git import. The earlier Linux 2.3.15 development patch
that introduced the file already contained identical 256-entry pages and
encoded U+010A as `0xa6`. [Original file-addition
patch](https://ftp.riken.jp/Linux/kernel/v2.3/patch-
html/patch-2.3.15/linux_fs_nls_nls_iso8859-14.c.html) |
| 3.2 Introducing commit | There is no `Fixes:` target to follow. The
historical file addition establishes the origin, and the Git import is
an ancestor of this checkout. |
| 3.3 File history | After the import, local file history shows a
comment correction, `const` qualifiers, NLS ownership handling, and a
module description. None replaced the duplicated table contents. |
| 3.4 Author | The path-limited author search found this candidate as
Ali Ahmet Memiş’s sole `fs/nls` commit on `origin/master` and found none
on local `HEAD`. Christian Brauner, the committer, is listed as a VFS
maintainer. [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:10061) |
| 3.5 Prerequisites | The patch references existing tables and
introduces no symbols. The checkout contains the exact preimage, and
applying the patch to a temporary copy produced the exact candidate
blob. It is standalone. |

## Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the submission by patch
ID. `-a` found one revision, v1, dated September 9, 2026. The downloaded
thread contained one message, with no reviewer replies, objections, or
stable nomination. [Original submission](https://patch.msgid.link/202609
09121032.76647-1-aliamemis@disroot.org) |
| 4.2 Recipients | `b4 dig -w` and the mail headers identify Christian
Brauner and Al Viro as direct recipients, with `linux-fsdevel` and
`linux-kernel` copied. The commit records Brauner’s sign-off. It carries
no `Reviewed-by` or `Tested-by` trailer. [Archived submission
headers](https://lists.openwall.net/linux-kernel/2026/09/09/1364) |
| 4.3 Bug report | The commit links to the author’s patch, which
supplies concrete conversion examples. I found no separate user report
for these reverse tables. The number of affected users is unknown. |
| 4.4 Related work | An October submission addresses `charset2lower[]`
in the same module. Its author explicitly distinguishes that case-
folding defect from this conversion defect. OGAWA Hirofumi’s
acknowledgment applies to the October patch. [Case-folding
submission](https://lore-kernel.gnuweeb.org/linux-
fsdevel/20261029091443.3531919-1-shawnq1@163.com/) ·
[Acknowledgment](https://lore-kernel.gnuweeb.org/linux-
fsdevel/877bj0eri0.fsf@mail.parknet.co.jp/) |
| 4.5 Stable discussion | Direct lore archive searches returned HTTP
403. The stable-list mirror returned no hits for the subject or the
charset-and-tables query. I could verify no stable-specific endorsement
or objection. [Stable archive search](https://lore-
kernel.gnuweeb.org/stable/?q=s%3Aiso8859-14) |

## Phase 5 — Code paths and reachability

| Step | Record: |
|---|---|
| 5.1 Affected functions | No function body changes. `uni2char()`
consumes the edited arrays through `page_uni2charset`. `char2uni()`
reads the separate `charset2uni[]` array. [NLS callbacks and
registration](/home/sasha/linux-cve/fs/nls/nls_iso8859-14.c:295) |
| 5.2 Callers | The module registers `uni2char` as the `iso8859-14`
encoder. Verified filesystem call sites include VFAT’s `uni16_to_x8()`
and Joliet’s filename converter. VFAT loads the selected `iocharset`
into `sbi->nls_io`. [VFAT mount](/home/sasha/linux-
cve/fs/fat/inode.c:1836) · [Joliet conversion](/home/sasha/linux-
cve/fs/isofs/joliet.c:33) |
| 5.3 Callees | The encoder itself calls no functions. It checks the
output bound, reads the two-level table, and writes one byte on success.
VFAT handles conversion failure by emitting `?` or a Unicode escape,
depending on the mount option. [VFAT conversion](/home/sasha/linux-
cve/fs/fat/dir.c:168) |
| 5.4 Userspace path | `getdents64()` → `iterate_dir()` →
`fat_readdir()` → `__fat_readdir()` → `fat_uni_to_x8()` →
`uni16_to_x8()` → the selected `uni2char()`. A process with directory
read access reaches this path on a configured VFAT mount when listing a
matching long filename. [System call](/home/sasha/linux-
cve/fs/readdir.c:389) · [VFAT long-name emission](/home/sasha/linux-
cve/fs/fat/dir.c:650) |
| 5.5 Sibling patterns | ISO-8859-13 and ISO-8859-15 use the same lookup
and rejection convention. Comparing their initialized reverse pages
found no duplicate nonempty page pair in either sibling. |

## Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 Local defect | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. Both the committed file and the working copy hash to
`c789eccb8a695`, the candidate’s exact preimage. The local callbacks
reproduced the defect. |
| 6.2 Backport difficulty | `git apply --check --verbose` passed.
Applying the unmodified patch to a temporary copy yielded
`60b9400f915af`, the candidate’s exact postimage. No adjustments are
needed. |
| 6.3 Equivalent fixes | The file history, exact preimage, and failing
local conversion tests establish that this checkout still has the
original behavior. |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** for filesystems using this charset.
`CONFIG_NLS_ISO8859_14` controls the module. Its Kconfig help
specifically identifies FAT and Joliet filename display. [NLS
configuration](/home/sasha/linux-cve/fs/nls/Kconfig:411) |
| 7.2 Activity | The latest 20 local `fs/nls` commits include UTF
conversion fixes in 2025. The most recent change to this particular file
was its module description in 2024. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of filesystems performing filename conversion
with ISO-8859-14. A verified example is VFAT with `iocharset=iso8859-14`
and its UTF-8 conversion path disabled. |
| 8.2 Trigger | Listing a long filename containing an affected code
point is sufficient on that mount. The result is deterministic. An
unprivileged reader with ordinary directory access can encounter it. |
| 8.3 Severity | **MEDIUM** for filename integrity. In a harness using
the checkout’s VFAT conversion helper, U+010A and U+1E0A both produced
`0xa6`. With the patch they produced `0xa4` and `0xa6`, respectively.
This demonstrates loss of filename identity at the userspace boundary. |
| 8.4 Trade-off | **High benefit for affected users, low regression
risk.** The observable compatibility change is confined to the 29
incorrect inputs. For example, unsupported U+1E20 now reaches VFAT’s
configured fallback instead of appearing as the valid letter U+0120. All
previously correct mappings passed the exhaustive comparison. |

## Phase 9 — Synthesis and stable rules

**9.1 Record:** The evidence for inclusion is the reproduced filename
ambiguity, the exhaustive before-and-after test, and a clean application
to the exact local source. The limiting factors are the charset-specific
exposure and the visible change for applications that consumed the
erroneous bytes. The tests ran in userspace against the extracted kernel
functions. A booted-kernel mount test and deployment prevalence remain
unverified.

**9.2 Record:** I assessed the six requested criteria against the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | All 65,536 BMP inputs checked
against two references, with the kernel NUL convention accounted for. |
| Fixes a real user-visible bug | PASS | The VFAT helper returned
identical bytes for two distinct representable letters. |
| Important issue | PASS | Silent loss of filename identity in ordinary
directory enumeration. |
| Small and contained | PASS | Two static tables in one file, `+12/−14`.
|
| No new feature or API | PASS | The existing encoder and error contract
implement the correction through table data alone. |
| Applies to this tree | PASS | Clean dry run and exact postimage match.
|

**9.3 Record:** No exception category is needed. This qualifies as a
filesystem correctness fix.

**9.4 Record:** The reproduced defect and the verified scope of the
correction support inclusion in the checked-out tree.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited `origin/master` history.
Read the commit and parsed all three trailers with `git interpret-
trailers`. |
| 2 | Inspected the raw diff, all four hunks, and `--numstat`. Compiled
the original and candidate callbacks. Compared every BMP input with
glibc 2.43 `iconv` and the Unicode Consortium table. Checked all 256
decoder inputs and zero-length encoder output bounds. Found 20 false
accepts on page `01`, seven on page `1e`, and two valid letters with
wrong bytes. The candidate passed every comparison under the module’s
NUL convention. |
| 3 | Ran range-limited blame, file and author history, path-limited
commit-message searches, and import ancestry checks. Read the historical
file-addition patch directly and compared both original 256-entry
arrays. Checked the VFS maintainer listing. |
| 4 | Ran `b4 dig` in default, revision, recipient, and mbox modes. Read
the downloaded thread and the separate case-folding discussion. Web
access to the direct lore pages failed, including a retry of the stable
search. The mirrored archive supplied searchable results. |
| 5 | Used Git and source searches to trace registration, charset
selection, filesystem callbacks, syscall dispatch, and directory
emission. Read the callback and fallback bodies and compared the sibling
reverse pages. |
| 6 | Checked the release tag, `HEAD`, Makefile version, and source
hashes. Dry-ran the patch against the checkout and verified its
resulting blob on a temporary copy. |
| 7 | Read NLS Kconfig and Makefile entries and reviewed the latest 20
path-limited NLS commits. |
| 8 | Compiled VFAT’s `uni16_to_x8()` in a userspace harness with each
encoder. Reproduced the `0xa6` alias and verified distinct corrected
bytes, plus both VFAT fallback modes for U+1E20. |
| 9 | Compared the measured behavior, diff scope, upstream commit, and
local applicability with the checkout’s stable rules. No booted-kernel
or user-population claim was needed for the decision. |

**YES**

 fs/nls/nls_iso8859-14.c | 26 ++++++++++++--------------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/fs/nls/nls_iso8859-14.c b/fs/nls/nls_iso8859-14.c
index c789eccb8a695..60b9400f915af 100644
--- a/fs/nls/nls_iso8859-14.c
+++ b/fs/nls/nls_iso8859-14.c
@@ -138,24 +138,23 @@ static const unsigned char page00[256] = {
 };
 
 static const unsigned char page01[256] = {
-	0x00, 0x00, 0xa1, 0xa2, 0x00, 0x00, 0x00, 0x00, /* 0x00-0x07 */
-	0x00, 0x00, 0xa6, 0xab, 0x00, 0x00, 0x00, 0x00, /* 0x08-0x0f */
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x00-0x07 */
+	0x00, 0x00, 0xa4, 0xa5, 0x00, 0x00, 0x00, 0x00, /* 0x08-0x0f */
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x10-0x17 */
-	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xb0, 0xb1, /* 0x18-0x1f */
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x18-0x1f */
 	0xb2, 0xb3, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x20-0x27 */
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x28-0x2f */
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x30-0x37 */
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x38-0x3f */
-	0xb4, 0xb5, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x40-0x47 */
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x40-0x47 */
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x48-0x4f */
-	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xb7, 0xb9, /* 0x50-0x57 */
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x50-0x57 */
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x58-0x5f */
-	0xbb, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x60-0x67 */
-	0x00, 0x00, 0xd7, 0xf7, 0x00, 0x00, 0x00, 0x00, /* 0x68-0x6f */
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x60-0x67 */
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x68-0x6f */
 	0x00, 0x00, 0x00, 0x00, 0xd0, 0xf0, 0xde, 0xfe, /* 0x70-0x77 */
 	0xaf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x78-0x7f */
-	
-	0xa8, 0xb8, 0xaa, 0xba, 0xbd, 0xbe, 0x00, 0x00, /* 0x80-0x87 */
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x80-0x87 */
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x88-0x8f */
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x90-0x97 */
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x98-0x9f */
@@ -169,7 +168,7 @@ static const unsigned char page01[256] = {
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0xd8-0xdf */
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0xe0-0xe7 */
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0xe8-0xef */
-	0x00, 0x00, 0xac, 0xbc, 0x00, 0x00, 0x00, 0x00, /* 0xf0-0xf7 */
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0xf0-0xf7 */
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0xf8-0xff */
 };
 
@@ -178,7 +177,7 @@ static const unsigned char page1e[256] = {
 	0x00, 0x00, 0xa6, 0xab, 0x00, 0x00, 0x00, 0x00, /* 0x08-0x0f */
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x10-0x17 */
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xb0, 0xb1, /* 0x18-0x1f */
-	0xb2, 0xb3, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x20-0x27 */
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x20-0x27 */
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x28-0x2f */
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x30-0x37 */
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x38-0x3f */
@@ -188,9 +187,8 @@ static const unsigned char page1e[256] = {
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x58-0x5f */
 	0xbb, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x60-0x67 */
 	0x00, 0x00, 0xd7, 0xf7, 0x00, 0x00, 0x00, 0x00, /* 0x68-0x6f */
-	0x00, 0x00, 0x00, 0x00, 0xd0, 0xf0, 0xde, 0xfe, /* 0x70-0x77 */
-	0xaf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x78-0x7f */
-
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x70-0x77 */
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x78-0x7f */
 	0xa8, 0xb8, 0xaa, 0xba, 0xbd, 0xbe, 0x00, 0x00, /* 0x80-0x87 */
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x88-0x8f */
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* 0x90-0x97 */
-- 
2.53.0

