Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873596;
	b=v/g1Xm7ayFhq1RKqKV4eJC8C8W8fHT9rAbMLn4sIXvGVXG7nZzNYaPIW5A0TG77umXyE
	 ssRIW/yuQZ1yAsGbrF34WfFORK5/v8nT3IjQpRAMAJlZOTHG1dhZ1tCpcI7a7fVdjik/o
	 wubsyvKvRQkzdJTZMzaNNwlVl9tuCkm6nFD23MDwmKWjsL4egjdF7gKcH61hizPAq2Cki
	 Q29MEXx3cwAwDljyG7w20OwYwzYDz6P+O6jVi6/xUhkQHjZk4gBnBHKgZmlNYzvHXZJua
	 JwsuLcDRerHeP5Gsndpqb52Up5o/AcElI9r+53MHGiBQ4H2AuI798aylqjvw5ptuhsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873596;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=4PxNo4nLlIQOzaFaFUZVZiVSA7N/pCie5jE3Rs3I2mY=;
	b=ClPA9AyiSj7lW0OHarjThj0ohAlK3Lkl6KJ2XrEPh6gNm8XswUCnHdwYOco5fyV7LKOF
	 /VCF6vm1T9ZzCYGxGb/3xcU33T2tAAJMNfqlFBzG0CgokCFIaqSe7F/YgQ0SiONxJnsX1
	 sblxecw6BT4Uq/tP4NswBdkI1+ZOHAqA0gIcYmYD95ElwhPQgXyjzFfmohildK7r/fgax
	 cb5XCyg8O/Ixs2rHIPTjtWNnUwzAjoTyrJROCj0+2r34afBZJwX9wsEj24s9zx42bP5Ky
	 oZ9PCz+/PWFsKnJm+/fThc6/F2KTXeWgJR/DSwYgdzxZZkzWOkKc3hHWn+lYwa6TbDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9QUxkGq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8956095127;
	Mon, 21 Dec 2026 17:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9QUxkGq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1A251F000DC;
	Mon, 21 Dec 2026 17:19:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873596;
	bh=4PxNo4nLlIQOzaFaFUZVZiVSA7N/pCie5jE3Rs3I2mY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N9QUxkGqw0psczxvk/mRKj8DBcM4531FREAr9FId3TMnv8Q+jltNUtgNF/ZOnqzVu
	 GewKLWJi97hKIaN5Ir17z6ebYCd4v+6HcOjA4Iyr6AF+4FXXQXQrLUEoM69eeDqWfP
	 Ov1g59aJyR4lQ1bmbGBmt/X52/DgvoXPq05pvqtQdUqMYgXjBXQql0nb5bpNIvib6H
	 3hl2dY8i0B8vOYTHDdTMrJasYxOAsPcGUbdkqFk5ud3qlcOtXy35i8e6g3d8aZ9uG4
	 NoHBQz9uzRwOgT62RwN3q7roO/UIvKoN9umNVPBH51dMBKUotiCLH8v5AVxCIC/xQx
	 ZQ/xzC9eKZ2vQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Matthias Goergens <matthias.goergens@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] isofs: validate directory records in isofs_read_level3_size()
Date: Mon, 21 Dec 2026 11:52:10 -0500
Message-ID: <20261221171316.1184659-215-sashal@kernel.org>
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

From: Matthias Goergens <matthias.goergens@gmail.com>

[ Upstream commit 6e69419ca6a4bfc3f3445ab139fd07a0e9cf74be ]

isofs_read_level3_size() walks the multi-extent directory records of a
file and dereferences de->size and de->flags for each one without ever
checking the record's length byte.  A record with a short length placed
near the end of a block makes those fixed-field reads run past the
record, and for a record at the end of the last block of a page, past
the buffer.

