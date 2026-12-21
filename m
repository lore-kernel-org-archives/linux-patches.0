Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869528;
	b=km9V3VMQ+BnPtmbbh94DUorgXYOW13zUGhviN02P1U1uEUrlIK+AUcTpwV37qHfQvpb6
	 LK7sgJlj5HBXoEs1OupdkR11bmpta5amfKnUVxoIRyygynVYWpw9B7GmshExIVfjTIZle
	 6DlfRyeJHn97fP62eTpi6Ve9XulfDXD6+VWgMR+BJTbd3mJNYw5ETtWOjnU+JxssAUtAA
	 JED/WfrO9LYMCu9zRH/Dh/mehvFS31/zbLwquwKgBongjQg6oBibZ8pUThuSPbbSvR+E2
	 P+8nIFqynz1UZ276y5rjVtUVSRQRttslMFjwKn2PbuF5ZJakqVGsQdIqSeQlkcp9Evw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869528;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6wn26uVJjkq5sARAw1548kJg7VvdS/DrtMDxpSBeKZA=;
	b=SR/j2mxq+7gb52sG8GRd7qDTdwkDz4h2S4MKB7hC6aLkVwxACbKY02wkky0L6aA+efpZ
	 KoZRVRWm4Ik/2D5MQD846b7mrkyOFcAhTLnU9PXT5t+cDqry7+Ck4QT2TMgcWgZpF8WuU
	 rEPTZv1HTA/E2iCvaAw0y3sjR/83WDuGE3lYi+hHFpkAy6pqhwcFAJIvYMr71hMgoM2Jz
	 GPsLDVtG3zIhjbiTGDGgmVFEAE1cPUSDT7hZCsNMbq7ZjjhJR7v7Kxkwd8K67ldrJv+FO
	 KKchoLJkB08WSjjum4fTwoqtLc8zVXT6BUuJJqhb3RFluMfMdbqjupKM4nF8+OvQUzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=siZIg2nA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77548606A337;
	Mon, 21 Dec 2026 16:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=siZIg2nA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D702E1F000D9;
	Mon, 21 Dec 2026 16:12:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869528;
	bh=6wn26uVJjkq5sARAw1548kJg7VvdS/DrtMDxpSBeKZA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=siZIg2nAvMuHB3o2649EZEGhLK5S432FadNw0S6rKC2cGnZBh9zCHAUPESudSjjzS
	 sLtzbdBOcsj/9Y6r/eqIVHgLISWMz2OGaWURl3BOId6lb8e4rcsypGoo9d7IE6LLdi
	 z1/MFXxXiItNYYv8pZdW61iUW8Op09ttGmVK97ig=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Frank Li <Frank.Li@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 6.18 070/336] i2c: imx: do not carry the interrupt status over to the next transfer
Date: Mon, 21 Dec 2026 16:50:11 +0100
Message-ID: <20261221155104.952200205@linuxfoundation.org>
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

commit ddee1e5c8c392d6672604b098ab12f8a7f44316c upstream.

A failed DMA transfer, such as a DMA write whose address is not
acknowledged, leaves its status in i2c_imx->i2csr. The next DMA read
then finds IIF set, returns before the address byte is sent and reads
0xff for every byte without an error. Clear the status when a transfer
starts.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Cc: <stable@vger.kernel.org> # v3.19+
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261208181036.1795541-2-mehmet.fide@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-imx.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -1583,6 +1583,8 @@ static int i2c_imx_xfer_common(struct i2
 	struct imx_i2c_struct *i2c_imx = i2c_get_adapdata(adapter);
 	int use_dma = 0;
 
+	i2c_imx->i2csr = 0;
+
 	/* Start I2C transfer */
 	result = i2c_imx_start(i2c_imx, atomic);
 	if (result) {


