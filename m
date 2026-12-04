Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379625;
	b=2r03KUSULk+aA2sNAv3BAAAA/G6/sJkZW3V5aQQg35nEgz4+/Xa/FVJ2tEYSwDBc7v5q
	 dqOxUmwPyZ2Ljzo0YgeSLOozvxJfsKWt+qWBXYO+ZK7NoGWyMW6dydK03mcX90frPTdmo
	 CgknT5IftTG1BH8UJbHRNbktuIsrug+BL0pIV/zK0rMKYZJzK5eTiGNWSZxTkuwJ4SlsV
	 2uJN7YMFOY4H+vDskXIUfFW0b1smh8Qx855UiRvAAx7oojcrCw9UZK8YdV3slK37nMYfY
	 XbAZt+FXyU1fwxWYtCqc9f2keVWuGLGr9fxTbcmP4Tqv5dM2TGAcx3xUci2z/foju7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379625;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y0eRBdOeIXl3x4LARledlMpd23n1veN2RcWXKljd+Q4=;
	b=ttYEHCe1BzMZx08xPGAXppXyFg9oMKUxX2+euVOtTiUXlxRQBTQmnzGCkNlL5qy5Z1T2
	 kWb3dcU0PIDMx666vpByrjPPjWrCCe1N0ZRt2H1GVgDSqqWI3qltRigwxB1WvFU6232FD
	 yQ1kj840IeVwAunAitGI595icARP6jzB7ckKmSkKjAVncMZCmePHPXt5Ffls2UlE19fIG
	 JhQT0+JY0EfHjKLMBUARUlMR8k/U7aT9rzqjW9CYE2GKfxyxa+DWCudbgNZS2JswBgNOz
	 ouXs5mwQFxWgIjq1igEcnxcfzogddGrCIBzBRirLHTYECS+xB7+HWjs60qhfecRKAtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C00wTf2O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC33606A322;
	Fri,  4 Dec 2026 10:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C00wTf2O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15BF11F000CE;
	Fri,  4 Dec 2026 10:20:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379624;
	bh=Y0eRBdOeIXl3x4LARledlMpd23n1veN2RcWXKljd+Q4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C00wTf2Oee7qM7I1KSa19kn+nm6whV8bmDkHQe6TJCsekKOx+oknliUbjneq7Txc6
	 Q5xS8X6rRgCfCLO9G9QaKcmHxbJX0+uKqPkKOwRR4/YdiKmGmUDhvp7fBKUTJYaTLR
	 njDdjVXtf3bq+x7HdO2d7ag1vmcHWiSgQO+yC3W8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0035/1059] btrfs: verity: propagate orphan insertion errors when enabling verity
Date: Fri,  4 Dec 2026 18:52:46 +0900
Message-ID: <20261204100644.952464283@linuxfoundation.org>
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

From: guolingxing <guolingxing@tju.edu.cn>

[ Upstream commit 45a686dff6b91c3667cd8188d3a02c69f62f4d00 ]

btrfs_begin_enable_verity() ignores the return value of
btrfs_orphan_add() and unconditionally returns 0. If orphan insertion
fails, btrfs_orphan_add() aborts the transaction, but the generic
fs-verity code still proceeds with Merkle tree construction because
the begin_enable_verity callback reported success.

Return the error so that fs-verity stops immediately instead of
continuing after the initialization failure.

The transaction is already aborted by btrfs_orphan_add() and the
handle is released by btrfs_end_transaction(), so no additional
cleanup is needed.

Fixes: 705242538ff3 ("btrfs: verity metadata orphan items")
Signed-off-by: guolingxing <guolingxing@tju.edu.cn>
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/verity.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/verity.c b/fs/btrfs/verity.c
index 264d92a9a535c..b2efb1693a04e 100644
--- a/fs/btrfs/verity.c
+++ b/fs/btrfs/verity.c
@@ -599,7 +599,7 @@ static int btrfs_begin_enable_verity(struct file *filp)
 		set_bit(BTRFS_INODE_VERITY_IN_PROGRESS, &inode->runtime_flags);
 	btrfs_end_transaction(trans);
 
-	return 0;
+	return ret;
 }
 
 /*
-- 
2.53.0



