Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875051;
	b=tv0lUwTVk7egNfX4nKgAgs+0lZmmJ9+S4H15HT8KwqALlU2pc1w1edDNY8nxnQn3tI9/
	 B9TuGRQJE3UCebAiJM10ydP7mx59DiJrs5w+KAu01fufW4xJ4FwP85ecezgoXMsbTYw2Y
	 +1dQQ8qb61Uc+xPPoI30WwkLUYhMdvuDNn6PDcrOaU2nQT72n6sCvEG74pjU0apIWi4nb
	 P8vs1Y6wHibslKzc6eCv8ysQDHtEiQU8OnJL0Qpbz/aTAwbFoFQb7R1eWIRZOFuCZcznQ
	 MC6jmj0QDI87G3SRRG4j5IG39zrWNTwh7boaz423B4iR6n4O/EdB65FoS+cNEVPcrVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875051;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=cq70QVwfigKYuJbfYfmWkQWpS0ZNbg+8hYhnuPGKyRk=;
	b=XpPPVdwtty2GF/ikMkRyNoXtgN1MpybktC1juGgN65T5vDN0SKMT5q4efsGi5gEfxajv
	 3Cv8bBphQdFU1IQX78xGt/BGXPq31D/BILkhzJiEFC+GM6FVbv5i96XiM+sMqDTLl1cYg
	 CdZd2Kq0/Sqb6yVX45QOsBoqwp/YPvAQ1JdQDcejXQqJjKEoyOm7sf85EXggTUbAL/3Nn
	 3aI4ep1o8Y/Dv2Eh6L42E1aW/szsXxOxXJilXfq5iOClHgVccYsID/LBjcmWbVMKG8kuT
	 p0oZ1g/MtD4DsBoXN2QYHvWv0mluoJWmm15q0NCleAJ/CBoXmT1QxIG5aC57BWOwMdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3SZO0iy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D151560C9C6D;
	Mon, 21 Dec 2026 17:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3SZO0iy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 959A51F000DE;
	Mon, 21 Dec 2026 17:44:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875051;
	bh=cq70QVwfigKYuJbfYfmWkQWpS0ZNbg+8hYhnuPGKyRk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D3SZO0iyEwMN0CiWLVjL+SRuMc83JMlF0TnbGP20IY0O2VBgxSDB/48/lWqaZ5SNH
	 E3xWWSQSrZ5aJBk5aEzvPZKgAQJgV0dv7daBEWEXaVInxwUjcg65JMG+c+QAxMeWaS
	 dZWJjxEmHdG3exAAsxBuC4+d/5bJKQjlcv5owutvjCqTC5Gy1VgYmX1aDkIdao+64U
	 jm81rNeiRtE5DQHZl6f0/asjQg9oI22DLh1KTup3WR5M9/dvY21B0ac1qcfbk8Zrug
	 eVr+ngbmKEebkFVqOO1k0a5UCrbghBNy+TLRLRrEZSNhNwyvt8LWGpzCEmx6Gip1p4
	 pWcgWbh/TUiWQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] smb/server: support compound fid in notify requests
Date: Mon, 21 Dec 2026 12:05:28 -0500
Message-ID: <20261221171316.1184659-1013-sashal@kernel.org>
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

From: ChenXiaoSong <chenxiaosong@kylinos.cn>

[ Upstream commit 6a382d59995175136639bf502fd53050e45d5400 ]

A Windows client can send a compound request containing:

  Create Request, File: <share>; Notify Request

The Notify Request uses FFFF...FFFF as the compound FID.

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Analysis: 6a382d599951 "smb/server: support compound fid in notify
requests" for 7.3.y

**Recommendation: backport (YES).** The commit removes a wrong special
case that 152036e875e8 added in v7.3-rc1. That code is in this v7.3.6
tree. It mishandles the normal way Windows clients ask for change
notifications, and the person who wrote it later said on the list that
it was a mistake. The patch only deletes code and applies cleanly here.

