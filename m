Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915612;
	b=nS+SYlZJkAGWCwPUq7+rtTIkWuxZAc86u0dVTEJT+SD46of/LNqf4YIAUmLg98zj5/xl
	 93GjV2aCXosB2cvzI5wEq9YxIIoLuNVmc9E7Y6xswBLaRYPBKMKqRUAMvbL+yRflvgKOe
	 EuD1YeoTbkj1a1P28mu+bzAzuprHig6u6UgHj2D2ot3U4xF2obXdPdJcPS1mcQ8nvzKgc
	 1mrBBKhyCqGZ3Osa1VIHpI9WiBF5DdUDheag8aNCflq2qFyp3ZU33Y44QJabe23zyB/0u
	 CUrfmCy71KP3WpkfCVDo3uUQOnPy//77dexsxY6W1xq/proyVq1pyfCmpo6t0MoOFSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915612;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aP4536Tkd9JY86maAA4PxuczvEziY/SuUTH0SdKnfhg=;
	b=twel06fPlqB/82zl0jZGTPOD2RHunVaAwPSg2VDtYBYpFt7ioUUhv9/Useuqe1QDg2oa
	 IuZ8C+0K5/4S/aFbCFKfiQOzZJBYMsGutga1cSiVl+Bfi0wChq+tMLiXYaLyx1shmFlBe
	 czh9nYKvUE5wQC7Gn3+qEsZNa9KXSDJfKi0AIYXvSOMj5YyvaP25BdzaOZbNeur8NXW8k
	 4oRGYuc4uhezcKyqlqX7SSNEDIwPyfy3GX3KTWXDJDdN62gphIg/ntEE8p4yea+Z8ZcFm
	 ++XQb5IyiZm2hKdrQJ1CzzmBnnjL8KmOFY30OZR9ai7Ps1dqJa+1r/VcLqfX8bRQx1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tMKowilY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C2E606A331;
	Thu, 10 Dec 2026 15:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tMKowilY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C7D21F00A07;
	Thu, 10 Dec 2026 15:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915611;
	bh=aP4536Tkd9JY86maAA4PxuczvEziY/SuUTH0SdKnfhg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tMKowilYCsaUCRcCBckfVks5Zm0ozXfKe40M9I++3w5asi8OC98WAcM6f1kC1G69I
	 +ME3l4erTH/PsnQqAh3doycmPTnx92fdlWDOVsou6wp5+4R0xcwqB8UpoDds12pvpl
	 Qabwc+SBhj7G1jK5ByktqbIkXua4MlLqm9X5G5uM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Adam Kim <adamkim@microsoft.com>,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 094/502] smb: client: fix busy dentry on unmount from persistent handle reopen
Date: Thu, 10 Dec 2026 14:34:02 +0100
Message-ID: <20261210134025.698743051@linuxfoundation.org>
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
[ sashal: Replaced the 6.6 outstanding_aio counter and CIFS_SB(dentry->d_sb) for upstream's outstanding_rreq and CIFS_SB(dentry), and kept the older void-returning cifs_reopen_file() without the bound/nowait flags. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/file.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index ee5576db43370..daa7e67c00fc2 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -1303,6 +1303,7 @@ void
 cifs_reopen_persistent_handles(struct cifs_tcon *tcon)
 {
 	struct cifsFileInfo *open_file, *tmp;
+	struct cifs_sb_info *cifs_sb;
 	struct list_head tmp_list;
 
 	if (!tcon->use_persistent || !tcon->need_reopen_files)
@@ -1318,16 +1319,21 @@ cifs_reopen_persistent_handles(struct cifs_tcon *tcon)
 	list_for_each_entry(open_file, &tcon->openFileList, tlist) {
 		if (!open_file->invalidHandle)
 			continue;
+		cifs_sb = CIFS_SB(open_file->dentry->d_sb);
 		cifsFileInfo_get(open_file);
+		atomic_inc(&cifs_sb->outstanding_aio);
 		list_add_tail(&open_file->rlist, &tmp_list);
 	}
 	spin_unlock(&tcon->open_file_lock);
 
 	list_for_each_entry_safe(open_file, tmp, &tmp_list, rlist) {
+		cifs_sb = CIFS_SB(open_file->dentry->d_sb);
 		if (cifs_reopen_file(open_file, false /* do not flush */))
 			tcon->need_reopen_files = true;
 		list_del_init(&open_file->rlist);
 		cifsFileInfo_put(open_file);
+		if (atomic_dec_and_test(&cifs_sb->outstanding_aio))
+			wake_up_var(&cifs_sb->outstanding_aio);
 	}
 }
 
-- 
2.53.0



