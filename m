Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917755;
	b=EFfTNFDNKS7SntLuUVuLv4ML56Yzo0E5X6dBAy9Pd6hGrrC8tfAUwDKORZhzPlo3VbXi
	 4IoKF/A5zPQGCL9KBaW4thCbdftI4RBkUbBeezZsYbjoUIRxeUEDp0JSBVesuB4UvL17O
	 aUplXOU50HpFjOKACCN8KhBj38/jCBEjz/sXe+8h7LoKtW4UtXibyRjPcNisT618TIKQu
	 r0uVKu6KuUfZ+3Q1fHKtXZlyKY2SFpDb7sUgCchPDhmVfwtT60eBonqb5j/VnQ8YbZ72p
	 tySykYHFPCm1YRsHarkXdCMJoCW73xboeS7S3gS63ffitDQJMAVyfDPmcq/+hIIam3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917755;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ajamOp9IRoUJPavtW0YlRf/88OPgY3Xv8UeJqnSBq8g=;
	b=uOZw6G0KmduvyVFw9sQKcvWg+QFD4BoHJlI2v4uBnRnhKJAAN0adou5JRTt0TfNPD68n
	 O7jcm1l2XUYqtUP1JEstwIf8DETPXA1EK85BzonKe2Wuvqq13rzKMUt7fseVlSJ2Fo+wU
	 UGz4/unhJADW281aJI0+sbEBGOCbAPY+1Kebx0bUxMtn5ARasVJKH9uSipOb5uUC5YOGK
	 Uajt2A7XWb5n81asBq/OJ27CgzeIXcWj3Qe17O/NjdvxggJwl29FWPt7rxMXDHDgDWQCD
	 Ei4UpsBweKrwpFPwx0M9tl/KgeLmXSgxaSkh05UfjHmJ8yTzGMyeOy/HQhsj3O9TqkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W4OHtk8I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCBC606A31D;
	Thu, 10 Dec 2026 15:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W4OHtk8I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C4541F0092B;
	Thu, 10 Dec 2026 15:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917755;
	bh=ajamOp9IRoUJPavtW0YlRf/88OPgY3Xv8UeJqnSBq8g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W4OHtk8I29Nx7wCs+Y+XRM39m4RBfdlp5YXG4xNdOlOhUfA4ztr00uWQzoNpxPIbq
	 7FnADOPGZ6vCkmFzTg15IPf08jyl6ZXWdwJ75umVq47e3VFXbdemrJEBpZi1bmdLVK
	 OOHDrfUr/VClBNjR8eB//mPZ1E9/tLmJiYAQxb0M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fredric Cover <fredric.cover.lkernel@gmail.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 341/443] smb: client: fix double conversion of DFS path in setup_dfs_ref()
Date: Thu, 10 Dec 2026 14:39:04 +0100
Message-ID: <20261210134029.167957920@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Fredric Cover <fredric.cover.lkernel@gmail.com>

[ Upstream commit 92509ce64ffff02d05fe9f3c82b889e1cc500076 ]

setup_dfs_ref() converts the path from the mount charset to the DFS
cache charset (utf8) via dfs_get_path(), and then passes that already
converted string to dfs_get_referral().  dfs_cache_find() converts its
input again, assuming it is still in the mount charset.

When the mount charset is not utf8 (iocharset=iso8859-1, or a kernel
built with a non-utf8 CONFIG_NLS_DEFAULT) and the DFS path contains
non-ASCII characters, the utf8 bytes are interpreted as mount-charset
characters and encoded a second time.  For example, "é" is sent as
c3 83 c2 a9 instead of c3 a9.  The server then fails the second-level
referral with STATUS_OBJECT_PATH_NOT_FOUND and the mount fails with
-ENOENT, even though the path exists.

Pass the unconverted path to dfs_get_referral() so that it is converted
exactly once.

Such mounts now get past the second-level referral and reach
dfs_parse_target_referral(), which is why this change depends on
"smb: client: fix out-of-bounds read in dfs_parse_target_referral()".

Tested with a Samba DFS root containing a link named "café", mounted
with iocharset=iso8859-1 and the single Latin-1 byte 0xe9 in the path:
before, the mount failed with -ENOENT; with both patches applied, it
succeeds.

Signed-off-by: Fredric Cover <fredric.cover.lkernel@gmail.com>
Cc: stable@vger.kernel.org
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ sashal: Adapted the setup_dfs_ref() change to use full_path + 1 in the separate link referral lookup and the caller's canonical path in dfs_cache_update_tgthint(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/connect.c   |  5 ++---
 fs/smb/client/dfs_cache.c | 22 ++++++----------------
 fs/smb/client/dfs_cache.h |  3 +--
 3 files changed, 9 insertions(+), 21 deletions(-)

diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 8d2a586f9631c..a04d502d454f5 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -3797,8 +3797,7 @@ static int connect_dfs_target(struct mount_ctx *mnt_ctx, const char *full_path,
 	if (!rc) {
 		if (cifs_is_referral_server(mnt_ctx->tcon, &ref))
 			set_root_ses(mnt_ctx);
-		rc = dfs_cache_update_tgthint(mnt_ctx->xid, mnt_ctx->root_ses, cifs_sb->local_nls,
-					      cifs_remap(cifs_sb), ref_path, tit);
+		rc = dfs_cache_update_tgthint(mnt_ctx->xid, mnt_ctx->root_ses, ref_path, tit);
 	}
 
 out:
@@ -3875,7 +3874,7 @@ static int __follow_dfs_link(struct mount_ctx *mnt_ctx)
 
 	/* Get referral from dfs link */
 	rc = dfs_cache_find(mnt_ctx->xid, mnt_ctx->root_ses, cifs_sb->local_nls,
-			    cifs_remap(cifs_sb), mnt_ctx->leaf_fullpath + 1, NULL, &tl);
+			    cifs_remap(cifs_sb), full_path + 1, NULL, &tl);
 	if (rc)
 		goto out;
 
diff --git a/fs/smb/client/dfs_cache.c b/fs/smb/client/dfs_cache.c
index f61ea70e81092..21c49b94c0d78 100644
--- a/fs/smb/client/dfs_cache.c
+++ b/fs/smb/client/dfs_cache.c
@@ -1057,35 +1057,27 @@ int dfs_cache_noreq_find(const char *path, struct dfs_info3_param *ref,
  *
  * @xid: syscall id
  * @ses: smb session
- * @cp: codepage
- * @remap: type of character remapping for paths
- * @path: path to lookup in DFS referral cache
+ * @path: canonical DFS path to lookup in DFS referral cache
  * @it: DFS target iterator
  *
  * Return zero if the target hint was updated successfully, otherwise non-zero.
  */
 int dfs_cache_update_tgthint(const unsigned int xid, struct cifs_ses *ses,
-			     const struct nls_table *cp, int remap, const char *path,
-			     const struct dfs_cache_tgt_iterator *it)
+			     const char *path, const struct dfs_cache_tgt_iterator *it)
 {
 	struct cache_dfs_tgt *t;
 	struct cache_entry *ce;
-	const char *npath;
 	int rc = 0;
 
-	npath = dfs_cache_canonical_path(path, cp, remap);
-	if (IS_ERR(npath))
-		return PTR_ERR(npath);
-
-	cifs_dbg(FYI, "%s: update target hint - path: %s\n", __func__, npath);
+	cifs_dbg(FYI, "%s: update target hint - path: %s\n", __func__, path);
 
-	rc = cache_refresh_path(xid, ses, npath);
+	rc = cache_refresh_path(xid, ses, path);
 	if (rc)
-		goto out_free_path;
+		return rc;
 
 	down_write(&htable_rw_lock);
 
-	ce = lookup_cache_entry(npath);
+	ce = lookup_cache_entry(path);
 	if (IS_ERR(ce)) {
 		rc = PTR_ERR(ce);
 		goto out_unlock;
@@ -1107,8 +1099,6 @@ int dfs_cache_update_tgthint(const unsigned int xid, struct cifs_ses *ses,
 
 out_unlock:
 	up_write(&htable_rw_lock);
-out_free_path:
-	kfree(npath);
 	return rc;
 }
 
diff --git a/fs/smb/client/dfs_cache.h b/fs/smb/client/dfs_cache.h
index 52070d1df1897..d94326091e078 100644
--- a/fs/smb/client/dfs_cache.h
+++ b/fs/smb/client/dfs_cache.h
@@ -36,8 +36,7 @@ int dfs_cache_find(const unsigned int xid, struct cifs_ses *ses, const struct nl
 int dfs_cache_noreq_find(const char *path, struct dfs_info3_param *ref,
 			 struct dfs_cache_tgt_list *tgt_list);
 int dfs_cache_update_tgthint(const unsigned int xid, struct cifs_ses *ses,
-			     const struct nls_table *cp, int remap, const char *path,
-			     const struct dfs_cache_tgt_iterator *it);
+			     const char *path, const struct dfs_cache_tgt_iterator *it);
 int dfs_cache_noreq_update_tgthint(const char *path, const struct dfs_cache_tgt_iterator *it);
 int dfs_cache_get_tgt_referral(const char *path, const struct dfs_cache_tgt_iterator *it,
 			       struct dfs_info3_param *ref);
-- 
2.53.0



