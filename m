Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436405;
	b=O4T79FZRmawVaMQwq9bVzB842bKy6/vjiQ7sV3Q2vfcaX5Xj2ehkIEV5bvdRoVRBbuEf
	 wBiQ+uoJggsXDSCqTk4DYcgZPOWh2Txy5zqtOOJV45r/fzQqIjcYncBaPf/cWOOp38yf4
	 7SJPk2VZ40xiJtjTvmtPUQmJCC5KTwj004MeORudTV1jKTQbxlYdcdFIWE6DdCVWAUgp5
	 pIIr4OjAOioH3bbEZ0MCssQ6qT8o6ycC4CRIN/qFZnsgTEBfqM7EdpmA2VpYBMWan7BIc
	 S37fxONwvOrgIrpDltZMlGuTvQeKAvdBYWCHfLRhPA0Uvvv9hYfChftvxe2nKpUioWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436405;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BzIEIRd1dsePSwMs0aD1eVhjArkEYIhCVFiEoomIOyY=;
	b=W0cL5+1qVTERp0k11a4fj8ey7hAfgnxdd3glnNHUioVLomoAL2yvzdbk6xPCgBzjIzFJ
	 Ro+0XJcjrhdKzaLZxeN6PpG59TJd3pHLnCme2nYGBGYXWZbV+9VbBMOCXVVdFjVpsyDuV
	 JXU5czdXuIRs3oamLOpTcVABsnNkfSqN9IfvLACsp1EMavmi9CvcpaPbTLjcnt6O6QHMQ
	 EvFc/BvMGEEBAJQl7tuyuiORAGjzue+NIGxASUE4JeAnLoczXY1bhuie+GjxZxy8hBZad
	 25DMeLLTr2u6+JqFZI1OSfV34tK1nVT4Yh+BfKvCbLilf+vTyaLnCF46JgHfHHn/rEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EnMof9wt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEFDA606A326;
	Wed, 16 Dec 2026 15:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EnMof9wt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F9C81F00936;
	Wed, 16 Dec 2026 15:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436405;
	bh=BzIEIRd1dsePSwMs0aD1eVhjArkEYIhCVFiEoomIOyY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EnMof9wtBQCgMV1G5c8zdjIxRv/6GfWqKh9zR5tjlFEAR1vjxS/ExN00N0apzY8F3
	 P1D24s13J39vajBZgCZnPn+uwhVVISZSeGniYffaBkyTiQFP+P06mOYRsQ+D16mbva
	 PKIZepzQm+OzcUDu0kK/B8IUnjze+ijWGyhuWeHY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Brunner <michael.brunner@noel.gv.at>,
	Enzo Matsumiya <ematsumiya@suse.de>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 7.3 1044/1124] smb: client: fix -EACCES when creating read-only file without O_EXCL
Date: Wed, 16 Dec 2026 15:53:05 +0100
Message-ID: <20261216145408.923306957@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Enzo Matsumiya <ematsumiya@suse.de>

commit d07b26fe7c1c253b04aa4df4f89f4f3fb416df9e upstream.

Non-root users get -EACCES when trying to create a read-only file,
without O_EXCL set.  An empty file still gets created on the server.

Fix this by setting FMODE_CREATED based on server CreateAction response,
not on open flags.

Reproducer:
  # mount.cifs -o ...,uid=1000 //srv/share /mnt

As UID=1000:
  $ (umask 0222; echo test > /mnt/file.txt)
  -bash: /mnt/file.txt: Permission denied
  $ ls -l /mnt
  total 0
  -r-xr-xr-x 1 enzo root 0 Nov 26 13:18 file.txt

Fixes: f1e3268126a3 ("cifs: set FILE_CREATED")
Cc: stable@vger.kernel.org
Tested-by: Michael Brunner <michael.brunner@noel.gv.at>
Signed-off-by: Enzo Matsumiya <ematsumiya@suse.de>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/client/dir.c     |   37 ++++++++++++++++++++++++-------------
 fs/smb/client/smb2pdu.c |    8 ++++++++
 2 files changed, 32 insertions(+), 13 deletions(-)

