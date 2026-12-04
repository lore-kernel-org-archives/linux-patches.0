Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381338;
	b=GN8YYGJW+xH832ATrxX3cjfIDcDW7oSQxOWmekaTuWLhf+NY6EbLZc614r5uBfiMfyao
	 kx3JHQ/43xBTHlIOsDY1NDdoofkmkMqYWj5ydfAc9tJgH/3/cdcKxlYoJG5YYJ/b5ggay
	 Dfh5outzinkSZIvqo7jPo/+7uR5rWRoenpLWcD4vvqgNz5586YOrZUvHtG8KeHjBoK1rg
	 gTHTCP3tHelrPupAFvSnzs/3NlS3XDS3gwnTwQoN96aQQmP6JmZCyjU1GeXDYcgqb2kkP
	 70SML3moZZ898lPccfWK8Ddz/J4QjvdlcEu5hqQYaYiefbs5XT0IAcifWLJiTBrEB3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381338;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x7Sgq1JRbeTChLmPlCFFTz1L7yjVotMA3Z3EEHO7XkY=;
	b=uR/fUglg+Mbg2dNIEyWDFaZr1fyXT4WVSpXm7JRCglRKv2niZGVHFL4+5SZeZMTNFIcK
	 SVIJOLmqkYJe2obGU9QIt0DqSO9re0+Ii4kdo8qVbtcY/Aeq9mLt7kxsX8IXnpUJ6XZau
	 GSsnpg6IOuYeJ82dlnwCPJmcVTN9OiOXu43sEkpgTcLXElg5RjbIKE9U0gTvzAb7Ix7YJ
	 VepvMNHwWeL3xz/UsPdyQLPZNzfOYwSF5t0nKIe3hrdL4jsWsch4FQUZ5/Zv2iVGgUI55
	 TpOAF95q+R9vTXDW9X2HURfkTX3OOqTWRMHuztsq1heR/cL5UnufRoF9KBEsUduRBww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PZZa3OnL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFCC606A32C;
	Fri,  4 Dec 2026 10:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PZZa3OnL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 928C61F0092C;
	Fri,  4 Dec 2026 10:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381338;
	bh=x7Sgq1JRbeTChLmPlCFFTz1L7yjVotMA3Z3EEHO7XkY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PZZa3OnL9L3c9MD87Y2O7bs3f4xfTiEZQFg2hg1RyVG+2Hr2r37YPhDYSaaPHEsHX
	 t9PxQyjdmXCB+liJmVC6/fkFuGsLmICWU9HZ7pYAOASgjq5l1BZpZgWiLIMUsJxPeV
	 6CQJaeKWd1qjBddpGAmjCrF2uswBGIpFAl7ItCOc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hengyu Liang <hengyul@cs.unc.edu>,
	Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>
Subject: [PATCH 7.3 619/742] xfs: fix f_bfree underflow in statfs()
Date: Fri,  4 Dec 2026 19:08:03 +0900
Message-ID: <20261204100651.552890435@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Hengyu Liang <hengyul@cs.unc.edu>

commit f0b9e58eee233547e5d77e467ccee89d7a59dd63 upstream.

Commit dd324cb79e54 ("xfs: refactor xfs_fs_statfs") made
xfs_statfs_data() limit f_bfree with max(0LL, ...) instead of
max_t(int64_t, 0, ...).

However, the value is an unsigned difference, so max() never picks 0.
As of now, when the free block counter is below the count of
unavailable blocks, statfs() reports f_bfree and f_bavail close to 2^64
instead of 0, and df prints negative sizes.

A similar issue happened before and was fixed by commit 237aac4624aa
("xfs: ensure f_bfree returned by statfs() is non-negative"). Perhaps
the refactored code needs that fix as well.

The issue can be reproduced on a new 2 GiB filesystem mounted on /mnt:

    for i in $(seq 3000); do head -c 65536 /dev/zero > /mnt/s$i; done
    dd if=/dev/zero of=/mnt/big bs=1M
    xfs_io -x -c 'resblks 100000000' /mnt
    for i in $(seq 1 2 3000); do rm /mnt/s$i; done
    sync
    df -h /mnt

Before commit dd324cb79e54 ("xfs: refactor xfs_fs_statfs"), the result
is:

    Filesystem      Size  Used Avail Use% Mounted on
    /dev/vda        2.0G  2.0G     0 100% /mnt

After that commit, the result is:

    Filesystem      Size  Used Avail Use% Mounted on
    /dev/vda        2.0G  -64Z  -24K 100% /mnt

This patch will compare the difference as a signed value again.

Fixes: dd324cb79e54 ("xfs: refactor xfs_fs_statfs")
Cc: stable@vger.kernel.org # v6.14
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Carlos Maiolino <cem@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/xfs/xfs_super.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/xfs/xfs_super.c
+++ b/fs/xfs/xfs_super.c
@@ -916,7 +916,7 @@ xfs_statfs_data(
 		xfs_sum_freecounter(mp, XC_FREE_BLOCKS);
 
 	/* make sure st->f_bfree does not underflow */
-	st->f_bfree = max(0LL,
+	st->f_bfree = max_t(int64_t, 0,
 		fdblocks - xfs_freecounter_unavailable(mp, XC_FREE_BLOCKS));
 
 	/*


