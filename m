Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380358;
	b=YW8BPVFjWKmG/s6hLwTfk/WSXDDjAuK9xJdNGYj3npxCaKWBnVXAU24vBQWiSu8/sGjJ
	 yVXLGyPynFlSPScds64IW2jvX7FJNAlNNAGL4Rdoty5bVPSvp0m4B21pUZ1N3zJRUTS+w
	 sf9PR1/mbneoAH4YULQgvc8kRQZtuc7rEWiQ5qIkTEqHIHFI+b4rHe7vzZXUemEQYmzOA
	 Sw1rt2fN7NTZRQyHsAEjlURlyALWEbTLavaBX2+CsnlwLEGxEt5PV5z9A6xo9VLmrID3j
	 GmfMcOaDpdnYimUTSgOKLoJSK3pESxZ/Z0s1OWIoq19DGH6ox/vYvPmVZAAAS1gMkZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380358;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mhQu3zr5UWHhCHmWX4s0AjkLytbO5RFQAXxeMhlqVUc=;
	b=B3PGjb8u4BJUmHABj9nzfo9mDae6GMAC/d2TpkmjLGEPlL9v5Cv/E/QX+gdigfBgckZs
	 n5pNk3JBjZwflHdClVENzb0FisArZFonTm4ex1Rmw5vpNAEGS8myORghQ3twpG0tgPmTU
	 LGi7Bd2QuJTGke6NdWHvHCU9NoQ1YXb4251MUjOU5mJg/lHvTbxBKlJb62iC6o0Po3jWQ
	 s1D768h9ZjL4OoDfyMzYb5aasb7gQYFteUb2LplZdsFHocJ6VW15c6kkHyr+rVnE0u7Vi
	 LggRnKPzWRbqSCGorNwpUTph7F1t4y5pUgngm+M/aEXaRHLr9yCvmcAITwLOGJDDIcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PbjWLfcO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64CE3606A322;
	Fri,  4 Dec 2026 10:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PbjWLfcO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC5051F00AD5;
	Fri,  4 Dec 2026 10:32:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380358;
	bh=mhQu3zr5UWHhCHmWX4s0AjkLytbO5RFQAXxeMhlqVUc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PbjWLfcOzaxyN/zZhrDK5Ougy37tPfSMuBOr9OP0zzTZuAZtyf3liFkO1DiSr1x6N
	 qaPBd4kbHvAUTFDaXrTD9WdgYWZLYktnRGPlq0wWJBotmnKoKDs51p14JmuOMdu09B
	 mHEMHNb9dhMcJxBlxA3hirikVWXXi3VkwaRmKUn8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 222/742] btrfs: abort transaction on failure to update inode after hole punching
Date: Fri,  4 Dec 2026 19:01:26 +0900
Message-ID: <20261204100640.973283210@linuxfoundation.org>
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
index f978c6524aa03..731362056104d 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -2747,7 +2747,10 @@ static int btrfs_punch_hole(struct file *file, loff_t offset, loff_t len)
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
@@ -2773,6 +2776,8 @@ static int btrfs_punch_hole(struct file *file, loff_t offset, loff_t len)
 			int ret2;
 
 			ret = btrfs_update_inode(trans, BTRFS_I(inode));
+			if (ret)
+				btrfs_abort_transaction(trans, ret);
 			ret2 = btrfs_end_transaction(trans);
 			if (!ret)
 				ret = ret2;
-- 
2.53.0



