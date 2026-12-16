Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440627;
	b=D/+8UoXbqRZcR9qafoRdpToetriGDlEK40BTsYnh2Iq+B/8MciD2TS5vAKnjLZo9u0jB
	 PZ9i+pJDkMRGbbHOt+3zDdN/UWKFNv6IBdeaVQNqamZ2TMxio1hxIjTh2g9ntLn9CtrZG
	 6ECSv+SCNIZghXyV/uexqBi88JJMGwk8xbIDtNqiPNQo770F6NdZLgohHVdhbiNgK8jb9
	 XRN7s5Ywlf5WYfgdzzyhYO308yrCTUqunh7ZQ+zlHmMXwdKKKXb16BClPYvaC0Y4I6TZ2
	 PxjjQmv57GcWK1lKquQyn2ZjTiIwuwK4VACZfrZhYQJiigQnWVaGCIKfEaPn1Ki2Sag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440627;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rtluSFmz5NZ9mvZuhz8I9WmJtGeI2U1HtfCnvi8+nZY=;
	b=HwSxLcJRnMN1w4avp2fmJEcevW0FfsVIaGA8DMmY7uwbux7OyuiTNcLsDKz5GCAE7bSj
	 dUB7salZesdUfunMcIPu4o8FRC0ZzJLQYZyq1eCy18yh9zN/eb9UMNl9icm/ONFmdqlCf
	 tMHG/CI0Vj9hpfQ80SBWlM7nxUcZkualdsn4e4bEhVKKdQsLHBOAdm7zYoU6HTRKHzrFN
	 di+uPf1qvTxfF2q8Bdf/UP+0kQ6IW3ghMsESb6l4W8J7L9xmhIoKPHloJcWtnz58KyC+e
	 d7AZhx6SU7dJQ10qIfctwhSWoyelkS1YPN6TvOiuIoBIp27dnYQYLvfIXDbgyHLALnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2mnuVm6d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA59606A332;
	Wed, 16 Dec 2026 17:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2mnuVm6d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F2DB1F01562;
	Wed, 16 Dec 2026 17:03:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440627;
	bh=rtluSFmz5NZ9mvZuhz8I9WmJtGeI2U1HtfCnvi8+nZY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2mnuVm6dasbODLMZjIarmO6R7Ag+Wcl6MITHNh6V4TAc1UGyWaImbhDqcPNBMrTv9
	 3aiwexMkxJGCOaUYPzwErm/Gi4kTeAI+s/fTiYJd7lwNOJL/hcOml2GqAVF/fbtdLS
	 atn+0M5eblMUz+FXLFbjFNg9bxYaH5xyB+V3EXcI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liyin Zhang <liyin.zhang.cn@windriver.com>,
	Srikanth Boyapally <srikanth.boyapally@amd.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 099/747] spi: spi-zynqmp-gqspi: Initialize padding in partial TX FIFO words
Date: Wed, 16 Dec 2026 15:42:49 +0100
Message-ID: <20261216145308.344419892@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Liyin Zhang <liyin.zhang.cn@windriver.com>

[ Upstream commit f1fcf7e295c6355ea54f186272ca113a7b14a7d3 ]

The TX FIFO takes 32-bit writes. When fewer than four bytes remain,
zynqmp_qspi_filltxfifo() copies only those bytes into the last word.
The remaining bytes can contain stale data from a previous iteration
or be uninitialized if this is the first word.

Initialize the partial word to 0xff before copying the payload. Add
the remaining byte count to count before clearing bytes_to_transfer,
so the final bytes are included in the accounting.

Fixes: 2530b3df4326 ("spi: spi-zynqmp-gqspi: Resolved slab-out-of-bounds bug")
Signed-off-by: Liyin Zhang <liyin.zhang.cn@windriver.com>
Signed-off-by: Srikanth Boyapally <srikanth.boyapally@amd.com>
Link: https://patch.msgid.link/20261125-zynqmp_padding-v1-1-bc0f925fb898@amd.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-zynqmp-gqspi.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-zynqmp-gqspi.c b/drivers/spi/spi-zynqmp-gqspi.c
index 4fa68b11709b3..4e863a79a7e47 100644
--- a/drivers/spi/spi-zynqmp-gqspi.c
+++ b/drivers/spi/spi-zynqmp-gqspi.c
@@ -623,11 +623,12 @@ static void zynqmp_qspi_filltxfifo(struct zynqmp_qspi *xqspi, int size)
 			xqspi->bytes_to_transfer -= 4;
 			count += 4;
 		} else {
+			intermediate = 0xFFFFFFFF;
 			memcpy(&intermediate, xqspi->txbuf,
 			       xqspi->bytes_to_transfer);
 			xqspi->txbuf += xqspi->bytes_to_transfer;
-			xqspi->bytes_to_transfer = 0;
 			count += xqspi->bytes_to_transfer;
+			xqspi->bytes_to_transfer = 0;
 		}
 		zynqmp_gqspi_write(xqspi, GQSPI_TXD_OFST, intermediate);
 	}
-- 
2.53.0



