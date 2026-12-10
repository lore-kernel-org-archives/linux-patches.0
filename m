Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912337;
	b=DD3hQ4kk/cicGso1Q5AusuZE7mPjts+yF8RRuyjUbN7xi9vrQnKhmCF1fC3ptKpRiLc3
	 cpD1TPgmAzwGtNOAfedFaCzNY2QImaZuc/BtpjsHlkHVtnlIT9xRDs8HND9I4wVQNip72
	 o91oh35JYUFRKQOoLlJTiL9hsqkZN3tvkvj9E1R6UubieyZDPARvMZUi/GZjtnroZ7wui
	 wNEUwJUQf/NOlMotcPY5XJ2WLYhXSckLNV6dAXFssOIqSaHCjN8k9DHXDlenP6ihAzMk3
	 YEkLi899NH7BsxvSFltTjMcrndov1Ab+NRuh1N6LfwlqOia0RsxCMjUbzJfCwHOp9pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912337;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EoFwITimoer0vmf9EmYhCtaFYS65NBNJPVH0w15u0i8=;
	b=x4dXDACFJfGx2bpU0dsV7iZn9IQv8ZhvBRDXAFU9OVS/janTaIwpl6NXruN2nIwD1BTQ
	 rEKF/bwJyxyKW/6u2D+R31qiJ5J1BDQJTHi8JCgEywCC30smUYGWaAqTgodQFODQigOeH
	 XX79n99z9qX//TwH+LdOcPo+u86zeapH15bLwiR6XK9zAVXKkqD/WaeySWwlubF/ShQL0
	 gEEt2jxRzH2CVwvYef5+P+AsUB6e//VwfCYTvKqn6eIRh+Rt1V3XOyEMibg736dyCFaxD
	 bhTIAmz/83Ul7OmzCFUSq1rrT2IaboizSVIPcUx96YG6DK/FkeeQyxjY64bNs/jLOtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PBJiTO4l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D164C606A31A;
	Thu, 10 Dec 2026 14:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PBJiTO4l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 316901F0092B;
	Thu, 10 Dec 2026 14:18:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912337;
	bh=EoFwITimoer0vmf9EmYhCtaFYS65NBNJPVH0w15u0i8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PBJiTO4l9G1q/iSwbioSJ8rIz5KRD0F0pBYueDpEb+jiHwpT2ahFMhC5iM/auYx0e
	 r3vaZgCoXhVCMoSESWOLdUInV/GF97nq/nQlJmoTmzbqaZ4SwnLtFfS5NJTOEu6jYF
	 Vp381cHrhqNTjAD6xmsyxByP4t4ysoRc5AeuRGx4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 280/588] drm/bridge: lt9611uxc: read the flash back in read mode
Date: Thu, 10 Dec 2026 14:35:52 +0100
Message-ID: <20261210134039.280978438@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 38fb8776c0f44..685616f2d1521 100644
--- a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
+++ b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
@@ -609,6 +609,7 @@ static void lt9611uxc_firmware_write_page(struct lt9611uxc *lt9611uxc, u16 addr,
 static void lt9611uxc_firmware_read_page(struct lt9611uxc *lt9611uxc, u16 addr, char *buf)
 {
 	struct reg_sequence seq_read_page[] = {
+		REG_SEQ0(0x805e, 0x5f),
 		REG_SEQ0(0x805a, 0xa0),
 		REG_SEQ0(0x805a, 0x80),
 		REG_SEQ0(0x805b, (addr >> 16) & 0xff),
-- 
2.53.0



