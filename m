Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916199;
	b=tFW2ecpvAAQJtevatIW2SqPaloI1GKO3jiYFvttLfAFYMEBDYRt2g4FosXiNaZraay22
	 fJ+wnERRcMacPXhBR1d5F7DhgeMSGn7GZPCVXUFW38MRZxZ8Ib84rPimZkPTcrt5rfg5f
	 Lprw+GSThVHpUEXoqgJFfCqpUL20cNuuvs2SAMvWloCRWyRuTQo448bx9xQG+fp65OneA
	 ROxq+qDIT/PQz506urLZGW8xVNObaK9OxZZXQzpwkUncAtW4EPAmpoMC4B44w5ucBvCCH
	 1VqN1uBqTmF88kHY/VXgRGwrtxwFg7VzKGYh+J8VWggCf+P1d8GWmzvvpD4Hpvfz1pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916199;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yTk98c+wQk3SLCCBkKY/votBzpeQUq1tJRchMB5xoYY=;
	b=PjNrFZD9FzO+swN6eP1M5IbjdZ8LniUm3hyHMUe9rhyX1caMM+1m33+ZrCnV4yGHhUDY
	 oJGNeo+ZAQSgLM71FcJkGtxf5IIvDaFzHF0xJkz+xKINU0mCqTf389V4Sz22kerhAWjNH
	 JXKFFpPjlGhr1L65sF1PQjbW6FML2vjU/CSkDyJgIX1H6XXqYOMNqOQjlJI46wjJVsl0s
	 uvSL2lmqPD3p6trlfiz/OsdBUAXVjFjA5xckxtqM/a9K/xqzFsgPd09IHulqK59ZJpx4P
	 zGwXs72umXzj9o3x0LKtQq0DsJkb67aldOvPl9e5VfGYWXepzIBkDYejHhAAFs2FBdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hXrxJHdV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E1B6606A31D;
	Thu, 10 Dec 2026 15:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hXrxJHdV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9267E1F0092B;
	Thu, 10 Dec 2026 15:23:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916199;
	bh=yTk98c+wQk3SLCCBkKY/votBzpeQUq1tJRchMB5xoYY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hXrxJHdV8p2v0jWl1o7shcJh/GabaS3CFfC8o5/DjK4hiC8ejH7eeu+Si8euRfCZV
	 AtE69TqVLS/L4vXNlSUlgW83dSAEnV4GCBgPGUpFhja2+a9527g25VUIqBy7R8OVnA
	 EaP7JMLM2d2pq3GWfX1aCOEhtu0OQUOrdfQPYCMk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Vacek <neelx@suse.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 294/502] btrfs: zoned: fix possible UAF in wait_eb_writebacks()
Date: Thu, 10 Dec 2026 14:37:22 +0100
Message-ID: <20261210134030.968595567@linuxfoundation.org>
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

From: Johannes Thumshirn <johannes.thumshirn@wdc.com>

[ Upstream commit 8ca411c7ad2c02ae65ae208a3f7483d6e0159c4f ]

wait_eb_writebacks() iterates the fs_info->buffer_tree xarray and waits
for the writeback of these extent-buffers. Waiting for writeback needs
to be done without the rcu_read_lock() held (because it can sleep) and
thus the loop drops the rcu_read_lock() before calling into
wait_on_extent_buffer_writeback(). But extent_buffers are freed through
RCU, so if btrfs_release_extent_buffer_rcu() is scheduled while we're
still waiting on the writeback, the extent_buffer will be freed causing
a use-after-free.

Similar to what is done in find_extent_buffer_nolock(), get a reference
to the extent_buffer before calling into
wait_on_extent_buffer_writeback() so a successful writeback does not
free the extent_buffer while we still have a reference to it.

Fixes: 2dd7e7bc0282 ("btrfs: zoned: wait for extent buffer IOs before finishing a zone")
Reviewed-by: Daniel Vacek <neelx@suse.com>
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ sashal: Adapted the XArray walk to the existing radix-tree loop using atomic_inc_not_zero() on the buffer's atomic_t reference count. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/zoned.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 7aaa14751108e..26bc1da6e4ed6 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2102,10 +2102,18 @@ static void wait_eb_writebacks(struct btrfs_block_group *block_group)
 			continue;
 		if (eb->start >= end)
 			break;
+		/*
+		 * Skip if we can't get the refcount for the extent buffer,
+		 * i.e. because it was already written back. Otherwise an eb
+		 * disappearing underneath us can cause a use-after-free.
+		 */
+		if (!atomic_inc_not_zero(&eb->refs))
+			continue;
 
 		slot = radix_tree_iter_resume(slot, &iter);
 		rcu_read_unlock();
 		wait_on_extent_buffer_writeback(eb);
+		free_extent_buffer(eb);
 		rcu_read_lock();
 	}
 	rcu_read_unlock();
-- 
2.53.0



