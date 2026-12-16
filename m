Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444865;
	b=clqJF/KNYyJmvDNeHhXm/nfia3xQFlU2Yxzdj71noAe9bLvX8LyCWB/kb38ncJJI4QdM
	 wT0PEipjn2ImnQNROqFlzxIBXAn0naGMpPpIABASCa4mTDuBP8WaeZoFYDkUimAh8trc1
	 CQllkt8Nd2FbziI9Z17g7h7S3y4jJwiok2iUU6oRFyPHlooOA62UcPFZV9X9Ce3LtVNYI
	 g3889y9wjT5W5ht0NHXDsx7jHVNWFTtKPsddxA0+sdH79K8+8b5MlM/eYXmqIa9cxPE8a
	 JX+1wMsGRRDnll6a4R3dRTqPIHa2BdmggPsG6SJDNFsQFa0KcJxXCu0lUioMWiWPskA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444865;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hg9i86+8fXz+V0vynjYRy/QA5mnlasgU5pqLxgo6Nzw=;
	b=vtZEBuKwMPNQK702pA62Y+ecnvbTNgQl99j/qrJIkoRjKYX11Oo20ChKHxFoE/hVCud1
	 tKaKBtQwN8VuvKrF+7EBvOurX/R9Bl33toT9u30jMpVf0hvQI5sEQQckhwbtQTj4s6R/y
	 GyiBeyXoXP7fzazRIIUZVL9gQV8yfJk4++Fle+VzXWnGpMRz96xDKKoNud8ypT9uu+Xac
	 QzOkOZBNar2FKtinuIbU+o/dL1ZPxOLZF169+f2gT2optEcb1SAuz7OncDpGqa3MyPXp+
	 tPtwTX5Cw5aDhMsWwOY8sCrPNLVQXh1yxofUonAhkH/lXAACHSxQ2V3a2fv+vOShZ3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=06O8wl3n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0683606A339;
	Wed, 16 Dec 2026 18:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=06O8wl3n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A8121F01562;
	Wed, 16 Dec 2026 18:14:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444864;
	bh=Hg9i86+8fXz+V0vynjYRy/QA5mnlasgU5pqLxgo6Nzw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=06O8wl3ntill7lhtKC5+iNH9XKOmZ3P2+siFvBHLDF4LjQ9fqKjJQtDic1Ydb7+S8
	 U9rj0d2jsfqJB8jfOtNPu8m1mctbs0THLJYpUd9kB9nBfqd6Okb+asoVSsn6bu6xf/
	 SNRqWmSTPSXs4YvyZxZdtXvFKAaZdQEcj0iHtUN4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.1 259/540] ext4: dont free the tmp_inode tree after a partial migration swap
Date: Wed, 16 Dec 2026 15:48:36 +0100
Message-ID: <20261216145253.372491086@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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


