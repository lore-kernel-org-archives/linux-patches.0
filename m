Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436912;
	b=bhEhvlqx8AzuP+3ThKNjelJQthF7hCKpoaqUucnnuMVh0ypyKP+qe3tAN35yT/zCm6a6
	 bvgvFhaMH/cItA9vYHUuljaN+HPb1I+F8sfBBfsGBbfaQqIS53pG0ev/H6bQHfD1jJjep
	 wcyOqFHC4Rm6wM0xKaszBbLFH4vMCxVnLQ2YdPlECBjfgsGmgVLbYaIb/66wWnmqYbr/u
	 +9jgK5TeSxS2vYFd+MW5PaVyc5WTwKljqtY/ZwScVwJZ85NzwwnqCxvABsszA3QvZT+H0
	 ii0ilGm54VEC+W2sQ9i3SflvKrU77nEDSpDoVYEP4/fvfR3hI8vwoA8x860Rimf0pGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436912;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3RB95LXocBZEbkVAWBVgwTimK9uu0wSHxhp07/j3CvM=;
	b=kolPoHKko6DBLY+YfkUNB3cPKJM5yhvi04LRDtN9OlLaev/pPAGZj3de2kvX8mLTyyFY
	 LajHPSPTyLTAQ7dRN6p4ZGp8VMtJCYNZysqD7l78jH7JLIf0dRJjSGlyrSbZirH3YNaPo
	 e3NnFbXLYtXjM0Tak16f4bjYgwTtZbsno2jI8teSs2GlKuKpyKyzqI7i+09Teb4tr+lF/
	 hCeavNEW6rbtqklEOc5y+uTq5xkyJw0E335GUnknZ4mxiLYeUCkWrsdTMa98+Pfx21fcz
	 kdxVOBsU7647DaF7yAASa3UYq2YXh9lVbJGw7/YGhAU8Qfs94PGPVNdhRkBGg3DInzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dNGF1imh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9C1606A321;
	Wed, 16 Dec 2026 16:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dNGF1imh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61F971F01562;
	Wed, 16 Dec 2026 16:01:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436911;
	bh=3RB95LXocBZEbkVAWBVgwTimK9uu0wSHxhp07/j3CvM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dNGF1imh6pqh0j8Ct6Sjbpaee+Opr+li3iOCbSMQDTzGBzpzo+8+qEwmK7gRI49s7
	 UbfjnDpKsjkXCnTfPDFKwby+nXJeO8qNxa+1RvzWlFNM3YEdOipanpGLHt/M/ZChDo
	 lK+SsphggpYnWn6bxrHKnby1m6b7YjfxO+AYVJSc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liyin Zhang <liyin.zhang.cn@windriver.com>,
	Srikanth Boyapally <srikanth.boyapally@amd.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 064/986] spi: spi-zynqmp-gqspi: Initialize padding in partial TX FIFO words
Date: Wed, 16 Dec 2026 15:38:43 +0100
Message-ID: <20261216145331.149127875@linuxfoundation.org>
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
index 5e23b10d82a7b..b4e5e00e9d28e 100644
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



