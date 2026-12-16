Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444541;
	b=ih+IisC2xe5NnNd5zaHy1c/x+e2L3cWLOEEf0j7bLr2w11IeEHPs11EB/du1QHPFSsGU
	 NUbDnpEGGSWbsv3AJ+pgATE+SOhbC4pYjpVpEKGvpCiSecE14x7wYdEq35s+EPzgmp3oG
	 3cMNswWHMg0cq7Gd9m3743bOl0WHaQbcLtyQdhE80H67jHtOnniMgpIuVNFtamSPO/BBf
	 qvsq1yytSVGusPbg1/5faTttlDXdVs/BTYGhDwRlcLv4+vCJ+a+YESRANpPohoWUX3eX7
	 9vgZl5OhUnE8tnDcAV4cmIA7ShmSOOjuaNyNHgqblvD6JkOLuLrfZV/vYG6ma4Oty3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444541;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OzFjpYh0a9jdX6PClJ0WhKmMwXSQZVlhiSc11Zh+luY=;
	b=mx2ns8mnAyCmbJjAlFq7uBAQfW88zfPrwRFBvjsxoXajwdEwGw+sYQuVMgEwUfuQL2MQ
	 ANSjHX7wCcYcvDB13gvdk2egsywPZyK9YSxgeRlIoNxpA3cpRnRY5ib7ToF71/zhil1+0
	 yYddYQgVKeJILx0iFetlJQju8vPhB0FtmslM99e8kwFOYZirZ6s9ly12RrDlxI6D5jRc4
	 wMr21oM9tUroq+iL7ynt8cAtWUdReLd1MoCMi0kE3gqbWR4Dv1KODiqNX4sHhu+zyYaJ0
	 cphhJ6OJV7XNIWEpyXqBVlCWD0m9sGtVhknbLDYBXiFFUPjGWgW0e+re9TUaPbAJYAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p1O6Y661;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE21606A680;
	Wed, 16 Dec 2026 18:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p1O6Y661
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7F401F01567;
	Wed, 16 Dec 2026 18:09:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444541;
	bh=OzFjpYh0a9jdX6PClJ0WhKmMwXSQZVlhiSc11Zh+luY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p1O6Y661p4X2oQtoGe6bgUiEOqqEm8kT7Kjw3la/VfKISCeUg9FgW5DhHHFDm2ot4
	 TitX4yTB5RyJyieNYtHYdhWzc1cF9KehKBUCCPzncchHu/OULN5D5kQ40gLuQbIxPV
	 +z+h5CVqZTx7aOo+/mztbkxQhLTocf38PIOoE4zk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arka Mondal <arka@arkamondal.net>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 145/540] iio: dac: ad5758: Fix the 4 mA to 20 mA current range
Date: Wed, 16 Dec 2026 15:46:42 +0100
Message-ID: <20261216145250.201824321@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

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



