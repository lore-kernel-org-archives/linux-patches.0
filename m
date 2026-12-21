Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869615;
	b=tuc4LXNv6ZJ9i7ZJPxh/wsgVmtq7L5E1+kHU4vnCKcajMlPOp3x4sfTYtCCPeGbm6XPy
	 1IKBUg+G86FKpC+Gk4CFFM2h2tCiuTcxZhMEqgjldRAn96zrumVTvXxjN06+vrl/4ISDP
	 j8lPDip7j3r3svkeE0+w1vx3WDw3P+7akOEjhYG0U46FB0TYjbwB5/je8KNelf2JWrpdM
	 WBFKumPV04HwHyceg8L9QEK0svxbW1Ro6W8eJi8Aw4wAQfibKzaXK4pRafZl/BZ7SYHGW
	 tLM+4jW23eo4BvVLrVCKfZ/Ao3XgsdL5hhNtnbV6p4X3dthjUBKFCt/2O6lZwuFtE2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869615;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SDO9KZcqYNXCUcFxLIs2ltfaHbkwPlfeKIGtphOa/l4=;
	b=x1LJIJNjbWRVYaWc53z/mVCFLV3NktULUSVmeEkAtROpqOVj4XLM1LgwhOFacf1QnLiC
	 uBYdYOFdzB1ur4wup24VzyznyQuLDu6vMdBCEARaE/91rfqjjX5TqvTSa6WSOheCpVyZw
	 5yRFJuBd7hKe8RDvrcNOzVm8rGw2V3eu/46A2V+1j0H7k0abBP5BZyrx9Cs2JKR6KJii/
	 1H/EX8U+FKiFEg+7ecmXBeZXHixvHx5HC6KQm+PHhq6dSBKVg63LtD2MIgfBHqkymP9sV
	 SZ52nfj9AXzjtg6hB/a9eRzCioRsNpMzS9B8Wb255MXTZHLpCgIMqE+9eq4z4zU/HVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mafe9A3+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFE5606A31A;
	Mon, 21 Dec 2026 16:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mafe9A3+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 208361F000D9;
	Mon, 21 Dec 2026 16:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869615;
	bh=SDO9KZcqYNXCUcFxLIs2ltfaHbkwPlfeKIGtphOa/l4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mafe9A3+8yCGiEs57N5WA8COAJSdVq4g5jVk8eJg0NOITdDm+SqvVsySmJsatjm7X
	 p6bN2HkqIgzk8uEVKfxiJaQsYiTNedh2seyV21NkvVzbW+eJDJ7pkDR93lJzKPudwK
	 nC2N7ke4YRMK12rNBBXnW1XEmXBtKGNYKtfTtyQ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Howells <dhowells@redhat.com>,
	Steve French <sfrench@samba.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Enzo Matsumiya <ematsumiya@suse.de>,
	linux-cifs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Steve French <stfrench@microsoft.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 106/336] cifs: Scripted clean up fs/smb/client/dfs_cache.h
Date: Mon, 21 Dec 2026 16:50:47 +0100
Message-ID: <20261221155105.797235268@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: David Howells <dhowells@redhat.com>

[ Upstream commit fcc9f8cc812db02ab9c9fd41143c66d659dfc40c ]

Remove externs, correct argument names and reformat declarations.

Signed-off-by: David Howells <dhowells@redhat.com>
cc: Steve French <sfrench@samba.org>
cc: Paulo Alcantara <pc@manguebit.org>
cc: Enzo Matsumiya <ematsumiya@suse.de>
cc: linux-cifs@vger.kernel.org
cc: linux-fsdevel@vger.kernel.org
cc: linux-kernel@vger.kernel.org
Acked-by: Enzo Matsumiya <ematsumiya@suse.de>
Signed-off-by: Steve French <stfrench@microsoft.com>
Stable-dep-of: eaf10afc0cb3 ("smb: client: convert DFS prefix from cache charset on reconnect")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/dfs_cache.h | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/fs/smb/client/dfs_cache.h b/fs/smb/client/dfs_cache.h
index 18a08a2ca93ba..c99dc3546c700 100644
--- a/fs/smb/client/dfs_cache.h
+++ b/fs/smb/client/dfs_cache.h
@@ -37,17 +37,22 @@ int dfs_cache_init(void);
 void dfs_cache_destroy(void);
 extern const struct proc_ops dfscache_proc_ops;
 
-int dfs_cache_find(const unsigned int xid, struct cifs_ses *ses, const struct nls_table *cp,
-		   int remap, const char *path, struct dfs_info3_param *ref,
+int dfs_cache_find(const unsigned int xid, struct cifs_ses *ses,
+		   const struct nls_table *cp, int remap, const char *path,
+		   struct dfs_info3_param *ref,
 		   struct dfs_cache_tgt_list *tgt_list);
 int dfs_cache_noreq_find(const char *path, struct dfs_info3_param *ref,
 			 struct dfs_cache_tgt_list *tgt_list);
-void dfs_cache_noreq_update_tgthint(const char *path, const struct dfs_cache_tgt_iterator *it);
-int dfs_cache_get_tgt_referral(const char *path, const struct dfs_cache_tgt_iterator *it,
+void dfs_cache_noreq_update_tgthint(const char *path,
+				    const struct dfs_cache_tgt_iterator *it);
+int dfs_cache_get_tgt_referral(const char *path,
+			       const struct dfs_cache_tgt_iterator *it,
 			       struct dfs_info3_param *ref);
-int dfs_cache_get_tgt_share(char *path, const struct dfs_cache_tgt_iterator *it, char **share,
-			    char **prefix);
-char *dfs_cache_canonical_path(const char *path, const struct nls_table *cp, int remap);
+int dfs_cache_get_tgt_share(char *path,
+			    const struct dfs_cache_tgt_iterator *it,
+			    char **share, char **prefix);
+char *dfs_cache_canonical_path(const char *path, const struct nls_table *cp,
+			       int remap);
 int dfs_cache_remount_fs(struct cifs_sb_info *cifs_sb);
 void dfs_cache_refresh(struct work_struct *work);
 
-- 
2.53.0