--- a/fs/smb/client/dir.c
+++ b/fs/smb/client/dir.c
@@ -199,7 +199,7 @@ static int __cifs_do_create(struct inode
 			    struct tcon_link *tlink, unsigned int oflags,
 			    umode_t mode, __u32 *oplock, struct cifs_fid *fid,
 			    struct cifs_open_info_data *buf,
-			    struct inode **inode, bool *opened)
+			    struct inode **inode, int *opened)
 {
 	int rc = -ENOENT;
 	int create_options = CREATE_NOT_DIR;
@@ -216,7 +216,7 @@ static int __cifs_do_create(struct inode
 	__le32 lease_flags = 0;
 
 	*inode = NULL;
-	*opened = false;
+	*opened = 0;
 	*oplock = 0;
 	if (tcon->ses->server->oplocks)
 		*oplock = REQ_OPLOCK;
@@ -233,7 +233,10 @@ static int __cifs_do_create(struct inode
 				     oflags, oplock, &fid->netfid, xid);
 		switch (rc) {
 		case 0:
-			*opened = true;
+			*opened = FILE_OPEN;
+			if (*oplock & CIFS_CREATE_ACTION)
+				*opened = FILE_CREATE;
+
 			if (newinode == NULL) {
 				/* query inode info */
 				goto cifs_create_get_file_info;
@@ -384,7 +387,12 @@ retry_open:
 		}
 		return rc;
 	}
-	*opened = true;
+
+	*opened = FILE_OPEN;
+	if (oparms.disposition == FILE_CREATE ||
+	    (*oplock & CIFS_CREATE_ACTION)) /* SMB1 */
+		*opened = FILE_CREATE;
+
 	if (rdwr_for_fscache == 2)
 		cifs_invalidate_cache(dir, FSCACHE_INVAL_DIO_WRITE);
 
@@ -488,7 +496,7 @@ static int cifs_do_create(struct inode *
 			  unsigned int oflags, umode_t mode,
 			  __u32 *oplock, struct cifs_fid *fid,
 			  struct cifs_open_info_data *buf,
-			  struct inode **inode, bool *opened)
+			  struct inode **inode, int *opened)
 {
 	void *page = alloc_dentry_path();
 	const char *full_path;
@@ -497,7 +505,7 @@ static int cifs_do_create(struct inode *
 	full_path = build_path_from_dentry(direntry, page);
 	if (IS_ERR(full_path)) {
 		rc = PTR_ERR(full_path);
-		*opened = false;
+		*opened = 0;
 	} else {
 		rc = __cifs_do_create(dir, direntry, full_path, xid,
 				      tlink, oflags, mode, oplock,
@@ -530,10 +538,9 @@ int cifs_atomic_open(struct inode *dir,
 	struct dentry *alias;
 	struct inode *inode;
 	unsigned int xid;
-	__u32 oplock;
 	bool is_regular;
-	bool opened;
-	int rc;
+	int opened, rc;
+	u32 oplock;
 
 	if (unlikely(cifs_forced_shutdown(cifs_sb)))
 		return smb_EIO(smb_eio_trace_forced_shutdown);
@@ -613,8 +620,12 @@ int cifs_atomic_open(struct inode *dir,
 		d_instantiate(direntry, inode);
 	}
 
-	if (is_regular && opened &&
-	    (oflags & (O_CREAT | O_EXCL)) == (O_CREAT | O_EXCL))
+	/*
+	 * @oflags is only meaningful before cifs_do_create().  At this point,
+	 * only the server response can tell us whether the file was opened or
+	 * created.
+	 */
+	if (is_regular && opened == FILE_CREATE)
 		file->f_mode |= FMODE_CREATED;
 
 	if (!is_regular || !opened) {
@@ -684,7 +695,7 @@ int cifs_create(struct mnt_idmap *idmap,
 	struct inode *inode;
 	struct cifs_fid fid;
 	__u32 oplock;
-	bool opened;
+	int opened;
 	struct cifs_open_info_data buf = {};
 
 	cifs_dbg(FYI, "cifs_create parent inode = 0x%p name is: %pd and dentry = 0x%p\n",
@@ -1103,8 +1114,8 @@ int cifs_tmpfile(struct mnt_idmap *idmap
 	struct inode *inode;
 	unsigned int xid;
 	__u32 oplock;
-	bool opened;
 	int namelen;
+	int opened;
 	int rc;
 
 	if (unlikely(cifs_forced_shutdown(cifs_sb)))
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -3360,6 +3360,7 @@ SMB2_open(const unsigned int xid, struct
 	struct kvec iov[SMB2_CREATE_IOV_SIZE];
 	struct kvec rsp_iov = {NULL, 0};
 	int resp_buftype = CIFS_NO_BUFFER;
+	int disp = oparms->disposition;
 	int rc = 0;
 	int flags = 0;
 	int retries = 0, cur_sleep = 0;
@@ -3379,6 +3380,7 @@ replay_again:
 	flags = 0;
 	server = cifs_pick_channel(ses);
 	/* reissue the same create: a durable reconnect clears ->reconnect */
+	oparms->disposition = disp;
 	oparms->reconnect = reconnect;
 	/* with no_replay the caller owns oparms->replay */
 	if (!oparms->no_replay)
@@ -3440,6 +3442,12 @@ replay_again:
 	oparms->fid->persistent_fid = rsp->PersistentFileId;
 	oparms->fid->volatile_fid = rsp->VolatileFileId;
 	oparms->fid->access = oparms->desired_access;
+	/*
+	 * Reuse oparms->disposition to let callers know whether the file was
+	 * opened or created.
+	 * Currently, this is only checked post-open by cifs_atomic_open().
+	 */
+	oparms->disposition = le32_to_cpu(rsp->CreateAction);
 #ifdef CONFIG_CIFS_DEBUG2
 	oparms->fid->mid = le64_to_cpu(rsp->hdr.MessageId);
 #endif /* CIFS_DEBUG2 */


