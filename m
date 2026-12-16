Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438456;
	b=yqtZaaI+MpHPA+Djw8ejbIoJpZ7q51OZPlnt4HBnxDr956XVo/wGjwb/O/akbOCWTdXC
	 YGUp0bDUtug4SZmiJVhUxZ+UxQo7kcbUWtRzRWmpN59uQsYqVNRXUf2ZHCyBaYERheSlg
	 50X2QbfPZvhb1TUrbTMF/sv4X9DuR1p+84FhkXYZGPwXzjgQz9rXEpGyg2LI0xQLd0k1E
	 WHSNdzIgKxVAtBccxim6jT1kJrKmTJCqrLmJ0MtLVOtL2nIkDd1OQf+NiFLBuKbMgxdar
	 KSFhRzdyZy/kh+ohy5ecDATWrw3PJ8XvHnGgeGHW0Ckm0OTjgvG/cdVHGkCPKgJ+KcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438456;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u9dUSQ9S/fLfsPlVaPSdk0Ei55Y5xzURsBEzv5jrMt4=;
	b=q7W3B8mrcQa2aJFF8QQtKC6UlGbbKM7x3rpOnixe1bdX+YE+MJx/rwzQNR8jBBRmYXjp
	 RjrkmdBI/gjVeKHCAgt0LFLKNMiei+i95SAGxwAjzjWyPknwEC2XpFWpp7+6RSg4fPweP
	 BKGgJ4B8Ec0+2g9Dyh1uzxdLL8NdW9vZbjS0UrN7DHaG8fPzwaHOufU4anFv35kjENXao
	 yTk+4Csg4MdxgUMW1Pz/MkdCFLZLfMpXcCC/9DxIbNvJtW+PK9/6GgHTJbyIef6Vi7XbV
	 EomkHtTox5+mhnPAQQkun3CEmeLyMQUYLEV1mmnGnPPtAA5W33uIcIAU+vr4IGU2z7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=drHM3xuM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB209606A33E;
	Wed, 16 Dec 2026 16:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=drHM3xuM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00A681F01566;
	Wed, 16 Dec 2026 16:27:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438455;
	bh=u9dUSQ9S/fLfsPlVaPSdk0Ei55Y5xzURsBEzv5jrMt4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=drHM3xuMgeWq938GYoWMg8tAkQo+XSJXlMVQYaM7LXuroItSH3dFSWYeyvkZJNW0W
	 picFD84l+Us9pJgqL4PtW7AQVo7UfI1tQ0jN0TdNntMdEtkqtGq8KWWIO8KGJIHsVo
	 AlYjXTQLxzEj/PsrPcsOoYPBftODDRaEQINALw4U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Brakhane <simon@brakhane.net>,
	Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.18 347/986] ext4: validate inode block references during fast commit replay
Date: Wed, 16 Dec 2026 15:43:26 +0100
Message-ID: <20261216145337.598759885@linuxfoundation.org>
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
@@ -5496,10 +5496,9 @@ struct inode *__ext4_iget(struct super_b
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