## Phase 1: Commit message
- **1.1** Subsystem `smb/server` (ksmbd). The verb is "support", but the
  change removes code that intercepts all-ones (FFFF) FileIds. Record:
  ksmbd; "support"; honor the compound FileId in CHANGE_NOTIFY.
- **1.2** Tags: only author and maintainer sign-offs (ChenXiaoSong,
  Namjae Jeon). There is no Fixes:, Reported-by:, Link: or Cc: stable.
  The patch is 1/3 of the series "ksmbd: refactor smb2_notify() to a
  blocking wait".
- **1.3** Windows sends the related compound `CREATE <share>;
  CHANGE_NOTIFY`, and the Notify carries FFFF...FFFF, meaning "use the
  FileId the Create just produced". The message does not describe a
  symptom.
- **1.4** Record: this is a hidden fix. The removed block treats every
  FFFF Notify as a "macOS share-root sentinel" and completes it at once
  with STATUS_NOTIFY_CLEANUP, even when FFFF stands for the handle the
  Create just opened.

## Phase 2: The diff
- **2.1** One file, `fs/smb/server/smb2pdu.c`: 41 lines removed, none
  added, all in `smb2_notify()`.
- **2.2** Before: any Notify with FFFF in both FileId fields got
  STATUS_PENDING and then an immediate STATUS_NOTIFY_CLEANUP, and was
  never attached to a handle. After: it goes through
  `ksmbd_lookup_fd_slow()`, which maps FFFF to `work->compound_fid`. A
  compound Notify is then parked on the Create's handle like any other
  watch. A standalone FFFF Notify now gets STATUS_FILE_CLOSED.
- **2.3** Record: logic/protocol correctness. A spurious special case
  cut off the MS-SMB2 related-operation FileId inheritance.
- **2.4** Record: the remaining path is the generic one this tree
  already uses for every normal Notify. `in_work` and `in_hdr` are still
  used further down, so no variable becomes unused. Regression risk is
  very low.

