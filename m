Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441199;
	b=RrjH2UTHSH7xda3zkoVD9x6uaxRrJGJkbgkTFE6YMth7YObDwFTNpv5nVMroO2Sf/sQQ
	 o/UcPX6hNHoChTRFzLYIgMPn5c6KIs29y11h22/D+nhOa5+H7ZZY7zeYZKjFZ6rQ6pTuZ
	 6Nd2J8DvpXMVSovh1QxF8/a7KHzxd2b7Z3r4Pf+lO4fofcSADlhp53duDoFsDXH3XFFOm
	 Wj0gpR/bvREtK45z7gHB3/1pQDzBBt4pMaxQQlPgTymbMjz45wzFmt/oHPKaS5+ymeVc1
	 Vkrr7y4qMWsU6mEkSYoJHkDooWs59jlafJZHq+YoyNSwT0veDbtR9VAfNBubSFoMbXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441199;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zs4bO3GtnLm7cxK7n1Qo+yJmgGR/OzLrxvwGU13wqFE=;
	b=E8vUCz8hat1p0LF5rqAgeFa7D4Yd6ar1se/iFPYbD7Go9brItQDgNMeZPI5zewBDdeKL
	 aXLvMRCkoZVvp/Vprc+WuBSIeWBlMnMccDEXfxLV4qrKqVHF5T6IJHwbY+VATnRJemhQ/
	 xdIn5U+0VojfV2lyxu0/2Y5nXZrIndfG45046sPo7NXkBKZ4pjJcMUuiAQobvEb8/OkBP
	 LsQsqRThEp/anjz++S/SFsZ9PP5TmiIOyoqXvC1Fcnd6mCw2bSx0VeSi3cuXMB8eudNqi
	 uiLHtQQZIKT8Dz3d518teKvh3gJ0iQoLL6FLv7JwtrWsAxn9PRvCV9Z8Gup5vr6Y9Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="u/8k0/IA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3C1606A324;
	Wed, 16 Dec 2026 17:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u/8k0/IA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0C711F00936;
	Wed, 16 Dec 2026 17:13:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441199;
	bh=Zs4bO3GtnLm7cxK7n1Qo+yJmgGR/OzLrxvwGU13wqFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u/8k0/IAsiAt7JIDu0mIZDp8awdBLeUOu+z/lwFDtKCLqPZRHJRvkFG0RBCAWlEur
	 zlgFloxKA2XR2PYaPTclj91ZYJFc8hAJJAH4dUaDZVzill8Ph+xVoaHDESAdCU4iqH
	 bnxnXvS4JZEFfPoosaoDy12Afb9jILe3TIvya1O0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.12 338/747] ext4: fix buffer_head leak in ext4_ind_map_blocks() error path
Date: Wed, 16 Dec 2026 15:46:48 +0100
Message-ID: <20261216145315.111623995@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: guolingxing <guolingxing@tju.edu.cn>

commit 79c818505d4a7bee51fb9a5c935e2fc9889c01c5 upstream.

When ext4_ind_map_blocks() is called with EXT4_GET_BLOCKS_CREATE on
a non-extent mapped inode of a filesystem with the bigalloc feature
enabled, it fails with -EFSCORRUPTED via 'goto out'.  However, at
this point ext4_get_branch() has already acquired buffer_head
references for the chain of indirect blocks, which are stored in
the stack variable 'chain'.  Since 'goto out' skips the cleanup
loop that releases these references, they are leaked permanently
(each failed allocation can leak up to 3 buffer_heads, and repeated
allocation attempts keep pinning the corresponding pages in memory).

Jump to 'cleanup' instead, so that the chain of buffer_heads is
properly released before the error is returned.

Signed-off-by: guolingxing <guolingxing@tju.edu.cn>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Link: https://patch.msgid.link/20261009062846.327298-1-guolingxing@tju.edu.cn
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/indirect.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/ext4/indirect.c
+++ b/fs/ext4/indirect.c
@@ -620,7 +620,7 @@ int ext4_ind_map_blocks(handle_t *handle
 		EXT4_ERROR_INODE(inode, "Can't allocate blocks for "
 				 "non-extent mapped inodes with bigalloc");
 		err = -EFSCORRUPTED;
-		goto out;
+		goto cleanup;
 	}
 
 	/* Set up for the direct block allocation */


