Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435132;
	b=p8VAUNUcGMmOWDuEFiQSu6pCzaAxerFyl+cERe9pMUz45OSzE9zuM1iQDsRDGZdCGF6W
	 bmAygGqU+6Pu/jpjQrYIGB6Z0aMHMEHeiemFjJV+pBrAAIXJ6kC14xtKE7cmPdrQn7bIY
	 G1A3MvkFjUjZ+3Rvb6XXv+SXt1EhXhCPfOe6yFRLAk9Ak9g3Gn43BNVuc2vxdnk9OcChv
	 Ei4VaAdU4sd60F2gyXemUiEsdrudRqGc5j9l0gR7McbbXPAZQ/82W9UAh0r3tkUMIVBao
	 BmEFeGQqhNjYx439hsGyN17ek//WwaQW+lXTQCuB6MStQdm1oKGVHREpf6uyMKn6CcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435132;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H/juLPHa3viGv4ojQzzy4OU6dpItYcqh8G1DFXkVBEI=;
	b=HEtXts3Ub3mvoPp+RA4YblyJD57N2/w8A1Ci0FUh11E4NZOm83zTq2Mzc7i0y1upC0lN
	 vuq29mJf1xHOMe66v4A+lIQGfElyp8i/rnKd3SdllLs2bVJ/MD/xCbbLpTMliX4Ab0EJl
	 MquR/kN789iAyWZeEOMMQzSgKkZeJozj8IOz2U5Pjx2Bi3rLJ3xBaxAh3IlcGGSHqArAL
	 AiTtgrtOJ66t/kQU3oQLmPompmqOZmObQCBaEqdsHTdXBEF2xPLWSF3YOHHosBcPrw8Xe
	 294jy09cAFIP+JzNEFBUt36f/LpJ0OOqQzTZMrKWORQm2eVs0bKPl5yyTbtZS5aZ6Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xf0Ny0DU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3645D606A32D;
	Wed, 16 Dec 2026 15:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xf0Ny0DU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57DF01F01562;
	Wed, 16 Dec 2026 15:32:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435131;
	bh=H/juLPHa3viGv4ojQzzy4OU6dpItYcqh8G1DFXkVBEI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xf0Ny0DUPdJkjyhDxrxE1ABNwfya2UmrBVep4BYSdw3F6+mVEkhvYyoxtYrf2dndH
	 bK7Roth/YASRNEXlmmQvoC+EROXh3c6+Ury3IWg1muBrx8m5NHLD6G5fVoGf8oUQ2a
	 n2zhBSJyxdv8XWnIZ1N5wjrlog3Vci+Q2fM3ikl4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tyler Baker <tyler.baker@oss.qualcomm.com>,
	Jens Wiklander <jens.wiklander@oss.qualcomm.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>
Subject: [PATCH 7.3 0574/1124] tee: shm: sync DMA memory for the device before it is lent
Date: Wed, 16 Dec 2026 15:45:15 +0100
Message-ID: <20261216145356.929058408@linuxfoundation.org>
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

From: Tyler Baker <tyler.baker@oss.qualcomm.com>

commit 6a03553ffeb58e618b8938b11f59b8c8729f278c upstream.

tee_shm_alloc_dma_mem() returns dma_alloc_pages() memory without the
dma_sync_single_for_device() that the DMA API requires before a device
uses it. dma_alloc_pages() zeroes the pages through the cacheable
linear map, so the zeroes can still be dirty in the cache when the
optee protected memory pool lends the pages and a Secure Data Path TA
writes them through its secure mapping. A later eviction of those
lines overwrites the TA's data.

On an Eliza EVK with OP-TEE as the FF-A SPMC, a TA decrypts into a
protected buffer, a read of all RAM through /proc/kcore evicts the
lines, and the TA's digest of the buffer no longer matches:

  frame 0: 0e534d8c..., reference d98ddba1...

Sync the allocation for the device before returning it.

Fixes: ab09dd6d9201 ("tee: add tee_shm_alloc_dma_mem()")
Cc: stable@vger.kernel.org
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tee/tee_shm.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/tee/tee_shm.c
+++ b/drivers/tee/tee_shm.c
@@ -297,6 +297,9 @@ struct tee_shm *tee_shm_alloc_dma_mem(st
 	if (!page)
 		goto err_put_teedev;
 
+	dma_sync_single_for_device(&teedev->dev, dma_addr,
+				   page_count * PAGE_SIZE, DMA_BIDIRECTIONAL);
+
 	dma_mem = kzalloc_obj(*dma_mem);
 	if (!dma_mem)
 		goto err_free_pages;


