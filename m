Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914831;
	b=pusyKmNrikZo2R7ANlpevUo92DPk/YeG+IG5pMQv6q/TWGmib1o9sdqziljFjHl92Lcl
	 PyA57fxEkv+ffPedRYPN05zVsrfO3jVJ9IpRU0cHgIlWOJTADHUuAR2ME8IuddJy5mVL2
	 aMlwXb1iYFsMQ90DDN1/hucl8UN4OTbdxDdk3Cl+Cszj49TNf79lART0vWBle9tEBPZ2B
	 NlRV11mmZsaTqp22zL+NZy7GIohYv1XOinEdcYCHrSViXV2XbY0UOPIBMn6sqIdPfqnhi
	 UfVAjitMJI1xvY9vmDahV82T5FPu0vIJqzzZx/IjpgOolOJ+MPYV7HkhobncghHiM+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sdnt82ZxG5gjbM3udiKzG7uAMucyo5E2ZOw30HXEV4c=;
	b=j8GGLWXd2c+uzq8Rpl334v8nnHOSNMonblWkCDdM9Tz3Mpd9x3bp0qUXyr7v+kJiJrUe
	 MVeZXcoWQrhhr34Nby3o61o6Lainy56Kk6JCrs9TxlrDumP6F78/y1yOGjPBktGnIFYk7
	 kBKFIZk7W6EY1g+wy/ETZ0j1x+N+/V1XkUxKPb0k72HjSwnqAw6WnwUgXN3oEs3V63NCj
	 SPy/FK6VcnM7vpVlN3+QdrdUBLvZEVcI/KvFJwflBhrEDPtAq7YYaAZRPIBZZUo4wFaTZ
	 ywosdi3w8BvcLYjeW2EGX5lojgHc+BONqcit4pElnqUv9/0a3UACOUWWzTsu8SYyqyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PIAOZVmk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C0A60A2628;
	Thu, 10 Dec 2026 15:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PIAOZVmk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B018C1F00A06;
	Thu, 10 Dec 2026 15:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914831;
	bh=sdnt82ZxG5gjbM3udiKzG7uAMucyo5E2ZOw30HXEV4c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PIAOZVmkadRtfZ0famI5/ozzt8WrsYtE4qOzFW8MPaEaRbP8au/mS277CyvwskBmm
	 EnHUWBxFZuhhU1g53O7LKfigouqc8IXKP/xIHyuGQ/YOo3z3wN3369zn8j8Uh6Y3X3
	 ikZQb7EwnlU2XPZrV2G63L1dOVXZ/vD5fFSCJA0Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Mani Tofigh <mt4022@columbia.edu>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 407/592] btrfs: fix bio counter and bioc leak when async checksumming fails
Date: Thu, 10 Dec 2026 14:37:58 +0100
Message-ID: <20261210134042.608730749@linuxfoundation.org>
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

From: Mani Tofigh <mt4022@columbia.edu>

[ Upstream commit d27d0039bc1334be8a72c769e14c0b0c3efc317d ]

A single failed checksum allocation can make a later device replace
hang forever.  btrfs_submit_chunk() takes a dev-replace bio counter
reference and a bioc before it hands a write to the checksum worker.
If the checksum fails there (e.g., its allocation fails),
run_one_async_done() ends the bio but drops neither.  The counter then
never gets back to zero and the next replace waits for it:

  [ 8.369] BTRFS info (device ram0): dev_replace from /dev/ram0 (devid 1) to /dev/ram1 finished
  [41.534] INFO: task btrfscsum:80 blocked for more than 20 seconds.
  [41.534]  btrfs_rm_dev_replace_blocked+0x135/0x180
  [41.534]  btrfs_dev_replace_finishing+0xefe/0x13b0

The worker is only used when CONFIG_BTRFS_EXPERIMENTAL is off and the
checksum isn't a fast one, e.g., sha256.  We hit it on a sha256
filesystem.

We put the bioc and drop the counter in that error branch.  We also
put the bioc on the synchronous error path and on the btrfs_split_bio()
error path, which both only drop the counter.  With the fix, the
replace doesn't hang anymore.

This bug was identified and confirmed with the help of fault-injection
testing on a deterministic hypervisor currently under development.  Our
C reproducer however hits it within about 35s.

Fixes: f8a53bb58ec7 ("btrfs: handle checksum generation in the storage layer")
Fixes: c7c97ceff98c ("btrfs: handle bio_split() errors")
CC: stable@vger.kernel.org # 6.6+
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Mani Tofigh <mt4022@columbia.edu>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/bio.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
index b5f470377fd9a..6ce7d0acb2c12 100644
--- a/fs/btrfs/bio.c
+++ b/fs/btrfs/bio.c
@@ -573,6 +573,8 @@ static void run_one_async_done(struct btrfs_work *work, bool do_free)
 
 	/* If an error occurred we just want to clean up the bio and move on. */
 	if (bio->bi_status) {
+		btrfs_put_bioc(async->bioc);
+		btrfs_bio_counter_dec(async->bbio->inode->root->fs_info);
 		btrfs_bio_end_io(async->bbio, bio->bi_status);
 		return;
 	}
@@ -701,6 +703,7 @@ static bool btrfs_submit_chunk(struct btrfs_bio *bbio, int mirror_num)
 		split = btrfs_split_bio(fs_info, bbio, map_length);
 		if (IS_ERR(split)) {
 			status = errno_to_blk_status(PTR_ERR(split));
+			btrfs_put_bioc(bioc);
 			btrfs_bio_counter_dec(fs_info);
 			goto end_bbio;
 		}
@@ -767,6 +770,7 @@ static bool btrfs_submit_chunk(struct btrfs_bio *bbio, int mirror_num)
 	return map_length == length;
 
 fail:
+	btrfs_put_bioc(bioc);
 	btrfs_bio_counter_dec(fs_info);
 	/*
 	 * We have split the original bbio, now we have to end both the current
-- 
2.53.0



