Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917664;
	b=L1/MUO3ZxHmHQ63LHQv6CW7OkG7xfupdHXePYOC0VBGUI4yZuZB1n9yFWi6RZwwbLT4B
	 JTAVb7nzEM36s7nyXcsDhxqwsjJh/pGMhpB0WK77YD1YzmsH8jSBrMNmtfoZNb+Z0kjoU
	 qOA17OCA2PcvJ218/c2DrDxqZ9h3+TGwLdfcuuScohsm3Qd69ycOpipjvz9InLiD75a1C
	 QDp/xdfPn4gzNoggWqLEvu16RgnNO483cYek3pE9iCoMBHNYxdcfNXP/hfWVCrF8hXm+M
	 TnmHtIDJkg0QoBHQXc3yKQYU+i7zNhLvXeb5UanBpjLy1Rb3QK3bFNF89p2CqOa+vvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917664;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BkJ/aVfrdeuODKEkXUfui0S25SkMUj9HGCa9sN+O0l4=;
	b=01Rni7kLOg7lRnM6FoU42CNtdSSB2gWkmAGEuhuXQcFsaiOWZckrfkjzceFNGrPC2psU
	 15SCOX886+FbLJVvV27Zkdu1QuXfrThdCo6n9oTjQukf94H0SdavngKVP8rfI+bHrswfM
	 YTWXLIuDmvxcTtxWqMfppFQOj6h1QmvjM5Rx8hmY/AxG3xRCjhxcw+Kl4FrOSw3niqKnM
	 RXUCNa9nPYaE+/SwqNC9FTuIP6tQVcfh5qd9ogmWE0RKGMn0/Ecs8pUrUJTDcmZiyCcwJ
	 eqwJBNIXT2aaljgFhuMi6vrCXA9NJmL2BAKxLAWHMQXgJ5ZZoE/IWYWR2OrvErCJpIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F2fU2Ovx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32FF606A327;
	Thu, 10 Dec 2026 15:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F2fU2Ovx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 221BB1F00936;
	Thu, 10 Dec 2026 15:47:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917664;
	bh=BkJ/aVfrdeuODKEkXUfui0S25SkMUj9HGCa9sN+O0l4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F2fU2Ovx1+bVhSTQjX564pnJoloqwV6+0tbbBoKxKEQTlcF7xStXdXyOYDPHZfEOr
	 Uze4eKaX2VVYJtgwiIMpHI/tyZy/oUjEVEa+m9B5gyFQq0ROw+n/2yeYmGvtm2Idem
	 rfjFeadI8axDZScQHnB1OPykiMHJANjpyORXOBcs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 308/443] btrfs: fiemap: deal with inline extent in fiemap_find_last_extent_offset()
Date: Thu, 10 Dec 2026 14:38:31 +0100
Message-ID: <20261210134028.297892783@linuxfoundation.org>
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
[ sashal: Applied the upstream inline-extent check by hand in extent_io.c, since the fiemap code had not yet been split out into fiemap.c. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/extent_io.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index fb649eef94a3d..5050b8e3aa475 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -3987,6 +3987,8 @@ static int fiemap_find_last_extent_offset(struct btrfs_inode *inode,
 		leaf = path->nodes[0];
 		ei = btrfs_item_ptr(leaf, path->slots[0],
 				    struct btrfs_file_extent_item);
+		if (btrfs_file_extent_type(leaf, ei) == BTRFS_FILE_EXTENT_INLINE)
+			break;
 		disk_bytenr = btrfs_file_extent_disk_bytenr(leaf, ei);
 	}
 
-- 
2.53.0



