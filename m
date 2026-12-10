Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914823;
	b=YgFMybX0B9zjyobpmcuSXLS5mpm9eIJIOEf2xDANU1CZBkQ/cQ2ToAlh5Vvcq2sA2bcH
	 6u3MBjkHv2tR/pwNOwegKYuVDpN1VcMUBjmpLaikh6M3h+URU1hmMqSji4YmB11xHixgV
	 OZZODr9uGXImBnuNPt4i+YtYEJUurhZBcaYByqePU3fZiS+/jjC8D0bmtKTv+Kh8c2YO6
	 FFgC2QDa4/yZ3S/MR8pd8GitaXCU3+tGSUuJYYv/I2zjjamf/eKOvG0iISJxM9hqRO95H
	 sUm/Mw19ehuEw2uchIRI+K/iBoBZsoO0GV/MFEqDL6h7IIVH0GL4bJgg6PQPZKE64Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914823;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+7K8erkiJqdnErL1T89YeG3hsB7JMESybRMwNXd72C0=;
	b=TpucUN5NX4beUjZoysPbH/OX1zpSCWNa7F5a/FNK3EHJSid+mxeD7yKYEu9IdspX9LYN
	 pCP+QcuvoJ9fM0HzTCM6box5lwTb7fdwXgHNW+lneda0wOcO5Dt98HlOMcY8nN9jl6+Ia
	 4Ucw0NhSl8ax0ZbHfJo/M5L1qfFiYUwU7EvDb9Ja4BbSuV3vEl16kUYHkrezmOdzTFLdo
	 dl5cQYDCliuYOQt9WiO+svOd6P8nzs66Wk1PDzyoTRRdj0Dr0NMOVtwgNg65GT15CLrir
	 M1zkRTvKi6monVKU0IFhEcj2jsB4poLNCwT3hdzWyd6H799APLd+8nUQxp4pFWwRpZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G6QXtBkE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA53606A68F;
	Thu, 10 Dec 2026 15:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G6QXtBkE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C6551F0092B;
	Thu, 10 Dec 2026 15:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914822;
	bh=+7K8erkiJqdnErL1T89YeG3hsB7JMESybRMwNXd72C0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G6QXtBkEBld+JP7tu9K6d0noEhUM8MjurTon4LsUH+1wZeHnk37SeOjb4TvwgmO2y
	 vHvub0gsyf8NscjlP4YgNIT6zaGhGY0wHIRjtCkt4PUk4TLiK5XdqWGOSlZXECgz6h
	 rSAx4L1Otr3CVA1rFHninzhP+VRg/Lg/r3VI9vWI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 405/592] btrfs: change return type of btrfs_bio_csum() to int
Date: Thu, 10 Dec 2026 14:37:56 +0100
Message-ID: <20261210134042.564813642@linuxfoundation.org>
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

From: David Sterba <dsterba@suse.com>

[ Upstream commit 64c13195dd82537c60dea8b2891beeb4db9a5cd5 ]

The type blk_status_t is from block layer and not related to checksums
in our context. Use int internally and do the conversions to blk_status_t
as needed.

Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Stable-dep-of: d27d0039bc13 ("btrfs: fix bio counter and bioc leak when async checksumming fails")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/bio.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
index c6c5791fce562..0c9590bd017e9 100644
--- a/fs/btrfs/bio.c
+++ b/fs/btrfs/bio.c
@@ -512,7 +512,7 @@ static void btrfs_submit_bio(struct bio *bio, struct btrfs_io_context *bioc,
 	}
 }
 
-static blk_status_t btrfs_bio_csum(struct btrfs_bio *bbio)
+static int btrfs_bio_csum(struct btrfs_bio *bbio)
 {
 	if (bbio->bio.bi_opf & REQ_META)
 		return btree_csum_one_bio(bbio);
@@ -543,11 +543,11 @@ static void run_one_async_start(struct btrfs_work *work)
 {
 	struct async_submit_bio *async =
 		container_of(work, struct async_submit_bio, work);
-	blk_status_t ret;
+	int ret;
 
 	ret = btrfs_bio_csum(async->bbio);
 	if (ret)
-		async->bbio->bio.bi_status = ret;
+		async->bbio->bio.bi_status = errno_to_blk_status(ret);
 }
 
 /*
@@ -749,7 +749,8 @@ static bool btrfs_submit_chunk(struct btrfs_bio *bbio, int mirror_num)
 			    btrfs_wq_submit_bio(bbio, bioc, &smap, mirror_num))
 				goto done;
 
-			ret = btrfs_bio_csum(bbio);
+			error = btrfs_bio_csum(bbio);
+			ret = errno_to_blk_status(error);
 			if (ret)
 				goto fail;
 		} else if (use_append ||
-- 
2.53.0



