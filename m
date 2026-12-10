Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913999;
	b=QO14j+dINjCCs1+LGo009i3I7RvP+i+hnQZoGwQBIv98Jvm1BHIrVC/txl4iT3FKgv2D
	 F6Qb4kFVQjWR8oLp6Uxx8PbEmR6aQNrc2WqhxLb3YSO7Ohn8O0zOECXfxYJDc7Ln9wPM6
	 GZqOlAU4N1Y2D9UY9AfDIZlb2sHyYyY8b1+E/fTlX8laVNscPajYfR4F5komd8s2qWnoY
	 4hrfEgYE9aerXgLivLdRmrVJz3vsXsJ+vHUV0H2lM2UB8ucbQt1W80WYF7FJrcCZf6pUS
	 QfGel6RJqK0pj5bRbCk4COpHic4eH2j9O8DNKJojX98zz/ECV/tqefbayiAq+gDitGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913999;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4siYTPuOHksoDpGL7Yy293DHR1uAVWXB/fQY0gfXfTY=;
	b=qGzBvEm7O5TfCDlLrGOgLw0PiRtMboJD0FLbGqHFzeQRoVZuIcCIjX2GrgnnnVuZDU4/
	 2IfXkZMsCPtLd6HlMBb8BZNrkcNBT9HqX/34Hh4KqmHtTJTUMOHRb1RELbdl3PIjkYzcJ
	 reswqP3NxRYnp1NYxk8ZCbReT5c7pQ+9XYqXP79vaXn+C1kPGbgSEND1FAvrL/MQfjG9T
	 knAAKxiQYROHN9be2to66IrOho0MV9GW2SFnQcFCw23pbWkS5RKq+EUCxYxVeXDuaPwud
	 q10OsQAjDQL6+6ZrRvm8PNkj2Bnug6EwYFG5CTWyAgXq7lolGzw9y/vLAvz/Nsk6QRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tLyZm71S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30C5606A330;
	Thu, 10 Dec 2026 14:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tLyZm71S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3815E1F0182E;
	Thu, 10 Dec 2026 14:46:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913998;
	bh=4siYTPuOHksoDpGL7Yy293DHR1uAVWXB/fQY0gfXfTY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tLyZm71SQ5E1SBsCyZu4AgeD5LCsYQ+v42KwDuVU0rgbFUly2WFMDKMULcb5ERGem
	 I9wIW8oxsyPKm2HdWnaFIuQPdiaf4g2OVPnuTIGZOMT48wWa7JczQx65tvXQkegKHD
	 x1c/2p+DyFkagQuKJt8QM4JrMFaw73Su5YQaafY4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Adam Kim <adamkim@microsoft.com>,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 112/592] smb: client: fix busy dentry on unmount from persistent handle reopen
Date: Thu, 10 Dec 2026 14:33:03 +0100
Message-ID: <20261210134035.261861379@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>

[ Upstream commit 340ca61e9d31c31403013dc9190550d615844828 ]

During unmount, cifs_kill_sb() waits on cifs_sb->outstanding_rreq for
in-flight netfs I/O requests and oplock breaks to complete before
flushing serverclose_wq and fileinfo_put_wq.

While cifs_kill_sb() is waiting on outstanding_rreq, any cifsFileInfo
referenced by an in-flight request (req->cfile) remains on
tcon->openFileList. On a mount using persistent handles, if a reconnect
runs on cifsiod_wq during this window, smb2_reconnect_server() calls
cifs_reopen_persistent_handles(), which walks tcon->openFileList and
takes a new reference on open_file via cifsFileInfo_get() to reopen the
handle over the network:

  Thread 1 (umount)      Thread 2 (cifsiod_wq)    Thread 3 (workers)
  -----------------      ---------------------    ------------------
  cifs_kill_sb()
  wait(outstanding_rreq)
    [blocks: rreq == 1]
                         smb2_reconnect_server()
                         cifs_reopen_persistent_handles()
                           finds open_file on list
                           cifsFileInfo_get(open_file)
                           [cfile->count: 1 -> 2]
                           cifs_reopen_file()
                                                  cifs_free_request()
                                                    cifsFileInfo_put()
                                                    [cfile->count: 2 -> 1]
                                                    dec(outstanding_rreq)
    [wakes: rreq == 0]
  flush(serverclose_wq)
  flush(fileinfo_put_wq)
  kill_anon_super(sb)
    -> generic_shutdown_super()
       BUG: Dentry still in use (1)
       VFS: Busy inodes after unmount!

Fix this by incrementing cifs_sb->outstanding_rreq when
cifs_reopen_persistent_handles() takes a reference on open_file and
decrementing it after cifsFileInfo_put(open_file), so wait_var_event()
in cifs_kill_sb() waits for any in-progress persistent handle reopen to
finish and queue its final put before draining fileinfo_put_wq.

Fixes: 340cea84f691 ("cifs: open files should not hold ref on superblock")
Cc: stable@vger.kernel.org
Reported-by: Adam Kim <adamkim@microsoft.com>
Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ sashal: Adapted to the older cifs_reopen_persistent_handles() (void return, no retry/rc handling) and used CIFS_SB(open_file->dentry->d_sb) instead of CIFS_SB(open_file->dentry). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/file.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index c18205d82e096..dcc9813054a97 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -1470,6 +1470,7 @@ void
 cifs_reopen_persistent_handles(struct cifs_tcon *tcon)
 {
 	struct cifsFileInfo *open_file, *tmp;
+	struct cifs_sb_info *cifs_sb;
 	LIST_HEAD(tmp_list);
 
 	if (!tcon->use_persistent || !tcon->need_reopen_files)
@@ -1484,16 +1485,21 @@ cifs_reopen_persistent_handles(struct cifs_tcon *tcon)
 	list_for_each_entry(open_file, &tcon->openFileList, tlist) {
 		if (!open_file->invalidHandle)
 			continue;
+		cifs_sb = CIFS_SB(open_file->dentry->d_sb);
 		cifsFileInfo_get(open_file);
+		atomic_inc(&cifs_sb->outstanding_rreq);
 		list_add_tail(&open_file->rlist, &tmp_list);
 	}
 	spin_unlock(&tcon->open_file_lock);
 
 	list_for_each_entry_safe(open_file, tmp, &tmp_list, rlist) {
+		cifs_sb = CIFS_SB(open_file->dentry->d_sb);
 		if (cifs_reopen_file(open_file, false /* do not flush */))
 			tcon->need_reopen_files = true;
 		list_del_init(&open_file->rlist);
 		cifsFileInfo_put(open_file);
+		if (atomic_dec_and_test(&cifs_sb->outstanding_rreq))
+			wake_up_var(&cifs_sb->outstanding_rreq);
 	}
 }
 
-- 
2.53.0



