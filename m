Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380420;
	b=PTAc1LJxOeem5XMmQRbptkgfUzauAF0RxszOzD8Qj0C3xTwMAIlhDugkMAwN2vzXhb3Y
	 E2onoYElJJ+uT+fGJQgP5tUmCxAgdfmdHE7yupzygN9nPNhJraM8Yg6pI8HC14OKND45v
	 A/O6y5JpOxU/3amSiSj8bMcVdxExQQUB1w3Y4rk0RNn2gfkj0HUpRBv7VfgiaXFJJFQI5
	 olQA2V5ATYEhcSn5syPoexRnsa4LQIqbrQY86ehTvOu8lhQTS7aTi1cVecy8O1Eq4qrnx
	 44cc5F9At3Q8OvPhpZVNS9V613GIZIXC6RKX78xz+8DUa6YojS+E31kWwXuIntZfkeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380420;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ImohNT+nx1DXBtFyfeq6+oY74Ty01cXjxkmltcrbIyM=;
	b=4mLTwn5GcsfYNck8+nwlwpGbDFE3szq2d2DalIGhrBJjlZRxTFEXQOxvOWZGzpYAUqRi
	 Tf6tCVfIkuCFENV/kBjokXSRqMqY2Ou/plT8ZDUBG3776sLoi0zs3csMQaKRaD3BfENIc
	 SAI/S33eRM6VTYQw8Kvf2EBOKy0jgVyu0eSdAtYutc33+nNzm1jKp8GkYO/eXJrU6JWHX
	 FB5+NZcOI1LXb/lVg0bKnxMB3qb3tqfnfHzQaS6vOguYU56eYbSIbiA+E897CjLEL06Vk
	 e3jW66pXaB6lVSlryEwbaY7Z92xQ4aXiqyNrSmsJ6JH66ZHlsrmy0SvbMzM/IZiGxJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JoxYDVMA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F476606A334;
	Fri,  4 Dec 2026 10:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JoxYDVMA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8A011F000C2;
	Fri,  4 Dec 2026 10:33:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380420;
	bh=ImohNT+nx1DXBtFyfeq6+oY74Ty01cXjxkmltcrbIyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JoxYDVMALNVimKPClOWjHv7qI07W3U5XW8k+vv9eXrFUJ0OZbyn9pz45WjfPF3KZx
	 fAjNw5gCGQK84+MHnDpPUIVzt/DtYf9PGORZVbdQRt6KiQCSLVjEBIMuN9wFoakjKU
	 tAxDGp6mIjM5s0bm/iQNb/VtooThVk7xuGNzBOSI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 225/742] btrfs: fix delayed inode count leak after failure to delete inode ref
Date: Fri,  4 Dec 2026 19:01:29 +0900
Message-ID: <20261204100641.050199165@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index db2ffab0941a6..3b9de1a79e16f 100644
--- a/fs/btrfs/delayed-inode.c
+++ b/fs/btrfs/delayed-inode.c
@@ -1053,7 +1053,7 @@ static int __btrfs_update_delayed_inode(struct btrfs_trans_handle *trans,
 		ret = btrfs_search_slot(trans, root, &key, path, -1, 1);
 		if (unlikely(ret < 0)) {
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



