Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916991;
	b=blRbM1oDy3IA/c4hY+Aun+xz46Cb3yaSLFeeYJT2O+AYoH0MdDBsWQEmcweWsj58CIkL
	 mvnlNZ4uqmHSW6yjZCh0H7kDXv4GnLPUI5uvV+cmWMSvimX627YFa82c+bUU3hjdUe3bk
	 9TXdKL5oPvGqqIDzvXCj8LZfhIfhdLcjAwbauF/vmHhvJJvOfw0UxiAqZqt5usU89M30R
	 MIZlOCxBSV/qeqhHYNrqPKzPlMlLIaX0UiO75vy+Gw+ChHmTladal1dcX8c2nPPDcdWVy
	 qSwXa5QaPT1F+uGcTYbj+XiKVdHs6uPSR1SmOg43rzsd/856HH8kDjxsuoqyT6AWo+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916991;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qEX033JtWs8Sueq/dTF8DHXXNjBbQnHe8FeUG1F1WoI=;
	b=FP3Oo9nyvWMOVEqkIyopCRTKDzR37IMcgHs8XDdGI8VGuH3DE/ELW9AmOHEyiyKYftgV
	 czRYDRUwi8hw1/pzQmWqvQzad/58joRQZfLZiFVjP6fmRqq3kYGgR+DxNERdRKWKjVQ2r
	 f8V08kuM/XeVDSp1VxkgCmuB433L6tztwmJoGG2AgCDLm1mDpBezH5mKaDIbaP2Ue5CMn
	 k1NFJhd0+qzPfPrHfANvW3xTBmPLYMQDfoT1yCleZRf7IIOGCQP4qqfYyGLTjVbYW8sOy
	 6SLAMnB4bf3gQfloyg2/rQ10K5PvhhOrZztyCT+UC2XpTK/G61vv3XwqKJO9k6QRyZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WmZLgQzr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E52AD606A31D;
	Thu, 10 Dec 2026 15:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WmZLgQzr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 432F21F00936;
	Thu, 10 Dec 2026 15:36:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916990;
	bh=qEX033JtWs8Sueq/dTF8DHXXNjBbQnHe8FeUG1F1WoI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WmZLgQzrNU37u93dz35V5wQKNuwROxgDxnrFkC+FEozINTrNTrxwyoJxYUXL9pPx7
	 lnJiwr4XBjXtHNB8gNgAlQ5OK8mwOT+k7Ea7fwbRndK466aAiT7oxYL5prnrSbk4uH
	 3lWXfvUCfwr9LBwszW6LEzXRQ9NaicxCFNkrK23o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Adam Kim <adamkim@microsoft.com>,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 072/443] smb: client: fix busy dentry on unmount from persistent handle reopen
Date: Thu, 10 Dec 2026 14:34:35 +0100
Message-ID: <20261210134021.860739223@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: adapted to older API: CIFS_SB(open_file->dentry->d_sb), outstanding_aio instead of outstanding_rreq, and the older cifs_reopen_persistent_handles/cifs_reopen_file signatures ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/file.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 4e1c7b3f87fee..101013bac0668 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -1085,6 +1085,7 @@ void
 cifs_reopen_persistent_handles(struct cifs_tcon *tcon)
 {
 	struct cifsFileInfo *open_file, *tmp;
+	struct cifs_sb_info *cifs_sb;
 	struct list_head tmp_list;
 
 	if (!tcon->use_persistent || !tcon->need_reopen_files)
@@ -1100,16 +1101,21 @@ cifs_reopen_persistent_handles(struct cifs_tcon *tcon)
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



