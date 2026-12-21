Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870187;
	b=RIZydWnEtt0p3v4mDXU6CXdm+y1NtSnlP9asvaZCcxNrxYRQq6m9M6ITrl+cuSfLa6DU
	 MTJTE4ZEX0peGvOxJkBQqtvYnYCM9jp6tthWqc56dkiPjgI2WIQYp4e7phJTIr6gVUm3T
	 vmS6hG/DYVueMJEJkJnxWQ3hQoaEW13MtOr37wFiL0dRdRNZbE2Uao8EtBtkjg4XTOe7o
	 2Sk3Y2DU6H+BCSP+NZN3bHyW+c8Aw5c36GW/JIGReSm8W0igjQQQhCa1Q8Zs208it3LNu
	 m3GDJ0KWBQOSFyQywSjNBZ8F4WCIxf/FTw8s+etyXBLVEC9fL1xLWFqVHnD6+un3jrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870187;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D3xMt1mjC1MW/Uwl8tmc9jS5/gchbnpXTaHPF4Wv3sE=;
	b=HDOzO1q4F7g5snKsMW94tZacOVF1rm+MkbRiUY3RRrw6ivYHmfdBXtZtrtn0Zwlibgl+
	 B1h4hsahBZzwL7A+a2gQrgEMDfpdPUBb9fJMDCOMv05+iTi4uuqQHyxGN3xE7W2T42p6+
	 lE4gYnT8D1sfrlTVEzORGDjci9mm43qOjiGDPx0QN/IGiYXQhLwBDSo7tyqsKYrN1R/BK
	 o95hTJhnCwsEw+oUVX0Kzsmdmz1EP1dKJLBHirW8rJGA4O4bV9h1X/GHpuKAxlImMuPjl
	 VNigw+pTZHsQ0WgZbktE5QmqMwfPgy8//RhtV3rZQxRrGY8o2JQMID01gVYhNGFe1JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XfOt2ERW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE38A606A31A;
	Mon, 21 Dec 2026 16:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XfOt2ERW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CFE71F000D9;
	Mon, 21 Dec 2026 16:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870187;
	bh=D3xMt1mjC1MW/Uwl8tmc9jS5/gchbnpXTaHPF4Wv3sE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XfOt2ERWa0cNDvwnTyS9E1v5vV4v1mkvnTAJUwzb6YPxlFWu0U6v+CGDH3weOYzs5
	 MzrKYGbzPCmg/X0/8l3b1jL3v+wwKkTQY9lLaJuh1H54ZftR9tETbUX3j7EkJN/+u+
	 Q7b4AJH0LA9DLLiLjf2jUgfCOmTX1lcY0+QRQBRc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Frank Li <Frank.Li@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 319/336] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Mon, 21 Dec 2026 16:54:20 +0100
Message-ID: <20261221155110.799805850@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

[ Upstream commit 603d50c9660e3a1ea29c97183c4ea48e1582ac73 ]

The buffer of a DMA transfer is unmapped in the DMA completion callback
only. When the wait for the completion times out the transfer is
terminated, the callback does not run and the mapping is never released.

Unmap the buffer in i2c_imx_dma_wait(), after the transfer has completed
or has been terminated.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Requires: 2c5dc3ef342c ("i2c: imx: wait for a DMA transfer in one helper")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Cc: <stable@vger.kernel.org> # v3.19+
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261208181036.1795541-4-mehmet.fide@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-imx.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -469,8 +469,6 @@ static void i2c_imx_dma_callback(void *a
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -485,6 +483,8 @@ static int i2c_imx_dma_wait(struct imx_i
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
 
 	return result;
 }


