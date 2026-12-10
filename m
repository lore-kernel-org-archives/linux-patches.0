Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915511;
	b=LniIMSe/M3/bPLA2/5a7mw8Q4IKrAcpywdSLAY/ornQpoXK+RDJAt2UhNrrpLt6ZqS5Y
	 um2IfsyUkdZ0yFlM2GaDldM08Xf2sIooYvW3sD4a+zH/KZTxrDm295y5Wd+rXcZhuf1Iz
	 QO8Mk/M+vy67gpzsgvpqGk3AFKDhU1OVEq9akN4+nXG7IB93uPAyypQ27/bMgzxBclTIN
	 KrHdzz1/T/yYkt7F/eXHES6bhfIIrO5rNw6XgRa2zPf8HFHsSRrTEQWWLt8MVaG6GQRX9
	 N5pcFhFmqbFcqBG06RPrzACkX8ZadfmILSzRL4oMWg6fVTBiBZxvFAXrzg43xLaQ6Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915511;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CXdC6rc9sVAXPnKxF0ERw+Wg9w9ke9t0ZjmykrnquU4=;
	b=m76QCGlg0B87HyYr+LpdtiieaWL+WZ/4jD34THdMl/F7/7OCRfggsvvlihzJ1USLf/R0
	 gtVA15PSU3RUiwIWUZrkibhfu2FD6v+Fw0TOgQSh5WySXfJDwA6PDglK84yzxSJUOvIqA
	 /47A4H9LnoQjmwhTvTx1Rvnr+YUEgXcctQWXNT7uVgGMa9N3jkGaY1r73tmDyScNY+QC3
	 fTFGSw5QXbZz6I6MlKQ7Wlsnt1aEqh7917zAk1ca3uzkUsWfCg52cTg0VPGuAiOeJelt2
	 bgd1TOIJM/a315h6q5eTONLzBs6SPGc8hAlr6PRw4IPIk/gnWNrjUayloTgSPrCbDZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=osext2Si;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34CBC606A31D;
	Thu, 10 Dec 2026 15:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=osext2Si
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A6E01F0092B;
	Thu, 10 Dec 2026 15:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915511;
	bh=CXdC6rc9sVAXPnKxF0ERw+Wg9w9ke9t0ZjmykrnquU4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=osext2Sim58cTacWkFbo3skdjRIHmDG++4eqHQUxhpFSujsnacP58/oCqTQlaAo1F
	 egycNNywOTImonZ4tHJ0Fa8klv3unBaI7zb3Ba7DIkPAVeNuAOqvG2Xz52ChEupzTZ
	 D4qGR3qyMjisWWoFOCsI7549hNrtZFnq+r9arD88=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Adam Kim <adamkim@microsoft.com>,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 057/502] smb: client: fix busy dentry and inode on unmount from late oplock break
Date: Thu, 10 Dec 2026 14:33:25 +0100
Message-ID: <20261210134024.676962398@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>

[ Upstream commit a10ec8dba77799a0460a4b3dfcac040ac452a325 ]

During unmount, cifs_kill_sb() flushes cifsoplockd_wq and deferredclose_wq
before waiting on cifs_sb->outstanding_rreq for in-flight netfs I/O
requests to finish their cleanup_work in cifs_free_request().

While cifs_kill_sb() is waiting on outstanding_rreq, any cifsFileInfo
referenced by an in-flight request (req->cfile) still has cfile->count >= 1
and remains on tcon->openFileList. If the SMB server sends a lease or
oplock break for that file during this window, the demultiplex thread
(cifsd) finds cfile on tcon->openFileList and calls
cifs_queue_oplock_break(cfile), which takes a new reference on cfile and
queues cfile->oplock_break onto cifsoplockd_wq after cifsoplockd_wq was
already flushed:

  Thread 1 (umount)      Thread 2 (cifsd)       Thread 3 (workers)
  -----------------      ----------------       ------------------
  cifs_kill_sb()
  flush(cifsoplockd_wq)
  flush(deferredclose_wq)
  wait(outstanding_rreq)
    [blocks: rreq == 1]
                         SMB2 Lease Break
                         finds cfile on list
                         cifs_queue_oplock_break()
                           queue(cifsoplockd_wq)
                           cifsFileInfo_get(cfile)
                           [cfile->count: 1 -> 2]
                                                cifs_oplock_break()
                                                  ihold(inode)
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

