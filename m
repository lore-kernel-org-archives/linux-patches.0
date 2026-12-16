Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435887;
	b=hGjHhmiz67zJG/v97AT5LE+VObuW0cjWyy+2TLxerEkiQL/iId4xALJWEvwQB7ukkWA1
	 TITutfh2m6O4oaVAmm/NWrgHbAPtYq4xc6GJiTLtNKZhGb4bJ7RO/Ru84OcVm/hpbn8zm
	 JYbLQROwL3KS/JPYoQezGEyDXUu1wnwLj7lhKJyrNPrBkvqTb+2WTr61hUnMcUBcQ9aD8
	 hWEcuNrjOHXmKhtsTV3zIZ0CezX5xHYCzJr7B+wGMrmgSap8y50OlqhbQLX+QrxIg+V8e
	 cB3lk3MEZaPAbL57zU6PoCIe0o71SAV4yjwjJ+VgLciVh5RPIPHeAYUnp3I1eAi7flQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435887;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uEe1qoxEqWv8OIV0HytLWXeSSS2gzc+oXzT7FGSQbWc=;
	b=4HfiQb2H3Lg8wvhergRIZGsl/OGUIqIYbRxBTys5F45rq9RQ4vnsGA6yxatwDBUN6ghK
	 NbG7uJbj602GIhIJQtHvN/SPm8Ag4SGSS6jKUmtB4sKvD3vyuSb1mBmU7iAu3AQK+FzSZ
	 hScUqKuGpruuyHpC9FOq0XGL7elGxxNJY8UAqQFANr6o+5nPLRVeWQD71+20bzdNNhOvs
	 FhnElozWe0/Irw0jhfEpCiPPcOAKIRyyiqHwRuR5GnNWqqQsHxSivNvrEdK3SCvKTYBq2
	 jK5INfQZR8AEHIEIBK/uT6g6wV5+oD+PRoEqfK86ioLq8/g9sSLW4B1+rrphdjYhovA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ygf/JdrI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C48606A31D;
	Wed, 16 Dec 2026 15:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ygf/JdrI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8645A1F00936;
	Wed, 16 Dec 2026 15:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435887;
	bh=uEe1qoxEqWv8OIV0HytLWXeSSS2gzc+oXzT7FGSQbWc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ygf/JdrI9BnDMWkKPE9e6YK3Em37aA69zurQ/p1XdhoWw+g59v1ouIbFt8aWpg++/
	 QDd9oJwHhg8PVfCv6oGSMcT+/llj08IY3CNllLXelqL4GsUCRAbqgK42uTnWs2VDUv
	 MqmJcA+YRwrTsesaQmjP/gzGDCCITbaRjCBWN/FU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Frank Li <Frank.Li@nxp.com>,
	Peng Fan <peng.fan@nxp.com>,
	Lee Jones <lee@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 7.3 0857/1124] i2c: imx-lpi2c: Clear rx_cmd_buf pointer after freeing in lpi2c_imx_dma_xfer()
Date: Wed, 16 Dec 2026 15:49:58 +0100
Message-ID: <20261216145404.312804030@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit d8c3597234f6feb88aa8c56de2f1d5988d08c5ee upstream.

lpi2c_imx->dma persists across transfers.  On a DMA read, the
disable_dma path frees dma->rx_cmd_buf without clearing the pointer.
If a subsequent DMA read fails in lpi2c_dma_config() or
lpi2c_dma_submit() before lpi2c_imx_alloc_rx_cmd_buf() runs, the
cleanup path calls kfree(dma->rx_cmd_buf) a second time on the stale
pointer.

Reset dma->rx_cmd_buf to NULL immediately after freeing it.

Fixes: a09c8b3f9047 ("i2c: imx-lpi2c: add eDMA mode support for LPI2C")
Closes: https://sashiko.dev/#/bug/linux-17d925e1-8c99-4efb-a920-2c90ce2b53b5
Cc: <stable@vger.kernel.org> # v6.14+
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Peng Fan <peng.fan@nxp.com>
Signed-off-by: Lee Jones <lee@kernel.org>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261208163248.1658285-2-lee@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-imx-lpi2c.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/i2c/busses/i2c-imx-lpi2c.c
+++ b/drivers/i2c/busses/i2c-imx-lpi2c.c
@@ -1100,8 +1100,10 @@ disable_dma:
 	/* Disable I2C DMA function */
 	writel(0, lpi2c_imx->base + LPI2C_MDER);
 
-	if (dma->dma_msg_flag & I2C_M_RD)
+	if (dma->dma_msg_flag & I2C_M_RD) {
 		kfree(dma->rx_cmd_buf);
+		dma->rx_cmd_buf = NULL;
+	}
 
 	if (ret)
 		i2c_put_dma_safe_msg_buf(dma->dma_buf, msg, false);


