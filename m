Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916304;
	b=MpkchgqltjGQxtyamhMcPA2sJuRwaAZWJH9Nq2dQ3UTVQou2ckKX6PMgVYMFwYIKLa5D
	 u/7kxahOur57otHRy+Qt/QffIHhkOQe1k73SpT+aBw7cVeAk2j1NMQjHGNOle9QUqdUIc
	 o5NkMNd7ix5UXXuqUeXIIFw1wEZ+D25WUq46KYYRRO/gn9KvtOc8WwSpbZwyV72e/JhTB
	 YbWsLNojCrzC82wjk7sYi/Z9SDj12cvRKh60KLnC8AeFAQyCFXUNEJ7SiPJ6V4tnbpyNQ
	 suujcXA1SNcrZ2V1E7pmLkB2qW0ZD90hm9lBZfx4pitpr4dcrHaBJyURHuvfTKwcjNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916304;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xDqj/ti9M8wLI6fj6UaEIflLSwDaapyv7YbWgTr7MMU=;
	b=lVHxc4513+0thyO6vegLbDpLRJZrpRrr2+7eCV0KDFM0bVQA8ZPBYU0hQwog/BfhPtq/
	 6baINkOz1xNVeDsjF1oiVQofbOkfxIe6DSpkB7O6MXqnK4i4ETUk7H83hDZzJi2LNYH17
	 Vt8ctkRbZlNtcXUpT/FpnoEcrTOVTl8qbiPAHpvISgRZ1DZMG1gviEZE0HHXA6LoWd/uv
	 36ViIKNc11tcmPOOF5gHaFufdV9EJ0VyiO8BNZQTihnuZ+Tp0eDoj7uuHo6F1SohkL2j0
	 YmcMn18+0qWYm5iPW7ORisw7CKKtxfsxrTlBWJeYN1j2IqZlyS36VLfIkkf9RdmdGkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c58MCQII;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D78D606A335;
	Thu, 10 Dec 2026 15:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c58MCQII
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F38501F0092B;
	Thu, 10 Dec 2026 15:25:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916304;
	bh=xDqj/ti9M8wLI6fj6UaEIflLSwDaapyv7YbWgTr7MMU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c58MCQIIx9KEbYS/S6jP913PT4HSOvc4GbFqalmIKTDNQu2RP3dKJks3KCY4yvAw7
	 R5jOD093YYQ4oEhvRjwHZ7eHt/PjS5XBVZKufqCRKYucXAAvs4JTYq9xWlHiCB2BW6
	 j0u6JGmUIMlRiP3ySa5dXxmJgjwOoA7JjWUyc4ys=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 330/502] smb: client: dont write back through O_DIRECT handles
Date: Thu, 10 Dec 2026 14:37:58 +0100
Message-ID: <20261210134031.925870135@linuxfoundation.org>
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
[ sashal: Adapted the cifs_begin_writeback() handle lookup to the three existing writeback sites using FIND_WR_* flags. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/cifsglob.h |  1 +
 fs/smb/client/file.c     | 20 ++++++++++++++++----
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 6ff12e9e3417c..6469c9ffc7f60 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -1855,6 +1855,7 @@ static inline bool is_replayable_error(int error)
 #define FIND_WR_ANY         0
 #define FIND_WR_FSUID_ONLY  1
 #define FIND_WR_WITH_DELETE 2
+#define FIND_WR_NO_DIRECT   4
 
 #define   MID_FREE 0
 #define   MID_REQUEST_ALLOCATED 1
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index daa7e67c00fc2..317aabe107fb3 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2494,6 +2494,9 @@ cifs_get_writable_file(struct cifsInodeInfo *cifs_inode, int flags,
 			continue;
 		if (with_delete && !(open_file->fid.access & DELETE))
 			continue;
+		if ((flags & FIND_WR_NO_DIRECT) &&
+		    (open_file->f_flags & O_DIRECT))
+			continue;
 		if (OPEN_FMODE(open_file->f_flags) & FMODE_WRITE) {
 			if (!open_file->invalidHandle) {
 				/* found a good writable file */
@@ -2695,8 +2698,11 @@ cifs_writev_requeue(struct cifs_writedata *wdata)
 			 */
 			cifs_undirty_folios(inode, fpos, cur_len);
 
-		rc = cifs_get_writable_file(CIFS_I(inode), FIND_WR_ANY,
+		rc = cifs_get_writable_file(CIFS_I(inode), FIND_WR_NO_DIRECT,
 					    &wdata2->cfile);
+		if (rc)
+			rc = cifs_get_writable_file(CIFS_I(inode), FIND_WR_ANY,
+						    &wdata2->cfile);
 		if (!wdata2->cfile) {
 			cifs_dbg(VFS, "No writable handle to retry writepages rc=%d\n",
 				 rc);
@@ -2807,8 +2813,11 @@ static int cifs_partialpagewrite(struct page *page, unsigned from, unsigned to)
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
@@ -2986,9 +2995,12 @@ static ssize_t cifs_write_back_from_locked_folio(struct address_space *mapping,
 	xid = get_xid();
 	server = cifs_pick_channel(cifs_sb_master_tcon(cifs_sb)->ses);
 
-	rc = cifs_get_writable_file(CIFS_I(inode), FIND_WR_ANY, &cfile);
+	rc = cifs_get_writable_file(CIFS_I(inode), FIND_WR_NO_DIRECT, &cfile);
+	if (rc)
+		rc = cifs_get_writable_file(CIFS_I(inode), FIND_WR_ANY, &cfile);
 	if (rc) {
-		cifs_dbg(VFS, "No writable handle in writepages rc=%d\n", rc);
+		cifs_dbg(VFS, "%s: couldn't find writable handle: %d\n",
+			 __func__, rc);
 		folio_unlock(folio);
 		goto err_xid;
 	}
-- 
2.53.0



