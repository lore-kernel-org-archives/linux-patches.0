Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386403;
	b=HIRP1q6CPUQXIrSOdKYQb7fR3VDm5qXmxIC3LX4LHS3cnsnvhhvJDgBes5ZkDKtTv9pC
	 l0D4b//Yu9bRKxQLxD+w4JJLxJFS937DJsSL1Ql0btEQcyB8ulvkBKJkjHIkpplWIyeyi
	 NvW2DBzRx+CIWTIkCJv8Jlbb4scPg3Ko7mHHSlO4qM/SG+MbBEc/Bl3Ims/tPglav4xeL
	 8aIL9aj/2scBKkKrjXR/RFdwbu0yBVEE1feSPD/Q1P3fnItUnE/QBaqT0bESrvtncCzGq
	 mAOa85bTGDeGwO84+sNwZdi2zakau0BRoTJWpfB8cx2ORNgBg2FT6zmWe/wPPvHKQOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386403;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MfXgsTe4dD3w/PrAdLVrLHfF4xmE+83ecjSlm5THFP0=;
	b=kLrDUylIwXpUWX06dLEqAjk/8KhXFVThXrc9kTTKk+1xB9o6M/ixzUE5NodcIaOdz+6p
	 0jYJW5JeFiKIuiwLhjBRiFWfUl1LS0lFlr5Z1U8uYg6jo7hjL/u2d3yeIBdZiA5uahiFM
	 4Yhc5K+KppMv4jxc2Y8E+10keRgCG2/NHvc+ZDUQfg/xf3EEmeRQNJIVFn+02rXcuvKXn
	 Ibb9M6i2oJqCL1EtQfsl2Ammgx5tVQCq63EnbVdwZRN2NzlBulofg9p7Ou4GksSd4BAcc
	 lhkOavpPyjHSxaO0QuKW0Hd1kGn1ugRcPxWDua98Qc41CL9Y1ucCi6KDCiMj4X99Thw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xjIlE9nc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB62A606A322;
	Fri,  4 Dec 2026 12:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xjIlE9nc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 141D21F000CE;
	Fri,  4 Dec 2026 12:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386403;
	bh=MfXgsTe4dD3w/PrAdLVrLHfF4xmE+83ecjSlm5THFP0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xjIlE9ncmyvr0Ibermn3dAj00X5xlyO3Ne2SclggsogIIup+K7zjiJ+qU7CVSOkWD
	 Q+Xn/PPbUdTnPumPNXsA9v6eEa7aLScPo/Cv45iVaudCozo/jTQ7AJHLSh6nFqPSTS
	 CD6vHhEkYyUU0YgtPGoVLicFxUZUn8Kjeia68gaI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0948/1167] btrfs: fix delayed inode count leak after failure to delete inode ref
Date: Fri,  4 Dec 2026 19:06:15 +0900
Message-ID: <20261204100726.883563879@linuxfoundation.org>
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

[ Upstream commit 3100f46985fd14148e79a0e79912180934ef7231 ]

When updating a delayed inode, if we have an inode ref to delete (the flag
BTRFS_DELAYED_NODE_DEL_IREF is set) and we fail the deletion of the inode
ref item (if it's in another leaf), we abort the transaction and then
never release the delayed count for the inode ref deletion (by calling
btrfs_release_delayed_iref()), resulting in a permanent leak of the
delayed inode.

Fix this by jumping to the 'out' label instead and removing the now no
longer necessary 'err_out' label.

Fixes: 67de11769bd5 ("Btrfs: introduce the delayed inode ref deletion for the single link inode")
Link: https://sashiko.dev/#/bug/linux-3520c6eb-7928-477d-b369-9caff2b98d10
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/delayed-inode.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/btrfs/delayed-inode.c b/fs/btrfs/delayed-inode.c
index e16b0e581e5fe..6b58af351380a 100644
--- a/fs/btrfs/delayed-inode.c
+++ b/fs/btrfs/delayed-inode.c
@@ -1057,7 +1057,7 @@ static int __btrfs_update_delayed_inode(struct btrfs_trans_handle *trans,
 		ret = btrfs_search_slot(trans, root, &key, path, -1, 1);
 		if (ret < 0) {
 			btrfs_abort_transaction(trans, ret);
-			goto err_out;
+			goto out;
 		}
 		ASSERT(ret > 0);
 		ASSERT(path->slots[0] > 0);
@@ -1085,7 +1085,6 @@ static int __btrfs_update_delayed_inode(struct btrfs_trans_handle *trans,
 out:
 	btrfs_release_delayed_iref(node);
 	btrfs_release_path(path);
-err_out:
 	btrfs_delayed_inode_release_metadata(fs_info, node, (ret < 0));
 	btrfs_release_delayed_inode(node);
 	return ret;
-- 
2.53.0



