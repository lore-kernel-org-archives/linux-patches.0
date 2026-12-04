Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387625;
	b=s3zT2hVkqxjdBMhCuMyM5oRQyy+FXawHe9HTm/KLEO/9uQGuP3+ASL7sr5lwpZPlOy3Q
	 Xy4qgqXsToRIGMCYrhGPiGH0DQmCJ0NqHmmyw6uJ2Ras8nRpUBS0+26OEtEQUEUcw3xYH
	 ltZBtYn63c4x7kJZyGpUJuVb9ytzpblOuEHnqJANKqkttTD4KhX8JAN1bX0RNiqX629oT
	 1GSFt5sXC75GvG3oQfeldn8N7rKz5Su6Mirrod0Lok+CCKz+8pWsa8ksdecxtzfpzfWKN
	 PS2aFpvtiESUa1lNjM5HE/o7UoEI1nTXwmW4mwc/dK3PplHm8A77JsN1xg0qrlOveAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387625;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9fLeYJ/Rtc0jMZ+xLQyTkOfFsyHWPoyC3zAURWaXHRc=;
	b=ku6sSkD9eIm3/NMrDXDQFbhgMxH32Ex/R7fKI8+y88ob4i9wVESMZcF5Wx9kHSjsbftc
	 6VWEo4WJfBcLeai1YdlDS5RBp+2/GRlBhfGiY4XS4FN06+ohG6/Y9sp/bqDnFirJJNNQO
	 +duknqTegvGWNw4KDbmjkfz46tEOt277BF//pUlvkf/U2A1vN/jFrdrtBvJkNxUKmQZr5
	 v1oNh0zpuzvCg3rnyflfudmlK0zq9ffucdZqYt72pdBh7QNSYE315mfnXMWFXvvl28kdI
	 GBrQkUhNHVVEDhk+nggPR3jKZyOOyaIjctiCVoYmYxL2W33xt08Iw3l0TCinJOiJmJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u+mC1NeX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E804606A322;
	Fri,  4 Dec 2026 12:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u+mC1NeX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CACCA1F000C2;
	Fri,  4 Dec 2026 12:33:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387625;
	bh=9fLeYJ/Rtc0jMZ+xLQyTkOfFsyHWPoyC3zAURWaXHRc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u+mC1NeXD1sW9+x7FVLAB6sV1Dbh9Ys7uOJm1ub6eyQ03D1xmvF7Z2J1qunTX/fAm
	 puHSwH+xGkJQunQE5WXmSaDvishEAgYpQaJlD3XOPCgSBi+uZkA0oDnp9z7tTzFOD3
	 wc0biB6djSlxvFDKL4BMRtmPoD2qWE3wT4YmKWT4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+50f9bc7ab8eb224b7629@syzkaller.appspotmail.com,
	Zizhi Wo <wozizhi@huawei.com>,
	Yu Kuai <yukuai@fygo.io>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0283/1059] md/raid5: reject a per-device size smaller than one chunk
Date: Fri,  4 Dec 2026 18:56:54 +0900
Message-ID: <20261204100651.604962622@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Zizhi Wo <wozizhi@huawei.com>

[ Upstream commit 370ca0760b18c64592a258bcb057ff0a2531aabf ]

Both raid5_run() and raid5_resize() align the per-device size down to a
whole multiple of the chunk size:

	mddev->dev_sectors &= ~(chunk_sectors - 1);

Neither checks the result, so a size smaller than one chunk silently
becomes zero.

In raid5_run() that is harmless: the array size is derived from the same
zero, so the disk just ends up with no capacity.

In raid5_resize() it leaves the array inconsistent -- mddev->dev_sectors
becomes zero, while mddev->array_sectors and the gendisk capacity keep the
previous. A later raid4/raid5 -> raid0 takeover copies the zero into every
rdev->sectors (raid0_takeover_raid45()), so create_strip_zones() builds a
strip zone table whose zone_end is zero. Any read then passes
bio_check_eod() against the stale capacity and hits the BUG() in
find_zone():

 kernel BUG at drivers/md/raid0.c:318!
 Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
 Call Trace:
   raid0_make_request
   md_handle_request
   submit_bio_noacct_nocheck
   block_read_full_folio
   read_part_sector
   bdev_disk_changed
   bdev_open

Reject a size smaller than one chunk in both functions, so that a running
raid4/raid5 array always has mddev->dev_sectors >= one chunk.

The check is done where the value takes effect, not where it is assigned.
mddev->dev_sectors is written from several places, and none of them can
tell whether the value is usable: the chunk size may still change later.
raid5_run() and raid5_resize() are where every input is final, so one check
in each covers them all.

Fixes: eea136d69f9f ("md: fix buglet in RAID5 -> RAID0 conversion.")
Reported-by: syzbot+50f9bc7ab8eb224b7629@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=50f9bc7ab8eb224b7629
Signed-off-by: Zizhi Wo <wozizhi@huawei.com>
Link: https://patch.msgid.link/20260916095137.1157801-1-wozizhi@huaweicloud.com
Signed-off-by: Yu Kuai <yukuai@fygo.io>
[ sashal: Omitted ret = -EINVAL; before goto abort in raid5_run() because that function has no ret variable here, so the error code is -EIO instead. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/md/raid5.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index ae9a9b904931d..2ef9657967e55 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -8054,6 +8054,11 @@ static int raid5_run(struct mddev *mddev)
 
 	/* device size must be a multiple of chunk size */
 	mddev->dev_sectors &= ~((sector_t)mddev->chunk_sectors - 1);
+	if (!mddev->dev_sectors) {
+		pr_warn("md/raid:%s: device size is smaller than one chunk\n",
+			mdname(mddev));
+		goto abort;
+	}
 	mddev->resync_max_sectors = mddev->dev_sectors;
 
 	if (mddev->degraded > dirty_parity_disks &&
@@ -8459,6 +8464,8 @@ static int raid5_resize(struct mddev *mddev, sector_t sectors)
 	if (raid5_has_log(conf) || raid5_has_ppl(conf))
 		return -EINVAL;
 	sectors &= ~((sector_t)conf->chunk_sectors - 1);
+	if (!sectors)
+		return -EINVAL;
 	newsize = raid5_size(mddev, sectors, mddev->raid_disks);
 	if (mddev->external_size &&
 	    mddev->array_sectors > newsize)
-- 
2.53.0



