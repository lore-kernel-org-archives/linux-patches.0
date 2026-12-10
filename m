Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917498;
	b=oeY2S0kYYYyRRAoHvd4fQ88ZBj+Zp3kOQE/FHtfqL0kOi45ANsF1rZwUOlhVkWjOoTMe
	 Un/Q6mcYVcKum6AY8TSxFeCvPWHIxE2kOw1aT/ImqbIY7X5DttfbMiAdxgAITNJCrqgvb
	 LmHOCBzUWh3p8RjQqg/VrhP54nHiHYpsqdrWLS3vPB3hcFESxvitaaO/CkxVbmGI24fgX
	 OiX0kXvGoWX6+YDJhqvH1E53sQ+t9031i+onZgOm5bIy8us/vyhu+9TeOHHmqLvC/nLf3
	 vMZEKRZuSbKo0ujRAzHgSLrlCm2aFBevkeexjy42DvAJrDo9BYxFo7T3R5GQCQ9MK5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917498;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3eNy9JjBHVZcjv+2wCIoFN5wZEwrSMv0hTr9DQG7JxY=;
	b=YvXoKZ8oPWMB1LoNz5qzWwTmeq+g67/N1RpMXwTpsLk5A64j4zD4/A97hBByLVy/QyJC
	 JpzcqcIFuVGiX0+FE1PHp8UVNaOHEFMmuAGaKZhai5x2CoCCOu0bqT30Cnh1eneb06noS
	 HWWcykHjjr22Ig/G/lmCBYiwfXY72OgcItKgRP0KlT8usg2PiqBYhPFbOle2matZPKAQ0
	 MxGo5WjuLkdemZ4dW391W69wY34x5p+cO7yeVwxlJ/2fI21syZXcAFzIZM8Gbx16tsNqP
	 5G4+9t3NK58Y9rjJr4KySsZ1xIJKCTj8H94HnLQ6HfjYGY+gAwG71g2nFU3LF7pUt3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Imp7iGQw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CD8606A31D;
	Thu, 10 Dec 2026 15:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Imp7iGQw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E4701F0092B;
	Thu, 10 Dec 2026 15:44:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917497;
	bh=3eNy9JjBHVZcjv+2wCIoFN5wZEwrSMv0hTr9DQG7JxY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Imp7iGQwPW/3OZ1Wmi4ws0ibacBUkCjZG0w42uWsyvzMFaLBMIme7JOJqXs/CvJmE
	 wzkmzWVPCO+b3LN/wm9drcMZVvpAHEKX0Bf+ZTQ83xlwXy9D6UHZC/vGhVFrDeCvtB
	 Es7Ur52cSMQsRv5t6oPLeUoeWgN7X0tcPZS/01kI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Vacek <neelx@suse.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 251/443] btrfs: zoned: fix possible UAF in wait_eb_writebacks()
Date: Thu, 10 Dec 2026 14:37:34 +0100
Message-ID: <20261210134026.793458274@linuxfoundation.org>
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
[ sashal: Replaced refcount_inc_not_zero with atomic_inc_not_zero and adapted context from the xarray buffer_tree to the radix-tree buffer_radix loop, placing the check before radix_tree_iter_resume(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/zoned.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index d3f320e4dc7ce..ce87fc19dbd72 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -1975,9 +1975,17 @@ static void wait_eb_writebacks(struct btrfs_block_group *block_group)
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



