Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915871;
	b=BH7x7tc+Fkm1W6g1wlV5Wnfl5R3yKBFGoy5xK8/zGXXDuMgdhzfex2PfNectegQJRjFM
	 /6nMmp/uvtSACdB7U3oQonDbl78MTWxRGRFCliZH0LZy8Ts61WohSmKkfS+e2TsDoz90F
	 /ekoOTXVtU9sNS3k8D93+mnUuTLRvY/osF1ngPrWgf9EMQ6opu8uzCOumnHv+ItiRG1zA
	 RQB1y2gXlUadtLUUK/brlwIb2skJ8jI8b+sI5X2O2nSrbRI5vVcI2U9tPbckLwLhc0rPd
	 qnzZ2o39RTSiqHUBTN75f2c3pEuvuNLMcqvx4yCPXfPDC3dNHuUoOXWDWxdlL2x2GNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915871;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=56RbQ0OtRzStgBZPJBBLD0C7huKhCpvlHm8aSsxy7Xo=;
	b=g5hFueBR78/ImwlPLWXH/SytQ57CHeYtQxDjhGF5w9Jg7G1QQg/6I9eyGzzrFP4wJrUa
	 z+3+QN79Dug6lm+dpw303iPQBS1oDxuY55i1vp+6CiLvJRUiWDqxTbtURG6cMWQ/cD9IP
	 FhFmQDBu/bppszRx05ih7uOORNYIkSlcQTgvt9VTX8HCMrRqcpBW0L9Nx1W+5vxZuR/WR
	 d8To/q5DeZ1Rg83Y5NLk6U44yae3Wa9HC7zqZ72dKUmkk5oqV5btX7HE9+SW8mYZtGfqU
	 d7l3lJ4Gqf4l7PMJzYDKE35+uCmMjj82+TTnlv7dTCTDDOJExj8hPd7UdufJp6MzMFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=czHCRS7Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88242606A32E;
	Thu, 10 Dec 2026 15:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=czHCRS7Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 976E71F0092B;
	Thu, 10 Dec 2026 15:17:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915871;
	bh=56RbQ0OtRzStgBZPJBBLD0C7huKhCpvlHm8aSsxy7Xo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=czHCRS7Y5mp8Jd0T0hjnUAgGW9MJg0R5mqOYZ2s1qhU9Dy1n8r7QDMZfT4rbXOCm6
	 HPZIs9eJ49OPOUKLln3VWA2OTpV0/Qgo93ZBXtm3Ur8wCGCYiCZNsMyEhZmU2VPFo6
	 OJq7mcY9ZEMq90Erwzx+xzIZOaYc8MsmmyQ2IYOc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Filipe Manana <fdmanana@suse.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 181/502] btrfs: zoned: dont release active zone reservations for conventional zones
Date: Thu, 10 Dec 2026 14:35:29 +0100
Message-ID: <20261210134027.998211146@linuxfoundation.org>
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

[ Upstream commit 2620bd97e03446f9497afc98297608242abd3e01 ]

On mount, btrfs_check_active_zone_reservation() releases a reserved
active zone for each stripe of an active metadata or system block-group.
Stripes on conventional zones usually hold no active zone on the device,
so they use up the reservation. Once metadata moves to a sequential
block-group, its activation fails and the transaction commit aborts
with -EAGAIN.

Only release reservations for stripes holding an active zone, matching
what finishing the zone gives back.

Fixes: a7e1ac7bdc5a ("btrfs: zoned: reserve zones for an active metadata/system block group")
Reviewed-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/zoned.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 0a59ee945a482..a8eab4a60027b 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2569,8 +2569,15 @@ void btrfs_check_active_zone_reservation(struct btrfs_fs_info *fs_info)
 		      (BTRFS_BLOCK_GROUP_METADATA | BTRFS_BLOCK_GROUP_SYSTEM)))
 			continue;
 
-		for (int i = 0; i < map->num_stripes; i++)
-			map->stripes[i].dev->zone_info->reserved_active_zones--;
+		for (int i = 0; i < map->num_stripes; i++) {
+			struct btrfs_zoned_device_info *zinfo = map->stripes[i].dev->zone_info;
+			u64 physical = map->stripes[i].physical;
+
+			if (!test_bit(physical >> zinfo->zone_size_shift, zinfo->active_zones))
+				continue;
+
+			zinfo->reserved_active_zones--;
+		}
 	}
 	spin_unlock(&fs_info->zone_active_bgs_lock);
 }
-- 
2.53.0



