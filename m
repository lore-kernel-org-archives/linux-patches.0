Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916390;
	b=LxQtbTKg1cxjSg6Xg0og5cCIXgDaGrV9JqB/cyaYNBHpP4CNUKVHJYDscOEbmc6uqTai
	 UccwTMJKgh3D0mmOC/F+fWiB16Yodjv3Buubo165zouKQRhq+wzQKqGgvbwBj9VznCQvP
	 OJyVB50s1hQbYdn5TZtX6vVQa0PzSs3mFzO5pNKMdoBWrDPgXdKWHdewlG7CVpFuQs6wz
	 NbLoiExaMXA9izkJKmPUjrcw+wNtCPsffgW4jPmTSTUO7hgHqC7GoGLvljQlmtsR+85ZQ
	 U8dwzhDKGYthcqbLG1NWiFDqCnytpkG8NU0B5mPHID9eRHlDGqcjl+cs6fxfCACLxEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916390;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9B1NcZxlDpOHkxxW0YAQP6gRmvPRu4JCuHoH8by/yTg=;
	b=sESQJ2JQ5t2PAtkvTu/rJweJfb44zC+AB5LS3facZWbVOmplhrdD4tWXd0paIeDkpMMV
	 LQNvb3YMtJBRcP0UBYVuEyWZz/heb3n6gI6ElKlbLCCMb2qnlIJtWo0ujys++Rf3OtGLP
	 QAw+2R0X7LF8598DVHJFghUjTZYMMnMBmYLQJ11Beha8dXXvilS2qmTVaoD2XwftYjH5k
	 jtTGfQJtgMaLVJzNsAqLU1Xe4guHfMX5kJr5D86m4Bgk6InOHBTgiU7PlH5LOdf0R9bjk
	 wzw7NY7eXkjg/oxAPsdWwdvpjjO6zoQMWLXT6WOAJCcaXvgFrDOxz22Jqu/GVQXh2tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T73DstiD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B11606A31A;
	Thu, 10 Dec 2026 15:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T73DstiD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E8A11F0092B;
	Thu, 10 Dec 2026 15:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916390;
	bh=9B1NcZxlDpOHkxxW0YAQP6gRmvPRu4JCuHoH8by/yTg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T73DstiDNxVi5/asMDidh4fN5KFI4PQQRyUY/I9x5tuSSKSXokl/VHJtr4pmBMfIu
	 tgHGn7q2a8kcxf6ey9+L+IdNJoN5aWcJzX1M0WT3YyewSiOpdku4LfGFm6LBHHOtk7
	 a4b+rxdil309VYZfFlorxPO5yrwT5DAbOMW5O5bc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 360/502] btrfs: fiemap: deal with inline extent in fiemap_find_last_extent_offset()
Date: Thu, 10 Dec 2026 14:38:28 +0100
Message-ID: <20261210134032.711724951@linuxfoundation.org>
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

[ Upstream commit fd573263740371f76cad610cbcc70629b27f6c0c ]

In the while loop that finds the first file extent item, counting from the
end of the file, that is not a hole, we are accessing the disk_bytenr
field of each file extent item, which is wrong in case we have an item
that represents an inline extent. In that case the inline data starts at
the disk_bytenr offset and therefore we are reading user data or in case
the inline data is less than 8 bytes, we are accessing another region of
the leaf or even beyond the leaf boundaries in case it's the last item.

This should be a very rare case, as it implies having an inline extent
followed by a hole file extent item (the no-holes feature is not used).

Fixes: ac3c0d36a2a2 ("btrfs: make fiemap more efficient and accurate reporting extent sharedness")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ sashal: applied the change to fiemap_find_last_extent_offset() in its original location because the function move was absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/extent_io.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index 1ecbf4e91f5d2..c65ff8973054f 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -3058,6 +3058,8 @@ static int fiemap_find_last_extent_offset(struct btrfs_inode *inode,
 		leaf = path->nodes[0];
 		ei = btrfs_item_ptr(leaf, path->slots[0],
 				    struct btrfs_file_extent_item);
+		if (btrfs_file_extent_type(leaf, ei) == BTRFS_FILE_EXTENT_INLINE)
+			break;
 		disk_bytenr = btrfs_file_extent_disk_bytenr(leaf, ei);
 	}
 
-- 
2.53.0