readdir, lookup and the NFS get_parent path have validated every record
with isofs_dir_record_valid() since commit e2ee4078ec58 ("isofs:
validate directory records consistently").  Do the same here, after
moving on to the next block when the previous record ended exactly at
the end of the block or the rest of the block is zero padding, as
commit 3c01d9263683 ("isofs: Fix handling of directories with tight
blocks") does for the other two walkers.

The check rejects a record that would run past its block, so the code
that reassembled such a record from two blocks can no longer run.
ECMA-119 does not allow directory records to straddle sector
boundaries, which is what commit b2eb2e288604 ("isofs: Drop support of
directory entries straddling blocks") relied on when it removed the
same code from readdir and lookup.  Remove it here too, along with its
temporary record buffer.

Found by fuzzing fs/isofs in a userspace harness with ASan
(heap-buffer-overflow reads in de->flags).

Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>
Link: https://patch.msgid.link/20260923153220.777907-1-matthias.goergens@gmail.com
Signed-off-by: Jan Kara <jack@suse.cz>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `6e69419ca6a4` to the checked-out Linux `v7.3.6` tree.** Its
ISOFS multi-extent reader still reads fields from directory records
before validating their length. The author traced three ASan failures to
the flags read. The existing validator covers that read, the patch
applies without adjustment, and the patched ISOFS object builds against
this checkout.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | **Subsystem:** `isofs`. **Action:** validate. The commit
validates each directory record used to calculate a multi-extent file’s
size. |
| 1.2 Tags | `Signed-off-by: Matthias Goergens
<matthias.goergens@gmail.com>` · `Link: https://patch.msgid.link/2026092
3153220.777907-1-matthias.goergens@gmail.com` · `Signed-off-by: Jan Kara
<jack@suse.cz>`. These are the complete trailers. The commit carries no
separate reporter, tester, reviewer, or stable nomination. |
| 1.3 Body | The walker trusts the on-disk length and then reads
`de->size` and `de->flags`. A short record can leave those fields
outside the record and, at a page boundary, outside the backing buffer.
The reported symptom was a heap-buffer-overflow read in a userspace ASan
harness. The message names three related commits and gives no affected
release range. [Author’s correction identifying the observed read](https
://patch.msgid.link/20260923175211.1577344-1-
matthias.goergens@gmail.com) |
| 1.4 Hidden fix | This is an explicit memory-safety fix. Removing the
temporary record buffer follows from rejecting records that cross the
block boundary. |

## Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `fs/isofs/inode.c`, **13 insertions and 31
deletions**. Every hunk is inside `isofs_read_level3_size()`. |
| 2.2 Hunk behavior | The declaration hunk removes `tmpde`. The loop
first handles an exhausted block or zero padding, with the offset check
evaluated before reading the length byte. It then validates each record
before using its size or flags. On failure it logs the bad entry,
releases `bh`, and returns `-EIO`. The remaining hunks remove cross-
block copying, scratch-buffer frees, and the allocation-failure exit. |
| 2.3 Mechanism | The shared validator first checks that the fixed
header fits in the remaining block space. It then checks that the
declared record contains the header and name, and that the whole record
fits in the block. A successful check therefore covers both fixed-field
reads. [Local validator](/home/sasha/linux-cve/fs/isofs/namei.c:13) ·
[On-disk field layout](/home/sasha/linux-
cve/include/uapi/linux/iso_fs.h:146) |
| 2.4 Quality and risk | A valid record ending exactly at the boundary
is accepted. If another extent follows, the next iteration advances
before dereferencing the exhausted buffer. The compatibility change is
rejection of records that straddle a filesystem block. Local lookup and
readdir already enforce that rule. ECMA-119 specifies a **logical-
sector** boundary, and a filesystem block can be smaller, so the
standard alone does not establish compatibility with every image.
[ECMA-119, §§7.2.2 and 7.8.1](https://ecma-international.org/wp-
content/uploads/ECMA-119_6th_edition_december_2025.pdf) |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | The unchecked length, size, and flags reads blame to
`1da177e4c3f4`, the **Linux 2.6.12-rc2** initial Git import. This is the
earliest verified version. The original introduction predates or
coincides with that snapshot. |
| 3.2 `Fixes:` target | There is no `Fixes:` trailer. I checked all
three commits named in the body individually. |
| 3.3 Related history | `e2ee4078ec58` supplied the validator.
`b2eb2e288604` removed cross-block reassembly from lookup and readdir.
Both are ancestors of `HEAD`. The cited tight-block commit
`3c01d9263683` is not a direct ancestor, but local commit `883b776abe48`
implements the corresponding boundary handling in both walkers. |
| 3.4 Author | Matthias Goergens also authored the local Joliet fix
`f4ec089b0508`. Jan Kara is the listed ISOFS maintainer and signed this
candidate. [Local MAINTAINERS entry](/home/sasha/linux-
cve/MAINTAINERS:13905) |
| 3.5 Dependencies | The validator is declared, defined, and linked into
ISOFS in this tree. The candidate implements its own block transition.
Later commits `a7378b68f816` and `595373206d0c` address empty-block
limits and loop simplification respectively. Neither is required for
this fix. |

## Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the committed diff to v2
by patch ID. Jan Kara questioned the ordering for tightly packed blocks
in v1, accepted the author’s explanation, and agreed with combining the
changes. The v2 thread records his acceptance and the correction to the
sanitizer finding. I found no outstanding objection or stable nomination
in either thread. [Original v2 thread](https://patch.msgid.link/20260923
153220.777907-1-matthias.goergens@gmail.com) · [Maintainer’s v1 reply](h
ttps://patch.msgid.link/kzvkhz7toryyklrio34flkc3xa3kiqumpdt5z2pwtsry566l
gf@vdccrwpgaolz) |
| 4.2 Recipients | `b4 dig -w` identified Matthias Goergens, Jan Kara,
Christian Brauner, Yichong Chen, `linux-fsdevel`, and `linux-kernel`.
Kara’s replies establish maintainer review. The recipient list alone
does not establish review by the others. [Submission
headers](https://lists.openwall.net/linux-kernel/2026/09/23/2227) |
| 4.3 Report and tests | Goergens reported three fuzzer inputs with ASan
reads beyond bounds at `de->flags`. He also tested the combined changes
on level-3 images, including a sparse 8 GiB file with an exact-fit
record. File sizes were correct, and an overlong record was rejected.
The number of affected production users is unknown. [Sanitizer correctio
n](https://patch.msgid.link/20260923175211.1577344-1-
matthias.goergens@gmail.com) · [Author’s test
results](https://lists.openwall.net/linux-kernel/2026/09/23/2216) |
| 4.4 Series | `b4 dig -a` found v1 in two patches and v2 in one.
Applying both v1 patches produced **the identical `inode.c` blob** as
the candidate, so the author’s combined-v1 tests apply to this code. Hui
Peng proposed a separate fix for the same walker. Kara favored this
candidate’s shared validator for its broader checks. [v1 cover
letter](https://lists.openwall.net/linux-kernel/2026/09/22/2098) ·
[Maintainer’s comparison](https://lists.openwall.net/linux-
kernel/2026/09/24/2005) |
| 4.5 Stable discussion | The stable-archive queries returned no match
for this candidate’s subject or the alternative short-record subject.
They did find discussion of the separate empty-block limit. I found no
stable-specific technical objection to this change. [Related empty-block
thread](https://lists.openwall.net/linux-kernel/2026/09/30/360) |

## Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Function | `isofs_read_level3_size()` is the only modified
function. |
| 5.2 Caller | Its sole direct caller is `isofs_read_inode()`, when the
first record carries the multi-extent flag. `__isofs_iget()` calls the
inode reader when initializing a new inode and propagates its error.
[Multi-extent branch](/home/sasha/linux-cve/fs/isofs/inode.c:1357) ·
[Inode initialization](/home/sasha/linux-cve/fs/isofs/inode.c:1526) |
| 5.3 Callees | `sb_bread()` obtains the block,
`isofs_dir_record_valid()` checks the record, `isonum_733()` decodes the
extent size, and `brelse()` releases the buffer. The fixed code still
records the second section’s location for subsequent extent traversal. |
| 5.4 Reachability | An ordinary pathname lookup on a mounted ISO can
reach `isofs_lookup()` → `isofs_iget()` → `__isofs_iget()` →
`isofs_read_inode()` → `isofs_read_level3_size()`. Lookup can return
after matching the first record. Its validation does not cover the
continuation records consumed by the inode reader. [Local lookup
implementation](/home/sasha/linux-cve/fs/isofs/namei.c:151) |
| 5.5 Sibling paths | Lookup, readdir, and NFS `get_parent` already call
the validator. `isofs_read_inode()` separately handles the initial
record, including its own cross-block copy. This candidate specifically
closes the gap in the multi-extent walk. [readdir](/home/sasha/linux-
cve/fs/isofs/dir.c:132) · [NFS parent lookup](/home/sasha/linux-
cve/fs/isofs/export.c:86) |

## Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The unchecked size and flags reads are present in the
checked-out function. [Local walker](/home/sasha/linux-
cve/fs/isofs/inode.c:1171) |
| 6.2 Backport difficulty | **Clean apply.** Local `inode.c` and the
candidate’s parent have the identical blob `b766b5c9c593`. `git apply
--check` passed. Applying the patch to a temporary copy produced the
exact upstream result, `184350d2e6ad`, and the patched `isofs.o`
compiled and linked against the checkout’s prepared x86-64 build. |
| 6.3 Equivalent fix | The local history and source show validation in
the sibling walkers. The level-3 walker still lacks the check. No
conflicting or equivalent local fix was found. |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT, filesystem-specific.** The affected
code parses on-disk metadata for ISO 9660. Exposure is limited to
systems using ISOFS. [ISOFS configuration](/home/sasha/linux-
cve/fs/isofs/Kconfig:2) |
| 7.2 Activity | The last 20 local ISOFS history entries include
directory validation, tight-block handling, and Rock Ridge, Joliet, and
zisofs fixes. The subsystem is maintained, while blame shows this
particular unchecked read is longstanding. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems with `CONFIG_ISO9660_FS` processing multi-
extent files on affected media or images. The local build configuration
enables ISOFS. |
| 8.2 Trigger | Reading a new multi-extent inode with a malformed
continuation record can reach the unchecked reads. An unprivileged
process with directory traversal permission can initiate lookup on an
already mounted image. Mounting ISOFS itself requires `CAP_SYS_ADMIN` in
the initial user namespace. Trigger frequency in production is unknown.
[ISOFS mount flags](/home/sasha/linux-cve/fs/isofs/inode.c:1594) · [VFS
mount capability check](/home/sasha/linux-cve/fs/super.c:771) |
| 8.3 Severity | **HIGH.** The established failure is an out-of-bounds
read in a filesystem parser, observed under userspace ASan and explained
by the local code. A running-kernel panic, disclosure, or privilege
escalation was not verified. |
| 8.4 Trade-off | **High benefit for exposed systems, low regression
risk.** The patch closes a demonstrated bounds violation, reuses the
tree’s existing validation policy, and preserves the tested exact-fit
case. The residual compatibility concern is media whose continuation
records cross a filesystem-block boundary. |

## Phase 9 — Stable decision

**9.1 Record:** The strongest evidence for backporting is the observed
invalid read, the unchecked code at `HEAD`, the author’s boundary tests
on byte-identical code, and the clean local build. The evidence against
is limited to the narrower acceptance of cross-block continuation
records. Production incidence and runtime behavior on a booted, patched
`v7.3.6` kernel remain unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | The validator bounds both
fields before access. Published tests covered exact-fit and rejected
records on equivalent code. |
| Fixes a real user-reachable bug | **PASS** | Three ASan findings and a
verified pathname-to-inode call path. |
| Important issue | **PASS** | Out-of-bounds memory read while parsing
filesystem metadata. |
| Small and contained | **PASS** | One function, one file, +13/−31. |
| No new feature or API | **PASS** | Reuses an existing internal helper
and the existing inode error path. |
| Applies to the local tree | **PASS** | Identical preimage, successful
apply check, exact postimage, and successful object build. |

**9.3 Record:** No exception category is needed. This qualifies under
the ordinary memory-safety bug-fix criteria.

**9.4 Record:** The technical evidence supports taking the candidate as
written for `v7.3.6`.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Located `6e69419ca6a4` by exact subject in path-limited upstream
history. Read the full commit body and trailers with `git log` and `git
show`. |
| 2 | Inspected the complete diff, `--numstat`, the packed record
layout, validator, endian helper, and block-size setup. Checked the
logical-block and logical-sector distinction in ECMA-119. The initial
header search included an absent `include/linux/iso_fs.h` path. The
actual definition was verified in `include/uapi/linux/iso_fs.h`. |
| 3 | Ran bounded `git blame`, inspected the initial import and the
three cited commits, tested ancestry with `git merge-base --is-
ancestor`, and compared the two tight-block diffs. Checked path-limited
file, author, and follow-up histories and the local maintainer entry. |
| 4 | Ran `b4 dig`, `-a`, `-w`, and `-m`, retrieved v1 with `b4 mbox`,
and read both threads. Direct lore HTML access failed, but the mboxes
supplied the original messages. The public-inbox stable search returned
no matches for the two short-record subjects and two messages for the
empty-block subject. Applied the mailed v1 pair separately and verified
its resulting blob hash. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source
inspection to verify the sole direct caller, inode initialization and
error propagation, VFS lookup dispatch, buffer operations, and sibling
validators. |
| 6 | Verified the tag, commit, Makefile version, preimage, and
postimage. Checked the diff with `git apply --check`, then built and
inspected the patched `isofs.o` in a temporary directory. The checked-
out ISOFS source remained unchanged. |
| 7 | Read ISOFS `Kconfig`, `Makefile`, and `MAINTAINERS`, and inspected
the 20 most recent local commits under `fs/isofs/`. |
| 8 | Checked the local configuration, VFS traversal permissions, ISOFS
mount flags, mount capability check, and author’s sanitizer correction.
No local boot test or production incident count was verified. |
| 9 | Compared the collected evidence with the [checked-out stable-
kernel rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9). The decision rests on the demonstrated read, local
applicability, and tested boundary behavior. |

**YES**

 fs/isofs/inode.c | 44 +++++++++++++-------------------------------
 1 file changed, 13 insertions(+), 31 deletions(-)

diff --git a/fs/isofs/inode.c b/fs/isofs/inode.c
index b766b5c9c593b..184350d2e6ad5 100644
--- a/fs/isofs/inode.c
+++ b/fs/isofs/inode.c
@@ -1176,7 +1176,6 @@ static int isofs_read_level3_size(struct inode *inode)
 	unsigned long block, offset, block_saved, offset_saved;
 	int i = 0;
 	int more_entries = 0;
-	struct iso_directory_record *tmpde = NULL;
 	struct iso_inode_info *ei = ISOFS_I(inode);
 
 	inode->i_size = 0;
@@ -1200,9 +1199,12 @@ static int isofs_read_level3_size(struct inode *inode)
 				goto out_noread;
 		}
 		de = (struct iso_directory_record *) (bh->b_data + offset);
-		de_len = *(unsigned char *) de;
 
-		if (de_len == 0) {
+		/*
+		 * If we are at the end of a block (or at its zero-padded
+		 * tail), move on to the next block.
+		 */
+		if (offset >= bufsize || de->length[0] == 0) {
 			brelse(bh);
 			bh = NULL;
 			++block;
@@ -1210,32 +1212,18 @@ static int isofs_read_level3_size(struct inode *inode)
 			continue;
 		}
 
+		if (!isofs_dir_record_valid(de, offset, bufsize)) {
+			printk(KERN_NOTICE "iso9660: Corrupted directory entry in block %lu of inode %llu\n",
+			       block, inode->i_ino);
+			brelse(bh);
+			return -EIO;
+		}
+
+		de_len = de->length[0];
 		block_saved = block;
 		offset_saved = offset;
 		offset += de_len;
 
-		/* Make sure we have a full directory entry */
-		if (offset >= bufsize) {
-			int slop = bufsize - offset + de_len;
-			if (!tmpde) {
-				tmpde = kmalloc(256, GFP_KERNEL);
-				if (!tmpde)
-					goto out_nomem;
-			}
-			memcpy(tmpde, de, slop);
-			offset &= bufsize - 1;
-			block++;
-			brelse(bh);
-			bh = NULL;
-			if (offset) {
-				bh = sb_bread(inode->i_sb, block);
-				if (!bh)
-					goto out_noread;
-				memcpy((void *)tmpde+slop, bh->b_data, offset);
-			}
-			de = tmpde;
-		}
-
 		inode->i_size += isonum_733(de->size);
 		if (i == 1) {
 			ei->i_next_section_block = block_saved;
@@ -1249,17 +1237,11 @@ static int isofs_read_level3_size(struct inode *inode)
 			goto out_toomany;
 	} while (more_entries);
 out:
-	kfree(tmpde);
 	brelse(bh);
 	return 0;
 
-out_nomem:
-	brelse(bh);
-	return -ENOMEM;
-
 out_noread:
 	printk(KERN_INFO "ISOFS: unable to read i-node block %lu\n", block);
-	kfree(tmpde);
 	return -EIO;
 
 out_toomany:
-- 
2.53.0

