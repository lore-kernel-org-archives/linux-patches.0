Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911283;
	b=Y8WebY9YMh8V61zrx3Y73ng/v3+xo3vnWphXBwjWcls7+P2LDii/vLIpWtkECnSds9Zm
	 9mjHaqkTY38sozedbozKp8cEfp5wBEiHMUz6ajvyBfOwJRxZKXoklgzFQJUVcFTdMzKT3
	 87Q7s4+C7W6f+Pih6kTC7aUTSGB0kn55mDgvjhiBNBKU31okWs9g3EJnoIdFXv87sIaRc
	 G1xOibGc9PkWSmhdMYHADK2PoSHbOTahb4YDP8sLsYxfohvXiJXiSkwmHc1gfbFNdueGk
	 Us9xIDjDEbVrM0dhf8lpXpMYUh4hfDCO1J10eIcUxAA3w+NYkCj9H4n9n2x04EwFKhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911283;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IloIZnykyqE+C2e8SbCjwnQHxvpIjY9ixWXDQM42lKM=;
	b=kxb7kKQg8vPRzNV6gEsEZX4ObJdEQx/v+DeTW8qAFd5LX1/MX5NWwtOZWv2WTN0UUmQp
	 +XhwEZxAPY0AsO6ZGIashCa/xVj+QtxslxlfW0mw3c2vzNh8ZxUBtwbrLx8tIPUMwB70B
	 2a0O2av9ctb8rHmJX01bF9BnI9+P89WLQqWvUOMaQoX6dsI+KShnlt99IkrhT60fuixIP
	 ySC/VWjiUvQg0wy3532AcQfUy/0A4GqHm5BbbWl95o+Kkia1bVHs9NV624Krms+frwnSw
	 m4XVXLq192b1NTxbzoe5EzqqjC+L0274Zt1lj/6i63NZCGLMS5LNHEIQ8bqnh0/X5XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EPFyOb6n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6E2606A31A;
	Thu, 10 Dec 2026 14:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EPFyOb6n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05DE11F0092B;
	Thu, 10 Dec 2026 14:01:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911283;
	bh=IloIZnykyqE+C2e8SbCjwnQHxvpIjY9ixWXDQM42lKM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EPFyOb6nyLDdmxbUV6aDXLW3ZzGynCaDq8LE8gDJDdM/FRghfVB0rZYivd0W5mCw3
	 0rocwq28vlnP8tQs8Wxgha7D/pbhbNPkMuJCFmV9KhHwlF9nc0e4+fh5cl4RoT6ixo
	 xLUiXaOsA/NMnr76U4VYAm0/I9rgqEryj00a4T3E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>,
	Xuewen Wang <wangxuewen@kylinos.cn>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 372/509] ntfs: bound the adjacent cluster in MFT bitmap extension
Date: Thu, 10 Dec 2026 14:38:39 +0100
Message-ID: <20261210134033.217303084@linuxfoundation.org>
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

From: Xuewen Wang <wangxuewen@kylinos.cn>

[ Upstream commit 3f5836568741bd761b04b6d4512ff7d924a4ef3e ]

When the last MFT bitmap run reaches the volume boundary, the direct
allocation path tests the bit for nr_clusters, an invalid LCN. A clear
bit allows an out-of-volume allocation; a bitmap read failure aborts
extension even if valid clusters remain available.

Check the candidate LCN before accessing $Bitmap and fall back to
ntfs_cluster_alloc() with no locality hint when it is outside the volume.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ntfs/mft.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ntfs/mft.c b/fs/ntfs/mft.c
index 04ea38a824380..fb82ffa0b60da 100644
--- a/fs/ntfs/mft.c
+++ b/fs/ntfs/mft.c
@@ -1381,6 +1381,11 @@ static int ntfs_mft_bitmap_extend_allocation_nolock(struct ntfs_volume *vol)
 	lcn = rl->lcn + rl->length;
 	ntfs_debug("Last lcn of mft bitmap attribute is 0x%llx.",
 			(long long)lcn);
+	/* There is no adjacent cluster if the last run ends at the volume end. */
+	if (lcn >= vol->nr_clusters) {
+		lcn = -1;
+		goto alloc_cluster;
+	}
 	/*
 	 * Attempt to get the cluster following the last allocated cluster by
 	 * hand as it may be in the MFT zone so the allocator would not give it
@@ -1425,6 +1430,7 @@ static int ntfs_mft_bitmap_extend_allocation_nolock(struct ntfs_volume *vol)
 		kunmap_local(b);
 		folio_put(folio);
 		up_write(&vol->lcnbmp_lock);
+alloc_cluster:
 		/* Allocate a cluster from the DATA_ZONE. */
 		rl2 = ntfs_cluster_alloc(vol, rl[1].vcn, 1, lcn, DATA_ZONE,
 				true, false, false);
-- 
2.53.0



