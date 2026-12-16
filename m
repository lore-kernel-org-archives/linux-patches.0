Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443938;
	b=AsE4FdV24/nn3olJWedEypahaRuaVGR7qrQcpFHVrPaVuFaf1hJ+iSjpK/IU41Lla8sQ
	 QD4IhsBn2Zrr/6p4i3S4ysIxpDjWgcpZ3OTR/WU8d52bsUHB9LBnXynXoYQlTHsRq5oZ6
	 E5+piJ4P6n1tEd+BPA31jz9u9moo9dh50GdoWRR+SHrJ2rXg2MEkZpDNqrXK03ETU2Pvs
	 1ShqU1OKr9ZKT9WwFcFM4nGngL2O/lyRG8ZtgyHjonjxhIh+S9xU6KXFmLqUzTdESjuV3
	 OV8jdiLvGNUotYQ1sfSZfGX22YZX6fMh7/NXwkAkNtYYUhFunShewSKZ6HYv/5RfEGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443938;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zfi3CdidQKiUI2FCNETQVTH8pfd2J9ghxhttBOp6i74=;
	b=fZRZmO6n/cPI4LkgZTMtQnFiKYxavJcTdgT4B+2G4oKkW9juahRBYNnunR8TNnimopAC
	 iFfhLroUXCzHfWbZraxAjameZaN7BDX2F0MU38WRs0038qbCt5DUkeQlU/pMg5i056x0Y
	 IWsRDCvuqT+KSpbE3E/YIUe7UUO5ZiC4QzvUtArWHGwxGuRbB5jyleinMMtTIE4tAv34F
	 ZvGvD7+ZgGT4epR8I033ZTb2/FTUokvwjH4uUukWjKzHrqM/yt+ydovzafPqwWg3kJwoE
	 fS5jAKwKw5Zt3SBxdZ3jcV/4G4zvOrRfGbQ7znhMgpK1ZRpSxd7bRa4wa/mFZdry0cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ehMSrvyy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB1C606A338;
	Wed, 16 Dec 2026 17:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ehMSrvyy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1A791F00936;
	Wed, 16 Dec 2026 17:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443938;
	bh=zfi3CdidQKiUI2FCNETQVTH8pfd2J9ghxhttBOp6i74=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ehMSrvyyLfSiWL6kn4mv976zzlX4ym36qXSZ/qe0XtcOZpNpDX3BEhlM4q6nvAeGg
	 WqWD4QVw/7W3g4uy54JVuJ2dW7MEE6ZcS4YhG6mFdsV5it7t8p8R3Lqcaj+wirQ4xf
	 Syv7N2vHyvQuAcySBC3fGR8BdxlYw81QCMfSJcEY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thomas Fourier <fourier.thomas@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 563/631] memstick: ms_block: fix double free in msb_ftl_initialize() error path
Date: Wed, 16 Dec 2026 15:52:19 +0100
Message-ID: <20261216145309.178957060@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Thomas Fourier <fourier.thomas@gmail.com>

commit 28c026de19715af0cb170e067277bbfbd4e56c3e upstream.

When one of the allocations in msb_ftl_initialize() fails, the function
frees msb->used_blocks_bitmap, msb->erased_blocks_bitmap and
msb->lba_to_pba_table but leaves the pointers set. The caller
msb_init_card() fails and both of its callers (msb_probe() and
msb_resume()) call msb_data_clear(), which frees the same three pointers
again.

Do not free them in msb_ftl_initialize().

This bug was found statically and is theoretical.

Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
Fixes: 0ab30494bc4f ("memstick: add support for legacy memorysticks")
Cc: stable@vger.kernel.org
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/memstick/core/ms_block.c |    6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

--- a/drivers/memstick/core/ms_block.c
+++ b/drivers/memstick/core/ms_block.c
@@ -1352,12 +1352,8 @@ static int msb_ftl_initialize(struct msb
 			      GFP_KERNEL);
 
 	if (!msb->used_blocks_bitmap || !msb->lba_to_pba_table ||
-						!msb->erased_blocks_bitmap) {
-		bitmap_free(msb->used_blocks_bitmap);
-		bitmap_free(msb->erased_blocks_bitmap);
-		kfree(msb->lba_to_pba_table);
+						!msb->erased_blocks_bitmap)
 		return -ENOMEM;
-	}
 
 	for (i = 0; i < msb->zone_count; i++)
 		msb->free_block_count[i] = MS_BLOCKS_IN_ZONE;


