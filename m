Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432977;
	b=Bdv3AETSfYREbkRYpkxwpcp/XfeGVWyLOLZV2bzGZ+8Bs1bwxrIgNcVAY93n/UxuWcHI
	 1koa7T89ruf3f7ABZ42+d5wi7p7Y47qwNeiu19rPTUIm2mGzGERHQmNMeIjEZJ+F7KW9z
	 3W17LNN0c8lfm7dsBiDC/kA9xVnViL/cerujnpPBsa6tQXf6cLTiCP1/9x/lOejVkUSSR
	 J3Ls922fpQB5bKEhPEPXlruCsmBjd5rG+6emW42Pyz3qEDacPeVMD19LaMMa6Z1EbPgCJ
	 IkBFixnHBZ5B9yg74l6uFl/0XZO6wSU9n83u+diWq9i2407uMebkeUCHB3YEx7ue1bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432977;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cGbsshm4mYoYzcg+4aBKht20FJVSehOB++D5J8xJn7E=;
	b=uxlXZUFq+Kaa7qTAT/mHETCHQsOBZwLYaHiBd1AFLkLvzgm9HGNXsMZUQ28p4CICrwn+
	 ns624fzOq/tWY1RDJjetKcbCiVBNU8IvohllgMfzRGFuzKO/QzzXuqUZ2vRpC7zR7K/ON
	 C8CilS1R573fyLYU9PuMdFPepypAKuTH1p9j94/vCVHAd3TUPWj096JDKz0KLS1ldGz+Y
	 Wcf1tfp9hnvQa0oYsSMliOoa+yotu5H1aWkPT8StiFBbAhcpC1aTBRqwJFg1jufgIDd+3
	 y0m3sAYXml6Lx2xZqQWxo8gKR9OA+fWfXs3Dgfme+l3c4vTQnwLCadhiSSffORyZkjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W2l1DOxk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A47606A33D;
	Wed, 16 Dec 2026 14:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W2l1DOxk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD95B1F0156C;
	Wed, 16 Dec 2026 14:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432977;
	bh=cGbsshm4mYoYzcg+4aBKht20FJVSehOB++D5J8xJn7E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W2l1DOxkWw/QOahNI3KXHm4fI5iLHDzYhPFl0pq8bwJDxHlM277o4gKCFqQgFXSMM
	 CUlqH7fDq6sGc28rd2M8fEbvfwS6X9GGrEOpueNi0+j12DgJTqdB4afCHMkMnC/EiS
	 Lau3JYVUO8cwo6AVrWvNbqLSWKtbjedgHW4YgIbA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liyin Zhang <liyin.zhang.cn@windriver.com>,
	Srikanth Boyapally <srikanth.boyapally@amd.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0042/1124] spi: spi-zynqmp-gqspi: Initialize padding in partial TX FIFO words
Date: Wed, 16 Dec 2026 15:36:23 +0100
Message-ID: <20261216145343.742013706@linuxfoundation.org>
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
index 15e9d3ef8839d..3d4d61dc7e243 100644
--- a/drivers/spi/spi-zynqmp-gqspi.c
+++ b/drivers/spi/spi-zynqmp-gqspi.c
@@ -624,11 +624,12 @@ static void zynqmp_qspi_filltxfifo(struct zynqmp_qspi *xqspi, int size)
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



