Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441335;
	b=SuFDNm3O0DDiEDtg1z23IZlSC2rqC2caKnpHXtRlUekWaabb3Qf5o2Ry2ISXq/oFbMsX
	 fwbUCN9YR7yFteTg25qiWoJXqUrd/LIPmHgQ4ivGbMubWhTcrxto0IaY9cDUsv8Z+zKeo
	 /uYofKzYJt1Qen1iKfq1AubKN3qIKjtP4kstgmnQlPEVlJA0YPd7H0xqKvIOkx9yRVxWo
	 37bHoWM6fSa5GWed5o6+R0xW4Yc/RGXvL7zrAXZk9vypfu846ntFlTd6I9rfkx856Bl83
	 zbk3i/WyAZnCKfPKojxlnEp3rWCqde4ttDAbvcg6qa9/eQ9rZSr869iLNzOj0f4XSjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441335;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w57IV91FYMnG5jn46uxfyIzzdNaFcfgaHhuqvzNsHco=;
	b=Jrrzk48Za+7gh29AEQTFwfLvwAFuPSmgRCGiUe5YhgqSLjzKeXAAdEA6AaUF+BRRu5Bh
	 wdn5by9oIA1Vb9BsoAqoy/6oRccQ0ukaTG2yeB4slQomuHQA4KDVXYQISejhvNhEZPMz7
	 3Dbpo3tmKEHS3b1cd3sW6PzKrQsj47aN3jDU1/Ru3w8ib9nfq4wbkBfm8wMz6uGJ31jDu
	 WUbwS6bxZNAFy2ubPE8B97c9wDYGxgmTaL/XDCR3G53rc9LxF6nF3eH/a9jvH3zlpH5qG
	 rpwIji3SrzBe/ZuB7x9QGwk7BfWQcFR502YgtHdgPxENnv8YJ3igIdjDV4b3j3UNGtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="uo/YjIRW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D29A606A33B;
	Wed, 16 Dec 2026 17:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uo/YjIRW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 725681F01565;
	Wed, 16 Dec 2026 17:15:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441335;
	bh=w57IV91FYMnG5jn46uxfyIzzdNaFcfgaHhuqvzNsHco=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uo/YjIRWZDsOlQOqhOHJBswrlGSKgqoBiwOSVIENHIpPdhh/qpT0rjEbEhxNIpNJe
	 vRix138ZY10hMGJhGCnNI2atF/EM9y6ziCCmhJgPh04ftZ1316k+eKtHfk5nVjiIv0
	 CozTH0Xc+5fjXm2mPcQOEpJ2KiyWV/8TwUGs4w04=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.12 349/747] ext4: dont free the tmp_inode tree after a partial migration swap
Date: Wed, 16 Dec 2026 15:46:59 +0100
Message-ID: <20261216145315.416070952@linuxfoundation.org>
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


