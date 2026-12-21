Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873343;
	b=g8TSzP86kG67REIED5EqFpVx5rfc5MTWJcGfDP9t5zeqWsH7f7Pq0Fsd88qK55wL0AXO
	 VPix8tr/OuASfU0swDaQw6G3VB9/e4brbW+5CHdyKN9MEwv6Exd1QlpcxkDgSdRbePL0w
	 2jyMv2AANEVwYvLXGPK3uKlPLYbf57Vur+q4bKW8tZ5TrOmOZ3cA92VcXz0wpoGjWksTP
	 QK8hcTr/swTu1EVFlH/kJgQ8TGYj0HR8898+ljRyRpFUu2pWyXbW5QgSojZv1/4SJhI6R
	 tfnNYOvz9eMVPJaS9H0VePWOjvt9WxqZ2nA0+qVXHMTKy0czKrDLBTdUorj6TjjmXxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873343;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=BcBsRf0o3TPF1xo0eBInWsydI7FQKvj7Bf3bX7wC40c=;
	b=Zz4FtcroHRKfHelwQSDktCF1zr8h+Ah5JhqBJ6dY8uB4eSobBz8oVNMJ+Md5g7tNf9zj
	 ZB8knzx7FC/yGGupsUIw8dUGJoUmWR9C+1+7zauBvwoqqeTC5JX/voXBeGuN+rT2qbozh
	 SnRE1Bn7vfiGGXJu+PHVG7pCpjDzASXB4htJVYC5Nwh2qTZu8kxFG5kjbErZioZ0Mu/fG
	 LcmFU7gbI7hbRgXwoGUQwimtiLqaFAQTKV98CckMTxshzE05rGln2NGOdqnlu2coswfhB
	 Kxf2inO8YM+ITJEdwQHOnDM+/sgQweAPCo+wbOK1ls1EG/VgkQzsM2UPKi0sdVhb+tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0P4TSe5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A594A60726D9;
	Mon, 21 Dec 2026 17:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0P4TSe5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93D3E1F000DE;
	Mon, 21 Dec 2026 17:15:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873343;
	bh=BcBsRf0o3TPF1xo0eBInWsydI7FQKvj7Bf3bX7wC40c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l0P4TSe5HlvqH2HTUekp2e66cEmLU1NkB1kTyRA6Ad/kpklRUKWz6FieRer9xtEeg
	 k6aofaJd8QKUHdST4WvE1bs36skkCtapw1Q0JVONSOUvA2PDLPeGfnXICGvqafVvTL
	 eohBqEPSCFSsHzrTK3qlApsHxTKpOiFUkeaXYEmie0PSKYmJov5286cHabbSQFxqaq
	 Sqnuj36R25Kd7xPvRh3yTAg5insKHKlfCkDU9x/QhsBSefClvu1d+xPMXQTueTmAtg
	 zV7ZNup6SbmAADe3QRzy2MKLQLXOgXpkkvOeU7yloK3JFwK4Fx6A0+q/xMODQ7B4tp
	 Yfd7CwbVwVkXw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ray Lee <hburaylee@gmail.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	phillip@squashfs.org.uk,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] squashfs: fix inode number description in documentation
Date: Mon, 21 Dec 2026 11:49:55 -0500
Message-ID: <20261221171316.1184659-80-sashal@kernel.org>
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

From: Ray Lee <hburaylee@gmail.com>

[ Upstream commit bfe240aab4a1be5270bb8560d6895fd9550b8719 ]

The documentation incorrectly described the inode identifier as a
48-bit number.  In reality it is a 64-bit integer where the upper 48
bits hold the location of the compressed metadata block and the lower
16 bits hold the byte offset into the uncompressed block.

