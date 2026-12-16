Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440800;
	b=zbAUbssXLeJ/NRSaCrxKhjABrG6yfft52Ovtx2/VU4urYG14p1fdwKQLgfD9tl0a5Vkc
	 +GHzL7hjGATBXfLLPDMgoMJL3KFg8+EsYdr6x0z4+fF1UUcS0rujOdkcNjqQoxq/v39IX
	 X+eAEQzsmkTlFSvs3+lSb+hyEOxEhLBLjCqkpkPpIyAESDB4ttZxnk48/oF7PtIReS+HO
	 LZI6a3D5ptvYvuY/M/9bRp75rkZpP6GXEi5DkFulMddBcTZHXOvsyuHdKhFxyvHStqzOp
	 9cIg8QNv6VYxuHzfGhZq5U95tGFaKYaxIKHRmQ3fP+sX2RcGY21+x6yZVvtqOCIfEzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440800;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=r+5gRrgDPgp7uLTCqXdycur7erryyOsP/fP//ioaTT0=;
	b=IMdOdkI1f8X46/Kvb5b2rm7r8xPyssxQcHjbybsUR4i0tvp4tmJnR/Gzy1OSg2CE58GG
	 VgCFUbPFFZGcSGLRTY9AiiBv6Qm9TKX4+eVje6278bfbEYOjI8sjoLGOr5VrNwxLTDB7/
	 CjtjDQXVEmQZOYIWT4SDgRfZ3QWVPwOyMhfc3ikAedKW9hVLG1OY1D67KeIX6Mn6hrq5g
	 378mIj4ftfydm/Y03CMb2e6x5QtHg3IJ5WX37mQNvyiU/j/KD/exY7ohAUYJRtqrXcV9N
	 vYDbrINsRs+zNp77IrGc9+VVTiYBM5vb5gl3y1XTTBdw/3i6OHV7MyFF/Xi1NxY2zlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=twSIWIVV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F10EC606A682;
	Wed, 16 Dec 2026 17:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=twSIWIVV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52C221F01569;
	Wed, 16 Dec 2026 17:06:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440799;
	bh=r+5gRrgDPgp7uLTCqXdycur7erryyOsP/fP//ioaTT0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=twSIWIVV0mC4/nuI/TrW3rf6F3Fg6tYsiWlQ3aWBwnm1A766Ku7FPmlk5JlgDskvk
	 POfGoXi1kmNIzzAjc1/Sy80pdA0AfY5bBeAIqXwijaVtFkVuRLGljPGMHPEQIoFPDU
	 CIXIDAj6OjIYISxe0Li6by/RoQZOBQ7y+nllArYY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arka Mondal <arka@arkamondal.net>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 198/747] iio: dac: ad5758: Fix the 4 mA to 20 mA current range
Date: Wed, 16 Dec 2026 15:44:28 +0100
Message-ID: <20261216145311.114089169@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Arka Mondal <arka@arkamondal.net>

[ Upstream commit a6cae12024949f19b0b0a7296ea4bc52be2d5b38 ]

Range code 1010 selects 4 mA to 20 mA (data sheet Rev. B, Table 32),
but the driver describes it as 4 uA to 24 mA. With the reported scale
and offset, userspace converts raw code 0 to about 0 mA instead of
4 mA, and full scale to about 23 mA instead of 20 mA.

Describe the range as 4000 to 20000 uA and rename the enum entry to
match. A device tree that still has <4 24000> no longer matches any
entry in the table, so probe fails with "range invalid".

Fixes: 28d1a7ac2a0d ("iio: dac: Add AD5758 support")
Signed-off-by: Arka Mondal <arka@arkamondal.net>
Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iio/dac/ad5758.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/dac/ad5758.c b/drivers/iio/dac/ad5758.c
index b444c21719853..6be3ceaac5013 100644
--- a/drivers/iio/dac/ad5758.c
+++ b/drivers/iio/dac/ad5758.c
@@ -142,7 +142,7 @@ enum ad5758_output_range {
 	AD5758_RANGE_PLUSMINUS_10V,
 	AD5758_RANGE_0mA_20mA = 8,
 	AD5758_RANGE_0mA_24mA,
-	AD5758_RANGE_4mA_24mA,
+	AD5758_RANGE_4mA_20mA,
 	AD5758_RANGE_PLUSMINUS_20mA,
 	AD5758_RANGE_PLUSMINUS_24mA,
 	AD5758_RANGE_MINUS_1mA_PLUS_22mA,
@@ -165,7 +165,7 @@ static const struct ad5758_range ad5758_voltage_range[] = {
 static const struct ad5758_range ad5758_current_range[] = {
 	{ AD5758_RANGE_0mA_20mA, 0, 20000},
 	{ AD5758_RANGE_0mA_24mA, 0, 24000 },
-	{ AD5758_RANGE_4mA_24mA, 4, 24000 },
+	{ AD5758_RANGE_4mA_20mA, 4000, 20000 },
 	{ AD5758_RANGE_PLUSMINUS_20mA, -20000, 20000 },
 	{ AD5758_RANGE_PLUSMINUS_24mA, -24000, 24000 },
 	{ AD5758_RANGE_MINUS_1mA_PLUS_22mA, -1000, 22000 },
-- 
2.53.0



