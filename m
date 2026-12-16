Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444479;
	b=QQLSIy12JpuV/hUaEiP3yXTdZEUqdDZqtsNpdry3qHnpNKe3GQn7Rdo1McsfP5VB/FT6
	 i/KJTk1u/8hlL2yZXO9/67OJNjVoJEIICo7KjUjp1ZE3NSy6U3IS2MiKX5nPfea4FumJ+
	 t+oRdsJY04t4QWzWApzsopVpEHZCP2YriLycm3GnMiyUBbUmC4VH1Us5Oq/Qw2+4CWMPz
	 /wEg/zEqvUWsBui/e4z+OxS1C4C3/ZIELCCMUh6zThqUMUCdZYz3U8Xu7bcqU1gBRpBHF
	 fERj3nCpGnHHIXc6Av7ux1+vdjOZaUy5TXcRXjDh4u5uAws7pINf0J3x4Y9oTwmxupA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444479;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Knfn0Om0XHFMtoTB364bB6j9Fow18BS6D19Ku6Otg+s=;
	b=5TD/ZlM3Op+28bDIz07VODhEHqKy1uCTB1zpxNUfkoibnYdkrYO/b15zrWbvk8Oy07pR
	 L9WeFmrVnVO8ZAa3NkRbLaK3HDdODiOCNbgYIeUDcmBZeHBsdxzNpM25AW8IH3SMV9Cy+
	 Jj/+KV6Jrak+ZyM2IDU/6AwKm+hy1bzWeT+d9173ot/Ilkgo99PNy4BwtKE7UCDbV43Oj
	 40OGiMx9GpTTiPm+nQWKk8JhkAgbubj9jDG6xgc7T73fSFuZ9Z8Qg2/IA7oEzeM9Qd765
	 SkRl3cQQl87xLS/eWWV9X1w2ZTKgXQHwNiCeP3aEqvnM1Vy+GYmJh1bWA2Kya/TtIsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eI+AukVN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3853B606A334;
	Wed, 16 Dec 2026 18:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eI+AukVN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AC761F00936;
	Wed, 16 Dec 2026 18:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444479;
	bh=Knfn0Om0XHFMtoTB364bB6j9Fow18BS6D19Ku6Otg+s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eI+AukVNvfXQEseIONWS6RxqQv2jLVIUMXoEeNF6msITMlWqzmq5K8SmvxoHvQ2NZ
	 1+oOHDlNeNIMBijT0k1Vt0cSmXyGmcHJM0/iog0p4lnLJXM+XwTQCCARnNZVhx3JJj
	 QYJOsRWH1mgGQ49XC0n5JJbYI2H95aC5PwxB0kcg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liyin Zhang <liyin.zhang.cn@windriver.com>,
	Srikanth Boyapally <srikanth.boyapally@amd.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 085/540] spi: spi-zynqmp-gqspi: Initialize padding in partial TX FIFO words
Date: Wed, 16 Dec 2026 15:45:42 +0100
Message-ID: <20261216145248.433248414@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
index edcf8d24ad494..58c0b06d40b05 100644
--- a/drivers/spi/spi-zynqmp-gqspi.c
+++ b/drivers/spi/spi-zynqmp-gqspi.c
@@ -522,11 +522,12 @@ static void zynqmp_qspi_filltxfifo(struct zynqmp_qspi *xqspi, int size)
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



