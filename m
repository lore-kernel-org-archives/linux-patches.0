Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874590;
	b=QSOeHNC2KUtWMDzIun6DOUfYG27bsEWzAdaLwWtv6We+NX2lFrAAX8wTXyNxfDADsWGH
	 O0oCbkVjrXJetH0ymJpkiAKeTMkFIIGxBifW7UTexpnFG7VdSI/wO/eI/gq95M0ZzmWVM
	 iURtPGu5zd6YFx2lriEF5kl7hoSCf0iKQacKGYVs377mr+b/g36GBnwPbVg0UmIsON7kf
	 BN4m8AtSwGVbeZ5zmEH//uE32thgmKSX1a2DJ9GhLCM5/GoRFXKCU2s3eT8z01c95Zshz
	 sT2eu/ZiWSvB5VUj0NlAWEY5Q8osSVacgGE+kzEmucGEVjuRhhi6+H1PwQHtiEMCbiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874590;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=VwlVTmQDbNL/KGs0ek7CmpTztxoL2Be2Jh8q1Z7zYTw=;
	b=c7U/wGjdBh4lodhZGTdKJnC8IgWDmjbfP/j8rub0gSI1JYzs1nT/5MTaBSeh0eJs/l7A
	 2GhGGZPl4r3olpF712zNBI+agwsrCwdVcRG96ezmm+S+Jhhzu2kcJ66CJR/jRjy2AZ/KE
	 n+5K30iwz+LgQPGVo1mQ7fOUE9ZJ2Z9rFB/ZiWNz+ug5kdAlRf+3x1v6qXa0JhOqfOoQf
	 Jc8ODTgfWZjd/btNTTKyIZarK/AVax5Q5kUn/hauqbvHKHNSjeHjsolVZo0NPifhUtlUN
	 h/KBM/NIdXW3whTl8VZgC5zlJA4joHqXiruI278fjaf6n5/89TYYu9dXGxfuXVMQ/Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoKyhOnJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E434612EB3A;
	Mon, 21 Dec 2026 17:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoKyhOnJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35AD51F000DB;
	Mon, 21 Dec 2026 17:36:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874590;
	bh=VwlVTmQDbNL/KGs0ek7CmpTztxoL2Be2Jh8q1Z7zYTw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RoKyhOnJairaoVAMT8d1fTP2aNozut4wdiJOs5EA90FzRbelv6o6jxWIo17MyqNX9
	 GOuV6w5/SelXMpnrTfoR/OjuAvP4OGxs2wmX7OlXpSDOzFyKtszyhd3v9KFBxT6oEf
	 4ewl3QUtm7YGG9YejPhM2hHBoKfJvI29OqgNJ3HX53yCnNc2IORGJsHEB1YuHV1JXp
	 aZZpN/DO+fNC/6Dq9McX7Xa+OoRIVX8xogY/SwwoDY1EMWkk52PCHwr7PkQxt4KrDj
	 egwpPrVCvB1kHjPyqMz3xP/o1MgVAN1GkHM5aHruU40SuObqXVsPmOsFZgiWbg1cBM
	 IP4oQerpJYQ3A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ksmbd: correct POSIX file metadata in responses
Date: Mon, 21 Dec 2026 12:01:07 -0500
Message-ID: <20261221171316.1184659-752-sashal@kernel.org>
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

From: Namjae Jeon <linkinjeon@kernel.org>

[ Upstream commit f44f9f5e9e5a6536f63a6d19e92ffb8030c37930 ]

POSIX responses omit special permission bits, and the create response
reports a file identifier as its reparse tag without encoding the file
type. Directory and file queries also report rdev as the filesystem
device identifier.

Report the POSIX mode and file type in create responses, include
special permission bits in all three response paths, and use the
special-file reparse tag consistently. Set the corresponding DOS
attribute in directory and file queries, report the filesystem device
identifier and initialize reserved fields.

Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# ksmbd: correct POSIX file metadata in responses (upstream
f44f9f5e9e5a6), checked against v7.3.6

**Recommendation: backport (YES).** The fix is small, applies cleanly to
this tree, and corrects wrong file metadata that ksmbd has sent to
POSIX-extension clients for years. The bug is not a crash or security
issue, and only clients that opt into POSIX extensions see it.

## What the bug is
When a client uses the SMB3.1.1 POSIX extensions, ksmbd describes each
file to it in three places: the POSIX create-context response, POSIX
directory listings, and POSIX file queries. In this tree all three are
wrong:

