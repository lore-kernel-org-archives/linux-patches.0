Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910720;
	b=Wv/F0SkTXId5R5NvpmK5eJhRHV9IyoqxS2E7X/Q3hjblUeH9SG/zfCyxBZDIMrsvUhw6
	 iwrnFZ56XDELGbRBFV3wUZSVPrrtv5YoaYXTMuaMBuCiDXbKcDJtkWNVuaw1kOapyqjI/
	 GkB3Ra2UUY7p0KEasLbM9nZd2q5FchcZ8olNfQoh+N3oIeF9h2H2eTC1XHoucHF81lCoi
	 R1STt3YxrkZwuJYge86Mu100VCm46llA+p4o0cYyQ349LOGb+kAMgqR6lX0qcOh37sNss
	 2oZ8B7OM2BgunLi2gbf48lhiDcQIPnM9BHCuMlzd2l+rAsw3zissJdKJN8zQjtQvOAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910720;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nJe9Il3LJn8SV8mvdjE8Th1M9usIkOiVULuHqT/hcKw=;
	b=plTv6suRGU1Imi1D/vuJkBavnz6sUHhjZ6cqi48fEeoPwJWd7+94WN3y/tixwynIrLyZ
	 yvol4+RGAqvGIIwupm2YQHGS3zcfP+ixfSZ3edv5yYEOPwnGPdqsUZb+Mn1Rxty2xx5BX
	 oc7emawAC362SuuALsoyZgrvP2en5Hh1TjLpq0aC9S38zk4ZZJIvQCUzFMikOfhENmHiO
	 WGV0zdOwhfuMk7e3sHdpsLZpltqgJwz2HSphVUBnKrTdZiS8ouPZ2dTeoTEDvC4Zr9vrC
	 JA/5wFXMqy2zVrQZD1dwYCMqCSVdkKqQPq0O3gxG6wzBME7gkmlln7d+qgs9Rd8coZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bbynrKQF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C2C606A31A;
	Thu, 10 Dec 2026 13:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bbynrKQF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 850F21F00936;
	Thu, 10 Dec 2026 13:51:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910720;
	bh=nJe9Il3LJn8SV8mvdjE8Th1M9usIkOiVULuHqT/hcKw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bbynrKQFB0UwyrxkJyz//M/wPqxkfohIJEIy2ynQ2aBXQhYymS3RFsM2IEgaitSm5
	 encToqT+N5Cwi1z/eS9/2nhK2zKXsg4qStMAM3TFEbAKHbcLQ0QwDwrxkaE9G9+/fL
	 uWZaq7jTkwuOFNo3PfW5+//E68T8ckNejl4amdiE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Filipe Manana <fdmanana@suse.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 214/509] btrfs: zoned: dont release active zone reservations for conventional zones
Date: Thu, 10 Dec 2026 14:36:01 +0100
Message-ID: <20261210134029.043039181@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 34d26a888b79a..de4096befe0ae 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -3160,8 +3160,15 @@ void btrfs_check_active_zone_reservation(struct btrfs_fs_info *fs_info)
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



