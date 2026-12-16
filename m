Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439520;
	b=ZYvKBk+Fi+Tth2ULwaaWKdslIVfFWugsMgj2gihUxhOK9WiJfCjBwnUMUaOtohsFUMwf
	 M5FIXwcS5PdV8tdzB2fOSKj6+H4R1XtdCpljrao1nEjmIQQ4Fx8vIOGbMneEblMAu0Gjf
	 v4eyQGkPV8coDK+R9j3ro4QLW3erjhUa1kg36k8cZsk5JYx1ml5V8ZZ3xa9eNv4TgZK2e
	 Eg+FVqIUELVKDXXzdVW1DQuRI1xQ6W/P5Vg7Wy3zMfsKxDQaoeT2t1lWJM3YCruo0VFS+
	 XCJlAklwhxUTYzzYGWZeaMFZI2SDJwsjKUborlEr1JeavRdxldxgntKbcBG+d7zPKow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439520;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ORdNTyTjTABa3+XJJPgpLalh82P9OmuqJ8RqrH2lKwE=;
	b=1fdRd67/2PltMSIWl4McofH+WcPi4Eq/VvEQXpY5HW/5KsesCirU0haG1YHLc1Sg5TZT
	 k8uo1JSojeQoc0quvUz174GlnkKwUP5A6EOvWQVMpw6hJULzMbBeLCXHuT4oLGGb76DKV
	 9gHz+onuOBhmqJMhbsk0Cvao+PJzTUuydvq3GqoFpySPDu4SOUSVzq9pouLumcQsIhtbz
	 7SWLXfvS/CqsooFymWUuDC7vuoop/Rb2KFOhdrO467VJWDlVtmqAPwN03AO3RYHWrDkpg
	 E227bszqZfLu9ygByXx3nBsFcIEMtyGF1jsOdfWkZAQiwnky9aT3qtvdC0c+KcG1TEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rtKhjHxc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31E6606A31D;
	Wed, 16 Dec 2026 16:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rtKhjHxc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 221951F01566;
	Wed, 16 Dec 2026 16:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439520;
	bh=ORdNTyTjTABa3+XJJPgpLalh82P9OmuqJ8RqrH2lKwE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rtKhjHxcntH8iltRfVJj3r5/l4ZQnA4Xxv52LYeCCLWXtJErnnOqDg1Gy2+etJyjQ
	 wEHWLRLcPZcs5bxY4i1WSVhbZalsUBrzJVzuarM66Y7g07rbUHYg/4wauf90igF+gj
	 4K5goRpMwSnrHr9nfYNRJE+iF25yxGQRqbM4D420=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Frank Li <Frank.Li@nxp.com>,
	Peng Fan <peng.fan@nxp.com>,
	Lee Jones <lee@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 6.18 727/986] i2c: imx-lpi2c: Clear rx_cmd_buf pointer after freeing in lpi2c_imx_dma_xfer()
Date: Wed, 16 Dec 2026 15:49:46 +0100
Message-ID: <20261216145346.339343530@linuxfoundation.org>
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
@@ -1074,8 +1074,10 @@ disable_dma:
 	/* Disable I2C DMA function */
 	writel(0, lpi2c_imx->base + LPI2C_MDER);
 
-	if (dma->dma_msg_flag & I2C_M_RD)
+	if (dma->dma_msg_flag & I2C_M_RD) {
 		kfree(dma->rx_cmd_buf);
+		dma->rx_cmd_buf = NULL;
+	}
 
 	if (ret)
 		i2c_put_dma_safe_msg_buf(dma->dma_buf, msg, false);