- **Special permission bits are dropped.** The mode is masked with
  `0777`, so setuid, setgid and sticky are never sent:
  - `fs/smb/server/oplock.c:2398`
  - `fs/smb/server/smb2pdu.c` (readdir path, ~line 6029)
  - `fs/smb/server/smb2pdu.c:7488`
- **The reparse tag in the create response is a file handle number.**
  `oplock.c:2397` writes `fp->volatile_id` into `reparse_tag`, and the
  mode in that response carries no file type.
- **DeviceId carries the wrong value.** Directory and file queries send
  `rdev` where the server's filesystem device id belongs.
- **Directory listings leave ReparseTag and the reparse-point attribute
  unset** for symlinks, device nodes, FIFOs and sockets.

The Linux SMB client decodes all twelve permission bits, including
setuid/setgid/sticky (`wire_perms_to_posix()` in
`fs/smb/client/inode.c`). So on a ksmbd share mounted with `-o posix`,
users see:
- `stat` and `ls -l` without setuid, setgid or sticky;
- setuid programs that don't run setuid;
- `cp -a`, `rsync -a` and `tar` copies from the share that silently lose
  those bits.

The garbage reparse tag affects only clients that read the create
context. The Linux client just logs it.

## Phase 1: commit message
- **1.1** Subsystem `ksmbd` (fs/smb/server). Verb "correct": a protocol-
  correctness fix to reported metadata.
- **1.2** Tags: only `Signed-off-by: Namjae Jeon`, the ksmbd maintainer.
  No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Link: or Cc:
  stable.
- **1.3** The body lists four defects: missing special bits, file id
  used as reparse tag, no file type in the create mode, rdev reported as
  device id. No crash or user report is described.
- **1.4** This is an explicit bug fix, not a disguised one.

## Phase 2: the diff
- **2.1** 3 files, +37/−7:
  - `oplock.c`, `create_posix_rsp_buf()`: +21/−2
  - `smb2pdu.c`, `smb2_populate_readdir_entry()` POSIX case,
    `find_file_posix_info()`, and `smb2_get_reparse_tag_special_file()`
    (static → global)
  - `smb2pdu.h`: one prototype added
- **2.2** Per hunk:
  - **create context:** reparse tag goes from volatile_id to the real
    tag for the file type; mode goes from `&0777` to `&07777` plus file-
    type bits, using the same switch the other two paths already have.
  - **readdir:** `Zero=0`; DeviceId from rdev to dev; ReparseTag set;
    mode includes `07777`; the reparse-point attribute is set when there
    is a tag.
  - **file query:** mode includes `07777`; DeviceId from rdev to dev;
    `Zero=0`; ReparseTag set, with the reparse-point attribute when
    there is a tag.
- **2.3** Category: logic/correctness bug in wire-format field values.
- **2.4** Each change can be checked by reading it. It reuses existing
  helpers and the existing file-type encoding. It adds no locking,
  allocation or error paths. Risk is small but real: on-the-wire values
  change, and the Linux client now gets the reparse-point attribute in
  POSIX readdir entries for special files. I traced that path in
  `cifs_prime_dcache()` / `reparse_inode_match()`: at worst it causes an
  extra revalidation, not wrong data.

## Phase 3: history
- **3.1** `git blame` in this tree:
  - reparse tag = volatile_id: `e2f34481b24db2`, the original 2021 cifsd
    import
  - create-response `&0777`: `f6c2b201da7588` (2022)
  - `find_file_posix_info` `&0777` and `rdev`: `5614c8c487f6af` (2024)

  All of this code is in v7.3.6.
