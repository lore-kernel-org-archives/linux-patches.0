Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433362;
	b=02vNagmyc7JK9t8sMml1YBZI8snXC0PoBcrqmBjVZfOx49IbIz1/xbxOwGsq8b91Mhqc
	 qGvSRDPuqSauiW8c0QT1T2agZRw0wfpsuqv3OBj5T9NyN6sbsBRKn0kRkG48eQUVJ1lOy
	 0qU8IZQnaD+7otQEQ4VZDXCJay7g0onJXal51jBOVUe9rXS7yQl4Gefd1MYLDuejIt5cC
	 J5kNvV/kl4hena/5krQflUHDCcz76MhNON/4m2geFc+96t3zzJ3m8dCdWQ56N3qTw6YuB
	 QO0BkQor5+KuXlBuCmx3RwRQ+GCEzsWsEauvXZ52M/0UHMNfWJ+wlo/ev+M/dVoIlpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433362;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0LFGFHvMdtpXA6nR/M2nVw6l0jp/CllDnZKn5GRhxz0=;
	b=rJsS125EVMpw+nYT4R+MBzhtRqj0O5ea6NUyHYPnW9RPS+8Cok0DjPLu8Mw6oKv3bIgY
	 BZcVWlN6VRynrH82gj7fTn7CN9C0u6fpjLNdttg0guKDugTjjVotOq/RVTKhzSEvVhT3h
	 MjKYOq80Fp14EYfYAVjHU9p7I40G/NBsmCCvBLIx+hV3wirRa+u8tF1oxChRFLlR7NOC2
	 16h3+VgzhFmN9xginWmPE06rUCU+vonzgHnM1t0UhgAinHo8fDrkfwkgdhtrnUt6C49M8
	 HL67F5yeUP2QNj7i3VBj+mob0eUz3hBLLmGHkJr/+TUuiGwpFRgEi/x3P5VFYMvtlUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OiRBlYeH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E04606A31D;
	Wed, 16 Dec 2026 15:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OiRBlYeH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 739291F00936;
	Wed, 16 Dec 2026 15:02:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433362;
	bh=0LFGFHvMdtpXA6nR/M2nVw6l0jp/CllDnZKn5GRhxz0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OiRBlYeHmHL2nDpBLEyUuLN+Rw9JyJW+x+e47jz8KVf3/S6Ib0gg6iDhp5cQnwObk
	 LHboPL8Q3aeuXqIV9Z8ghjrAkfwrmy4S2UjL1w3hgoGcrRI4SuM5X+mn4hSYDTVinM
	 tiUVyv3R0nWcBLm1+gqrlcAm0IvN+FLbnn4hUtEk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arka Mondal <arka@arkamondal.net>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0177/1124] iio: dac: ad5758: Fix the 4 mA to 20 mA current range
Date: Wed, 16 Dec 2026 15:38:38 +0100
Message-ID: <20261216145346.991702050@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 1e21ad2a050db..4c15447ccb6bf 100644
--- a/drivers/iio/dac/ad5758.c
+++ b/drivers/iio/dac/ad5758.c
@@ -141,7 +141,7 @@ enum ad5758_output_range {
 	AD5758_RANGE_PLUSMINUS_10V,
 	AD5758_RANGE_0mA_20mA = 8,
 	AD5758_RANGE_0mA_24mA,
-	AD5758_RANGE_4mA_24mA,
+	AD5758_RANGE_4mA_20mA,
 	AD5758_RANGE_PLUSMINUS_20mA,
 	AD5758_RANGE_PLUSMINUS_24mA,
 	AD5758_RANGE_MINUS_1mA_PLUS_22mA,
@@ -164,7 +164,7 @@ static const struct ad5758_range ad5758_voltage_range[] = {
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



