Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438568;
	b=qr7oY3nHK76PHlsLbF32Im9i9EdmQeKpq4YekUnuEwv4u96Go7CpZ0PVjy+kQHenSLhS
	 9zuVycL1J+ncquQ+SuFlXTEirbFH+5EIQtgsUFCoYrA9kx5x5id4ke333bw7Q7mNvDUCx
	 k5LsKJy6E+4EVWwjsjpEZp6dLJeX+dOwA4TFaIDg6zbzGTAsZM56rDZtKXLFhzcDeftGg
	 eYDQHDGbkSHti8yn5xCM9Uvyq4qm3Ig03+Q3fJ5kDumjLMYs0ibJ/+s76GcRdOFyZNR/E
	 pDYVtFIfvmt6jL+TvdEFgLyJSxrVUhA7BG3K7UsFFNkI3LbhpxqfU0XltQ0RfF6BPbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438568;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BVdJkRmUrknGnaz75xi5uwXyRXdeKLLy8eBQF7ypOJs=;
	b=ztGqNl4mY/AKT28UU6BVdF/lyyN9XZOp/54qG7NFhoIK13jcY2Sp8cyzZRIzg7sXzEQ8
	 syhkvzJkVmTpl8IzykcVdg/sbVnbOVppH3zAjLfNoL/09DQGye8UZw3Dyn0SEXOoICXUz
	 c0uBwSRWuKUN46p9R5x6vMwxeAqU/k9tPeDGu26nhPlupedHY1OmEDYCmLNk9Dbnv/HHY
	 KWfORwT58H56AEnwiOVb9wHJY5PuR/sgKKusyckaPKPTweIFZQcf6AFRYVY4rE/x80hg3
	 N5qIy0XLFbSYdkGUJqe/kEvbwcpYTF3tckiNAkkWRDIbf9cFULAMT1Lk1yMg6nmxgMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oqohCsi8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E2C606A31D;
	Wed, 16 Dec 2026 16:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oqohCsi8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 262E31F01562;
	Wed, 16 Dec 2026 16:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438568;
	bh=BVdJkRmUrknGnaz75xi5uwXyRXdeKLLy8eBQF7ypOJs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oqohCsi8+EgTKvnmvYyf6qsPLHpRcVvWIelme9Txhb76mSXau8WX6cjTR8Cq610u9
	 KsH4bK1FrZ4yGBEfzyG/BKl/AZqm5JHtJaM4uASOty8dD/B5RehG5UDwSBCFGTJ+Eq
	 LdGWZak8dz+qUJYHsidvhTafZdifepjs9UxwAIPk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daejun Park <daejun7.park@samsung.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.18 352/986] ext4: skip holes when shrinking the extent tree in fast commit replay
Date: Wed, 16 Dec 2026 15:43:31 +0100
Message-ID: <20261216145337.708554309@linuxfoundation.org>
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

From: Daejun Park <daejun7.park@samsung.com>

commit 44d3b834bef881c7ee9d5454661d54e6a562c53e upstream.

ext4_ext_replay_shrink_inode() walks the extents of an inode from block
0 up to the given end and tries to merge each one with its neighbours.
When the walk is in a hole that follows an extent, ext4_find_extent()
returns that extent, and the walk moves on by a single block. Replay
calls it up to i_size after every ADD_RANGE and DEL_RANGE tag, so the
time recovery takes is proportional to the number of tags times the
number of hole blocks below i_size.

After a crash, mount can be busy for minutes. Replaying a single
ADD_RANGE tag, for one block written and fsynced in a sparse file with
a 1 TiB i_size, kept mount busy for 157 seconds. Replaying four fast
commits of a sparse file with 512 written regions (2048 ADD_RANGE tags,
and 2044 DEL_RANGE tags for the gaps between them) took 44 seconds when
the file was 64 MiB and 177 seconds when it was 256 MiB. With this
change the 1 TiB case takes less than 0.1 seconds, and the other two 3
seconds each.

When the walk is in such a hole, continue at the next extent, as
returned by ext4_ext_next_allocated_block(), or stop if there is none.
For each block skipped this way, the old walk found the same extent
again and retried the same merges, so the resulting tree is the same.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20261007-ext4-fc-replay-shrink-v1-1-0e45fc03030d@samsung.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/extents.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -6081,8 +6081,10 @@ void ext4_ext_replay_shrink_inode(struct
 		}
 		old_cur = cur;
 		cur = le32_to_cpu(ex->ee_block) + ext4_ext_get_actual_len(ex);
+		/* ex ends before old_cur, which is in a hole: skip the hole */
 		if (cur <= old_cur)
-			cur = old_cur + 1;
+			cur = max(old_cur + 1,
+				  ext4_ext_next_allocated_block(path));
 		ext4_ext_try_to_merge(NULL, inode, path, ex);
 		down_write(&EXT4_I(inode)->i_data_sem);
 		ext4_ext_dirty(NULL, inode, &path[path->p_depth]);


