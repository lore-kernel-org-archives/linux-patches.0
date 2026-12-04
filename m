Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379407;
	b=K8ZavvPjKmmEGpQFQmhtW7n+rlEU5WkNajTTTkOM98Q1PX7TJlD142T4gxFxpPyz72N3
	 8E10bxXj3hA84Xh+Uyp+XkC0lwbdvNCBpPCsVeWnt1ztWFr6Q4nmtnrLjeSz8/P1WtTeO
	 i8AaOYM4DlLTMRe5rk8JN+NcNqJ3mLM4NgliNBSYQBTOq7wHCSdufqxOI+Fp5PzCrOAXh
	 DVYyeskBFewjc0bNp4+Fj81zZPlVeiMBw2eaO/JNeMRUgXTiasSnEM0EKEdxXixJZk9GG
	 4g7BbHlc1YgSHyLr+mQQJIEBPsKTZOP2RvxOFb6ZgPr+ndD4/SZvue2c2vpRM2bJPLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379407;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rseYqtX2R6/SkVRsHFz1XXz/hhNQrzmiMg4zAF4UTa8=;
	b=lyo/NP5rSTbGAWdpLCyI58y2LkuYwiN/UtT1fghzY5ocq9D4oWyiDPS7hGiq3ycdTNbo
	 JjNZTMBEiCQaADNbexT5GSdv5a7CORmz/5LF9JrPkjim/+PCh9xzGhsaUj9g9/khjmjkF
	 uXxhs9Oo9Lzi5kd/k/AsyCvRShw1Tvyvg1FJ4p2SycwuzJuCQ9jRo6OerpeVAQvYPZuRN
	 mr8VjBhFZx8Bruh0HUZiT0WlfCCJSD9X4anIX1rLOnSmIpGkYtsUPt9q2PilavYSWi4C4
	 O0y83XDjC4tgP+fey/sYLkQyQEPYAZ+IW3nxwX4srWpGuvmGmcNFGwwhbtsVNDHvLYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2ceG1Rg0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11CCF606A322;
	Fri,  4 Dec 2026 10:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2ceG1Rg0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F4E71F000C2;
	Fri,  4 Dec 2026 10:16:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379406;
	bh=rseYqtX2R6/SkVRsHFz1XXz/hhNQrzmiMg4zAF4UTa8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2ceG1Rg0hOcS17iglTfd7Uq0lSCjDHKGhY0inlr1PLFUFheNuX5AkoKpVevka5Hsa
	 B1A8yPYkRJsV2WP4HwB4EJLxTXjrYUOH2cCqf5TrtaFv1CxJZs0bmGAPBSUI/0abDv
	 UOjONGx35UHITvIbg0vZLySqfSiW+QlR3JCy11kc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mark Bundschuh <mkbund@amazon.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 015/555] dm: fix infinite loop in dm_blk_do_report_zones()
Date: Fri,  4 Dec 2026 19:00:58 +0900
Message-ID: <20261204100604.592016008@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
index 85777d875cc00..00c3b35ed2901 100644
--- a/drivers/md/dm-zone.c
+++ b/drivers/md/dm-zone.c
@@ -40,6 +40,8 @@ static int dm_blk_do_report_zones(struct mapped_device *md, struct dm_table *t,
 					      nr_zones - args.zone_idx);
 		if (ret < 0)
 			return ret;
+		if (!ret)
+			return -EIO;
 	} while (args.zone_idx < nr_zones &&
 		 args.next_sector < get_capacity(disk));
 
-- 
2.53.0



