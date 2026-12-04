Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385961;
	b=xDeA/W+z9mLIL+L7cjODA+Nf1crs9DOvKQrIL++U+gKgEuSnVor+xKGWI3wP18fJ7J1b
	 u5Pji+Fg13cO63lu5TqQiPEgfzzOVE1FmCmPpW4EAwnmXXrfVbNK3Kzs5KEdfmKvWu+Yv
	 OUs2AV8tSWWHC6WNWPC6N59xZ9a7sUPjSAJZ4CTIAAseVjgdt9zJa0xZNOUjivbZQnXrl
	 NDv/EFu4dw3sVpAan613EbMJeWuF3DlfCbcabxk9K74l+tjtD9FaC+m/HwTfyp9FW9V8q
	 qa0/DvuuD+9kIKckX9TMaZNtNF6W+XeZFdntpefzMCPbLiBUTD8NeRQI+y7LxWb0hAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385961;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=isCfEDQa2R1VBmGkPNX4qC5RnQj494eEoBZ/930Got4=;
	b=YliI3i7a3G390B7AAPU+YKwDMz035CYpQ8zWO7GUDRm2xew0oNiTOzE+iYFRPZhU6Xgm
	 zolcsTQNG7qvcbOhJlnrtGN6YKsBRdXeZrADJfJVTVngBwHoSz+jXTxPFNumQRCc/yXyV
	 K/i2zjwDKJy4qOp/X7mCbMMYSBmn7S110mQIRddOVysVDZKiaXip03doWADPsWJc27cu1
	 xswuM2Y7vrbPIEwUAvXtybsPRDHWiJsjUwV9Qf9eq0duY3jlzgnk2BHwtlN8zHcyci6rU
	 CO7mDtJkBF0P5/7UUtBJBkaxJzt4icKcWNtqJR6EGqZPGrSewmsin0oYlJwh8+Togqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r7Y2LT78;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9972E606A322;
	Fri,  4 Dec 2026 12:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r7Y2LT78
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1275D1F000C2;
	Fri,  4 Dec 2026 12:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385961;
	bh=isCfEDQa2R1VBmGkPNX4qC5RnQj494eEoBZ/930Got4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r7Y2LT781FSZs+EB5aHaCccBTPUzNmFxfY2PtXNcQQoGkYxVtAB6P/KjQQMc6DzZb
	 e/CnYaJknRa3Qhayc7XOiqMdT/WrNMKz04GLvY51joGfldsTUrnLOao10RweXgEgDW
	 lAHo9orXLIgX2wVSwCbniYaOwFksYh2HAK6MCE+g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mark Bundschuh <mkbund@amazon.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0725/1167] dm: fix infinite loop in dm_blk_do_report_zones()
Date: Fri,  4 Dec 2026 19:02:32 +0900
Message-ID: <20261204100720.958226428@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Mark Bundschuh <mkbund@amazon.com>

[ Upstream commit 648320de920b30ae1730bbf0e8b86c0df0fb490a ]

If the device underlying a zoned target is removed, its capacity is set
to 0 and blkdev_report_zones() returns 0 without reporting any zones.
The mapped device keeps its old capacity, so args->zone_idx and
args->next_sector never advance and dm_blk_do_report_zones() loops
forever. On non-preemptible kernels this causes soft lockups and RCU
stalls.

The following sequence of commands triggers the hang:

modprobe scsi_debug zbc=managed dev_size_mb=1024 zone_size_mb=64
udevadm settle
echo '0 2097152 linear /dev/sda 0' | dmsetup create lin
echo 1 > /sys/block/sda/device/delete
blkzone report -o 0 -c 1 /dev/mapper/lin

Fix this by returning -EIO when a target reports no zones. The target
always maps args->next_sector, so a zero return means the underlying
device no longer covers that sector.

Fixes: d41003513e61 ("block: rework zone reporting")
Cc: stable@vger.kernel.org
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
[ Context differs due to commit: fdb9aed869f3 ]
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/md/dm-zone.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/md/dm-zone.c b/drivers/md/dm-zone.c
index eb9832b22b14e..c7d373afa0f4e 100644
--- a/drivers/md/dm-zone.c
+++ b/drivers/md/dm-zone.c
@@ -42,6 +42,8 @@ static int dm_blk_do_report_zones(struct mapped_device *md, struct dm_table *t,
 					      nr_zones - args.zone_idx);
 		if (ret < 0)
 			return ret;
+		if (!ret)
+			return -EIO;
 	} while (args.zone_idx < nr_zones &&
 		 args.next_sector < get_capacity(disk));
 
-- 
2.53.0



