Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444833;
	b=vxdRiZOvBNe269/ahwXyKvjDgTlsOPJDaMImD+4NBhbv6tXXWxsnLvXvoJJ4ll5WaRoT
	 k2KvCMS7nvo/9mPaPKb4jtbhDzwSoI5rM486OYNDq8R6Ct1+Z7wTPQQFJcwRnjFjaXWK9
	 yxvHSmp4D13cbTbvFRBy6K5hCcFh9N32s9NshxYBF3gtSbKI+WGKaTgtIaGzMrodWKxys
	 NZBpSzC6/pccYGL2BdCGFC3pdFQXkwyuhRiqvy+ZMutg0erLDOG+0GQU31YMCGn6F7odL
	 XEHZCCxBUWRq99bVMZrpAtF9/r1lYGYRVaCddWNXf59yxhSKlPy+PiJjNwl2RWbiQJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444833;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ndIi2jVbhc8Jqmuqk439DciplL7Mo/N84HxJtlmhjJc=;
	b=cwP10XgjfIkVOoB82hAX6vdD6Qh8Mak454Qj2zFHbhI+udA9VSMzdn55AIS+y4if7xw4
	 cw0LTjCex8bkWNmpPbddfctp6fzZn8aSouzkhAuquuvwfGEkcXnNW99X3faA+9dwaPVBX
	 CNSojS1va1LTHMukaeqX7A89O8+V5bleZH/5IfKG2tX3UIe9jigP7y0Prv58yzOdsc5ZH
	 padouujMRiGiG92xglt1crYNPEwhgcLZ6grAo6jHLZdRnkHmj0VUSaRDrrwzfja8pKrda
	 7PKzjGg/PqJr0YBbaDB9bdaI+jcukgNoUVMM7mEW3zegpSa52Y552+p8RVHS7diEKBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FvF0rBMr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB890606A333;
	Wed, 16 Dec 2026 18:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FvF0rBMr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34E1E1F00936;
	Wed, 16 Dec 2026 18:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444833;
	bh=ndIi2jVbhc8Jqmuqk439DciplL7Mo/N84HxJtlmhjJc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FvF0rBMrMi76mZMldKWH46q/LSe/8GQWvGJ7nB/qQhwfzBigmNt9N3aw2814SdBRV
	 q+t/V4FY0inrwnE80Xex5wpBnjvHw11sawxcMtCElsg2ifOjj/MzpIpefkVXikc2h3
	 ty0l3fsBmqSiVhC2hNqK0jJRTe6/ml7L7tzbD/T0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daejun Park <daejun7.park@samsung.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.1 245/540] ext4: skip holes when shrinking the extent tree in fast commit replay
Date: Wed, 16 Dec 2026 15:48:22 +0100
Message-ID: <20261216145253.016482112@linuxfoundation.org>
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
@@ -6034,8 +6034,10 @@ void ext4_ext_replay_shrink_inode(struct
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


