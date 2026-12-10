Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916284;
	b=EkPMoOxjxQr84Z5Yd1QpM0U+9L9A4gpErRgGiiTBx7gEsGCz4VWt+9N+3ce5/yNbmbm8
	 oLgN3OiZTkN3DHNBwDa98oyc5jrLDYZp9cF/gUibTvC2JMKUWsrmUyZowNuDkxJEMjvWY
	 /m0U6o7yPlwCSXb1yKd19kgco2a+zhucg741ur5gwI9RacKkh5pioLW1dLqlN0JGfZTSa
	 3PEPSYYvWX8Oyod7HnCv5Ana9ABiKYJvrVLIUODK4HyeAvBq2UUOIcMVKKSWvG+Spbj7c
	 3u8Zz3HJDkFqHBZbU8H0vjWx6csOHLqpcus2H+XP1yzF4bzb1q5HvOFVWTM8rXOyo2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916284;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RXgrTcBtdor9lmVTByISWXN8wl7nvl8Ek0bvM9MLKuw=;
	b=DwmF5Yc0KIT7Wj/6SNrScfKcRzF+gfhDHiOY89jXhbqkk7aT+Q41tKpL6qt1lfkMX0m8
	 +8L1atvEaPzl3Xl2NlskmdVvKi1+8yJ7xLVOgEvTLryKa38AKWhEiqxVTuc/4oPg3fBQM
	 lJ62eN0bPFD7AXIBDsgBSkiG4H8ZTBQzLYeKeMEZgunZJ39tokmU0rr72D22W9xGc2PW0
	 uwnl/BKgd9KBTw6FyLyXtiBpvpL5K/PeLZNl37GFZGWQod4Gx0jB/DgrjH8x7+clCIczh
	 XnxRRkTY+zZYKSR6n3L3mVLM1Ger/nJk0N9+2L7E15443n3U2JpK/n3+242fjTqN5Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K0TBCqRv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488CC606A31A;
	Thu, 10 Dec 2026 15:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K0TBCqRv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77E701F0092B;
	Thu, 10 Dec 2026 15:24:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916284;
	bh=RXgrTcBtdor9lmVTByISWXN8wl7nvl8Ek0bvM9MLKuw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K0TBCqRvBOQwSd8qMT01L2w3kTTkdZN9X+zNV4Q/mwycAerKntNugo6TYi2Gjb+P4
	 pQQV5qlCGbQQly/csOL37lL1lWqqJXAWLu18WZNmHflmg60/4mFLQ4j/IFCXNmm8lA
	 JRs2MKODMr9/WghbX2LZVjKeUDglB8Z8B5tK1Vu0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Mani Tofigh <mt4022@columbia.edu>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 324/502] btrfs: fix bio counter and bioc leak when async checksumming fails
Date: Thu, 10 Dec 2026 14:37:52 +0100
Message-ID: <20261210134031.772730462@linuxfoundation.org>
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
[ sashal: omitted mapping cleanup for the error-pointer case because btrfs_split_bio() cannot return an error pointer here ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/bio.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
index 578391215c89f..a7f3ee4f7dd8e 100644
--- a/fs/btrfs/bio.c
+++ b/fs/btrfs/bio.c
@@ -581,6 +581,8 @@ static void run_one_async_done(struct btrfs_work *work)
 
 	/* If an error occurred we just want to clean up the bio and move on. */
 	if (bio->bi_status) {
+		btrfs_put_bioc(async->bioc);
+		btrfs_bio_counter_dec(async->bbio->fs_info);
 		btrfs_bio_end_io(async->bbio, async->bbio->bio.bi_status);
 		return;
 	}
@@ -734,6 +736,7 @@ static bool btrfs_submit_chunk(struct btrfs_bio *bbio, int mirror_num)
 	return map_length == length;
 
 fail:
+	btrfs_put_bioc(bioc);
 	btrfs_bio_counter_dec(fs_info);
 	/*
 	 * We have split the original bbio, now we have to end both the current
-- 
2.53.0