## Phase 3: Git history
- **3.1** Blame: the block comes from 152036e875e8 ("ksmbd: defer
  CHANGE_NOTIFY completion instead of STATUS_NOT_IMPLEMENTED"), which is
  in v7.3-rc1 and not in v7.2. Line 12417 was later touched by
  2a0e037648da (encrypted interim responses). Record: introduced in
  v7.3-rc1 and present in this tree.
- **3.2** No Fixes: tag. The effective target is 152036e875e8, which is
  in this tree.
- **3.3** Upstream the series is 6a382d599951 → fe16b8f4ce34 (blocking-
  wait refactor) → 74e609fed57f. This patch stands alone: it needs
  nothing from the refactor. Related prerequisites are already here:
  477cb2b01949e (FileId inheritance for related requests, with
  CHANGE_NOTIFY in `smb2_get_file_ids`) and
  `smb2_send_interim_compound_prefix()`.
- **3.4** ChenXiaoSong is actively working on ksmbd change notification
  and Windows compound handling. Namjae Jeon, the ksmbd maintainer,
  applied it.
- **3.5** Record: no missing dependencies.

## Phase 4: Mailing list
- **4.1** `b4 dig` shows revisions v3 (2026-08-08), v4 (2026-08-09) and
  v5 (2026-08-25). The v5 thread is at patch.msgid.link/20260825135108.7
  16663-2-chenxiaosong@chenxiaosong.com. The key exchange is in the
  earlier v2 thread of Gael's blocking-wait patch:
  - 2026-07-25, ChenXiaoSong: "When Windows is used as the client, this
    check must be removed because Windows sends a compound request:
    CREATE dir; CHANGE_NOTIFY, fid = compound fid."
  - 2026-07-26, ChenXiaoSong tested a macOS client: "this check is not
    needed either."
  - 2026-07-26, Gael Blivet, who wrote the sentinel: "I also confirmed
    after testing that it is not needed. The initial analysis was based
    on packet capture and I mistook it as a macOS requirement."
- **4.2** Recipients were Namjae Jeon, Tom Talpey, Sergey Senozhatsky
  and linux-cifs. Namjae applied the series.
- **4.3** No bug report link. ChenXiaoSong's earlier compound-prefix
  series says Windows Explorer can stall when this Create+Notify
  compound is mishandled.
- **4.4** The smbtorture failures Namjae reported on v4 (session expire
  tests) were traced to patch 2/3's signing path, not this patch.
- **4.5** No stable-specific discussion found.

## Phase 5: Code semantics
- **5.1** Modified function: `smb2_notify()`.
- **5.2** It is called through `smb2ops.c:231` for every SMB2
  CHANGE_NOTIFY, so any authenticated client can reach it.
- **5.3** Callees involved: `ksmbd_lookup_fd_slow()` (`vfs_cache.c:954`,
  maps FFFF to `compound_fid`), `setup_async_work`,
  `smb2_send_interim_resp` and the deferred `notify_pendings` path.
- **5.4** Record: Windows Explorer watching a share sends this compound
  in normal use.
- **5.5** `init_chained_smb2_rsp()` sets `compound_fid` from a
  successful CREATE response, so the generic lookup resolves the
  compound case correctly.

## Phase 6: This tree
- **6.1** The tree is v7.3.6, and the sentinel block is at
  `fs/smb/server/smb2pdu.c:12383-12421`.
- **6.2** `git apply --check` succeeds, hunk 1 at offset 446.
- **6.3** No equivalent fix is already here. This tree has the companion
  compound fixes (prefix send, FileId inheritance), and 73 ksmbd commits
  have landed since v7.3.

## Phase 7: Subsystem
- **7.1** ksmbd, the in-kernel SMB server. Record: IMPORTANT for anyone
  serving Windows or macOS clients.
- **7.2** Very active; 7.3.y tracks ksmbd fixes closely.

## Phase 8: Impact and risk
- **8.1** Affected: ksmbd users with Windows clients.
- **8.2** Triggered by the standard Windows Create+Notify compound when
  a client watches a directory.
- **8.3** The watch is completed with STATUS_NOTIFY_CLEANUP while its
  handle is still open, which is wrong protocol behavior. The in-tree
  comment says early completion makes macOS Finder re-enumerate the
  directory forever. A similar loop or stall on Windows is plausible but
  I could not verify it. Severity: MEDIUM interop bug, a regression from
  v7.3-rc1.
- **8.4** Benefit is moderate. Risk is very low: a pure removal that
  falls back to an existing, already-used path. The one behavior change,
  a standalone FFFF Notify now getting STATUS_FILE_CLOSED, was checked
  against macOS by both developers.

## Phase 9: Synthesis
- **For:**
  - Fixes behavior added in v7.3-rc1 that is present in this tree.
  - The removed code's own author said it was based on a misread packet
    capture.
  - Deletion only, with the fallback path already in use.
  - Applies cleanly and needs no other commits.
- **Against:**
  - The commit message gives no concrete symptom.
  - It is part of a larger refactor series, though it does not depend on
    the rest of it.
- **Stable rules checklist:**
  1. Obviously correct and tested: PASS. Tested against Windows and
     macOS clients per the thread; the maintainer applied it.
  2. Fixes a real bug: PASS. Windows' related-compound Notify is wrongly
     completed at once.
  3. Important issue: PASS, but marginal. This is client interop, not a
     crash.
  4. Small and contained: PASS. 41 lines removed.
  5. No new features or APIs: PASS.
  6. Applies to this tree: PASS.
- **Exception category:** none applies.

## Verification
- [Phase 1] Read the full message of 6a382d599951 in fs-next: only two
  sign-offs.
- [Phase 2] Compared the diff with the local `smb2_notify()` (lines
  12362-12530). `in_work` and `in_hdr` are still used after the removal.
- [Phase 3] Blamed the block to 152036e875e8. It is an ancestor of v7.3
  but not v7.2 (describe: v7.3-rc1~77^2~94). The candidate describes as
  v7.4-rc1~91^2~86.
- [Phase 3] `git show 477cb2b01949e`: it adds `SMB2_CHANGE_NOTIFY` to
  the FileId-bearing commands and is in this tree.
- [Phase 3] No commit in fs-next after the candidate references
  6a382d599951 or 152036e875e8.
- [Phase 4] Ran `b4 dig -a` and `-m`, and fetched the v3, v4 and July
  threads with lei. The quotes from Gael and ChenXiaoSong above are
  taken from those mails.
- [Phase 5] `vfs_cache.c:954` maps FFFF to `compound_fid`.
  `ksmbd_work.c:56` sets it to KSMBD_NO_FID for standalone requests.
  `smb2pdu.c:584-587` sets it from the CREATE response.
- [Phase 6] `git describe` gives v7.3.6. `git apply --check` succeeds at
  offset 446.
- UNVERIFIED: what Windows clients actually do when the early
  NOTIFY_CLEANUP arrives (loop, stall or silent stop). The commit does
  not say.
- UNVERIFIED: not compile-tested here. The change is a pure removal and
  every remaining use of its variables is still in place.

**YES**

 fs/smb/server/smb2pdu.c | 41 -----------------------------------------
 1 file changed, 41 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index ef64567ea0f57..74fc9e610fe55 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -12442,47 +12442,6 @@ int smb2_notify(struct ksmbd_work *work)
 		return -EIO;
 	}
 
