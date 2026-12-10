Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917667;
	b=z/jyMYxeZF9NT0IvVXbG3CEENMKyTobpuBZ1G46FKuGgrLvsq0yQeBoi8iUCLYAq+ALo
	 4lFppMoY6SotXf6K7tOEFpRqVJI6jFVe/zTZ8bXwwJJOASTCmfxxcOZKJheMmA7/i08+i
	 VEWzYOt30QzGv2np1DVaAnWmW6McODsgFRWe1yZhaZBFVCosfh0uH8S1AqxYOl6+4/5hM
	 dEVZcaajixP2O7ion2nYEUcDsvAVgD0tPIl7w3oJpNu5c6y5v7xZwUD+8JPy5EE1dJhzB
	 700w0mJVpSEV32TuHtzdJvHtnHbSo5ZX8jMoMMKE7gXCEcYiRfbL7C6rRSn6eLt8I0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917667;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HjU+xYad9c2LU2sbic6P4fwcX+IwXUfk8rEw46HhVEE=;
	b=gCsJzVj7oOI7bsYlti4qHdlA5OZF5j1OtuDGJAYTrRYNgY5NxzIqpaRaKw4Ede8zxiHH
	 x7uyY4frqxJw92cu5gQURpygSzXHH5/9tlPsi9E35YM1UK0aMcny91wc15FH0fGPbhgYX
	 R9uAnm3Hv0Sdmq9PtZDyhciGwX6EiWv6eUHdn9R/8huhV9Hk2nyluhK4qDVxJfY/7lKto
	 Fbw9mx900K01TjhoRKqNuVwGmvVJtOyurQ51QOB3ttUCua4BQaghOXWq3h1ObGHu0HwHJ
	 R7CKBYr05LUsCLfgkyRWV1GRpPgTlA7AqS7+wEHEwPXJuxuXxXiMvy/atgcEgwv9xig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tt1xJtyr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866B7606A688;
	Thu, 10 Dec 2026 15:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tt1xJtyr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD2481F00936;
	Thu, 10 Dec 2026 15:47:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917667;
	bh=HjU+xYad9c2LU2sbic6P4fwcX+IwXUfk8rEw46HhVEE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tt1xJtyr+MFB9PZ+72EI9zreAN6fJtGE/adXcCGHKYX4YEPJENE3F4Rj6+TixfWf/
	 XuoSKsplJRd0OjnBirr+0IACeHGHO/TF+KhautOwt7IxzZDSgusuoZScHY7K2cjrSD
	 jaPeF+1MxD4G85ZH4Qee//sTwrUipHFzDT5nfSZU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 309/443] btrfs: fix double release of space when cloning compressed inline extent
Date: Thu, 10 Dec 2026 14:38:32 +0100
Message-ID: <20261210134028.322026464@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
[ sashal: Renamed btrfs_clear_extent_bit() to the older clear_extent_bit() helper; the added hunk is otherwise identical to upstream. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/reflink.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/reflink.c b/fs/btrfs/reflink.c
index 00abc300782ed..da8cf9acd55fe 100644
--- a/fs/btrfs/reflink.c
+++ b/fs/btrfs/reflink.c
@@ -114,8 +114,21 @@ static int copy_inline_to_page(struct btrfs_inode *inode,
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



