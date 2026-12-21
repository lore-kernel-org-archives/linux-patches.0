Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874381;
	b=aOwfqqhv43DcDU7MlYBKu880LyjvXJWT7Mt8gN5gR88l3Xy+FTBGePuLAdzPACFTUJaE
	 Oy7IC9/42FID9+K+A72OxpqcX9cmnx2mYH0HgSEf/1gsAzKl+NjRxz853nZDFY2y4v3Ca
	 jbStJ7YY7BBcIgDuuST31E2hbaEPeSSlqTuH6hIwHRR2GFoNEXC4RSoJrobVpDJf+owKf
	 ZRP+sweqMIRJKzTlndrfMTu7I3i9c/GEC2d86AWLpF/Ohetw6JfFYpIcz47dpkWBLVSZw
	 M3uCAPjtZXNQYwDxmZhuNubGIBYBSkBL0A5xuv+9pQC+EkgHXuldw8C6/7ZgbvfxQog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874381;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=l+2SQgqEbx/qVIUQC8NBWIRORSjpVEKZehLPlv/Eykk=;
	b=paxFxuMywP5dejx0KnSVbXjkXRsk33qKpFJQyCOKyWUW9GKHMcucUrTUerh1ihX6DU3D
	 sGrc3SxRTuGXNem2Q/wglxkw5GzWW3nPI+n4uEv9pJTDHnS/ScusPQzY/MR1hOFAPV0dA
	 JuesX7d1L49PFtVUm3qA4NixiaWvyI/NFreNXdsmfm/FIw9FIr/KCPRGJNeKAgrDqw1xz
	 r2eV95z2aEmD9OIdzTlutTc0lJWD42VeIn7o2DqmATIQTU4tcUIHDmleupMdQxihaCaKL
	 mJeVkXmigxTWbRp7jHKAiV4CHCn0+vVhzM2XEP+0cCFtvsZBxFLu5CCxt+DJXT+06qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jz+xq1Re;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59EB609DF99;
	Mon, 21 Dec 2026 17:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jz+xq1Re
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A9BC1F000DA;
	Mon, 21 Dec 2026 17:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874381;
	bh=l+2SQgqEbx/qVIUQC8NBWIRORSjpVEKZehLPlv/Eykk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jz+xq1ReMQwlKgcIjMhlQ+7+wraA9fzJ3v4dkmJ298O7CzQuZY2E3p2PtzaL1al7L
	 L6cgnuAeEOUVQzihTz2t4enovw+hPPw5j5gt/+HP/nJHuvAoWZreJRWXk8rW0UvJVW
	 nkR2X7zpMaCpBtnnDv944+mC7zglURj6icxtVKYnznJgBQkCcykx8p4z0VDI6VuJkr
	 jgCa7byzKT4GhdZBlczBtWe2JRyaXBC67RQgW3qG4MArqCS9Pc4VXlRqpdAixX55kQ
	 /KCegGtndgdhzNiED8D+dCV5lPmc5eVXH48WN3WvLdT0CtjsxC0nPvGeNayxJmHWRq
	 Tjeh7icWWfUOA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Matthias Goergens <matthias.goergens@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] isofs: report the Joliet name length in statfs
Date: Mon, 21 Dec 2026 11:59:06 -0500
Message-ID: <20261221171316.1184659-631-sashal@kernel.org>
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

[ Upstream commit 1885d252b3a944997701db0a4df89761741ed43f ]

