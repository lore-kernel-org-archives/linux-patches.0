Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381988;
	b=jrGCpEcGTmzzJVQCd719gffUIzDHj4wzd4utAgf4tEKVLh7tAC696BKvCbKkIX9R8af0
	 e48wsPFDYHS60AiyaonfaSgNnr9vNE8Qqmerx7ropxxiryypwztOftYAxCHbWsyOU/0oU
	 mMeBq6ZkS+UmfEJ12NY2Ym9pB1u5pfbqt4UnF21ReBYQnFJnZrUG7qETlnqj1dBgY3+Z1
	 NtNgprXm4koSAvoQngcd/qOHwrbYKrTfbjreItg9hv2GSUxjyrFecJHC4zD5gjblwP9Vn
	 ORDyuIQWc7hG1OeOQ3AHsiGZneKC6GF8HCW/bg1VK/2GDL2FxMLdwHVfaAIic3VBiiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381988;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eZPDPZqe6G/5ogcT5wPvar2tUgLXRznT/A9pMdRx+Kc=;
	b=jVK7LeAlvxjin01ucc74YCdaD1tDXeujNEgVKtLk/veqZ0OKldlyfuxn/DzGi0gZd6Um
	 95PyKb1Z0JyyzrlYAvC+QeiSWMllbT706wD5xn1I+4IpmUS1elnEC3NdH0wpFf2Y+nIhs
	 U5kfu50nAFvaipYa6V6wdhfDAgzmlNPUCd0YX3aeQzn1AKAUiGrjuZThW92wy2wHB8Bp2
	 BJXSuBNo3PPohZiLu4+XtD80+GQxspCHSY+sQzckjzEZWfAwm0S7zkD2CpetoO4E5rcjM
	 1RwmOz+uK+qIstzqlmVUBlFGWMxNPUSvCxOrUtB8mQV97kHV7Y2/7ADH/T1iaAydDpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FSi6LuJk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6B0606A322;
	Fri,  4 Dec 2026 10:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FSi6LuJk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42C4E1F000C2;
	Fri,  4 Dec 2026 10:59:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381988;
	bh=eZPDPZqe6G/5ogcT5wPvar2tUgLXRznT/A9pMdRx+Kc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FSi6LuJk1amJNVQMhgya69zO89rQI4TB6pCsxJULNFktMrEqvleZzA15xNBipkZQ7
	 o2yk/MOAjacyw5US8o0y6WvBBaqalddqF+08EUbvN1PomPEXr/8oczPPRcU+oHIcL0
	 EYOuo2J36KJj/R9ZdQyCvHrbvudj0am/MSSOTyo8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 259/703] btrfs: abort transaction on failure to update inode after hole punching
Date: Fri,  4 Dec 2026 19:02:38 +0900
Message-ID: <20261204100634.682319464@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit 6cd72166183bfc290fd853470232020c4b807aa2 ]

If we fail to update the inode we simply release the transaction and don't
abort the transaction. This means the transaction can get committed and we
will not persist important updates to the inode item such as nbytes (which
gets reduced after punching holes) and the timestamps. Fix this by adding
the missing abort.

Link: https://sashiko.dev/#/bug/linux-d8b4cb7a-8dfe-454f-9b19-a67af28b81bd
Fixes: 2aaa66558172 ("Btrfs: add hole punching")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/file.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
index 19f0f9df038cc..46e8690731172 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -2736,7 +2736,10 @@ static int btrfs_punch_hole(struct file *file, loff_t offset, loff_t len)
 	inode_inc_iversion(inode);
 	inode_set_mtime_to_ts(inode, inode_set_ctime_current(inode));
 	ret = btrfs_update_inode(trans, BTRFS_I(inode));
-	updated_inode = true;
+	if (ret)
+		btrfs_abort_transaction(trans, ret);
+	else
+		updated_inode = true;
 	btrfs_end_transaction(trans);
 	btrfs_btree_balance_dirty(fs_info);
 out:
@@ -2762,6 +2765,8 @@ static int btrfs_punch_hole(struct file *file, loff_t offset, loff_t len)
 			int ret2;
 
 			ret = btrfs_update_inode(trans, BTRFS_I(inode));
+			if (ret)
+				btrfs_abort_transaction(trans, ret);
 			ret2 = btrfs_end_transaction(trans);
 			if (!ret)
 				ret = ret2;
-- 
2.53.0



