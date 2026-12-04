Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385547;
	b=k1QJbk2Wmumbs/PCUemuwJuGf2RAdFyjFdrvkKcaH/C6hRiGv8IMZsdDWugWeoC8uA50
	 4UvPACOiI44SR1FVAj+mU4FSuQQnC2SJWp2xxXigIzsCtJ4FeVfDoMgKK2PEf+hS4aovA
	 TdiD+c44E/y94zINllwu0ZmnJ8p2Z8rai4yNtA3JPsIGPvWn4xx4SaKc5jz6ma1Wdi3DG
	 D09KzLqyJFQBrU+3qjhmvXuBiYYe228zvyzXuXOrqzVhqPpps+hdAU+uatSKpMdc9K/Q9
	 /TGWcyjxJzDkLtDhAH6FVv7u0bgyw1FmVX1SSBATMYiukJe1qiks1nQYB+TgDcrBYvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385547;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KIjkm7CCn1u3CZxM9NOoa50BGxlmswuOJv0twFNVUFM=;
	b=UUdwCE7WS0iXPmaV4VcabjaySFxGr9UMO75j0YCwUiBhkf0plDf2XpsK0itDZxwjQLXn
	 iY17RmPrdOfOERCXbJnk6rYeeYj5fGSZHCu4pAZESdNn3Rfv0QkyVdbqls856yuiOYH9u
	 QTuEmo/EW43LruDRoAJ9LOk+WuUF3uZ/+JNTsfahE+rPoV/kiWZNR32jlppxWEgbDEZx6
	 XTh6kjdSRTBCB4iRBNa52rIhaZDZ6LAAR8UHbVA8b6ppvTa1gjP7sRIgSzzeOtzugyxe8
	 gq7x0sblr92Gzlc5evlKqz+gZHN+Eh5/YqkezzffBdUECZr3JE3MQxJBV8mbBhJUk8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JfcbaaCZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8B3606A322;
	Fri,  4 Dec 2026 11:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JfcbaaCZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69D701F00935;
	Fri,  4 Dec 2026 11:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385546;
	bh=KIjkm7CCn1u3CZxM9NOoa50BGxlmswuOJv0twFNVUFM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JfcbaaCZz+qFP8f0zivVlH98phSGhkdb7nBCIMzkh9RZmtE6vD42w+32kBpdQcq/Q
	 XvO888EXuwHRaWCzyIGKna/2bsE/95REJqtjCrM4rXghyzo/HQde8z2TWhpUlC8mcI
	 ybsIeF1S724xn8Qa1UosSwglI39iJ60ehSaby/xg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Paulo Alcantara <pc@manguebit.org>,
	David Howells <dhowells@redhat.com>
Subject: [PATCH 6.6 0596/1167] smb: client: dont block dying tasks waiting for writeback on fsync
Date: Fri,  4 Dec 2026 19:00:23 +0900
Message-ID: <20261204100717.578803864@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

commit 0df0f24803061b6c2bef0d24de7c63c9cce46a49 upstream.

cifs_fsync() and cifs_strict_fsync() wait uninterruptibly for writeback
through file_write_and_wait_range().  As with close, a task killed in
fsync(2) on a hard mount with an unresponsive server is stuck in D state
until the server comes back.

Wait killably instead, using the same helper as cifs_flush().  The
writeback keeps going and its errors stay in the mapping; only the dying
caller stops waiting for it.

Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Reviewed-by: David Howells <dhowells@redhat.com>
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/client/file.c |   64 +++++++++++++++++++++++++++++++++------------------
 1 file changed, 42 insertions(+), 22 deletions(-)

--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -3093,6 +3093,45 @@ err_xid:
 	return rc;
 }
 
+static int cifs_wait_writeback_killable(struct address_space *mapping,
+					loff_t start, loff_t end)
+{
+	pgoff_t end_index = end >> PAGE_SHIFT;
+	pgoff_t index = start >> PAGE_SHIFT;
+	struct folio_batch fbatch;
+	int rc = 0;
+
+	folio_batch_init(&fbatch);
+	while (!rc &&
+	       filemap_get_folios_tag(mapping, &index, end_index,
+				      PAGECACHE_TAG_WRITEBACK, &fbatch)) {
+		for (unsigned int i = 0;
+		     !rc && i < folio_batch_count(&fbatch); i++)
+			rc = folio_wait_writeback_killable(fbatch.folios[i]);
+		folio_batch_release(&fbatch);
+		cond_resched();
+	}
+	return rc;
+}
+
+static int cifs_file_write_and_wait_killable(struct file *file,
+					     loff_t start, loff_t end)
+{
+	struct address_space *mapping = file->f_mapping;
+	int rc, rc2;
+
+	if (end < start)
+		return 0;
+
+	rc = filemap_fdatawrite_range(mapping, start, end);
+	if (cifs_wait_writeback_killable(mapping, start, end))
+		return -EINTR;
+	rc2 = file_check_and_advance_wb_err(file);
+	if (!rc)
+		rc = rc2;
+	return rc;
+}
+
 /*
  * write a region of pages back to the server
  */
@@ -3386,7 +3425,7 @@ int cifs_strict_fsync(struct file *file,
 	struct inode *inode = file_inode(file);
 	struct cifs_sb_info *cifs_sb = CIFS_SB(inode->i_sb);
 
-	rc = file_write_and_wait_range(file, start, end);
+	rc = cifs_file_write_and_wait_killable(file, start, end);
 	if (rc) {
 		trace_cifs_fsync_err(inode->i_ino, rc);
 		return rc;
@@ -3439,7 +3478,7 @@ int cifs_fsync(struct file *file, loff_t
 	struct inode *inode = file_inode(file);
 	struct cifs_sb_info *cifs_sb = CIFS_FILE_SB(file);
 
-	rc = file_write_and_wait_range(file, start, end);
+	rc = cifs_file_write_and_wait_killable(file, start, end);
 	if (rc) {
 		trace_cifs_fsync_err(file_inode(file)->i_ino, rc);
 		return rc;
@@ -3474,25 +3513,6 @@ fsync_exit:
 	return rc;
 }
 
-static int cifs_wait_writeback_killable(struct address_space *mapping)
-{
-	struct folio_batch fbatch;
-	pgoff_t index = 0;
-	int rc = 0;
-
-	folio_batch_init(&fbatch);
-	while (!rc &&
-	       filemap_get_folios_tag(mapping, &index, (pgoff_t)-1,
-				      PAGECACHE_TAG_WRITEBACK, &fbatch)) {
-		for (unsigned int i = 0;
-		     !rc && i < folio_batch_count(&fbatch); i++)
-			rc = folio_wait_writeback_killable(fbatch.folios[i]);
-		folio_batch_release(&fbatch);
-		cond_resched();
-	}
-	return rc;
-}
-
 /*
  * As file closes, flush all cached write data for this inode checking
  * for write behind errors.
@@ -3506,7 +3526,7 @@ int cifs_flush(struct file *file, fl_own
 	if (file->f_mode & FMODE_WRITE) {
 		rc = filemap_fdatawrite(mapping);
 		if (fatal_signal_pending(current) ||
-		    cifs_wait_writeback_killable(mapping))
+		    cifs_wait_writeback_killable(mapping, 0, LLONG_MAX))
 			return 0;
 		rc2 = filemap_check_errors(mapping);
 		if (!rc)