Signed-off-by: Ray Lee <hburaylee@gmail.com>
Link: https://patch.msgid.link/20260908130103.272230-1-hburaylee@gmail.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `bfe240aab4a1` to the checked-out v7.3.6 tree.** Its Squashfs
format guide calls a packed inode reference a 48-bit number, but the
root inode reference and export lookup entries each occupy **eight
bytes** on disk. The patch corrects that distinction in three lines and
applies cleanly. [Local format guide](/home/sasha/linux-
cve/Documentation/filesystems/squashfs.rst:178) · [Superblock
field](/home/sasha/linux-cve/fs/squashfs/squashfs_fs.h:253) · [Export
lookup entry](/home/sasha/linux-cve/fs/squashfs/export.c:45)

There is an implementation limit worth preserving in this assessment.
The packed format assigns the high 48 bits to the block location and the
low 16 to the offset within the decompressed block. In v7.3.6,
`SQUASHFS_INODE_BLK()` narrows the shifted value to 32 bits, and
directory entries supply a 32-bit block location. The patch accurately
describes the **stored reference**. The local reader’s effective block-
address width is narrower, and the inode number exposed through VFS
comes from a separate 32-bit field. [Format
description](https://github.com/AgentD/squashfs-tools-
ng/blob/master/doc/format.adoc#22-packing-metadata) · [Local
decoder](/home/sasha/linux-cve/fs/squashfs/squashfs_fs.h:130) ·
[Directory lookup](/home/sasha/linux-cve/fs/squashfs/namei.c:193) · [VFS
inode assignment](/home/sasha/linux-cve/fs/squashfs/inode.c:51)

