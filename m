Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444276;
	b=gCYverzlC7OuJCwuGC0gdYzdbuMw7h99f16QpTyl0NxJ7vgbc7pNyPTAYmvnhVDvHGfw
	 pyAmzJjFNP3sf/oXErL5e5GLcJFmwYtVx5kYd/cxnzCSSiRzhLSm8oKChSIBQqRUV9ING
	 BEpJauW3O3xfAAt76q4SDg9NfEohUxOueSNIhtZtRlIRfJ4yXKKuo5+6dDSKt/I+OAr5R
	 iVQAxdPk4+mqNatinQlp4ehIzpDfTzfAZoDk0gspWpv+pr5wrvyncImnisnjZPNR9p/bX
	 L/gjqn10cdVdL0GQLOe7e6d2T/EqSjperOVO6VAtgK0BPWnkZwvd02xIlmjipuhIGjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444276;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QhSwxJCWcQMybLBlI4UJYbbiyfvhejN9wvs8pPrfjZs=;
	b=OrZuLUASHNl8iuIFey5sXLgICuKCqrY1gtt++8ljj7BUF9sZFYs2Day4+I3jmesOJBKQ
	 DiTz4xIewl9oTxkv0Y7HzaAL1l3p51ET9ht7uNlz30phQjqjUruGMozBy7WLwkL67CBay
	 bJY90qXRICsPrkY59Dw7SWTdeIWs6yNcImjGGpH0kU9hR68OJo5Ad8b/G6tgd/icr1G+W
	 kWX6hTdJMRmguhwJjK3G36WoyMqEIKFylbQa0hlunnSqeDvmoKXY1fuNf7c9wgcA8GGUt
	 ae6ECUOqJKzVXAKPAt0jas3oNrkeFZu0GPwDO63b9FD4YSvz0rNTH46OZw/0yuLpGbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0PQfB826;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56C9606A33A;
	Wed, 16 Dec 2026 18:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0PQfB826
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8B8E1F00936;
	Wed, 16 Dec 2026 18:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444276;
	bh=QhSwxJCWcQMybLBlI4UJYbbiyfvhejN9wvs8pPrfjZs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0PQfB826S1cZydwAQyHi+y+AIVja4pol8DUcLQY7MdWRFc7TmAw23OICivOvSuFKa
	 I4k+y6fVVDaHTcTrNIZTCAqsiLtfKnsKkMOYPQSD23/QY9qMYqdvtG8dOOrYK1emqa
	 /a9jPcjBR1/QkZlobE41m05/fuhnnYRPLRJUl+AY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 038/540] btrfs: ensure no dirty metadata is written back for an fs with errors
Date: Wed, 16 Dec 2026 15:44:55 +0100
Message-ID: <20261216145247.253000138@linuxfoundation.org>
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

From: Qu Wenruo <wqu@suse.com>

commit 2618849f31e7cf51fadd4a5242458501a6d5b315 upstream.

[BUG]
During development of a minor feature (make sure all btrfs_bio::end_io()
is called in task context), I noticed a crash in generic/388, where
metadata writes triggered new works after btrfs_stop_all_workers().

It turns out that it can even happen without any code modification, just
using RAID5 for metadata and the same workload from generic/388 is going
to trigger the use-after-free.

[CAUSE]
If btrfs hits an error, the fs is marked as error, no new
transaction is allowed thus metadata is in a frozen state.

But there are some metadata modifications before that error, and they are
still in the btree inode page cache.

Since there will be no real transaction commit, all those dirty folios
are just kept as is in the page cache, and they can not be invalidated
by invalidate_inode_pages2() call inside close_ctree(), because they are
dirty.

And finally after btrfs_stop_all_workers(), we call iput() on btree
inode, which triggers writeback of those dirty metadata.

And if the fs is using RAID56 metadata, this will trigger RMW and queue
new works into rmw_workers, which is already stopped, causing warning
from queue_work() and use-after-free.

[FIX]
Add a special handling for write_one_eb(), that if the fs is already in
an error state, immediately mark the bbio as failure, instead of really
submitting them.

Then during close_ctree(), iput() will just discard all those dirty
tree blocks without really writing them back, thus no more new jobs for
already stopped-and-freed workqueues.

The extra discard in write_one_eb() also acts as an extra safenet.
E.g. the transaction abort is triggered by some extent/free space
tree corruptions, and since extent/free space tree is already corrupted
some tree blocks may be allocated where they shouldn't be (overwriting
existing tree blocks). In that case writing them back will further
corrupting the fs.

CC: stable@vger.kernel.org # 6.6+
Reviewed-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ adapted to 6.1.y: guard the shared metadata bio submission path ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/disk-io.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index f40548a9aa031..a2e66a1289da4 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -760,6 +760,15 @@ void btrfs_submit_metadata_bio(struct inode *inode, struct bio *bio, int mirror_
 		return;
 	}
 
+	/*
+	 * If the fs is already in error status, do not submit any writeback
+	 * but immediately finish it.
+	 */
+	if (unlikely(BTRFS_FS_ERROR(fs_info))) {
+		btrfs_bio_end_io(bbio, errno_to_blk_status(-EROFS));
+		return;
+	}
+
 	/*
 	 * Kthread helpers are used to submit writes so that checksumming can
 	 * happen in parallel across all CPUs.
-- 
2.53.0