-	/*
-	 * macOS backupd sends CHANGE_NOTIFY with FileId=FFFF...FFFF (share-root
-	 * sentinel) to watch for changes on the share root without holding an
-	 * open handle. Respond STATUS_PENDING + STATUS_NOTIFY_CLEANUP immediately;
-	 * without this, backupd aborts Time Machine setup on STATUS_FILE_CLOSED.
-	 */
-	if (req->VolatileFileId == SMB2_NO_FID &&
-	    req->PersistentFileId == SMB2_NO_FID) {
-		in_work = ksmbd_alloc_work_struct();
-		if (!in_work || allocate_interim_rsp_buf(in_work)) {
-			if (in_work)
-				ksmbd_free_work_struct(in_work);
-			rsp->hdr.Status = STATUS_INSUFFICIENT_RESOURCES;
-			smb2_set_err_rsp(work);
-			return 0;
-		}
-		if (setup_async_work(work, NULL, NULL)) {
-			ksmbd_free_work_struct(in_work);
-			rsp->hdr.Status = STATUS_INSUFFICIENT_RESOURCES;
-			smb2_set_err_rsp(work);
-			return 0;
-		}
-		smb2_send_interim_resp(work, STATUS_PENDING);
-		in_work->conn = work->conn;
-		in_hdr = smb_get_msg(in_work->response_buf);
-		memcpy(in_hdr, ksmbd_resp_buf_next(work),
-		       __SMB2_HEADER_STRUCTURE_SIZE);
-		in_hdr->Flags |= SMB2_FLAGS_ASYNC_COMMAND;
-		in_hdr->Id.AsyncId = cpu_to_le64(work->async_id);
-		smb2_set_err_rsp(in_work);
-		in_hdr->Status = STATUS_NOTIFY_CLEANUP;
-		in_work->async_id = work->async_id;
-		work->async_id = 0;
-		release_async_work(work);
-		if (smb2_send_interim_work(in_work, work, false))
-			ksmbd_debug(SMB, "failed to send notify cleanup\n");
-		ksmbd_free_work_struct(in_work);
-		work->send_no_response = 1;
-		return 0;
-	}
-
 	/*
 	 * KSMBD does not implement a real change-notification backend.
 	 * Genuine SMB2 servers (and macOS smbfs) never complete a
-- 
2.53.0