Furthermore, cifs_oplock_break() itself holds the inode via ihold() after
dropping cfile and may initiate writeback via filemap_fdatawrite(),
spawning new netfs I/O requests.

Fix this by counting queued oplock breaks in cifs_sb->outstanding_rreq
from when cifs_queue_oplock_break() queues the work until
cifs_oplock_break() finishes, so wait_var_event() in cifs_kill_sb() waits
for both in-flight I/O requests and any late oplock breaks to complete.

Fixes: 340cea84f691 ("cifs: open files should not hold ref on superblock")
Cc: stable@vger.kernel.org
Reported-by: Adam Kim <adamkim@microsoft.com>
Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ sashal: Renamed outstanding_rreq to outstanding_aio, used CIFS_SB(cfile->dentry->d_sb) and CIFS_SB(inode->i_sb) for this tree's API, and kept the local cifs_kill_sb() comment wording with a small addition. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/cifsfs.c | 8 ++++----
 fs/smb/client/file.c   | 3 +++
 fs/smb/client/misc.c   | 6 +++++-
 3 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
index fb7ae74bf0d51..aadd026462636 100644
--- a/fs/smb/client/cifsfs.c
+++ b/fs/smb/client/cifsfs.c
@@ -302,10 +302,10 @@ static void cifs_kill_sb(struct super_block *sb)
 		flush_workqueue(deferredclose_wq);
 
 		/*
-		 * Wait for all in-flight AIO contexts to finish cleanup so
-		 * that their cifsFileInfo final puts have been queued, then
-		 * drain the workqueues so the dentry refs are dropped before
-		 * kill_anon_super().
+		 * Wait for all in-flight AIO contexts and oplock breaks to
+		 * finish cleanup so that their cifsFileInfo final puts have
+		 * been queued, then drain the workqueues so the dentry refs
+		 * are dropped before kill_anon_super().
 		 */
 		wait_var_event(&cifs_sb->outstanding_aio,
 			       !atomic_read(&cifs_sb->outstanding_aio));
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 6fb4578eb0e0b..ee5576db43370 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -5274,6 +5274,7 @@ void cifs_oplock_break(struct work_struct *work)
 	struct cifsFileInfo *cfile = container_of(work, struct cifsFileInfo,
 						  oplock_break);
 	struct inode *inode = d_inode(cfile->dentry);
+	struct cifs_sb_info *cifs_sb = CIFS_SB(inode->i_sb);
 	struct cifsInodeInfo *cinode = CIFS_I(inode);
 	struct cifs_tcon *tcon;
 	struct TCP_Server_Info *server;
@@ -5367,6 +5368,8 @@ void cifs_oplock_break(struct work_struct *work)
 out:
 	cifs_done_oplock_break(cinode);
 	iput(inode);
+	if (atomic_dec_and_test(&cifs_sb->outstanding_aio))
+		wake_up_var(&cifs_sb->outstanding_aio);
 }
 
 /*
diff --git a/fs/smb/client/misc.c b/fs/smb/client/misc.c
index 48197d47ee821..9b0d727319bf8 100644
--- a/fs/smb/client/misc.c
+++ b/fs/smb/client/misc.c
@@ -649,6 +649,8 @@ void cifs_put_writer(struct cifsInodeInfo *cinode)
  */
 void cifs_queue_oplock_break(struct cifsFileInfo *cfile)
 {
+	struct cifs_sb_info *cifs_sb = CIFS_SB(cfile->dentry->d_sb);
+
 	/*
 	 * Bump the handle refcount now while we hold the
 	 * open_file_lock to enforce the validity of it for the oplock
@@ -657,8 +659,10 @@ void cifs_queue_oplock_break(struct cifsFileInfo *cfile)
 	 *
 	 * Only take a reference if the work is actually queued.
 	 */
-	if (queue_work(cifsoplockd_wq, &cfile->oplock_break))
+	if (queue_work(cifsoplockd_wq, &cfile->oplock_break)) {
 		cifsFileInfo_get(cfile);
+		atomic_inc(&cifs_sb->outstanding_aio);
+	}
 }
 
 void cifs_done_oplock_break(struct cifsInodeInfo *cinode)
-- 
2.53.0



