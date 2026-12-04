Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383540;
	b=wpUJdVdR1SBy6prX/7DQuPX2NMMiFyTszZHDB/VKtwXNNk6XVXlv3Akp+y9jrf1VxHUh
	 jQ/FFR6mT+Ypn4dPjFdJROx0j9WvbDnki1ClWwltBxf9gva21L9etcX9UVBfVgKixSprD
	 U7H3Y+Qw6FPPYJRlg5HnE/kzBS/CbGAD7cVqDqdaYEyTp8tbJaGIzVjMaxisy+KO08140
	 K8dxG4Orug/1gJaWZmdWVdN0OYvx6aAIbTRTfOGthkSYM4knOpbcVg89k3gMtlYV1Qrh0
	 7g9JibYHsqMpbkYp3aR7vkt/ZVYL4NH/npT72HL6Je54xcQukzyh0mEcsEc/WUYJsDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383540;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=84stj0ryACfdaHoIlXLyi96sJ7aR7i6x0Z5yHOk9O2A=;
	b=wcGNF0f1pZWYydLAjQROl3fhrrIg8eYKKPSijnQezHHDK3prfgNnEiSEkkCiap3Pv4kW
	 rA0mkH1sBjpMb4h7zjszCKVAuRuGKlkHgr+zNdcLupPJD+MN9UKS49VBJjebTxXYtIIFl
	 sBfM0SI539zxWCiAEZV4/lC+Gq/l9IlWK1OAlyA9CAHfqun7OkkmYWHGzrbh9yuEmgQsR
	 dFWb1l3/mastXgQjZlCQesZku7Hh+FN0xKXToBFRG3sBwttvo3TU6DwTmUbJQpZSl9Iok
	 2EAVPs1c9fFA//AdjegRPRYTcAjwIPrf4sTLASupZIRq08OWfnYEpUmHaq8HNJmHS5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fp7z8pnm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942C0606A322;
	Fri,  4 Dec 2026 11:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fp7z8pnm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 050BA1F000C2;
	Fri,  4 Dec 2026 11:25:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383540;
	bh=84stj0ryACfdaHoIlXLyi96sJ7aR7i6x0Z5yHOk9O2A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fp7z8pnmJgOA5M5YRw5nCDEkoW5VKwa76g4EU5z8SNGkrnp7Y1Vt3gMNyhi6IJpCV
	 5hr7UnHSlrMajYrgLwlEG8LNuzJG/KtlLXaR9dnYIU8Wkq74K/7YuGg4aX1EHZBcic
	 F+ZnckYVqex7kkdm3YsXgCVFr2DvErvb3rpA8qNk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Vacek <neelx@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 264/555] btrfs: unfold transaction abort at __btrfs_update_delayed_inode()
Date: Fri,  4 Dec 2026 19:05:07 +0900
Message-ID: <20261204100619.158872813@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 508bdbae29a0a..7fc46c69583de 100644
--- a/fs/btrfs/delayed-inode.c
+++ b/fs/btrfs/delayed-inode.c
@@ -1030,8 +1030,16 @@ static int __btrfs_update_delayed_inode(struct btrfs_trans_handle *trans,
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
@@ -1057,8 +1065,10 @@ static int __btrfs_update_delayed_inode(struct btrfs_trans_handle *trans,
 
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
@@ -1080,21 +1090,14 @@ static int __btrfs_update_delayed_inode(struct btrfs_trans_handle *trans,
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



