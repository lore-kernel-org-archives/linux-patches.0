Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389093;
	b=mbY/NMO8Uac1oMV6CrM5No/7HaO/O0TmAsiOVqfCT3HpPNWZTgx1OUWdTy4heDxoo+as
	 g360AQZNH/kIfy/K2kHK0ds4As41USla46ZeBbW791ipgobWcjcyZcbmQYFuGfbdoWwlw
	 4fs+pth/wTkPtuRcmKO5p5kSLpLaysy1rIfB2cqbzLr5c23i7Cd5dF6hu+MAdp2iqDX9M
	 E0Hia51ablROtoBXVClk8wQ7lZuXXqgHRQQVIE6SJZj4SPpKmssBok2e1qRWxpRb26XWb
	 2XbeMGGryYO2TfA+NgD2Drz6LWNEU1JWGRJHZY77PXkxgTFaeZq0qGvBZgxyhLyT5tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389093;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XD+34IYCQYtKQ7ERXxSZ+HopbIHgbgDFbxZCCCWgQws=;
	b=N2ZS2ktjJfyGlb7l23MMG7/ZvV+d9yJ1yRKtxCUd30LEp2Y0sRneKN5mVaCvuwda70h0
	 znn+oSVZdR31W+x0WF9cfbXCmrT5IbAefygb0EE1roFDcd6c38N21pH6T72sIJdfw6DMw
	 6LIg4r9lhnT5r9z+fJV3kCpp0D2t+XkHYUypWuaeswiAjEeGiLLA7nUIHYavTIDFy6cVI
	 zsnzEWHbZXKJZ8/fUOLRSISdOdYUpqDauUKK8XZPaFtWYzWpbiRQ+EwAHA+kp+8cppYnh
	 1LDbngIivtbCpiLFmk7kHSpe4e4Touy/Tg/aTwacxGFerINGqexnpttCDQEBBL7UUkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lihiy8y3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59CB606A322;
	Fri,  4 Dec 2026 12:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lihiy8y3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68D551F00931;
	Fri,  4 Dec 2026 12:58:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389092;
	bh=XD+34IYCQYtKQ7ERXxSZ+HopbIHgbgDFbxZCCCWgQws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lihiy8y3DHjrhowCrl7ulURjtZqnYtjcpRAGYxW+svaUvg3sQntWt8QyTG0l/FZ+j
	 Or6CWz66VnlrXKmmT0Pu3LyxOZpM4tZ28dlcOjtt2x9tn7o4/IuvIWxEQzHEFDEtgV
	 4o6KrveiRq0PBBNSNpz1xqPZrtgzmZCWpmfvu3Ko=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Vacek <neelx@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0863/1059] btrfs: unfold transaction abort at __btrfs_update_delayed_inode()
Date: Fri,  4 Dec 2026 19:06:34 +0900
Message-ID: <20261204100706.376561737@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit 35bb03e57aa7d1ed8203b802d306089d64664d52 ]

We have a common error path where we abort the transaction, but like this
in case we get a transaction abort stack trace we don't know exactly which
previous function call failed. Instead abort the transaction after any
function call that returns an error, so that we can easily identify which
function failed.

Reviewed-by: Daniel Vacek <neelx@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Stable-dep-of: 3100f46985fd ("btrfs: fix delayed inode count leak after failure to delete inode ref")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/delayed-inode.c | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/fs/btrfs/delayed-inode.c b/fs/btrfs/delayed-inode.c
index c8bf2f9c84471..269326633d1a9 100644
--- a/fs/btrfs/delayed-inode.c
+++ b/fs/btrfs/delayed-inode.c
@@ -1016,8 +1016,16 @@ static int __btrfs_update_delayed_inode(struct btrfs_trans_handle *trans,
 	ret = btrfs_lookup_inode(trans, root, path, &key, mod);
 	if (ret > 0)
 		ret = -ENOENT;
-	if (ret < 0)
+	if (ret < 0) {
+		/*
+		 * If we fail to update the delayed inode we need to abort the
+		 * transaction, because we could leave the inode with the
+		 * improper counts behind.
+		 */
+		if (ret != -ENOENT)
+			btrfs_abort_transaction(trans, ret);
 		goto out;
+	}
 
 	leaf = path->nodes[0];
 	inode_item = btrfs_item_ptr(leaf, path->slots[0],
@@ -1043,8 +1051,10 @@ static int __btrfs_update_delayed_inode(struct btrfs_trans_handle *trans,
 
 		btrfs_release_path(path);
 		ret = btrfs_search_slot(trans, root, &key, path, -1, 1);
-		if (ret < 0)
+		if (ret < 0) {
+			btrfs_abort_transaction(trans, ret);
 			goto err_out;
+		}
 		ASSERT(ret > 0);
 		ASSERT(path->slots[0] > 0);
 		ret = 0;
@@ -1066,21 +1076,14 @@ static int __btrfs_update_delayed_inode(struct btrfs_trans_handle *trans,
 	 * in the same item doesn't exist.
 	 */
 	ret = btrfs_del_item(trans, root, path);
+	if (ret < 0)
+		btrfs_abort_transaction(trans, ret);
 out:
 	btrfs_release_delayed_iref(node);
 	btrfs_release_path(path);
 err_out:
 	btrfs_delayed_inode_release_metadata(fs_info, node, (ret < 0));
 	btrfs_release_delayed_inode(node);
-
-	/*
-	 * If we fail to update the delayed inode we need to abort the
-	 * transaction, because we could leave the inode with the improper
-	 * counts behind.
-	 */
-	if (ret && ret != -ENOENT)
-		btrfs_abort_transaction(trans, ret);
-
 	return ret;
 }
 
-- 
2.53.0



