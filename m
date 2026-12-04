Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389090;
	b=xvS3X39kV5Sp0xzSMMvSKXFKzLK8RPo1wBPp6NncFsRyU48OXlfarzf9Q8gcd+nkeyaW
	 /v+3FZ4hkm8TiBOK9agScO9UEVlj7UkySAkZre2UemDkci9PHSu6lnlyRqfAH5v1waWqO
	 dnYcnTR5WaedAVHC1SPk9yGLCTxCSwM1qVLCBIkCg8OE7yt2oBdYJM32EQTeJSBPgLiEz
	 FwdUqe25zHMEqqxBwEWaMka4kXlM6a+lz+q7TS6VKc/1UO+13QItNw/EKvDyekMVPKfYm
	 1vFfyBxFhDt/UrrdgfSXsw5xEdfqtpiyfFiYBF/miSP9fM00lFjsrFu0tGmx3CoqYLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389090;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RCgM0RP6jRtm8/PWf4AciTinfMo9tYMXDSKf490b/1w=;
	b=4ASRyJv1slCgxEtsyx8xfglFopEjz07h0dBVksKOuGE0EXWiu25z381NKt6MmctNDH8E
	 FZAKAvLGh07okKKXGjFaUAkXiwZZBWx6Rb0D18H8Itnl3ilu8qKViD9pJT5zO+pWJi60K
	 4xQfwiKsJIN6cFMwYF0jG8yZKOFdhu+nIBbT0jpgCAqMjgH6c0h7SpaxTUWnzk3dyQR0i
	 /6yYhm7LQFDeBRPYwFnktaA8MQcJU2seppbeoeKnIfg+90mOEpQRwTH2V/j2EtqzXX9Kc
	 7ERgtvZIpUKjtc4sY1BFh8KPqlpOMFo4A7dbbfMUlwP7aTJCPx+5HbAPW9Kh2TS48/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p+KLrWHU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C63606A322;
	Fri,  4 Dec 2026 12:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p+KLrWHU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C682F1F00A0A;
	Fri,  4 Dec 2026 12:58:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389090;
	bh=RCgM0RP6jRtm8/PWf4AciTinfMo9tYMXDSKf490b/1w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p+KLrWHUixVqXj/pG6dJTB655KVOW6QJWrzATc/9cJXlNc3dDf518mBOlAFLCUUvG
	 4iXBgljmVhDFtlyPUB9B5KVP1mJM9wDs4TEaprA0FsD4GCgcTKh+tsUkwygTo6xLyO
	 pUnlR+jYBxAAMwOkB5t3KnxwSmF3SLWXpG8Pd53k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0862/1059] btrfs: do not utilize goto to implement delayed inode ref deletion
Date: Fri,  4 Dec 2026 19:06:33 +0900
Message-ID: <20261204100706.352456539@linuxfoundation.org>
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

From: Qu Wenruo <wqu@suse.com>

[ Upstream commit 9ba7c686feb04f16088ca4523c204ed49b07fc0a ]

[PROBLEM]
The function __btrfs_update_delayed_inode() is doing something not
meeting the code standard of today:

	path->slots[0]++
	if (path->slots[0] >= btrfs_header_nritems(leaf))
		goto search;
again:
	if (!is_the_target_inode_ref())
		goto out;
	ret = btrfs_delete_item();
	/* Some cleanup. */
	return ret;

search:
	ret = search_for_the_last_inode_ref();
	goto again;

With the tag named "again", it's pretty common to think it's a loop, but
the truth is, we only need to do the search once, to locate the last
(also the first, since there should only be one INODE_REF or
INODE_EXTREF now) ref of the inode.

[FIX]
Instead of the weird jumps, just do them in a stream-lined fashion.
This removes those weird labels, and add extra comments on why we can do
the different searches.

Reviewed-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: Qu Wenruo <wqu@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Stable-dep-of: 3100f46985fd ("btrfs: fix delayed inode count leak after failure to delete inode ref")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/delayed-inode.c | 45 +++++++++++++++++++++-------------------
 1 file changed, 24 insertions(+), 21 deletions(-)

diff --git a/fs/btrfs/delayed-inode.c b/fs/btrfs/delayed-inode.c
index 05a138e96e77a..c8bf2f9c84471 100644
--- a/fs/btrfs/delayed-inode.c
+++ b/fs/btrfs/delayed-inode.c
@@ -1029,14 +1029,33 @@ static int __btrfs_update_delayed_inode(struct btrfs_trans_handle *trans,
 	if (!test_bit(BTRFS_DELAYED_NODE_DEL_IREF, &node->flags))
 		goto out;
 
-	path->slots[0]++;
-	if (path->slots[0] >= btrfs_header_nritems(leaf))
-		goto search;
-again:
+	/*
+	 * Now we're going to delete the INODE_REF/EXTREF, which should be the
+	 * only one ref left.  Check if the next item is an INODE_REF/EXTREF.
+	 *
+	 * But if we're the last item already, release and search for the last
+	 * INODE_REF/EXTREF.
+	 */
+	if (path->slots[0] + 1 >= btrfs_header_nritems(leaf)) {
+		key.objectid = node->inode_id;
+		key.type = BTRFS_INODE_EXTREF_KEY;
+		key.offset = (u64)-1;
+
+		btrfs_release_path(path);
+		ret = btrfs_search_slot(trans, root, &key, path, -1, 1);
+		if (ret < 0)
+			goto err_out;
+		ASSERT(ret > 0);
+		ASSERT(path->slots[0] > 0);
+		ret = 0;
+		path->slots[0]--;
+		leaf = path->nodes[0];
+	} else {
+		path->slots[0]++;
+	}
 	btrfs_item_key_to_cpu(leaf, &key, path->slots[0]);
 	if (key.objectid != node->inode_id)
 		goto out;
-
 	if (key.type != BTRFS_INODE_REF_KEY &&
 	    key.type != BTRFS_INODE_EXTREF_KEY)
 		goto out;
@@ -1063,22 +1082,6 @@ static int __btrfs_update_delayed_inode(struct btrfs_trans_handle *trans,
 		btrfs_abort_transaction(trans, ret);
 
 	return ret;
-
-search:
-	btrfs_release_path(path);
-
-	key.type = BTRFS_INODE_EXTREF_KEY;
-	key.offset = -1;
-
-	ret = btrfs_search_slot(trans, root, &key, path, -1, 1);
-	if (ret < 0)
-		goto err_out;
-	ASSERT(ret);
-
-	ret = 0;
-	leaf = path->nodes[0];
-	path->slots[0]--;
-	goto again;
 }
 
 static inline int btrfs_update_delayed_inode(struct btrfs_trans_handle *trans,
-- 
2.53.0



