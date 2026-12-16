Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433334;
	b=Q4Z0Bhp6a6dZ15LEx5GiME+jinRedpTxLoZEFPrcGENT1aM90c4lAZK1Yau15JkOLRGP
	 5dH/nqUjJ0KyPwH9dUMrujdjGyHlY9d54v5RA+PuRXBKtKJkq4kpgIOqZvN8jpZZFVdpL
	 KS7/+WioLEA5rlm0RLNa1BRfsxYdpkKoHBV0Ooke42JT99RBsKD6mYOwECktCcboAyC9x
	 q/UNGK7y1on1KDFnmCrLKCPE9vSkk/aKeXPWpKDhCIqzHw5GxKXweUawAun6m95QA0Nfp
	 Xe9Rbs5Lt/E4MDyncGVdQ2LW4nBbu18O4FO4ioJ3FJPgVMtbtCIx00hHctf1nq53W/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433334;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eRSyGdlTWI8NkLFyzUH8LqYTsnZ0e7qh1qXkp4+Ersk=;
	b=RM1E3LgpmqkFDwCuS+wjLOSOpr9oAaS0Mlydvl2gvZSczri29OcEUMhZbhdaKxG2aAkW
	 vgZJT9IMo6KKKIuA0+X+H+7g32sMbSNAGURlB67oscl+DnPw/RL7PXWbZO2p9Gie1BwFB
	 w2bOwqfb0IT80Ctxr90wM5oFiyERvnWvA4WyClyrGVQzbHbMRqVT9gJDJRN3MuwCLMhpu
	 hb0hpSvjdX8Ov1zlYvi70zkVuhc37ETtwVjD+NTFxbiWytFE348Z2bFxUCdfVT/utkKlN
	 tPuphylXcDPyrK9q4IyWcQl9RR+OL8YwfOaj2L4oZNjB1NV+C/FxpvDd0LrxiojI7VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KoZDwJk9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97759606A32D;
	Wed, 16 Dec 2026 15:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KoZDwJk9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91F881F01565;
	Wed, 16 Dec 2026 15:02:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433334;
	bh=eRSyGdlTWI8NkLFyzUH8LqYTsnZ0e7qh1qXkp4+Ersk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KoZDwJk9GAVTo4JYgzonbmOqHn+KCyGjfdEnU7N9oLMBAZ70NTCFE/j1rSjE0gPWC
	 01oSYgouCes6OlLOjjyYzXLZeqm82HZ4NwDbGQfKyKTON1LlaIee1y2/QY+9Fe5Twg
	 ZdqpyL8RY22Mw0e3uFFHg6UF5uCS3uP7cPKA1U4I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0168/1124] btrfs: zoned: fix possible race for reserved_active_zones
Date: Wed, 16 Dec 2026 15:38:29 +0100
Message-ID: <20261216145346.771018836@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Johannes Thumshirn <johannes.thumshirn@wdc.com>

[ Upstream commit e595d77ef1be9562b2aab7f8aeccf03df91fbe26 ]

In call_zone_finish() the counter for reserved active zones is
incremented without holding the per filesystem zone_active_bgs_lock
potentially leading to a race for the active zone count.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Fixes: a7e1ac7bdc5a ("btrfs: zoned: reserve zones for an active metadata/system block group")
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/zoned.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index de4096befe0ae..4ee887ee89461 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2535,6 +2535,7 @@ static void wait_eb_writebacks(struct btrfs_block_group *block_group)
 static int call_zone_finish(struct btrfs_block_group *block_group,
 			    struct btrfs_io_stripe *stripe)
 {
+	struct btrfs_fs_info *fs_info = block_group->fs_info;
 	struct btrfs_device *device = stripe->dev;
 	const u64 physical = stripe->physical;
 	struct btrfs_zoned_device_info *zinfo = device->zone_info;
@@ -2560,9 +2561,11 @@ static int call_zone_finish(struct btrfs_block_group *block_group,
 			return ret;
 	}
 
+	spin_lock(&fs_info->zone_active_bgs_lock);
 	cleared = btrfs_dev_clear_active_zone(device, physical);
 	if (!(block_group->flags & BTRFS_BLOCK_GROUP_DATA) && cleared)
 		zinfo->reserved_active_zones++;
+	spin_unlock(&fs_info->zone_active_bgs_lock);
 
 	return 0;
 }
-- 
2.53.0



