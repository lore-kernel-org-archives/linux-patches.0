Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442677;
	b=HzVGyceovefhqpCwDEBs14V25vTNDf9rlFCJ81nMn+BbZsxFdm61uJchNLGscEtp1W9Q
	 KxtmKQRZWpi5DMpIL1TaNHl24Rp1QuhYzUh/kyKmxlam0kYV4UEGAqsiwaWwYPIG/Yn1F
	 SYpGo8E4QCbuFqV/+5IwmEArx0sKhB5C/L99Y5PtczTaAk3bwp8OXTWTN6uGJ1NtSrdxH
	 pH+Qlxe3Wd2p8hKDKY6ERGRwTAJQVAqLzchNZAVE8j2lubBmMC51l5HiHsvqtldIiRel/
	 fUBBPMglNIoeYnRYATYgEMA5+Q3knYrST/UaCuzWWUb3opVtQj2vIS2+yA5xnX2i6Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZMtcWFOX6hRnfZHXYsgdWlUIiEGEx9GibAwaScQP728=;
	b=bEkp/y2ACWx4CtObZebHucA0k2J/PasQIAOrKz4uoCp5vPyvmmZcvigWs9M2tVqt2+NC
	 MTfrI41UUiF99duv12DzzmJO15rTAOpDlvuKxuGGJVk5pfiSmqQsuBvLQo95WMakqcYQy
	 WJcgcjhTk17wfwNfL8v+TddXqZ0iLotTzA8Xgpu0YBxT32BbRWHaMmgM7CFp8pZiF4Qzv
	 Q4DY0rNmp2hxYZDYh0PWPS7A4irkyZ9AnAth09TBSFAm95CjrvEvx2Y70hfA/VzoMMMU6
	 9flTeRBhmdFkYeqjujtrmq2iqQET92xQv70JsURQp8yh1RLvZG76dVywDsc9Yd2TmOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HwIwPc5d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3343D606A320;
	Wed, 16 Dec 2026 17:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HwIwPc5d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CA131F00936;
	Wed, 16 Dec 2026 17:37:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442676;
	bh=ZMtcWFOX6hRnfZHXYsgdWlUIiEGEx9GibAwaScQP728=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HwIwPc5dHnpmVpQa4E3kuvCCaF160cG0hxwyeU0jbAwX+A61b/8/RryNKdTcKAxsX
	 IVggrnJ/JhTnpxQEmjRewutnpD8pT7qKoURDoljkGc9MBraun+KLHvaWiHNU8PtYx8
	 eCHjsmvuZhGK3BR6EZDbZl++zWWHAocWjWeLezOU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liyin Zhang <liyin.zhang.cn@windriver.com>,
	Srikanth Boyapally <srikanth.boyapally@amd.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 083/631] spi: spi-zynqmp-gqspi: Initialize padding in partial TX FIFO words
Date: Wed, 16 Dec 2026 15:44:19 +0100
Message-ID: <20261216145256.265254701@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 635ff4506b96f..2c7f08e631970 100644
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



