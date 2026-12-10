Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916393;
	b=eeyGPx5W9cvzcbyedaiY+3ScHEoxuqi+a4GIydxat53Ju7YcXiAaAWRJBqmuet50wp66
	 itP5x2VsaYh+ckbkl9Zkerbm4LgIrM6cjP4JDb0CpZ+fbLVhuxEJ3cf8uWSNI0rU6BbPd
	 a6HPoamLdfXVkVRhZVA4Gn80vc/gnVQjI0HizzjCkBBsHFrQ1zXwHPl4mFYnGOOb/BgMU
	 4ct7HBByaxkCEDla8ds8af3zV1nVqnYwniaKwwSy9+d6fRmM6j7mHg1cfKtaKuYt/cCpz
	 XJIsPNhWL5SftGJC//B4XlWIAAyvJ8lkAIAp38bz+PIPAz6OmQ6jd+HW0qTn10/ILXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916393;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=012S/hwCzw2WjkrQYnak2d0JXMv/Dv8l7neXw4LE/xM=;
	b=CQrpmaWHMSTueIVMisLMKM7go634ex/wLupeIl8sJqZkpvxjW/TpoonsvQpwfzuEfIla
	 /aXioV1kfDXBSD0/ZYInQCVa4ZqaJPlXCkZDCzphMRJOPdPO0AjY/f+irn63XeX4YqATv
	 2ItFSOmV4+lq6YcgdrvMmmK/L/NvQGtw18f2iN7odtM5LdUcciweehhnCxGrOdmpN4Tb+
	 9ok0ufJj6Z7KhGzBTmiF46jt9R1dNaYcY3GkWi2416JUGrAK5d0+ZOil+LM5KbK8f0+pO
	 HDWVPZW1kihEGprE7XoGZ/YA5pgt1aiCqJuIj2947iYvgRgd3/AQnPy71VSRrH+rIKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="vhKo/4Ud";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19A4606A31D;
	Thu, 10 Dec 2026 15:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vhKo/4Ud
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F21921F0092B;
	Thu, 10 Dec 2026 15:26:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916393;
	bh=012S/hwCzw2WjkrQYnak2d0JXMv/Dv8l7neXw4LE/xM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vhKo/4UdCGmn9wkFHSE/Nd4H/MA+uC+NXkrIw4cKE3QlGJa54U5QNHS49lQ6vg1sr
	 iOi15+xmUvEizGkd3yN5XzLD4pF3jUG/JaqJkjZ6xcIHfpDibYtlRaVxPS9LSJ3Hxz
	 +QpGgJvCnfrSbMAdRTMpnKot/yTNj8GD2lmUm1bY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 361/502] btrfs: fix double release of space when cloning compressed inline extent
Date: Thu, 10 Dec 2026 14:38:29 +0100
Message-ID: <20261210134032.736988577@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Adapted the folio-based changes in copy_inline_to_page() to the page-based implementation using its existing clear_extent_bit() helper. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/reflink.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/reflink.c b/fs/btrfs/reflink.c
index 30dedd7c6b7f4..ef3adc433f17a 100644
--- a/fs/btrfs/reflink.c
+++ b/fs/btrfs/reflink.c
@@ -118,8 +118,21 @@ static int copy_inline_to_page(struct btrfs_inode *inode,
 		ret = btrfs_decompress(comp_type, data_start, page,
 				       offset_in_page(file_offset),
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
 		flush_dcache_page(page);
 	}
 
-- 
2.53.0



