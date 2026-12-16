Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437995;
	b=LpGn5qELs2Q9civjfUdWD8A3nn401CFaxtDSbk/Ek5RG+VtOuebsmC+aHPxboD0nja/y
	 /z/a/tbRUTgOuRzDHz1EG6/7lCwOc4op3aLnqrkno79PLWs2MzQq4x524iRVd/yQbGRjI
	 Jt+x5MMzTA8IFPKgT2p2vgfWbGCXKqFwAayv+TUAS9MvbE7LZryFzu7EZ+9D51GXLqcCW
	 93o2Y9xAXM5Y6xPatSGGXGNWcjTFI0QSjQ4q6smHOmmaiv+RqKR2oFBD7ERjeEVJEpKRQ
	 g0dLLkluZd4fSqxcz90MlW+BupV5LB8f+BnO7vaeUS2Gmt0YzBGW+1BgH0Mjt8nQR4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437995;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NSYQH1i9ZI4kU9FkHkGHiGWPlSISFfztsENuIfp6TdM=;
	b=QBiiLkBKm2+7ZG5R4FHEdj6+nlKaHeMVkEtiXK+c+z2qLP4tbBLQtE8++8SUwZuZwFUw
	 wouMJAJz75dH8eBk0RMHGddoYHIMVR/tnMJy4etSUE06JxLyvGyoRCmVzgcK3GBG0o2xz
	 IVf/Ie37mx2EzWZx5LJKZj49rpdJp9x/GWI8imk03NSUHQFcjffO2LUcgWkgI8B/HpL+J
	 kJcLdArT8o75M1p8aQjGLXr8mS1XwJ30aQNk+8/4Ip8d86d4MNUTivr0rQlRxSHQ1n8CU
	 JrG1rbdQfMZirtpw26m3mn9SbseLzA/xio6f9djJEWiiucmk8mKUMMfs8NhwKK0g7/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fj+pdFC7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20392606A321;
	Wed, 16 Dec 2026 16:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fj+pdFC7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74E6B1F00936;
	Wed, 16 Dec 2026 16:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437995;
	bh=NSYQH1i9ZI4kU9FkHkGHiGWPlSISFfztsENuIfp6TdM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fj+pdFC7Q/ZOc5to3MDmTNQ/yZRudGQDPn5mrQQjU+On0VIq6e+ZiUbbKTD+70sbj
	 mCN9zrILzSsTf+5tIgvLaUTEzn5IKMsi/5qGFVVbdd0hSwRl4yKYavPDFldvI1V+SE
	 jVXIWglCut4Xzb2JNHTIXu+COQoOtxquN+D+WEtc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arka Mondal <arka@arkamondal.net>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 182/986] iio: dac: ad5758: Fix the 4 mA to 20 mA current range
Date: Wed, 16 Dec 2026 15:40:41 +0100
Message-ID: <20261216145333.877442668@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index 92c75d1ddce86..ea95e65123171 100644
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



