Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917301;
	b=HyHbZt4py5nv3MagXdvfOaLCk7jCqIVFpm1ORtNIps5TkUKIBAnQ9L2hBOKSDIEf04wU
	 uCLgMX0rau/Me2yYaiNG53PoAV0B/Kx4A1nnIXQi2vq8mlB8c2DqHtfcw5Sr16KCfaTG/
	 HAwvBSOBjjOa6/SZGYOkQ2sKJkhq4acR/kpisv1B94UejC1ivUObB12NzZ+1A9bVTWhqe
	 IUqnEa4fUzNIwXpy6oP7UPu3AlukEN5v3JB/M2y/XbDnWt5Z8kqbLXVqajzCMOmjEtnQu
	 c2ee3x7utianTg3iT+lOC5qTdvGV5mfcep2WqjfbCKKYoPX6Fmv5pehmoZB07qFwCug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917301;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gA127i/oD0oVD/pXpREaoTh3vnM9JDZyS73eBdOKAiY=;
	b=ahl/789T8pY4csmhDTn2dG44XVpdQDSpgHoQPKNnx7WAprxcK+1Blf1njiGTxrZ5w+bR
	 hcsb+SaE4VSgIlQXJAAeqSe0zxQ8Nsfg+zTgZhvkWjEJK2WsCmXl6BcE12/TIRd0hX78M
	 x5PXSrNIam+C6TnNMT3U+ROjxYFtCMNfDYmZlyM1D1FRWXcu/p2jBQIntJzT+pk/3gQ1l
	 Tg6EJ4z5wkcLQNA39B2ZP9Np0Ku4jBmSP8ViAE5QPOjJMM4shfBfeEb4XQjHIqmWGCkZE
	 yVGwDHJ6PRW5t+/XHzUV7LtZ9JWpDvaD7SclJh1Ut+dnIF4AeOx/TUyprVRsqDnO/Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=trwUV3gT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E594606A31D;
	Thu, 10 Dec 2026 15:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=trwUV3gT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7564C1F0092B;
	Thu, 10 Dec 2026 15:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917301;
	bh=gA127i/oD0oVD/pXpREaoTh3vnM9JDZyS73eBdOKAiY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=trwUV3gTf2/m2IX2ES9UWABYOVBLihfEHI8ByM85eEL4w3yKYA0ov5DoZ3cn0MYcg
	 RUnP/SplOOaqdyJcvcEXVrU4ZVEP2MOkRJnrCY3Oe6iiyOvtimZnh9Wq7BwZ+KknK2
	 UYs+110V/PLdb3TLcAGsBrHyjVawDwKYsjLX4dwU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 180/443] drm/bridge: lt9611uxc: read the flash back in read mode
Date: Thu, 10 Dec 2026 14:36:23 +0100
Message-ID: <20261210134024.876606211@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[ Upstream commit 4b11f7eec892cbe1cf8cf45df3cfa6f16cd163e1 ]

After flashing the firmware the driver reads the flash back to verify
it, but the read-back never switches the flash controller from the
write setup (0x5e = 0xdf) to reading (0x5e = 0x5f), so the data it
gets does not match what is in the flash. On an SM8350-HDK the
read-back differed from the image although the bridge came up with
the new firmware afterwards.

Set 0x5e to 0x5f before each page read, as the vendor driver does.

Fixes: 0cbbd5b1a012 ("drm: bridge: add support for lontium LT9611UXC bridge")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Link: https://patch.msgid.link/20261125-b4-lt9611uxc-fw-verify-v1-1-7aed8dec8018@oss.qualcomm.com
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/bridge/lontium-lt9611uxc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
index e9162125382f5..784266defe51e 100644
--- a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
+++ b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
@@ -687,6 +687,7 @@ static void lt9611uxc_firmware_write_page(struct lt9611uxc *lt9611uxc, u16 addr,
 static void lt9611uxc_firmware_read_page(struct lt9611uxc *lt9611uxc, u16 addr, char *buf)
 {
 	struct reg_sequence seq_read_page[] = {
+		REG_SEQ0(0x805e, 0x5f),
 		REG_SEQ0(0x805a, 0xa0),
 		REG_SEQ0(0x805a, 0x80),
 		REG_SEQ0(0x805b, (addr >> 16) & 0xff),
-- 
2.53.0



