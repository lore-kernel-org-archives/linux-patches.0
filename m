Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434650;
	b=MrOZBRcZu149OpZP+Yo/zw/KdwnNBF+hMrp4dDDRr8M+YNXUr7kXys0jEnCAXywn0WHp
	 mLlk0ha0kq+IafPK/qzZpteFbKPPPewR0IMl+r/obEHl0a/GXfXoPmvr6WUv/VX07RDro
	 jYqP8mt6XOwKcR8vK64lGMLjD7hAtWnRfC2iQD2BcqnKtQwJiP+XKObFI+yNnYxWFXR3N
	 b4mI6ltdX6CVrUVQ5jZ/oKjVwHm5Cpj069u6osB75L3QwktQhxt4V47YoorTPPfNlMSW1
	 8YBOEPsHDUNkpJaQg8ybVqF/s736W4qrOgKSEg4j0Ulqm5uM1tJ6+AX45ciM1C/srCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434650;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GKJ7AkxrAelWTQwMRw6nVHO8YYUEaIAn8WVY4OKL4sk=;
	b=qElgFzcWBViUSYs/CK5cD87y/wuJFfxeTKJOoJ5zI/9kgFHNwbVok/SWF/iaP2GZPBR0
	 FQn0uvHDJ8R8Hcj+uOaqrElRoAPRTfddubnjjRYnsxJ8lRuETNU2E2Ntabf/QtF9e4Fq0
	 jyTrCL+vp2I5QKlZdv+lgc8YizkgQAVyMrN8QXBntxRL7TBETyqt+o1+HZS4PBn6PHnFN
	 GJyFCpZz9b6Mg9NNkteVsrcmCSY4K0ETSP9QGz7HbYOYYdntTdiTOHWxE57T1IhdA8PKb
	 RS7qQhfGPb0t/5R3nflC6m6ynjphdIKVIg879KJxkl5FMHxxMmf1EijhrsSYopfCAUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rQkMx9Ma;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9221F606A31D;
	Wed, 16 Dec 2026 15:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rQkMx9Ma
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6C8B1F00936;
	Wed, 16 Dec 2026 15:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434650;
	bh=GKJ7AkxrAelWTQwMRw6nVHO8YYUEaIAn8WVY4OKL4sk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rQkMx9MaghQ/2gWuD/vcYQfNzVFg+97t/YBLVJBoxCka9bRk0IqXd5qt+WosjeuFE
	 Y6G0YyrgXNAC7JanG1lfLnIY/F93yKA0A6/eQiSQrW2pV+MCOlVMErIGMRRZvAUgxN
	 uKxSv8tFkLMgEoWf+oV7F67MIAvMXNXaFT9lOh4Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 7.3 0421/1124] ext4: dont free the tmp_inode tree after a partial migration swap
Date: Wed, 16 Dec 2026 15:42:42 +0100
Message-ID: <20261216145352.945278647@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Yichong Chen <chenyichong@uniontech.com>

commit 337c173f966c1fbb1aad6dfdf4243323e3b7e304 upstream.

ext4_ext_migrate() cleans up the temporary inode when
ext4_ext_swap_inode_data() fails:

	retval = ext4_ext_swap_inode_data(handle, inode, tmp_inode);
	if (retval)
		free_ext_block(handle, tmp_inode);

ext4_ext_swap_inode_data() switches the inode to extents and copies the
tree root into it before it frees the old indirect block map, so it can
return an error after the swap has already happened.  The copied root
points at index blocks that tmp_inode allocated, and free_ext_block()
walks that same tree and frees them, leaving the migrated inode with a
tree node that the block bitmap considers free.

Only free the tmp_inode tree when the inode has not been switched to
extents, which is exactly the case where the swap did not happen.

Fixes: c14c6fd5c56a ("ext4: Add EXT4_IOC_MIGRATE ioctl")
Signed-off-by: Yichong Chen <chenyichong@uniontech.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20260918101240.3721805-1-chenyichong@uniontech.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/migrate.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/ext4/migrate.c
+++ b/fs/ext4/migrate.c
@@ -567,7 +567,7 @@ err_out:
 		free_ext_block(handle, tmp_inode);
 	else {
 		retval = ext4_ext_swap_inode_data(handle, inode, tmp_inode);
-		if (retval)
+		if (retval && !ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))
 			/*
 			 * if we fail to swap inode data free the extent
 			 * details of the tmp inode.  If the tree was already


