Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917758;
	b=5bUOMztUlF7eNO95ikOZDNRUxmNXEe+ugDKgNa2hM5VG2uG0s7Y83lgVNnZShCE2Skh+
	 7tsLDmUCNQ0wU5R085Q4fYbHd+Sp94KT0HxLZpGn2p9XZreDQ+HwSD5GFv+pnbHed7yEm
	 g++Hnj8dgF2Dzhrqzx72m0hs7IEaAP+xk93HaKBEkUJ4WGSNcvl5LW0LFgf3ymsVcgbr3
	 2e/rjRU/+tLD9UEAU06ZYcFkmon1FywAn7t7CY1+EWjup/Dkr8nPREnqJ0S3E+T3lCFr2
	 oqHDyceIRhGm9jEAYo8+Eq8kwazF7k800eNvL1lWXlrFqUx1W9cQdl6h952/2Kr23Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917758;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QmilyuxLqNzOUCtGiR+oVcQZCDEFyNjvFuD+mJXTzPU=;
	b=v0z2JDABGlMHSrkROHoHyDYERe75BADEseVhtpBqxgdcD+mMFiBnbS1VEI+gAoattMNK
	 IeY+UyLn6jtQmc/bt1wLyMroQASTqNmWZvXda4x61/fERTWY8gl487P4vmSc3CA5LZdrB
	 dhe7SZea8ZdeNjGzzahyv7HpNuszx2mDkD0HNM7jF+6uBDSMBE8GGXqHU3jubzdoyCzZ9
	 tVTNhoIoWJhR39n1CsLwdaMMVzPceOq6UAtuK2MlBD7K2axl6DMS3kuT/kTTMJ0dkyfc7
	 X5AB+QdWToMzwzqyxT/22KNL7F4GBK7w922a5qoiZX+t2s/yVxtAyEfCZ1bVLney1+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yn6Dbu2r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BEE2606A31D;
	Thu, 10 Dec 2026 15:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yn6Dbu2r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F8FB1F0092B;
	Thu, 10 Dec 2026 15:49:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917757;
	bh=QmilyuxLqNzOUCtGiR+oVcQZCDEFyNjvFuD+mJXTzPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yn6Dbu2rEcTW4Av5zT0i0q8rc/HGliBV1SFWiGj5RTcnc2QRODw91VXa1p6hFAsIC
	 f8vIvMeKU0iTksmDOQ7PBG6X3Kl/mrISrJ+4YDglwJBiCzcLFVgkyKYoVwZASFvOlu
	 M/i3pfLosoVext1BLdEdfQqTEXHx/x7jUcNO72AE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 342/443] smb: client: dont write back through O_DIRECT handles
Date: Thu, 10 Dec 2026 14:39:05 +0100
Message-ID: <20261210134029.192741163@linuxfoundation.org>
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

From: Paulo Alcantara <pc@manguebit.org>

[ Upstream commit 0e85145af984f7cae2aadaa694cb8612009027ac ]

Writeback uses the first writable handle of the inode, which may have
been opened with O_DIRECT.  Such handles are opened with
FILE_NO_INTERMEDIATE_BUFFERING, for which Windows rejects any unaligned
I/O with STATUS_INVALID_PARAMETER.  Writeback of partly dirty pages and
of the unaligned tail of a file through one of them fails, so netfs ends
it with the folios clean and the data never reaches the server.

xfstests generic/051, where fsstress mixes both kinds of opens, loses
about 1% of its writes this way:

  smb3_write_err: ... offset=0xde90d7 len=0xbd0b rc=-22

All the rejected writes in a network capture were unaligned writes on a
no-buffering handle; none of the aligned ones, and none of the unaligned
ones on regular handles, were.

Prefer a handle that was not opened with O_DIRECT, and use one that was
only if there is no other.

