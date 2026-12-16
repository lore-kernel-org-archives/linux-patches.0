Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437970;
	b=vgaKk7LHXBdtrbOuZ0/nQJ3F3eNyuv3ZOBpaYPCkAqkSY7lz5cdH2jbyFw6tx38lX5du
	 Lqc+KPr55YmjgWBw8GwnyiO4Lzf566UwGwDB47HKiyshX1+NRPHr3a6UIBRDPsyqQMLqC
	 YazDzzwxma/ih2QPDw9z3aGX9W9TazptXu7C+6LxN/7eTaKeVeDkHGjOqOmdrKTg7P8yU
	 XP7z9KUUksxrWZvhJnt9z6FvXNspcjS66qlPNltSshAQyxhJ5SVo5Ivz4CmEdrcoSkmmS
	 +QKuWtYxLsQMZxZmM6+KmsB4gYD2rva/Mn4r4mJbMh6N1Cq6fbesBT7qlDzS7wmCBWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437970;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mslHAu/m3E5dwPzcjvysUIb4acPxx8cQPKanARaZPLY=;
	b=bBDokhivl8hZ/aR3g1aezZWNKjP2lFZyPEpqFGDsJVo2PQiv1NUXq84YJbO06ELdmF0t
	 3vrWl6kijrOVhWIjvATjgiXsrBTPZEZ+YgYDcgnV0h1W4EsqV2BwQ11LcidlwLsZ2objj
	 bXHvl9IrLVxPdk3bTZ1XSgUqqjGVAWEVmMG+B/lCFgCHDVMUTWUv3ghed9wbr78OjJuc6
	 u9io4p2bEqeV1P2JPAoBFB+zlXvVRJM1idwnivr+lQCrDe3Cftse2yP5zT8vbiAOZepQr
	 H3JfXR+EN8jYLfmNZRm2ZB4Wga4i8Q0ktEsGiDdzaiwJR6MQPzmqwnJaQPapoijJCPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="H/Qc8Wzo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B530E606A31D;
	Wed, 16 Dec 2026 16:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H/Qc8Wzo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B151A1F00936;
	Wed, 16 Dec 2026 16:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437970;
	bh=mslHAu/m3E5dwPzcjvysUIb4acPxx8cQPKanARaZPLY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H/Qc8Wzo4pM1+tpyp20aMImH6LQk9GlcvOIfjQAOE9mUMzko4YVjonaHC5RPJNAQI
	 oQ8Ph20rYBFwyZEpuhTXmV8pu4GZuvM7KGchobsuUcQqMxpgCTZG4xwllCEfW85pAN
	 SuigkAgeqOagxudPiDjcCemrJsU51fqTZafN/sO4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 174/986] btrfs: zoned: fix possible race for reserved_active_zones
Date: Wed, 16 Dec 2026 15:40:33 +0100
Message-ID: <20261216145333.696863992@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index 1378fcf06eabd..4a5d061bd6c26 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2500,6 +2500,7 @@ static void wait_eb_writebacks(struct btrfs_block_group *block_group)
 static int call_zone_finish(struct btrfs_block_group *block_group,
 			    struct btrfs_io_stripe *stripe)
 {
+	struct btrfs_fs_info *fs_info = block_group->fs_info;
 	struct btrfs_device *device = stripe->dev;
 	const u64 physical = stripe->physical;
 	struct btrfs_zoned_device_info *zinfo = device->zone_info;
@@ -2525,9 +2526,11 @@ static int call_zone_finish(struct btrfs_block_group *block_group,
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



