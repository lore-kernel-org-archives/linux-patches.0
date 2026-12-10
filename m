Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912100;
	b=VSSCZ7NwKhAxkv5J0fxp1TqdwkAmKfI8/a3UXrFHlpF7U8tPsMIosHKIn/CM8lquOqFY
	 KaFYthZMqIdxKapkKpXgbaAQusdP68f9GFiJSXqVRxNw0EkuKJif0vSwwEJkkkpCxZPO2
	 mQUdDwNJbpxUqqFNEOxVAyUIfxKUiCgyxS3Bn50/qB6F624BHIksDgaHw6wkkP8gX6w9b
	 FdZG3wB2A/WWfVaH0XfHVkYsLSSsT2n5o5QI6wBDRB9SFTOEeOgzEFFxVi4EsbW7FenFj
	 BEnkmn+Hri+SdsvOM6NsNUPiIr/kbQgLBk0bMf8dyVyraKMc/y+1bR9UbehTCF8B9LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912100;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xd7t1ZeaQuVKX/XztAXpsHBouEDIC31faUQon4gcvqE=;
	b=2Hv7FpbF39RjSA/lbS82x10hkBxLEViRl5/eXdblI1CR/kSBbSzB0VJ6tDy0HvVLW+dv
	 Jd/cz/456fGIGhks0VPKq/L7s6KpcHIrExtMEMrjmFk5/Kngp59TdRoNM0xCr3Te0GflG
	 6mGcW7bDNhRDkoILc5fTl+cYVCLtq/8EdaXLLG8+T2seh/a5kx9sHUF0YxBRwGN1dttOT
	 hxL3UUaWVBN0yTBHSMKSk4N1qgraRuJyDpNzqW2eTSYGkjNYwH+GT85CD1nfQVFm8GIYj
	 0nEQIUCTBrmh1uB4M+G4gbTgYWWeaIuBUeR9TvYD4dahgTp0CtyiOvcz5tfCmrM9Tbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tcQ0s91H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3919D606A32D;
	Thu, 10 Dec 2026 14:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tcQ0s91H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C8161F0092B;
	Thu, 10 Dec 2026 14:14:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912100;
	bh=xd7t1ZeaQuVKX/XztAXpsHBouEDIC31faUQon4gcvqE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tcQ0s91Hx2QnfdNiygQj9IQdrApHIZq2TP4Nwot0odN5Im97QTMMghCG182gMEMsQ
	 /ZCJxBqtV1HmEKpZEr+86YNP2KNB5wxVJ2+RMsCqx1vJmKG+i6hPC+8UK0ZImsqh9s
	 +bBGP+9nvzHfkAley9cyHkrSgUjUoo2sPrYDhgtU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 195/588] pinctrl: meson: meson8: fix I2S pin group names
Date: Thu, 10 Dec 2026 14:34:27 +0100
Message-ID: <20261210134037.133730404@linuxfoundation.org>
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

From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>

[ Upstream commit 0f85a905e756d149e65a7f0de821334145321ad5 ]

The I2S pin groups are registered without the _pins suffix, but the
i2s_groups array still references them with the _pins suffix.
Update the group names so that the I2S pin groups can be referenced.

Fixes: 64f6d07ba74c ("pinctrl: meson: meson8: add support for the I2S and SPDIF pins")
Signed-off-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/meson/pinctrl-meson8.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/meson/pinctrl-meson8.c b/drivers/pinctrl/meson/pinctrl-meson8.c
index 3da7f3799c3f6..1f58752637a33 100644
--- a/drivers/pinctrl/meson/pinctrl-meson8.c
+++ b/drivers/pinctrl/meson/pinctrl-meson8.c
@@ -923,9 +923,9 @@ static const char * const i2c_b_groups[] = {
 };
 
 static const char * const i2s_groups[] = {
-	"i2s_out_ch45", "i2s_out_ch23_pins", "i2s_out_ch01_pins",
-	"i2s_in_ch01_pins", "i2s_lr_clk_in_pins", "i2s_ao_clk_in_pins",
-	"i2s_am_clk_pins", "i2s_out_ch78_pins"
+	"i2s_out_ch45", "i2s_out_ch23", "i2s_out_ch01",
+	"i2s_in_ch01", "i2s_lr_clk_in", "i2s_ao_clk_in",
+	"i2s_am_clk", "i2s_out_ch78"
 };
 
 static const char * const sd_c_groups[] = {
-- 
2.53.0



