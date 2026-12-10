Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915021;
	b=cZBqVFg6ktXyrKCGDwri757anqdCpX2HX0ZPEMjztqT8tLrYZKr+GCwJLFfGq6SWGkgx
	 K9dTHPa0bdq67+3MTfwqny24xm8jQkI4HEQ/ldlEyG1kpiY7folfuyiq4qAe0XErdlr5a
	 oELmYFlErnlAYofP/JgXay11nP4RUY/GCze92k2YQdtZvh3T6Qk//oW757ok5kkaU8zoz
	 BkGZ87r0VB/nGdE1AWnGcn7gmjeoUqxSjLZGLYB7IU/8UmMFKQHLpUlfN0KZp+NAKiU0t
	 btHQk5SuqZg7jgjj38IRyI0yBWo9XgS+h2j68f9OnuZqDdMTh6ixatvlLuew1nil4/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915021;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TQ5Q0K3dAw55+lavNkjeOhYl5PuiTGTNIMwWL5xsOaU=;
	b=DdFJ0bk/f2iYkWxBN/IKWfaZB6TLhaat20dk8PuULYPIivrsmN6XIvJiq01RC0o4JWA+
	 m5CI04CHbNtvCvztVeCWTyMiRD6els/shDZqLgDmbe0iiM/PfBTx4iwG38/V0lXOUc4Zg
	 4vNBMiM8laEjX0TdMVLT1B3HgxBb0LxjUmmK3nP2LEY+u+AFKxo1idY9bE6aU3nP0X8Qs
	 kcvGcOmmNQ5T5UhQ1Dr4esEH41pFTdWjJimyJ3dqqYVp+IhUEXojlgjJKYozOgxGw5Xlv
	 ta+OH4MUGOfyPWtrwdHA/2jHs6LwxtZ6wckZlf4/vQVI2JHvFORydiLwk0SPncc/c7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hKOyWveC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3CF606A31A;
	Thu, 10 Dec 2026 15:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hKOyWveC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BA331F0092B;
	Thu, 10 Dec 2026 15:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915021;
	bh=TQ5Q0K3dAw55+lavNkjeOhYl5PuiTGTNIMwWL5xsOaU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hKOyWveCGAm4zkpPKkh42lUzICSEGDLeCA9p74T8lwzmb+9bKZyHHvVoJc06S/Ouq
	 xqnewnsAYYjrH2stxB/ms4QDJd8uqrVI4k6dypWglRyzhcrhxWXwKk1Ui7ZC2IZ7tp
	 32Temg5zTJSOGtHXp+NygzJ3V2mDS/P/uAmB6ViQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 437/592] btrfs: fix double release of space when cloning compressed inline extent
Date: Thu, 10 Dec 2026 14:38:28 +0100
Message-ID: <20261210134043.338997651@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit ee020b5f0eb81a86533a16dcaafcee2b97a0f74d ]

In copy_inline_to_page(), if we fail to decompress the inline extent, we
jump to the out_unlock label and release the reserved data and metadata
space with a call to btrfs_delalloc_release_space(). However we leave the
range in the inode's io_tree marked as delalloc, which was set by
btrfs_reset_extent_delalloc(), and that means when someone later clears
the delalloc range, using EXTENT_DO_ACCOUNTING (like
btrfs_reset_extent_delalloc() does), it will release again the space.

This does not happen for uncompressed inline extents, because after the
call to btrfs_reset_extent_delalloc() we can't get any other errors.

Link: https://sashiko.dev/#/bug/linux-52478dd4-bd10-48de-baba-a527b38b64aa
Fixes: 05a5a7621ce6 ("Btrfs: implement full reflink support for inline extents")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ sashal: Changed btrfs_clear_extent_bit() to clear_extent_bit(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/reflink.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/reflink.c b/fs/btrfs/reflink.c
index d189dcb61bc3f..d78fd75dc9ac9 100644
--- a/fs/btrfs/reflink.c
+++ b/fs/btrfs/reflink.c
@@ -119,8 +119,21 @@ static int copy_inline_to_page(struct btrfs_inode *inode,
 		ret = btrfs_decompress(comp_type, data_start, folio,
 				       offset_in_folio(folio, file_offset),
 				       inline_size, datal);
-		if (ret)
+		if (ret) {
+			/*
+			 * btrfs_reset_extent_delalloc() set the range as
+			 * delalloc, so clear it, otherwise we will free the
+			 * reserved data and metadata space twice, once below by
+			 * btrfs_delalloc_release_space() and once again when
+			 * someone else clears the delalloc range with
+			 * EXTENT_DO_ACCOUNTING (like
+			 * btrfs_reset_extent_delalloc() does).
+			 */
+			clear_extent_bit(&inode->io_tree, file_offset,
+					 range_end, EXTENT_DELALLOC |
+					 EXTENT_DELALLOC_NEW, NULL);
 			goto out_unlock;
+		}
 		flush_dcache_folio(folio);
 	}
 
-- 
2.53.0



