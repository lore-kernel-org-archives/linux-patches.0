Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389095;
	b=P9+PVcKAdKCi9YDKq6B6dSOn+kTXrkbQB5W6Zh2QuwilD6DG26rnwJc6WST+J63mvpLG
	 uSdwr1JEqq8SDZoW9Ew1CiiOi71WW4pwl+eKeL8yH6/PRZgfJ5ibLiI555vapxFpeDubB
	 APjOzC4QsxGPxbJWpREQLH8k7cVOGWQF0Sgg8XxbfeKhmANekfioaVbXmpPzuET2SKRPn
	 3gcT6JXLq2dlE6VkxKYEpVgZrvYC6Izw/KZl+cXqzV0BFRQsJtH6BIaY1wJ00w1GL3EOu
	 xypS3SCbHWofQwuygTmRfo8HIcn3bu6uQf1k5d9AU075zxSVLYBbzhNFf8D9G2YWfrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389095;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Eex1LLUAqu4k4Esg1UQwKOMUmLwmWf+D6UkEv03+FYI=;
	b=pEXbaJwFWBpTNWeIUbfdQKvcng/VCwUYviaNB3BA5FlOlVNN+aByf6uB9V6eIIyf9OUs
	 kpvDiLi1VP3U3z2qF8WLY/iB1Cye1gFizBhIFH8BllsRNs+063SFDTFX/t3Yfgog3CtZs
	 R61tGoTJnEpPb12VduPcH1ZUUfjvmoG9quu0U/bNWtM0eFy2E26epA5Hp2+i0Gy3yL6gu
	 kqtHBx7XqNLzXCkIASXLu2M9fHRRSYUQ5/cafjihSd71rtLgk0kSNGVVEPVQJLrLSAvwd
	 BERpctAd2HF3iB6QABrKYxFyeKfbRDgpHYLZz88iMJMFC/2UsrK70uzlo2zzi0+GSAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TYVQ8U14;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19DC606A337;
	Fri,  4 Dec 2026 12:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TYVQ8U14
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19FBB1F00A08;
	Fri,  4 Dec 2026 12:58:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389095;
	bh=Eex1LLUAqu4k4Esg1UQwKOMUmLwmWf+D6UkEv03+FYI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TYVQ8U14zpHbbePY+WWnSo7uw74WYR6cFYv+7PsrBZyJ+K8wgrbXjYT3D7bezp2KA
	 Dx/Bn3jRju+hRMNXDq8Irvb4VuwzMeWxbXYydgzltesfio2b3Qnvs8fwCIs7gmj2dl
	 k5846FK5YfYnvksOG+BE1A0u9gHSuxo3I62hl2pw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0864/1059] btrfs: fix delayed inode count leak after failure to delete inode ref
Date: Fri,  4 Dec 2026 19:06:35 +0900
Message-ID: <20261204100706.402369664@linuxfoundation.org>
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
index 269326633d1a9..ca623074008e1 100644
--- a/fs/btrfs/delayed-inode.c
+++ b/fs/btrfs/delayed-inode.c
@@ -1053,7 +1053,7 @@ static int __btrfs_update_delayed_inode(struct btrfs_trans_handle *trans,
 		ret = btrfs_search_slot(trans, root, &key, path, -1, 1);
 		if (ret < 0) {
 			btrfs_abort_transaction(trans, ret);
-			goto err_out;
+			goto out;
 		}
 		ASSERT(ret > 0);
 		ASSERT(path->slots[0] > 0);
@@ -1081,7 +1081,6 @@ static int __btrfs_update_delayed_inode(struct btrfs_trans_handle *trans,
 out:
 	btrfs_release_delayed_iref(node);
 	btrfs_release_path(path);
-err_out:
 	btrfs_delayed_inode_release_metadata(fs_info, node, (ret < 0));
 	btrfs_release_delayed_inode(node);
 	return ret;
-- 
2.53.0



