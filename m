Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388590;
	b=NSva1kHUP+6UqE0nS94XEOw42BQYFD5v65tDOaozLlrV8DoYKwJJhMiwYNInZ3w5opxl
	 QiHlsWJeIcXy6JKxTIUVeUdgS3uwahEFYW2dYvjZ+LqhDzSG1GMrP6Lx6epsYRfrZzOSH
	 +ng/i99lZJDNf0PoOsJY7DETWuD20KDu1MDYPKJb2eRy9uTXRDGvi5TQ7E0sJzmvjcwl+
	 lukDFqxNfTuxNd71g/RfWjK9ValxJ2/YWmTd6SfGooM7Vf8WypKpPtNITQQ3DdiFY56Fq
	 LruEE2f6Mi/OpoNQwBAOeU8NmRA+fJQWv+AxCMgMf4YK69wpxoETC5P41F5KVLfdN5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388590;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1LrJ/PEikQvpiIH5T3OYpcvBlO/MxLpHNyWXSh1Mazg=;
	b=xnKtQGe03WooMbaez05HQghz+AXGaluA4QDxlhCCGeTPhLRNvMIppaeLCfNZFZ7EPEQl
	 aePbhP7U82hAVTjlL81M8Pjo45zdzPydVnCysxLDIGqjmkNeRgXXifK9nKlDWTAh9BeTk
	 da8w79ay3+VtfGuFYhdj+YGT7oAz4N3dhILp2EmM9fArwliyuxWbpwTfsCD+XTl9If4ou
	 RNTomSCMXHpBVQICnkWjk9SKB7BVE9Nx9qWeybfxDGIpkp0LMBXtg++9QdmiJ1ukxjmLq
	 r1uxdcmCLouwCzsZ5rrHYmbmLJw4mWmblEz4d3zmWbaGQw6Rz5OXBsCS7ChWsvfQ3fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P9qoO2w+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9690E606A32F;
	Fri,  4 Dec 2026 12:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P9qoO2w+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12BA71F000CE;
	Fri,  4 Dec 2026 12:49:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388590;
	bh=1LrJ/PEikQvpiIH5T3OYpcvBlO/MxLpHNyWXSh1Mazg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P9qoO2w+TuWDtzoJWKVnjXt6+VaePQFOgyJOzQoPqM5mERnuJTQuM9NGKEnKmkI6T
	 er7dpkSd9sdRA29a8YdD8vD0hWiJoxLng0BfTvrE45+2n4mcoZS9xvYs7MVChkif8q
	 yQ3MKj1qBhxtAq8igdAIs4sfX/+Vojg0TrFL9CZg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mark Bundschuh <mkbund@amazon.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0679/1059] dm: fix infinite loop in dm_blk_do_report_zones()
Date: Fri,  4 Dec 2026 19:03:30 +0900
Message-ID: <20261204100701.600276491@linuxfoundation.org>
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
index 3dafc0e8b7a9d..354987f9e3ffc 100644
--- a/drivers/md/dm-zone.c
+++ b/drivers/md/dm-zone.c
@@ -41,6 +41,8 @@ static int dm_blk_do_report_zones(struct mapped_device *md, struct dm_table *t,
 					      nr_zones - args.zone_idx);
 		if (ret < 0)
 			return ret;
+		if (!ret)
+			return -EIO;
 	} while (args.zone_idx < nr_zones &&
 		 args.next_sector < get_capacity(disk));
 
-- 
2.53.0



