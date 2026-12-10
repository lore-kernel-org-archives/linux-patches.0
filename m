Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914736;
	b=BFohl8WIeTK+8ItHZu0c0+zuqqkBG8sE5mq0wca5B9zLbs7jYMbZkWJULBBg7Rvp7YVB
	 U8g9yzHAlka4siQGSgKrxeQ3Q1Agqy4+LyzXTxWAQssxZbaQStuq6zIfuXFZoa/AIPSEc
	 tnUGtet97J8V7oKBit+693Ur2pnTYGvewBQxOlgzQMO7/vTOxZRTGps5FNNYs6lQEKZs1
	 Dza09w4fbhNseqgLd9ExB+MleJABJO+Q24gq4JO1Jjz3WSaykr9O6Rog3EVHxpjYW9+nI
	 YeKfcfF9KCTXOuBT9OhpB5xh9H+ioJiAuFYD3hrfA562S5DfPHo2O2tPhWArLgpbQ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914736;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1MzLs1JRYtuVKnP07+LFToaxjjGUzTY6mDlKoVrY5i0=;
	b=pAXr9XfNt/7VuaDhw2CST8k6QTLpqVk8lkp5z/RBG72nyMe+WBI4LXgpbXZe0u52i1Nc
	 PCpyV13dU8jBy/HzFaJBomYr2rnPr2LmPFKO+iPMZz0xO/C9vE7V9fgMiaeZBr8gM/lSS
	 a3hvmDdDy27PHG+769R5/m6iyppt1daV+oIU0ynbXoeHo1zJA3zW5taYnPKWrA+ae+b6j
	 hqJ0Tu5udOnbaZ3OisAA/ZgSJB6z3uV78ODzphof1wTjVIzrTaBIVEuhBhCBZ1uVZwXph
	 erLTyEPAnwz5EGoHWZiN2GFxw/TPw6ZSx/JRpXs5+LkNGkJqTi3WuIOVDFPyLpKm9ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZKyQ8B2e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E70A60A261E;
	Thu, 10 Dec 2026 14:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZKyQ8B2e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 934751F00A04;
	Thu, 10 Dec 2026 14:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914736;
	bh=1MzLs1JRYtuVKnP07+LFToaxjjGUzTY6mDlKoVrY5i0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZKyQ8B2eF7lUZuIlwb5mrqXjVFIxvaRmHZvCstxDkKHpRanFRFw/r+u1fpdUQl8U/
	 +YS6vjcS0ouLzM7laGUeTYKSY7XqfZM93BO8RlN7f2yfq2u3hVw++zRhnzhN0uZ3yz
	 IbzSixFSUf+hrQm06PFhky4CmVFxkqBzoNP1W+Tw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Vacek <neelx@suse.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 374/592] btrfs: zoned: fix possible UAF in wait_eb_writebacks()
Date: Thu, 10 Dec 2026 14:37:25 +0100
Message-ID: <20261210134041.824509323@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Adapted the XArray walk to the existing radix-tree iterator, using atomic_inc_not_zero() in place of refcount_inc_not_zero(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/zoned.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 910d8c3a4a76b..cf95d3be20778 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2449,10 +2449,18 @@ static void wait_eb_writebacks(struct btrfs_block_group *block_group)
 			continue;
 		if (eb->start >= end)
 			break;
+		/*
+		 * Skip if we can't get the refcount for the extent buffer,
+		 * i.e. because it was already written back. Otherwise an eb
+		 * disappering underneath us can cause a use-after-free.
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



