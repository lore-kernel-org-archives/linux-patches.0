Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442763;
	b=CnZTWHyJok2CfalrnD4+8ke1rwaLE9WcycTlNeLnX2kNtwJig11gyE1VRiRv/OP2IiLZ
	 JThkoYCVaeoaGr2SvqZSieyOPOcXuGkj8Zg8MIyv5MBODd7KfsqZvyutGU0qTDDtVHhK2
	 mEw+6HDpwWKQ10jfy0EtVGnJB3/GwHb3D46IXjDDot0ZRfry2T0IBkh8nPLiXf27f5u6F
	 EQ7nt6qOJgV4Poxx7xydtsEGn2YgIkZ4N3N2+MUK6TX4XuWXmzPko/4YA2sv4ZxJJZbB8
	 8Kqqa/lVq3ikFHGFYGt0GDtYbB3QfECCPMyok+iwtByZ72UJSxaOb5jMf5+05PJjNhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442763;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AVoiTW5FCtluQMYJWliOUqibYeOMlHxu8Vc/e0PVRmA=;
	b=NWNG/qHnOlO27OTb9CzRLFpaHKeAB22jgON7iMhZoyeP1CxMo0aoLFp5s2cInOsiJDkb
	 Jmihcm4jsQrLAEXWfmHgNlMp+VUuYiumvH94bIckpU6idk1Z3aYJvvSw+na9vpPaw9y3V
	 0AJGZFmPvC+CYPnecik1tutz/VyAgqhYJYieAShqDHEzIegtPPbUzYwhfQLLDBj8tG0iy
	 9kMdiWtl4E6T9l/J8rOkT+j5HpeFfCjKPqA3wBzhDJJ3KAvX0GH4XhCGo/mqBzvKkGkZ5
	 /loISlR0XaBQE7CPchLWU46V+uDtG8MF2WG/1u69IRaKiB388vx2uXI9d4X89PQdUOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yGoMdJxL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A6C606A31D;
	Wed, 16 Dec 2026 17:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yGoMdJxL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76AEF1F00936;
	Wed, 16 Dec 2026 17:39:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442763;
	bh=AVoiTW5FCtluQMYJWliOUqibYeOMlHxu8Vc/e0PVRmA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yGoMdJxL+e1/aWJsrYqLGnW5TbM//DuHL/CpxbcQsucqVFUQNrHTa3KjKMpJ6acj/
	 PY55SapPB0YZ5vBSCjJZyGNgFBO4J+uA8TbinUN/vI27NE0PoPMkh/FLz1rrnQgf+a
	 6P5WRfeSSqWz2Dv8meMHEdb+O2WN1VkARxrwXZdM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arka Mondal <arka@arkamondal.net>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 151/631] iio: dac: ad5758: Fix the 4 mA to 20 mA current range
Date: Wed, 16 Dec 2026 15:45:27 +0100
Message-ID: <20261216145258.151666987@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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