Fixes: 1013e760d10e ("SMB3: Don't ignore O_SYNC/O_DSYNC and O_DIRECT flags")
Reviewed-by: David Howells <dhowells@redhat.com>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Cc: stable@vger.kernel.org
[ sashal: Adapted handle selection in cifs_begin_writeback() to the separate bulk, single-page, and retry writeback paths. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/cifsglob.h |  1 +
 fs/smb/client/file.c     | 23 ++++++++++++++++++-----
 2 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 6658d6c532f80..27de45375c8be 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -1755,6 +1755,7 @@ static inline bool is_retryable_error(int error)
 #define FIND_WR_ANY         0
 #define FIND_WR_FSUID_ONLY  1
 #define FIND_WR_WITH_DELETE 2
+#define FIND_WR_NO_DIRECT   4
 
 #define   MID_FREE 0
 #define   MID_REQUEST_ALLOCATED 1
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 9b19917b57f25..3f0a589aed185 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2276,6 +2276,9 @@ cifs_get_writable_file(struct cifsInodeInfo *cifs_inode, int flags,
 			continue;
 		if (with_delete && !(open_file->fid.access & DELETE))
 			continue;
+		if ((flags & FIND_WR_NO_DIRECT) &&
+		    (open_file->f_flags & O_DIRECT))
+			continue;
 		if (OPEN_FMODE(open_file->f_flags) & FMODE_WRITE) {
 			if (!open_file->invalidHandle) {
 				/* found a good writable file */
@@ -2480,8 +2483,11 @@ cifs_writev_requeue(struct cifs_writedata *wdata)
 		wdata2->tailsz = tailsz;
 		wdata2->bytes = cur_len;
 
-		rc = cifs_get_writable_file(CIFS_I(inode), FIND_WR_ANY,
+		rc = cifs_get_writable_file(CIFS_I(inode), FIND_WR_NO_DIRECT,
 					    &wdata2->cfile);
+		if (rc)
+			rc = cifs_get_writable_file(CIFS_I(inode), FIND_WR_ANY,
+						    &wdata2->cfile);
 		if (!wdata2->cfile) {
 			cifs_dbg(VFS, "No writable handle to retry writepages rc=%d\n",
 				 rc);
@@ -2626,8 +2632,11 @@ static int cifs_partialpagewrite(struct page *page, unsigned from, unsigned to)
 	if (mapping->host->i_size - offset < (loff_t)to)
 		to = (unsigned)(mapping->host->i_size - offset);
 
-	rc = cifs_get_writable_file(CIFS_I(mapping->host), FIND_WR_ANY,
+	rc = cifs_get_writable_file(CIFS_I(mapping->host), FIND_WR_NO_DIRECT,
 				    &open_file);
+	if (rc)
+		rc = cifs_get_writable_file(CIFS_I(mapping->host), FIND_WR_ANY,
+					    &open_file);
 	if (!rc) {
 		bytes_written = cifs_write(open_file, open_file->pid,
 					   write_data, to - from, &offset);
@@ -2820,7 +2829,11 @@ static int cifs_writepages(struct address_space *mapping,
 		if (cfile)
 			cifsFileInfo_put(cfile);
 
-		rc = cifs_get_writable_file(CIFS_I(inode), FIND_WR_ANY, &cfile);
+		rc = cifs_get_writable_file(CIFS_I(inode), FIND_WR_NO_DIRECT,
+					    &cfile);
+		if (rc)
+			rc = cifs_get_writable_file(CIFS_I(inode), FIND_WR_ANY,
+						    &cfile);
 
 		/* in case of an error store it to return later */
 		if (rc)
@@ -2866,8 +2879,8 @@ static int cifs_writepages(struct address_space *mapping,
 		cfile = NULL;
 
 		if (!wdata->cfile) {
-			cifs_dbg(VFS, "No writable handle in writepages rc=%d\n",
-				 get_file_rc);
+			cifs_dbg(VFS, "%s: couldn't find writable handle: %d\n",
+				 __func__, get_file_rc);
 			if (is_retryable_error(get_file_rc))
 				rc = get_file_rc;
 			else
-- 
2.53.0



