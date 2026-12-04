Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386401;
	b=iCWZ+v4NIQx0+7lt3UlKUq7kxYzf6Op57SUHg2IxtpTIwZNuNbR//v7Fa/tfr1qukx4b
	 d397UlJ1ipLy4cgXSLbolyh2YO9mJk8ur3TDlYlOaFn40xRs3JeZnPWFj6FzbNSuYLQTc
	 zquPiUeCz9yepG9BtxkP0gsK0qiCQrgtTGhhm1Dif3Y3OzpBT2p5YZrQJrzz4tQJtUE3N
	 QKTl/NYjbXao/LHVTY4h9F2dlpfAZ7UXAjATlvnKbLDz007byHCAIHfTqPANLZC4/XX4y
	 rYWU1NnipeS+kY0UDWnCydR1OmU1+iUAdODimVKk3IYE45ycz7cxWZe/uUKnNLtoqQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386401;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rPfPN30M+y9OERRCImMmgPgLCX2O1LP/g6aSRxGw6Rk=;
	b=FJI7cjrnl3leuQOTuuhf8BQIN3wPVhPrkM5ejt35rWhXECzDLdEgq/U8QVpt/lavcZu8
	 IPQkU9aPf9ghPjnBuuijbnMpuqvyAypfmDR2aM/6/AhtoF0Cv7g4bHSDiKel6EAZZDXtJ
	 0iyr+kDCW2bnmkuDRyfRe5RVinWe1WyLVC3yDqlzHU9xmkcEG5S3TEa7LpwmtsRmYQCHr
	 rUbv0NhExua/MvP5go4ibF6nDCO64FTlqtW/hPmZtTNcEWyWLmzWGQAWsr/pR61I2Adwe
	 4xDZZuhMUK2VwaPgN75CISPaxXHLwfJ4RIaLtRvZxQlWE8o/+Lh4Vlo/qm5YlSt5IMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PbX7gAt3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B11606A322;
	Fri,  4 Dec 2026 12:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PbX7gAt3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB72F1F000C2;
	Fri,  4 Dec 2026 12:13:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386401;
	bh=rPfPN30M+y9OERRCImMmgPgLCX2O1LP/g6aSRxGw6Rk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PbX7gAt3BTxsdbeWA+NVtG6+KE84lDsySvlSIBkVomh7mfZAKm/CDRstLueE55mke
	 TKke+iJikSsLtT+qK1SO9L+dzmYPPD8TakU5BR0pVhoNU5AFcdCLpjAHxxla/zS5Fi
	 tdUqCGyxhbPYpRC5eamMyZ59kEJIGB8vMwSb14wo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Vacek <neelx@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0947/1167] btrfs: unfold transaction abort at __btrfs_update_delayed_inode()
Date: Fri,  4 Dec 2026 19:06:14 +0900
Message-ID: <20261204100726.859036573@linuxfoundation.org>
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
index 77c1173754806..e16b0e581e5fe 100644
--- a/fs/btrfs/delayed-inode.c
+++ b/fs/btrfs/delayed-inode.c
@@ -1020,8 +1020,16 @@ static int __btrfs_update_delayed_inode(struct btrfs_trans_handle *trans,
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
@@ -1047,8 +1055,10 @@ static int __btrfs_update_delayed_inode(struct btrfs_trans_handle *trans,
 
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
@@ -1070,21 +1080,14 @@ static int __btrfs_update_delayed_inode(struct btrfs_trans_handle *trans,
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



