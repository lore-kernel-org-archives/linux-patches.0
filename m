Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914307;
	b=ighaQAYZ+H1RNHsdo9DbUpL0XLRqrgfQrHtJPw5nAomIHYwAKSj65kFOpgjFkPyJXMs9
	 KGEXI2Hj0byPA/U53uVSdmQx5iwomZiNqwDel5Z71C/yjWz1rS6R5cZlyO6MZbRaWQ/Ri
	 2V5MtYfMvzj9kYSxBAtzxUeIuUWyL0Nna9T8AbkytU4jhr3+qrdK9nkdiwkKTfzTvzcAU
	 TNBSDV8NdXNzLm+/Vm/4lOj2msUT35CSgQdINXuAjm/CmrUemQZKZkL5+HFN+4C3zovPy
	 X0aO9Bqsxhq9nRNL4uCYVU8obu4VRhtuksjhu+oB8Z5k2utRSjJSRGxKZyG3vuoQSxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uFacqCGi3ki5GWCAy329fY39U+1+VAZPnNhZklUBj9o=;
	b=B8xEdH9GslxPRUBoDktshEaIDD9MfQpHDfV00RU2Bv7QX9fsHAujLFW4FUymTWHmYjxp
	 usgtmjWPhKCxcLvCcUB8uXi3AiRn24KUEj/U/dODo2hG4kOmKrYLA2WQM9Dge1YKYGlJc
	 swKN5zydZRJ3iKma1sF3o57gQaDLopvRDmP4arUTIQ9H9mUE+5iFR6kIoMY8wpuy/f0lJ
	 IH6vWu4GzXhdtkFnW4i5G0lp89DV4eGGg051c09hXjbNsjDczupsv4D4m6dxdULYN32pZ
	 oaVFh/VGrMFDfAL1vCRkujixC69px1dmUts8oGjtVWj1j3BfCATdIS3RbOq0PWzpWuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A0xT3PeQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A20606A31D;
	Thu, 10 Dec 2026 14:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A0xT3PeQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DFB31F0092B;
	Thu, 10 Dec 2026 14:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914306;
	bh=uFacqCGi3ki5GWCAy329fY39U+1+VAZPnNhZklUBj9o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A0xT3PeQfQiRLJM37D9RgFTg9Hcy4xltFpTecJBFpuY86YCMBGYzC/8Ul6ZgkXhWa
	 mlReAD/d9SgViIkh5QKV16iqtsmEopiKosJdxPCW4Cl6nO1Ng2MQVM+f5+d8/ioX+9
	 mcLY1t++hQe3dE1iNCgs1yJ/VO0/pB9/f2wkOSzY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Filipe Manana <fdmanana@suse.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 219/592] btrfs: zoned: dont release active zone reservations for conventional zones
Date: Thu, 10 Dec 2026 14:34:50 +0100
Message-ID: <20261210134038.023004820@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index 07410a5b393ad..910d8c3a4a76b 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2945,8 +2945,15 @@ void btrfs_check_active_zone_reservation(struct btrfs_fs_info *fs_info)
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