- **3.2** No Fixes: tag to follow.
- **3.3** The commit is patch 18 of a 22-patch series ("validate POSIX
  negotiate contexts", "use requested mode in POSIX creates", "support
  SMB2 quota query…", and others). None of the other POSIX patches from
  the series that I checked by subject is in v7.3.6. The patch does not
  depend on them: it applies alone.
- **3.4** The author is the ksmbd maintainer.
- **3.5** It needs nothing beyond what is in the tree. `POSIX_TYPE_*`,
  `POSIX_FILETYPE_SHIFT` (`smb2pdu.h:457/464`) and
  `FILE_ATTRIBUTE_REPARSE_POINT_LE` already exist here.

## Phase 4: mailing list
- **4.1** `b4 dig` failed ("Server returned an error"). `lei` found the
  submission: `[PATCH 18/22] ksmbd: correct POSIX file metadata in
  responses`, posted 2026-10-17 to linux-cifs, Message-Id
  `<20261017010344.11478-18-linkinjeon@kernel.org>`. There was only one
  revision.
- **4.2** Cc included Sergey Senozhatsky, Tom Talpey and others.
- **4.3** There is no bug report.
- **4.4** The thread has 22 messages, exactly the patches. No review
  replies, no NAKs, no stable nomination.
- **4.5** I couldn't search the stable list: the query timed out
  (UNVERIFIED).

## Phase 5: code impact
- **5.1** Functions touched: `create_posix_rsp_buf()`,
  `smb2_populate_readdir_entry()` (POSIX case),
  `find_file_posix_info()`, `smb2_get_reparse_tag_special_file()`.
- **5.2 / 5.4** The paths are SMB2 CREATE with a POSIX context,
  QUERY_DIRECTORY with POSIX info, and QUERY_INFO for POSIX file info.
  All are reachable by any authenticated client that negotiates POSIX
  extensions. ksmbd accepts POSIX extensions whenever the client asks
  (`smb2pdu.c:1931`). The Linux client asks only with `-o posix`/`unix`;
  `linux_ext` defaults to 0.
- **5.3** Linux client side:
  - readdir and query-info decode the full mode;
  - `cifs_posix_to_fattr()` reads ReparseTag only when the reparse-point
    attribute is set;
  - DeviceId is ignored ("overridden on network mount");
  - the create-context mode and reparse tag are only logged.
- **5.5** The other two paths already encoded the file type; this brings
  the create response in line.

## Phase 6: this tree (v7.3.6)
- **6.1** All the buggy code is present.
- **6.2** `git format-patch -1 f44f9f5e9e5a6 | git apply --check`
  passes: every hunk applies, only with line offsets.
- **6.3** No related fix is already here. Mainline has no follow-up
  carrying `Fixes: f44f9f5e9e5a` up to v7.4-rc5.

## Phase 7: subsystem
- **7.1** ksmbd, the in-kernel SMB server. Importance: IMPORTANT, but
  this path matters only to POSIX-extension users.
- **7.2** Very active subsystem; ksmbd fixes routinely go to stable.

## Phase 8: impact and risk
- **8.1** Affected: ksmbd servers with clients that use SMB3.1.1 POSIX
  extensions, which is the main Linux-to-Linux sharing setup.
- **8.2** Triggers on every stat or listing of a file with
  setuid/setgid/sticky, and on every special file. It is deterministic,
  not a race.
- **8.3** Failure mode: wrong POSIX metadata. Special bits are invisible
  and lost by copy tools, and setuid doesn't take effect on exec.
  Severity MEDIUM: no crash, no corruption of on-disk data.
- **8.4** Benefit: medium. Risk: low; 37 lines that set values only.

## Phase 9: decision
- **9.1** For: a long-standing, reproducible-by-reading metadata bug;
  small; written by the maintainer; applies cleanly; no follow-up fixes.
  Against: no crash or security impact; POSIX extensions are opt-in;
  part of a large series with no review replies and no stable tag.
- **9.2** Stable rules:
  1. Obviously correct: PASS. It is in mainline since v7.4-rc1; I didn't
     build it here.
  2. Real bug: PASS, verified against the client decoder.
  3. Important: PASS, borderline. It is metadata fidelity, not a crash.
  4. Small: PASS, +37/−7.
  5. No new features: PASS. Exporting the helper is internal only.
  6. Applies: PASS.
- **9.3** It doesn't fall into an automatic exception category.
- **9.4** It meets the stable rules, and I don't see a net-negative way
  it could regress users. I'd take it.

## Verification
- [Phase 1] Read the full commit (`git show f44f9f5e9e5a6`). Only an
  Author SoB; no other tags.
- [Phase 2] Read the local `create_posix_rsp_buf()`
  (`oplock.c:2360-2410`), the readdir POSIX case and
  `find_file_posix_info()` (`smb2pdu.c:7446-7524`). Confirmed `&0777`,
  `volatile_id` and `rdev` are all present.
- [Phase 2] Response buffers are allocated zeroed (`ksmbd_work.c:210`,
  `smb2pdu.c:1012`). So the unset `Zero`/`ReparseTag` fields were not a
  kernel memory leak; initializing them is defensive.
- [Phase 3] `git blame`: `e2f34481b24db2` (2021), `f6c2b201da7588`
  (2022), `5614c8c487f6af` (2024).
- [Phase 3] The commit first appears in v7.4-rc1. Five of its POSIX
  series siblings, checked by subject, are not in v7.3.6.
- [Phase 3] No mainline commit carries `Fixes: f44f9f5e9e5a` up to
  origin/master (v7.4-rc5).
- [Phase 4] `b4 dig -c`: lore server error, no match. `lei` found the
  22-patch series; it has no replies.
- [Phase 5] Linux client: `wire_perms_to_posix()` decodes
  `POSIX_STICKY`, `SET_GID` and `SET_UID`. `cifs_posix_to_fattr()` reads
  ReparseTag only with the reparse-point attribute set.
  `smb311_posix_info_to_fattr()` ignores DeviceId. `parse_posix_ctxt()`
  only logs `reparse_tag` and `mode`.
- [Phase 5] ksmbd sets `posix_ext_supported` whenever the client sends
  the POSIX negotiate context. The Linux client's `linux_ext` is set
  only by the posix/unix mount options.
- [Phase 6] `git describe`: v7.3.6. `git apply --check`: all hunks
  apply.
- UNVERIFIED: stable-list discussion (lei query timed out).
- UNVERIFIED: how non-Linux POSIX clients (such as Samba's client
  library) handle the old garbage create-context reparse tag.
- UNVERIFIED: I didn't compile it in this tree.

**YES**

 fs/smb/server/oplock.c  | 23 +++++++++++++++++++++--
 fs/smb/server/smb2pdu.c | 19 ++++++++++++++-----
 fs/smb/server/smb2pdu.h |  2 ++
 3 files changed, 37 insertions(+), 7 deletions(-)

diff --git a/fs/smb/server/oplock.c b/fs/smb/server/oplock.c
index 96b36b8329a66..26ce77de7aff8 100644
--- a/fs/smb/server/oplock.c
+++ b/fs/smb/server/oplock.c
@@ -2394,8 +2394,27 @@ void create_posix_rsp_buf(char *cc, struct ksmbd_file *fp)
 	buf->Name[15] = 0x7C;
 
 	buf->nlink = cpu_to_le32(inode->i_nlink);
-	buf->reparse_tag = cpu_to_le32(fp->volatile_id);
-	buf->mode = cpu_to_le32(inode->i_mode & 0777);
+	buf->reparse_tag = smb2_get_reparse_tag_special_file(inode->i_mode);
+	buf->mode = cpu_to_le32(inode->i_mode & 07777);
+	switch (inode->i_mode & S_IFMT) {
+	case S_IFDIR:
+		buf->mode |= cpu_to_le32(POSIX_TYPE_DIR << POSIX_FILETYPE_SHIFT);
+		break;
+	case S_IFLNK:
+		buf->mode |= cpu_to_le32(POSIX_TYPE_SYMLINK << POSIX_FILETYPE_SHIFT);
+		break;
+	case S_IFCHR:
+		buf->mode |= cpu_to_le32(POSIX_TYPE_CHARDEV << POSIX_FILETYPE_SHIFT);
+		break;
+	case S_IFBLK:
+		buf->mode |= cpu_to_le32(POSIX_TYPE_BLKDEV << POSIX_FILETYPE_SHIFT);
+		break;
+	case S_IFIFO:
+		buf->mode |= cpu_to_le32(POSIX_TYPE_FIFO << POSIX_FILETYPE_SHIFT);
+		break;
+	case S_IFSOCK:
+		buf->mode |= cpu_to_le32(POSIX_TYPE_SOCKET << POSIX_FILETYPE_SHIFT);
+	}
 	/*
 	 * SidBuffer(44) contain two sids(Domain sid(28), UNIX group sid(16)).
 	 * Domain sid(28) = revision(1) + num_subauth(1) + authority(6) +
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 5c71093971fda..0d433c5c25fcb 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1379,7 +1379,7 @@ void smb2_send_interim_resp(struct ksmbd_work *work, __le32 status)
 	ksmbd_free_work_struct(in_work);
 }
 
-static __le32 smb2_get_reparse_tag_special_file(umode_t mode)
+__le32 smb2_get_reparse_tag_special_file(umode_t mode)
 {
 	if (S_ISDIR(mode) || S_ISREG(mode))
 		return 0;
@@ -6068,6 +6068,7 @@ static int smb2_populate_readdir_entry(struct ksmbd_conn *conn, int info_level,
 
 		posix_info = (struct smb2_posix_info *)kstat;
 		posix_info->Ignored = 0;
+		posix_info->Zero = 0;
 		posix_info->CreationTime = cpu_to_le64(ksmbd_kstat->create_time);
 		time = ksmbd_UnixTimeToNT(ksmbd_kstat->kstat->ctime);
 		posix_info->ChangeTime = cpu_to_le64(time);
@@ -6077,9 +6078,11 @@ static int smb2_populate_readdir_entry(struct ksmbd_conn *conn, int info_level,
 		posix_info->LastWriteTime = cpu_to_le64(time);
 		posix_info->EndOfFile = cpu_to_le64(ksmbd_kstat->kstat->size);
 		posix_info->AllocationSize = cpu_to_le64(ksmbd_kstat->kstat->blocks << 9);
-		posix_info->DeviceId = cpu_to_le32(ksmbd_kstat->kstat->rdev);
+		posix_info->DeviceId = cpu_to_le32(ksmbd_kstat->kstat->dev);
 		posix_info->HardLinks = cpu_to_le32(ksmbd_kstat->kstat->nlink);
-		posix_info->Mode = cpu_to_le32(ksmbd_kstat->kstat->mode & 0777);
+		posix_info->ReparseTag =
+			smb2_get_reparse_tag_special_file(ksmbd_kstat->kstat->mode);
+		posix_info->Mode = cpu_to_le32(ksmbd_kstat->kstat->mode & 07777);
 		switch (ksmbd_kstat->kstat->mode & S_IFMT) {
 		case S_IFDIR:
 			posix_info->Mode |= cpu_to_le32(POSIX_TYPE_DIR << POSIX_FILETYPE_SHIFT);
@@ -6104,6 +6107,8 @@ static int smb2_populate_readdir_entry(struct ksmbd_conn *conn, int info_level,
 		posix_info->DosAttributes =
 			S_ISDIR(ksmbd_kstat->kstat->mode) ?
 				FILE_ATTRIBUTE_DIRECTORY_LE : FILE_ATTRIBUTE_ARCHIVE_LE;
+		if (posix_info->ReparseTag)
+			posix_info->DosAttributes |= FILE_ATTRIBUTE_REPARSE_POINT_LE;
 		if (d_info->hide_dot_file && d_info->name[0] == '.')
 			posix_info->DosAttributes |= FILE_ATTRIBUTE_HIDDEN_LE;
 		/*
@@ -7536,7 +7541,7 @@ static int find_file_posix_info(struct smb2_query_info_rsp *rsp,
 		file_info->AllocationSize = cpu_to_le64((u64)seof);
 	}
 	file_info->HardLinks = cpu_to_le32(stat.nlink);
-	file_info->Mode = cpu_to_le32(stat.mode & 0777);
+	file_info->Mode = cpu_to_le32(stat.mode & 07777);
 	switch (stat.mode & S_IFMT) {
 	case S_IFDIR:
 		file_info->Mode |= cpu_to_le32(POSIX_TYPE_DIR << POSIX_FILETYPE_SHIFT);
@@ -7557,7 +7562,11 @@ static int find_file_posix_info(struct smb2_query_info_rsp *rsp,
 		file_info->Mode |= cpu_to_le32(POSIX_TYPE_SOCKET << POSIX_FILETYPE_SHIFT);
 	}
 
-	file_info->DeviceId = cpu_to_le32(stat.rdev);
+	file_info->DeviceId = cpu_to_le32(stat.dev);
+	file_info->Zero = 0;
+	file_info->ReparseTag = smb2_get_reparse_tag_special_file(stat.mode);
+	if (file_info->ReparseTag)
+		file_info->DosAttributes |= FILE_ATTRIBUTE_REPARSE_POINT_LE;
 
 	/*
 	 * Sids(32) contain two sids(Domain sid(16), UNIX group sid(16)).
diff --git a/fs/smb/server/smb2pdu.h b/fs/smb/server/smb2pdu.h
index 38270130d1444..6102c01f3eb6b 100644
--- a/fs/smb/server/smb2pdu.h
+++ b/fs/smb/server/smb2pdu.h
@@ -169,6 +169,8 @@ struct create_posix_rsp {
 	u8 SidBuffer[44];
 } __packed;
 
+__le32 smb2_get_reparse_tag_special_file(umode_t mode);
+
 #define SMB2_0_IOCTL_IS_FSCTL 0x00000001
 
 struct sockaddr_storage_rsp {
-- 
2.53.0