## Verification

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `squashfs`, verb `fix`. The claimed purpose is
to correct the inode reference width in the filesystem documentation. A
path-limited subject search located the commit on `origin/master`, and
`git show` confirmed its identity and message. |
| 1.2 Tags | `Signed-off-by: Ray Lee <hburaylee@gmail.com>` · `Link:
https://patch.msgid.link/20260908130103.272230-1-hburaylee@gmail.com` ·
`Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>`.
These are the complete trailers. |
| 1.3 Body | The author identifies the error as describing the entire
reference as 48 bits and explains the 48/16 packing. The message gives
no affected version, crash, reproducer, or observed tooling failure.
[Original submission](https://patch.msgid.link/20260908130103.272230-1-
hburaylee@gmail.com) |
| 1.4 Hidden fix | The fix is explicit. The commit contains only a prose
change. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `git show --stat --numstat --patch` and `--name-
status` found one file, `Documentation/filesystems/squashfs.rst`, with
**3 additions and 3 deletions** in one hunk. No function changed. |
| 2.2 Before and after | Section 3.2 previously gave one width, 48 bits,
for the entire `<block, offset>` pair. The replacement gives the 64-bit
storage width and the widths of its two components. |
| 2.3 Mechanism | Documentation correctness. A reader determining the
size of a serialized export entry needs eight bytes. The local lookup
code reads `sizeof(__le64)`, and the table indexing macro uses
`sizeof(u64)`. [Export reader](/home/sasha/linux-
cve/fs/squashfs/export.c:39) · [Lookup indexing](/home/sasha/linux-
cve/fs/squashfs/squashfs_fs.h:155) |
| 2.4 Quality | The change is confined to the relevant paragraph. `git
diff --check` passed. Docutils parsed both versions of section 3.2 as
four paragraphs with zero diagnostics. The wording is accurate for the
packed format, subject to the local decoder limit above. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `git blame` traced all three original lines to Phillip
Lougher’s `9eb425c046f4`, “Squashfs: documentation,” dated January 5,
2009. Ancestry checks placed it after v2.6.28, in v2.6.29-rc1 and
v2.6.29, and in the checked-out `HEAD`. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow. `git
show 9eb425c046f4` independently confirmed that the blamed commit added
the original documentation file. |
| 3.3 Related changes | Path-limited history found the ReST conversion
`31771f45c8e4`, mount-option documentation `48aa137e5a94`, and
documentation update `f2cad9850ede`. Blame shows the sentence survived
all three. |
| 3.4 Author | Author searches by name and email found this candidate as
Ray Lee’s only matching change in the Squashfs code and guide through
the candidate. `MAINTAINERS` lists Phillip Lougher for Squashfs and
Christian Brauner for VFS. [Squashfs maintainership](/home/sasha/linux-
cve/MAINTAINERS:25869) · [VFS maintainership](/home/sasha/linux-
cve/MAINTAINERS:10061) |
| 3.5 Prerequisites | The diff requires only the existing paragraph.
Comparing the candidate’s parent with `HEAD` found identical guide,
inode, directory-lookup, export, and format-header files. Path-limited
follow-up history found no subsequent change to the examined guide or
decoding files through `origin/master`. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig -c bfe240aab4a1` matched the exact patch ID.
`-a` found one revision, v1. `-m` retrieved three messages: Ray Lee’s
submission, Christian Brauner’s upstream application notice, and Lee’s
thanks. The thread contains no objection, technical revision request, or
stable nomination. [Submission and thread](https://lore.kernel.org/all/2
0260908130103.272230-1-hburaylee@gmail.com/) |
| 4.2 Recipients and review | `b4 dig -w` and the mail headers confirmed
that Phillip Lougher was addressed directly and that `squashfs-devel`
and `linux-fsdevel` were copied. Brauner replied. The retrieved thread
contains no review or test endorsement from Lougher. [Brauner’s
reply](https://lore.kernel.org/all/20260910-bedrucken-wipfel-beraten-
dca08f04b19c@brauner/) |
| 4.3 Bug report | The `Link:` resolves to the patch submission. Neither
it nor its replies identifies a broken tool, an affected deployment, or
a separate bug report. The number of affected readers is unverified. |
| 4.4 Series | Brauner identified the patch as `1/1`. The `b4` revision
search and focused `lei` author and subject searches found no companion
patch. |
| 4.5 Stable discussion | Focused `lei` searches of the stable archive
by subject and by the distinctive body terms returned no matches. Direct
web access to lore and direct HTTP searches failed, and the first `lei`
text-output attempt was rejected. The successful `b4` retrieval and JSON
`lei` searches supplied the results above. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | No functions changed. Semcode was unavailable, so I
used source searches and inspected the local definitions and call sites.
|
| 5.2 Callers | `squashfs_fill_super()` passes the root reference to
`squashfs_read_inode()`. Directory lookup and export lookup reach that
reader through `squashfs_iget()` when it instantiates a new inode.
[Mount path](/home/sasha/linux-cve/fs/squashfs/super.c:453) · [Directory
path](/home/sasha/linux-cve/fs/squashfs/namei.c:200) · [Export
path](/home/sasha/linux-cve/fs/squashfs/export.c:74) · [Inode
instantiation](/home/sasha/linux-cve/fs/squashfs/inode.c:79) |
| 5.3 Callees | `squashfs_read_inode()` extracts the relative block
location and low-16-bit offset, adds the inode-table base, and calls
`squashfs_read_metadata()`. That function applies the offset to the
decompressed metadata. A C compile-time check against the checkout
confirmed the eight-byte root field, four-byte directory block field,
two-byte directory offset, and 32-bit result of block extraction. [Inode
reader](/home/sasha/linux-cve/fs/squashfs/inode.c:107) · [Metadata
reader](/home/sasha/linux-cve/fs/squashfs/cache.c:431) |
| 5.4 Reachability and test | The representation is used during mount
and pathname lookup. I also built an ordinary 320-file image with
`mksquashfs` and checked it with `unsquashfs -s`. Reading its eight-byte
root reference yielded `0x00000000025b0800`. Relative block **603** and
decompressed offset **2048** located the root directory inode, whose
separate inode number was **321**. This was a format test, without
mounting the image. |
| 5.5 Similar descriptions | A nearby search found the old “48-bit
inode” description in `inode.c`. Blame traced it to `6545b246a2c8`. It
is consistent with the 32+16 bits used by directory lookup. The
squashfs-tools writer also packs its reference with a 16-bit shift and
uses a narrower block field when writing directories. [Local
comment](/home/sasha/linux-cve/fs/squashfs/inode.c:14) · [Image
writer](https://raw.githubusercontent.com/plougher/squashfs-
tools/master/squashfs-tools/mksquashfs.c) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target and preimage | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The Makefile independently reported `7.3.6`. The local
guide still contains the old sentence at line 180.
[Makefile](/home/sasha/linux-cve/Makefile:2) · [Affected
paragraph](/home/sasha/linux-
cve/Documentation/filesystems/squashfs.rst:180) |
| 6.2 Application | The local document and the candidate’s parent have
the same blob, `45653b3228f9`. `git apply --check --verbose` succeeded
against the checkout. No adjustment is needed. |
| 6.3 Equivalent fixes | Local file history, a path-limited subject
search, and direct inspection of the paragraph found no equivalent
correction. A scoped worktree status check was clean. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, filesystem-specific. The affected
artifact is the Squashfs on-disk design guide. The local Kconfig
describes Squashfs as a compressed, read-only filesystem.
[Kconfig](/home/sasha/linux-cve/fs/squashfs/Kconfig:1) |
| 7.2 Activity | The last 20 commits under `fs/squashfs/` include
metadata-offset validation (`fdb24a820a58`, `e300eb500292`) and cache
wakeup changes (`f6f47a9ca82b`). The subsystem is maintained, while the
particular documentation sentence dates to its original addition. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Readers using the v7.3.6 guide to interpret Squashfs
images, particularly the root and export-table references. |
| 8.2 Trigger | Consulting section 3.2 for the serialized reference
width exposes the discrepancy. Privilege, timing, and kernel runtime
configuration are immaterial to this documentation issue. |
| 8.3 Severity | **LOW.** The verified failure is an inaccurate format
description. The reviewed material establishes no crash, corruption,
security effect, or reported application failure. |
| 8.4 Trade-off | The benefit is modest and concrete: the guide gives
the right storage width and offset layout. The patch changes only prose.
Its main limitation is that a reader still needs the implementation
detail about the narrower block address supported by this kernel. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The 64-bit on-disk fields, the format description, the
sample image, and the clean application support backporting. The
narrower local decoder and the absence of a reported operational failure
limit the claim to documentation accuracy. The number of readers
affected and any independent testing by the submitter are unverified and
carry no weight in the decision.

**9.2 Record:** I checked the six requested criteria against the diff,
the tests above, and the local stable rules. The local rules exclude
trivial edits without user benefit. Correcting the size of a serialized
field has a specific benefit for a format reader. [Stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | On-disk types, writer
packing, compile-time checks, sample-image decoding, and ReST parsing
support the format correction. |
| Fixes a real user-facing bug | **PASS** | Section 3.2 gives the wrong
storage width for references that occupy eight bytes. |
| Fixes a serious runtime issue | **FAIL** | Documentation severity is
low. |
| Small and contained | **PASS** | One paragraph, +3/−3, one file. |
| No new feature or API | **PASS** | The complete diff is prose. |
| Applies to this tree | **PASS** | Identical preimage and successful
`git apply --check`. |

**9.3 Record:** The requested **documentation-fix exception** applies.
The change corrects a format fact that readers can verify against an
image.

**9.4 Record:** Backport the candidate as submitted to **v7.3.6**.

**YES**

 Documentation/filesystems/squashfs.rst | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/filesystems/squashfs.rst b/Documentation/filesystems/squashfs.rst
index 45653b3228f97..d6397961d16ba 100644
--- a/Documentation/filesystems/squashfs.rst
+++ b/Documentation/filesystems/squashfs.rst
@@ -177,9 +177,9 @@ or if the compressed block was larger than the uncompressed block.
 
 Inodes are packed into the metadata blocks, and are not aligned to block
 boundaries, therefore inodes overlap compressed blocks.  Inodes are identified
-by a 48-bit number which encodes the location of the compressed metadata block
-containing the inode, and the byte offset into that block where the inode is
-placed (<block, offset>).
+by a 64-bit number: the upper 48 bits encode the location of the compressed
+metadata block containing the inode, and the lower 16 bits give the byte offset
+into that block where the inode is placed (<block, offset>).
 
 To maximise compression there are different inodes for each file type
 (regular file, directory, device, etc.), the inode contents and length
-- 
2.53.0

