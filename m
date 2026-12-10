Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912114;
	b=1wL0LOgaRSv52aG0oW/imha6gW5p+qeQWoxVfzpnZIViMkIBPyTLsS6vSIMxfu/TBOCn
	 8h7RDOy1iX6qZrFLHpPwX6Aqi1xjMdOjW5mVnkrZPiOAAtNoGDRdDxOXE1QMKyOsTxrJ1
	 u1SnHC8eduilx3NkXOsYobCjhtU2c173ZAhoMmQhbg1mrYjptegHNmLJvt+PbjHVM+BI3
	 qOCWCj+Dp4GXhfEJ++SYSxhBvNMMwIf00imEcf6jv30zDiTiBwu97IgdgARWRXAK8Wn3d
	 S5eSA7IOBH57jRgyhFNuBAvz4Ce54OeGW7esgFCObQISHPd7R/0cC5176ZZShPaSepw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912114;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X86bv2MVvR/eKFhuZA7ycx/tgQ6c6UXHC1V5O9y37Ds=;
	b=mEqZIzqx4xaxqpqKzDl0Aqh0eVW+7+fyY1EN6LJuCqCiIESJSufaZ+C6uBojht7VWab2
	 +SDovi81Bo4DlE3TOgDBTGNi0AG5aD3KeKjJHZLM13N2Kh9XW3t71AYoV9y52Gfv1ZJOC
	 kzpB24EXIQSiRyHK1nP2nHfoCK766/d87lZsZZHqbFAhvicgI4tscHw3M2umctGsCwHSx
	 O4ItoZJa/Xez4cFmwaFY3dGdf/Irp8EnXGXTiJd1WwRQKdTzcEil/Z5HNlCEjwcQ6yiNo
	 qO0c9ykMoRuqqqdjeLkVunIuf+8QVTsgiuV6qRN3zkMn7f6ZxrIVyEbb41qYpVkn2nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JsNhsPNf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512E5606A335;
	Thu, 10 Dec 2026 14:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JsNhsPNf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D47D1F0092B;
	Thu, 10 Dec 2026 14:15:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912114;
	bh=X86bv2MVvR/eKFhuZA7ycx/tgQ6c6UXHC1V5O9y37Ds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JsNhsPNfaQPmnqIEBE8wME/aajMX8W0iYdQE8xeYUQVubG3DUgzcnaT154c/SIl4n
	 v6O2HZSqRn3QLzwNaEDwLcx4vjTLzNUj+BBZf4lv6LrLh3U2+6smg5SG27XdANYJ/S
	 kKhKw8Xci4BGgi6PwMA3TUiQPXGXGQPDGg8L7rig=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Filipe Manana <fdmanana@suse.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 200/588] btrfs: zoned: dont release active zone reservations for conventional zones
Date: Thu, 10 Dec 2026 14:34:32 +0100
Message-ID: <20261210134037.274983496@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index e5af293dd74a9..1378fcf06eabd 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -3089,8 +3089,15 @@ void btrfs_check_active_zone_reservation(struct btrfs_fs_info *fs_info)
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



