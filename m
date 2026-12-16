Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440028;
	b=xs/yw/S4EDDNuPI1bGPw/36F8jaLPt68mn5ycDZAxJ0EhXrGC5It6uDdH3Hw6LPClb1v
	 VKzAg/cMDkCVbDVh8COhBdXR6cB1OIe2X6fGUK2TxdHBN/D/EwyyQZ48Btycsk34cYM8X
	 +D8EJHx2tzUFiIrzQ6NX2di1godKmM2bgzEcFKPO1rVxW2KUgGbIT9YJ4zTuaxfRgId0b
	 tz6zp54Cp8jAyoAW7NbQcQqsFVJsihqTDBuGZTAFMGLUyfWDpfcK8B5wXtRWPp+O/pUrE
	 tiOXU5xZ4Z7tZPqHTb9lhJcX83HCLPuVqht4cvk0qjgAKE8NwcyZe8e2V6Ne1zHq2JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440028;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rRq/J1qUT+lhkTpDtFZfEtaW61LEaicJpqEVe/VYqZ8=;
	b=nDMJIDRETmCBv89VxU5ycsEyWNO/0ZizZVoNXpy7rNSzpK2svw2cCS5x7xFXHGJXpYUl
	 ih45aVSkv+5CM8ZlgFVuUMqHSJD4T5RkYadI5rr1XUDFCxXLtGipAkYF/OzTJGnp2UiZe
	 GJw1GdTw7uGtYm65ARDLkz6iNmA/OMR3OHW/iKo+slz2XG93kDOnPrSdSMhYu3AlgCai/
	 Fi/BwzWqc99GExZvKCxMJUNk5XHmXDWZoeTmsit7HWxbXbxSjvNMZPrvanj4C/ZNce3wb
	 BYTs+Ah4bzHD3HW9wmt40+JfBZGMkQs6Nl0B4m9+rmMRV9w2hyC0KhMaJVzjm9FdSnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FDZWbCUg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92467606A31D;
	Wed, 16 Dec 2026 16:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FDZWbCUg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4FAE1F01568;
	Wed, 16 Dec 2026 16:53:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440028;
	bh=rRq/J1qUT+lhkTpDtFZfEtaW61LEaicJpqEVe/VYqZ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FDZWbCUg7rB5K0CoiqVbZoIzE+MDcLLmhQz/rwaH/kIG7aIq3Z5qJoWxAi8YHeRBp
	 s+V4VCUhD60vmORqBaMrL9DkHYgT6NuH3hZYXgKTJ0kBibYRwVWyK115w1RY1LIlo9
	 Uk5YzN2CgknPHEMqu0wkSEgeVbo5waZO8BCAXffc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tyler Baker <tyler.baker@oss.qualcomm.com>,
	Jens Wiklander <jens.wiklander@oss.qualcomm.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 907/986] tee: shm: sync DMA memory for the device before it is lent
Date: Wed, 16 Dec 2026 15:52:46 +0100
Message-ID: <20261216145350.709674902@linuxfoundation.org>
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

From: Tyler Baker <tyler.baker@oss.qualcomm.com>

[ Upstream commit 6a03553ffeb58e618b8938b11f59b8c8729f278c ]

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
[ sashal: Adjusted context to retain kzalloc() instead of kzalloc_obj(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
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
 	dma_mem = kzalloc(sizeof(*dma_mem), GFP_KERNEL);
 	if (!dma_mem)
 		goto err_free_pages;


