Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869635;
	b=aTYgqjo9GO2/ScczlBnehQJgAzpgwWLjN5VbTLyVdFqWkw8abaEEIRLX4ingqsfBUFJ8
	 b+ehFCzpFb483vU6heBb3ZDLtpYBMLwCmHXkLLuUa3KVBh3Oy+zFxzzYgoLUfP9pAGvEQ
	 5B0wre0zQq8mE+S5aHT8pfnCwJvT37wuiwXhqkDa+/j0Yzb7MCHkAdyvnb1o3OtUq//hT
	 6f5S2/0sP00nWboUphzhP1sfDg9rL2MEd1LY8U8pZrPkNhRGuHL2VziwkV0AREBB2bDoy
	 r/pwXq+NFCae8gQk+VMftABgEbdII5WW3wdRNEkaDgeKdX8epfX3AiXi4UiQ23RyZzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869635;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7mHp+/s3yETDrLgGClXBhd29+Ue2M0vMtBXWuVrRQ40=;
	b=YvUaT67SNSG87bblu/HszGWjkc6Y0cKS+juTTKZppaNQRGCLXGDgCMJSnRYDn3Q1GTK4
	 1/kxAxMROUmjFmBWz8F59L74ngzamnny2UtvdGU+IXYS2ijRgGvXXWEyOxzeuCIppA2hW
	 3x1RYPi8LTXlNw766YJyzdAh/b0JzNAMEwKJAdkFbd8Hq8avKeaKtHTPyrtd4YkgMblsf
	 YjN9bNq4Ozdc0KgR6BbupPNr0VjSrAjN90heynPwpn6P1Yy5q4n5N4FABhk2suA0b120E
	 j2Idja23OzvGxMjug/7ROmlgqdyC+1ENR6TE7CNYcDXEtxmyZ7VVyy66EzWAddf5VGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Hdig30RN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 935B5606A31A;
	Mon, 21 Dec 2026 16:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Hdig30RN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3AFA1F000DA;
	Mon, 21 Dec 2026 16:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869635;
	bh=7mHp+/s3yETDrLgGClXBhd29+Ue2M0vMtBXWuVrRQ40=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hdig30RNkw0jIYOp+fCzA4ZzxvDIwWbc6F0wyPSJTZGgSe+9QWrvImrMAcX6TW3ze
	 lQvlHcycou+KbJaC1QKLETzj89uJkY8c9lxyvlo2Igw9vV0cTuOm8sYWYE29XEEeWa
	 G8N7lmcAiZwJjrt6+iw/GYrhX8iegSsPVojOr8Rk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Artem Novak <artem122novak@gmail.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 114/336] mmc: bcm2835: restore scatterlist after DMA setup failure
Date: Mon, 21 Dec 2026 16:50:55 +0100
Message-ID: <20261221155105.986167059@linuxfoundation.org>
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

From: Artem Novak <artem122novak@gmail.com>

[ Upstream commit 428260df6b8740cfbcbd83c6279109c996366d08 ]

The DMA preparation path shortens the final scatterlist entry
to reserve space for FIFO drain words.

If DMA mapping or descriptor preparation fails, the request
falls back to PIO, but the shortened scatterlist entry is left
unchanged. As a result, the PIO transfer may omit part of the
data, potentially causing corrupted or incomplete I/O.

Restore the entry's original length and clear drain_words
before returning to the fallback path.

This issue was found while investigating a kernel panic on
my Raspberry Pi server.

Fixes: 660fc733bd74 ("mmc: bcm2835: Add new driver for the sdhost controller.")
Cc: stable@vger.kernel.org
Signed-off-by: Artem Novak <artem122novak@gmail.com>
Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/mmc/host/bcm2835.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/bcm2835.c b/drivers/mmc/host/bcm2835.c
index c949a3eaae794..972070e5c1d3a 100644
--- a/drivers/mmc/host/bcm2835.c
+++ b/drivers/mmc/host/bcm2835.c
@@ -449,6 +449,8 @@ static
 void bcm2835_prepare_dma(struct bcm2835_host *host, struct mmc_data *data)
 {
 	int sg_len, dir_data, dir_slave;
+	struct scatterlist *trimmed_sg = NULL;
+	unsigned int original_len = 0;
 	struct dma_async_tx_descriptor *desc = NULL;
 	struct dma_chan *dma_chan;
 
@@ -480,6 +482,8 @@ void bcm2835_prepare_dma(struct bcm2835_host *host, struct mmc_data *data)
 		for_each_sg(data->sg, sg, data->sg_len, i) {
 			if (sg_is_last(sg)) {
 				WARN_ON(sg->length < len);
+				trimmed_sg = sg;
+				original_len = sg->length;
 				sg->length -= len;
 				host->drain_page = sg_page(sg);
 				host->drain_offset = sg->offset + sg->length;
@@ -495,14 +499,21 @@ void bcm2835_prepare_dma(struct bcm2835_host *host, struct mmc_data *data)
 				     &host->dma_cfg_tx);
 
 	sg_len = dma_map_sg(host->dma_dev, data->sg, data->sg_len, dir_data);
-	if (!sg_len)
+	if (!sg_len) {
+		if (trimmed_sg)
+			trimmed_sg->length = original_len;
+		host->drain_words = 0;
 		return;
+	}
 
 	desc = dmaengine_prep_slave_sg(dma_chan, data->sg, sg_len, dir_slave,
 				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
 
 	if (!desc) {
 		dma_unmap_sg(host->dma_dev, data->sg, data->sg_len, dir_data);
+		if (trimmed_sg)
+			trimmed_sg->length = original_len;
+		host->drain_words = 0;
 		return;
 	}
 
-- 
2.53.0



