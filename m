Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379679;
	b=hshkOJyB/tzklY/7vPUNO+tqRaja75QIbP1UxW981axZ+obcNtGRMzwetzNC4s+ica3+
	 uWYZ6KsSS1cFpQgwkcrZcbfjwcPrUM997XPwiAUl/euSrQ7NN6QZZby+9ARPFTmZ+fLQl
	 nW7caKp6MCEnF2MqZepU9jHGI8JuDVY8Ekb7S9jxHgyj3o5WH5w2CyflyGkYn3nft1M2f
	 q+A4D+V1A9Fa50wbQ3BgtmK7ifhzJo8s7GaFD73+g+XODAjzU8GWz/aX1tDCziEJQKIbg
	 Me7zFs2wQUADK/RMEjg3RLQ9JDhk9eP3W7/e60kGmGN2weDkbz55BTQBnpFgRi/VqJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379679;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BNPpiNk7LQQQGbf2gbKP5oZ8P9ziWxkFmFmZ7KmaYbs=;
	b=HgMp4oY2qTicI2ITXgzCu66J9ShISsP5ykmddzm0vQA/oo78L+r5PoxHoLqNB5CLZXlY
	 d5h35Xx/5dR8j1w3zeE9GX0zJwD0rK92V6Vniau0IZ3FFAVxFu/EXSNVQw5hEMHfsktNy
	 wUmj/Smxau+XfBPo6xxOv05e8CtgGaff+7Ams9cPZn+VaEpzns9ADYjsMMpffIk/sucF+
	 FcM3sx3zts23S8eQr1Y20LfhJpPIwoK7Q2e1J7XvK35M/HSjLg7zZJTa4TXL9s7Zbqhib
	 6pOQJzGqFlcsInHMYQ/GCf/KYoI32yi0PE0+WSPrC39wLQEVZQetr9mvaA/4gQlud1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VvCgNCdL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D2A606A32F;
	Fri,  4 Dec 2026 10:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VvCgNCdL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A88B91F000CE;
	Fri,  4 Dec 2026 10:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379679;
	bh=BNPpiNk7LQQQGbf2gbKP5oZ8P9ziWxkFmFmZ7KmaYbs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VvCgNCdLz2lkL+qfbUnfMagNhOrH44EgqVKJPYuzInHK8bFcBxSMhbHc23qkf/vao
	 yz0jqKI8A4qWLGthQiWsZdWjNPMZSa4WmcQhvxS0UEWtf0zdOx59YybLUl/z9Ct+yn
	 pEzUsMSZJkeZlG1Gsa4vixCmqR1MI7iy51b6hC4M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hongjian Dai <daihongjian@kylinsec.com.cn>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0045/1059] spi: pic32-sqi: fail transfer when the BD ring is exhausted
Date: Fri,  4 Dec 2026 18:52:56 +0900
Message-ID: <20261204100645.224717885@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Hongjian Dai <daihongjian@kylinsec.com.cn>

[ Upstream commit 2066970324a1439e5a2e08c4599098367f8f82cc ]

pic32_sqi_one_transfer() silently stopped programming buffer descriptors
when ring_desc_get() returned NULL and still returned success. The caller
then marked the last programmed descriptor as the end of the list and
started the DMA engine, so the hardware transferred only a prefix of the
requested data while the message completed with status 0.

The ring holds PESQI_BD_COUNT (256) descriptors of at most
PESQI_BD_BUF_LEN_MAX (256) bytes each, so messages larger than 64 KiB (or
with enough SG entries) can exhaust it. Since the driver sets no
max_message_size/max_transfer_size, the SPI core does not prevent this.

Return -ENOMEM instead, and set msg->status so the failure reaches the
caller rather than being silently truncated.

Fixes: 3270ac230f66 ("spi: pic32-sqi: add SPI driver for PIC32 SQI controller.")
Signed-off-by: Hongjian Dai <daihongjian@kylinsec.com.cn>
Link: https://patch.msgid.link/F5276982A630220B+20261017075545.95854-1-daihongjian@kylinsec.com.cn
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-pic32-sqi.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-pic32-sqi.c b/drivers/spi/spi-pic32-sqi.c
index 5035b82d528c4..08b4c8bb200cc 100644
--- a/drivers/spi/spi-pic32-sqi.c
+++ b/drivers/spi/spi-pic32-sqi.c
@@ -297,7 +297,7 @@ static int pic32_sqi_one_transfer(struct pic32_sqi *sqi,
 		/* get ring descriptor */
 		rdesc = ring_desc_get(sqi);
 		if (!rdesc)
-			break;
+			return -ENOMEM;
 
 		bd = rdesc->bd;
 
@@ -387,6 +387,7 @@ static int pic32_sqi_one_message(struct spi_master *master,
 		ret = pic32_sqi_one_transfer(sqi, msg, xfer);
 		if (ret) {
 			dev_err(&spi->dev, "xfer %p err\n", xfer);
+			msg->status = ret;
 			goto xfer_out;
 		}
 	}
-- 
2.53.0



