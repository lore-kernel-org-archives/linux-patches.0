Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433940;
	b=UMsL7j30mgFEme5mT6BPccpqYjRrL7g+RVrsUVUXBRC0bwAWuWGWh/BosiAGanvKzA8K
	 FBLbG46FTnbOFVa33WWk/vIeNt5TT6UjFT8Wi2yUyLv6M0WgiXwaypAlXQlo/FbX7SltZ
	 Bv1AtH7BCI6ZXrZBp2guJbyIejk0gE7jUeH3ZUVrW8YmN29/s8BPB8vHcukIzZpXTuUOz
	 O+YmlRWuaiols613hhCnbWGMcpS2PhphbOVeaybVF1oAC3kmfxueon7Wmdr+3Z8ZwPGed
	 oK5wIgTYc8lsP8Kr4z20QGZxshhR+HKdATA7sEkzVs/tx7euWm/nTAWcl63xwK4BqLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433940;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EIVrPjzPmkoCVMaihfw2HjKQb0Hk3t+GWUp1P3yYdMA=;
	b=Y7kq9lX9sb0bih4M0sFFhGiEclOW1cArkXQpalNfJRdCujv/dtP8Asf+9PT+U2UqML5D
	 /YtOCvSw/xnFneFWDq7AJki4UQbJMgQ9nTl7RZAvP4wdj/6pa8u1D8kh/SmEXIWBXJuZD
	 DYue6GuqK0umIZUP+b115bHjY+xv/SEYpKTEcAf2VNRMmRpXpIHnttfxRAFYTzAmYlVbq
	 EFJiKxfqpRPASf7QZfc/aMpQFQHJEubSRKuxtKRxdO0puhJiRcqH4Ozx1TM2eEvJBOiKe
	 Gh6I3e32Hgy19/Mawi1Q3bWiwKC60VCqmIc/RP/zIPIfvTx6Y4Bg1p6DvmFPiYV8Dng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zEM1DXCb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00285606A32C;
	Wed, 16 Dec 2026 15:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zEM1DXCb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55FA01F0156F;
	Wed, 16 Dec 2026 15:12:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433939;
	bh=EIVrPjzPmkoCVMaihfw2HjKQb0Hk3t+GWUp1P3yYdMA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zEM1DXCb1eVeuCzkaEXurjtMwXHoFIj23q1gagjS7B4EQwt1/6zDy/RU6X5cCgbXA
	 PXHjwDY2w/jWN7j3NDr4A1n03ujOd4h7LiUS+4uhbXbknhIDagO6i3r7tqGZoNLNLl
	 Meayr3ULMmNE1J3Cr+zM9vZ53O2/2h2LfX+cbZAg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Brakhane <simon@brakhane.net>,
	Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 7.3 0384/1124] ext4: validate inode block references during fast commit replay
Date: Wed, 16 Dec 2026 15:42:05 +0100
Message-ID: <20261216145352.021741336@linuxfoundation.org>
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

From: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>

commit 58b186b5bbd295b0a3001ef4d40af1ea84501e5c upstream.

__ext4_iget() currently skips ext4_ext_check_inode() and
ext4_ind_check_inode() when EXT4_FC_REPLAY is set in s_mount_state.
As a result, an extent-mapped inode loaded from disk during fast commit
replay never has its in-inode extent header or root extent entries
validated before replay paths such as ext4_fc_replay_inode() and
ext4_fc_replay_add_range() walk or modify i_data[].

A crafted filesystem image with a fast commit journal and an inode whose
eh_max / eh_entries exceed the four-extent capacity of i_data[] triggers
slab-out-of-bounds reads in ext4_cache_extents() and slab-out-of-bounds
writes in ext4_ext_insert_extent() into adjacent fields of struct
ext4_inode_info and beyond the ext4_inode_cache slab allocation.

ext4_ext_check_inode() and ext4_ind_check_inode() only validate the
in-inode extent header and check block numbers against static superblock
bounds via ext4_inode_block_valid(), not block allocation bitmaps. So,
drop the EXT4_FC_REPLAY exemption in __ext4_iget() so inodes read during
fast commit replay are validated.

Cc: stable@vger.kernel.org
Reported-by: Simon Brakhane <simon@brakhane.net>
Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Signed-off-by: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>
Link: https://patch.msgid.link/20261026164853.3125835-1-hamzamahfooz@linux.microsoft.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/inode.c |    7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -5584,10 +5584,9 @@ struct inode *__ext4_iget(struct super_b
 		goto bad_inode;
 	} else if (!ext4_has_inline_data(inode)) {
 		/* validate the block references in the inode */
-		if (!(EXT4_SB(sb)->s_mount_state & EXT4_FC_REPLAY) &&
-			(S_ISREG(inode->i_mode) || S_ISDIR(inode->i_mode) ||
-			(S_ISLNK(inode->i_mode) &&
-			!ext4_inode_is_fast_symlink(inode)))) {
+		if (S_ISREG(inode->i_mode) || S_ISDIR(inode->i_mode) ||
+		    (S_ISLNK(inode->i_mode) &&
+		     !ext4_inode_is_fast_symlink(inode))) {
 			if (ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))
 				ret = ext4_ext_check_inode(inode);
 			else


