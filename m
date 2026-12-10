Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915995;
	b=DX8ovr1k1xi1JWjxtixIGZhhQ/0sO/p0WlvG8JRxRa7ygAXP5+MQEPzmY+WlAaFBbfLm
	 yiLyQfQJNbViAlDWhME6zC7l86q/H6okgTUn86Ddy8eeo29fUNE2GtjBu5QxI2kqjpCPl
	 u3H8ADXEaR5madwOapu3MX/y+9dEjKQw/7irnz6TIbn+9ObvSNezwf0lOaWo7u8HesxrU
	 AHPkUWqV6jGfVH8M8N4HekxtoLqsoqNbrwB6DAPl0JxcTvrhPgpmQAo+PGfJ9dtDjdxKK
	 twuoNyQ/tt+HhyVsYOEcydwgTVh77vErhjuJ4O91DWS/tWqyw/AE9GwvEtjX1Gx9zGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915995;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gyrpz6yFIgSA+U2Gl2a5WHnCqueF1LQdY5Ih1vzQC9k=;
	b=1D+OeY3cdJU3TV/hzFxycu1/j3kGMjVm3+PnNpzAH9mPPA/9enqy+ZpUarp6MwARx6L0
	 xPj+G3WTBm1Ezo4WFcE55TTIMQWI0fsaHAT62DoN3Z4NDfSJHCHUs0Mqr9HnT/cpFyk4v
	 Rs8TDDPhMSXcTpdlULnSSTiJXrew8qIFQw91JMvw1JAWvXGsaYVDubCwPhI4rzxhjdmkX
	 rYRN3F5YFycGy6a7tAYj82seuHyylfoXtyQx1BP6Q3+X2FP5yrd5D0X1ma142gxShuPjX
	 22w58bqpUxtmpk7vT8QPn1c5BiZ2ug9XEtKPRCkjQxVzjhKHJ2InCyuumosjQcFY2cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="TUh/uxVZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B18AD606A31D;
	Thu, 10 Dec 2026 15:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TUh/uxVZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1293A1F00A04;
	Thu, 10 Dec 2026 15:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915995;
	bh=gyrpz6yFIgSA+U2Gl2a5WHnCqueF1LQdY5Ih1vzQC9k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TUh/uxVZT5Hsb9+pstguqKDr7oxhOPYKCqFhmUy7umtdbVOQCFJRAl4wqo5HjQsfw
	 Aem6SBqjRJP1puBgTPey37G5dcpIhQvyeTU8kXPj6T/oPlG1MlMv0D22bC3kNbWGq4
	 QD+zHaQTYWUq8vW/XhHgxrKPUeMHqrKYqXB3cDrA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 223/502] drm/bridge: lt9611uxc: read the flash back in read mode
Date: Thu, 10 Dec 2026 14:36:11 +0100
Message-ID: <20261210134029.127025212@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
index d458a4f37ac8f..a2caf373d88dc 100644
--- a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
+++ b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
@@ -689,6 +689,7 @@ static void lt9611uxc_firmware_write_page(struct lt9611uxc *lt9611uxc, u16 addr,
 static void lt9611uxc_firmware_read_page(struct lt9611uxc *lt9611uxc, u16 addr, char *buf)
 {
 	struct reg_sequence seq_read_page[] = {
+		REG_SEQ0(0x805e, 0x5f),
 		REG_SEQ0(0x805a, 0xa0),
 		REG_SEQ0(0x805a, 0x80),
 		REG_SEQ0(0x805b, (addr >> 16) & 0xff),
-- 
2.53.0



