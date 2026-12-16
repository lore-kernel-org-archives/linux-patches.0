Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438522;
	b=FWKW+QhtIqMzOtYEKLMQduXSZRCa+9TwNOWToi4JWtT0Nks9O+NDbO0NqKQ19F2+9qZj
	 2n4WpiiT3Gnm55GL41MUjpJsYYbxNv5VKcpOfrovvgRhfiplewUFiuiujxMXzxMq6gK8P
	 t6RJZ70mf7kMYqHPauBQ3xUYtVRHXPKuMMqrJ8aRnoBAAgzDk1A/pp9qo/CD87GLpHdZH
	 FSykhqLqF4FLDguJpqMxt0N16UHM9yW16EPbMULtR5I5+J0ZJMwl73dPKOM9KUUTcPYrx
	 b04eLd03R0xdawGHho7Qhb9+X7Nq1atf2JbUGS0BqbqwXl582QswAxhAk99XHtbgMcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438522;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oHGv+mLKELr2bwPJbCAo2hhcmhA9FgPZQjBNxRM6rAs=;
	b=Tr5xsNsmjEDRn9TSMBK4IVWnBDBG/znEG6i4qGGDPSxRHJah9KybkrRndY5ujV68oqSN
	 Y9+ylis23dNmNVPXMTfM5ZNdazxKZMS9b8Rk6Prm+GEbxzbK1Nhlkr99FJESlQdz/cZUD
	 BEGdlkISnDOPGlNVsc5jjyZbZvPG1Hv+DVrn9md7gVLinTqQwWBCCeJjS0bLO8yOgnG/U
	 /lnzcmYfv+UNNJKDUFykx4m0rpgawdKpsSCDWbfk2yKQckJxUeirBOpEjK8bItPWY7TCv
	 OfvxwPIWUWMLL/TvEP/PZb9wWWChnIlw+XmzggMLuNGiZNX9OLpKKwGT/CX8VcQJu/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cUPyc7ay;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4347D606A320;
	Wed, 16 Dec 2026 16:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cUPyc7ay
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96A9D1F00936;
	Wed, 16 Dec 2026 16:28:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438522;
	bh=oHGv+mLKELr2bwPJbCAo2hhcmhA9FgPZQjBNxRM6rAs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cUPyc7aybw7j7dgTyMTAOkj5JiXI3MDabWjtutUNaIkZVhKo/TPAnYei8Z2bt1se6
	 iPscahBMlvosxvB/E7TLRDMoLMQzqADlukkYChdOhQo4EEYKal9re1yJC4RvcVCtBX
	 AFyGsuzXNkwXKZoUgQdEIxNU//0ZGkqpNIHyWKko=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.18 373/986] ext4: dont free the tmp_inode tree after a partial migration swap
Date: Wed, 16 Dec 2026 15:43:52 +0100
Message-ID: <20261216145338.161911701@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -561,7 +561,7 @@ err_out:
 		free_ext_block(handle, tmp_inode);
 	else {
 		retval = ext4_ext_swap_inode_data(handle, inode, tmp_inode);
-		if (retval)
+		if (retval && !ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))
 			/*
 			 * if we fail to swap inode data free the extent
 			 * details of the tmp inode.  If the tree was already


