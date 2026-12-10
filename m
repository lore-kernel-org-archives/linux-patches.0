Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910243;
	b=L1gaolvjD3RHSIOKQvALfF2ibE7SINuu+bCYzG4P1Naxdf8gpH7bPZSn1mQQvfMMJjxY
	 eB72DkyOjU4IkWvyQLr0Qx8FTk8HPYat7LxMWt2T+MLl0upMGRTX30vRRwHi+FfW1SPN4
	 U/17thtBHGhK4HYuPGuPzPhUO98eGp5CrTdlG2i8uPnkTH1K35+5/Q2IUJ7AgvenJDzBz
	 xkfONHXPcpdCWGz1P71OAI58Ir4hoHso0G+bJSun5g6oxqwuRsiLjWgY1VM23qYYd3JeP
	 iw2f0AU5DbQMBcNRRwRVY22VGACQ/k+FdhLXXCjqbjYtBkqILxseqhCxuff41uz8AGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910243;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pl68uGwrqYHTbbl/GIpmkoD0n5Kk76LYpt6XGTcjq3c=;
	b=Ryok6Kns8EDYcHOpqCA1YQYsbDd5XqJbPEWwcSWToEVGinDvH5etPPqoCSBGMKq8jJtT
	 dRuNWjC88RQ2IGoA/llSrWm2hyzjQLZQO7e5utYzV2pqTpMBHXNn6SqFUZGlp+xQwikfD
	 p19JD74OifENjRtwL3CUAmmaPj/M2DqGtBL/LZGefu8K9SopCP/gyC8nlEH+hkguyP6da
	 U7W8jkjpocQyWhwn8wkNXOYQ2LHDBW6KAIdQd5+l/kLfJe41xeQ38ft+h093ii0odieNU
	 LLjNq6Aj/v1bG9xIpVI82DdavNZXBUGdgh3ogoQGxkrmUy2GBg7gG8mlyPs5Zd5WLtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ilZcWzS0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310F5606A31A;
	Thu, 10 Dec 2026 13:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ilZcWzS0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 815D81F00936;
	Thu, 10 Dec 2026 13:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910243;
	bh=Pl68uGwrqYHTbbl/GIpmkoD0n5Kk76LYpt6XGTcjq3c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ilZcWzS04gxROJFsmCe2VVoHOdQZOe8TEjbfcReE0PT6HDsP3+GzkD0HgcGQ5vJyK
	 iFxhVJqSdDC/DCjntCRvC1YHBRJpoexE4CRx0L6ErIjH4laHf0zdx4jizvCR0CHFZ/
	 vUgGjrCyQjD3zug44JHr23MyOTBTw7QF9y9FyCWs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Boris Burkov <boris@bur.io>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 044/509] btrfs: fix barrier usage in btrfs_record_root_in_trans()
Date: Thu, 10 Dec 2026 14:33:11 +0100
Message-ID: <20261210134024.452339653@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

[ Upstream commit 1b934cad5c0e025e85f76aafec6edf55795b5252 ]

The barrier usage in btrfs_record_root_in_trans() is wrong, as the writer
side, in record_root_in_trans(), sets BTRFS_ROOT_IN_TRANS_SETUP, does a
write barrier and then sets the root's last transaction. This means the
reader side must check the root's last transaction, issue a read barrier
and then check for BTRFS_ROOT_IN_TRANS_SETUP. However, currently we issue
a read barrier and then check the root's last transaction and the bit
BTRFS_ROOT_IN_TRANS_SETUP, which can be problematic because the CPU is
free to reorder the checks and the following can happen:

1) Before reading the root's last_trans, it checks that
   BTRFS_ROOT_IN_TRANS_SETUP is not set.

2) A writer sets BTRFS_ROOT_IN_TRANS_SETUP, does smp_wmb() and updates
   the root's last_trans.

3) The reader then sees the root's last_trans matches the current
   transaction and falsely concludes the root setup is completes and
   returns without waiting for the writer task to complete the setup
   (calling btrfs_init_reloc_root()).

So fix the reading ordered as previously described: check the root's
last_trans, issue read barrier and then check BTRFS_ROOT_IN_TRANS_SETUP
(the reverse of what the writer side does).

Assisted-by: LLM
Reviewed-by: Boris Burkov <boris@bur.io>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/transaction.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/transaction.c b/fs/btrfs/transaction.c
index 11b38133f737e..ffbfaaf53f969 100644
--- a/fs/btrfs/transaction.c
+++ b/fs/btrfs/transaction.c
@@ -511,10 +511,11 @@ int btrfs_record_root_in_trans(struct btrfs_trans_handle *trans,
 	 * see record_root_in_trans for comments about IN_TRANS_SETUP usage
 	 * and barriers
 	 */
-	smp_rmb();
-	if (btrfs_get_root_last_trans(root) == trans->transid &&
-	    !test_bit(BTRFS_ROOT_IN_TRANS_SETUP, &root->state))
-		return 0;
+	if (btrfs_get_root_last_trans(root) == trans->transid) {
+		smp_rmb();
+		if (!test_bit(BTRFS_ROOT_IN_TRANS_SETUP, &root->state))
+			return 0;
+	}
 
 	mutex_lock(&fs_info->reloc_mutex);
 	ret = record_root_in_trans(trans, root, false);
-- 
2.53.0