isofs_statfs() reports NAME_MAX as the longest name, but a Joliet name
can now be up to JOLIET_NAME_MAX bytes long.  glibc answers
pathconf(_PC_NAME_MAX) from f_namelen, so a program sizing a buffer from
it should get room for every name readdir returns.  vfat has reported
255 times NLS_MAX_CHARSET_SIZE, 1530, since commit f68e542f3478 ("fat:
Fix statfs->f_namelen"), which followed a report of readdir_r()
overflowing a buffer sized that way, and exfat reports the same.
Windows reports a maximum component length of 110 for CDFS.

Report JOLIET_NAME_MAX on Joliet mounts.  Rock Ridge and plain ISO 9660
mounts keep NAME_MAX.

Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>
Link: https://patch.msgid.link/20260926042916.3277409-3-matthias.goergens@gmail.com
Signed-off-by: Jan Kara <jack@suse.cz>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend YES for this tree (v7.3.6). The commit is patch 2/4 of a
series whose patch 1/4 is already here, and this patch matches statfs to
what readdir now returns.

## Phase 1: Commit message

- **1.1 Subject:** `isofs:`, verb "report". It makes statfs report the
  right longest-name limit on Joliet mounts.
- **1.2 Tags:**
  - Author's SoB (Matthias Goergens) and the maintainer's SoB (Jan
    Kara).
  - Link to patch.msgid 20260926042916.3277409-3.
  - No Fixes:, Reported-by:, Tested-by: or Cc: stable.
- **1.3 Body:** `isofs_statfs()` hardcodes `NAME_MAX` (255). Joliet
  names "can now be" up to `JOLIET_NAME_MAX` bytes. "Now" refers to
  patch 1/4. glibc answers `pathconf(_PC_NAME_MAX)` from `f_namelen`, so
  a program that sizes a buffer from it gets less room than the names
  readdir returns. The precedent is vfat's f68e542f3478 ("fat: Fix
  statfs->f_namelen", v3.0), written after a readdir_r() buffer overflow
  report.
- **1.4 Hidden fix?** Yes. It is a correctness fix for a limit userspace
  can see. It matters because of a change already in this tree (see
  Phase 3).

## Phase 2: Diff

- **2.1:** `fs/isofs/inode.c`, +2/−1, in `isofs_statfs()` only. A
  surgical one-line change.
- **2.2:** Before, `f_namelen` was always 255. After, it is
  `JOLIET_NAME_MAX` when `s_joliet_level` is set, and 255 for Rock Ridge
  or plain ISO 9660.
- **2.3:** A logic fix: the reported limit no longer understates the
  real maximum name length.
- **2.4:** Obviously correct. `JOLIET_NAME_MAX` is `(255 - sizeof(struct
  iso_directory_record)) / 2 * 3`. The struct is 33 bytes packed with a
  flexible `name[]`, so that is 111 × 3 = 333. `s_joliet_level` is only
  non-zero when Joliet names are actually in use, because `fill_super`
  clears `joliet_level` when Rock Ridge wins. Regression risk is
  negligible: one statfs field goes from 255 to 333 on Joliet mounts,
  which is still below vfat/exfat's 1530.

## Phase 3: Git history

- **3.1 Blame:** `f_namelen = NAME_MAX` dates from 1da177e4c3f4
  (v2.6.12).
- **3.2 Fixes:** none on this patch. Patch 1/4, b8253bcf92d63, has
  `Fixes: 1da177e4c3f4` and **is already in this tree as f4ec089b0508c**
  ("isofs: return long Joliet names whole", `[ Upstream commit
  b8253bcf92d6... ]`). That backport lets readdir/lookup in 7.3.6 return
  Joliet names up to 333 bytes, but statfs still says 255. This tree is
  in exactly the state this patch exists to fix.
- **3.3 Series:** b8253bcf92d63 (1/4, in tree), 1885d252b3a94 (2/4, this
  candidate), 9f3d3b4b53001 (3/4) and e646566b4ad53 (4/4). 3/4 and 4/4
  are not in the tree. They are buffer-size plumbing and shrinking, and
  this patch does not depend on them.
- **3.4 Author:** Matthias Goergens has recent isofs fixes in this tree.
  The patch was applied by Jan Kara, the isofs maintainer.
- **3.5 Dependencies:** it needs only `JOLIET_NAME_MAX`, which patch 1
  added (`fs/isofs/isofs.h:129`, not under any `#ifdef`). `git apply
  --check` succeeds.

## Phase 4: Mailing list

- **4.1:** `b4 dig` found `[PATCH v2 2/4]` in the series "isofs: bound
  the name conversion and return long Joliet names whole". v2 is the
  applied version, and v1 was reworked after the maintainer's review.
  - The cover letter ties 2/4 directly to 1/4: "1/4 returns them whole …
    and 2/4 reports the longer limit in statfs." It also says the
    alternative design (cut names at `NAME_MAX`) would drop 2/4. So 2/4
    belongs to 1/4's design.
  - Testing (from the cover letter, not re-run here): KASAN/UBSAN qemu
    runs on 19 images and several iocharsets, plus userspace checks (ls,
    cp, tar, rsync, readdir_r, inotify).
- **4.2:** Jan Kara replied: "The patches look good and I've added them
  to my tree." No objections or NAKs.
- **4.3:** No separate bug report. The motivation is long names written
  by PowerISO and UltraISO.
- **4.4:** 3/4 and 4/4 are independent cleanups that are not needed
  here.
- **4.5:** UNVERIFIED. Both `lei` searches of the stable list timed out.

## Phase 5: Code semantics

- `isofs_statfs()` is the `->statfs` op, reached from
  `statfs(2)`/`fstatfs(2)` and from glibc `pathconf`/`fpathconf`, by any
  user on a mounted ISO.
- A similar limit is reported by vfat (1530, f68e542f3478) and, per the
  commit message, by exfat.

## Phase 6: This tree

- **6.1:** v7.3.6. The old `f_namelen` line is at
  `fs/isofs/inode.c:1015`. The long-name behaviour from patch 1 is
  present.
- **6.2:** Applies cleanly.
- **6.3:** No other fix for this is in the tree.

## Phase 7: Subsystem

The fs/isofs filesystem, IMPORTANT tier: optical media and ISO images.
It is actively maintained, with many fixes in 7.2/7.3.

## Phase 8: Impact and risk

- **8.1 Who:** users of Joliet-mounted ISOs (Windows-made images, often
  with CJK, Thai or Indic names).
- **8.2 Trigger:** a Joliet name over 255 bytes, which PowerISO and
  UltraISO write by default, combined with a program that sizes a buffer
  from `pathconf(_PC_NAME_MAX)` or `statfs`. An unprivileged user can do
  this with an image they mount or are given.
- **8.3 Severity:** MEDIUM. statfs understates the limit for names that
  the backported patch 1 now returns, so a program that sizes buffers
  from `pathconf` may truncate a name or overflow its own buffer. That
  is the same class as the vfat readdir_r report.
- **8.4 Benefit vs risk:** the benefit is moderate, because it makes the
  7.3.y state consistent, matching mainline, where 1/4 and 2/4 arrived
  together in v7.4-rc1. The risk is very low: two lines that only change
  the reported number.

## Phase 9: Synthesis

**For:**
- Patch 1/4 is already in this tree, so stable currently ships long
  Joliet names without the matching statfs limit. Mainline never shipped
  that combination.
- One line, maintainer-applied, applies cleanly.
- Follows the long-standing vfat/exfat practice.

**Against:**
- No crash or corruption in the kernel itself. The impact is on
  userspace buffer sizing.
- It changes a userspace-visible value. Here that is a correction tied
  to behaviour already backported.

**Unresolved:** stable-list history (lei timed out).

**Stable rules checklist:**
1. Obviously correct: PASS.
2. Real bug: PASS, given that patch 1 is in this tree.
3. Important: PASS (moderate). It completes the patch 1 fix and closes a
   userspace buffer-sizing gap.
4. Small: PASS (+2/−1).
5. No new feature/API: PASS. It corrects an existing value.
6. Applies: PASS.

**Exception category:** none. This is a companion fix to an already-
backported commit.

## Verification

- [Phase 1] Parsed tags: author and maintainer SoB plus Link. No
  Reported-by, Fixes or Cc: stable.
- [Phase 2] Read the diff: one statfs line in `isofs_statfs()`. Computed
  `JOLIET_NAME_MAX` = (255−33)/2×3 = 333 from the struct in
  `include/uapi/linux/iso_fs.h`.
- [Phase 2] Read `isofs_fill_super()`: `joliet_level` is cleared when
  Rock Ridge is used, so `s_joliet_level` reflects Joliet naming.
- [Phase 3] `git blame`: `NAME_MAX` line from 1da177e4c3f4.
- [Phase 3] `git show f4ec089b0508c`: confirmed patch 1/4 (upstream
  b8253bcf92d6) is in v7.3.6 and defines `JOLIET_NAME_MAX`.
- [Phase 3] `git log master -- fs/isofs`: confirmed the series order 1/4
  to 4/4 in mainline. 3/4 and 4/4 are absent from this tree and not
  needed.
- [Phase 3] `git log -1 f68e542f3478`: vfat precedent exists (v3.0-rc1).
- [Phase 4] `b4 dig -a`: only v2 matched. Saved the thread mbox: cover
  letter links 2/4 to 1/4, Jan Kara applied all four with no objections.
- [Phase 6] `git describe`: v7.3.6. `git apply --check`: applies
  cleanly.
- UNVERIFIED: stable-list discussion (lei queries timed out).
- UNVERIFIED: the glibc `_PC_NAME_MAX`/`f_namelen` mapping and the exfat
  value. Both are taken from the commit message, not checked here.

**YES**

 fs/isofs/inode.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/isofs/inode.c b/fs/isofs/inode.c
index e884618c0c535..fa65d5dc348aa 100644
--- a/fs/isofs/inode.c
+++ b/fs/isofs/inode.c
@@ -1012,7 +1012,8 @@ static int isofs_statfs (struct dentry *dentry, struct kstatfs *buf)
 	buf->f_files = ISOFS_SB(sb)->s_ninodes;
 	buf->f_ffree = 0;
 	buf->f_fsid = u64_to_fsid(id);
-	buf->f_namelen = NAME_MAX;
+	buf->f_namelen = ISOFS_SB(sb)->s_joliet_level ?
+			 JOLIET_NAME_MAX : NAME_MAX;
 	return 0;
 }
 
-- 
2.53.0

