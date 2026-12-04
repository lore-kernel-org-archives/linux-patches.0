Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380390;
	b=B2x0fqcLJlE4+PSpzChL16lbKifbIu82YFKblcXwvT3mm9DHGGVl2iUmkZzbNww5cfpR
	 dNm9W8T5YSdzgbXuHQiP1P/YEoHOAsLH9Swp5o6P3hH72xFLAtXMkI+eqxKwMyd3sB8dj
	 2HbkLi/RL2awPXZCwWAPN3eIXrfiqHjjLfyDWUSGKVxg4DN0RvPpdDech3Kg8P3+oW5J8
	 gSci7FBkCfcuzwcQvqRp0z233mF+Tg6MxnnAc/23qNwb6ET1uNapKxcHCA+KhV2Np2mOj
	 FDZhmZP7YmEaALZ1DJhx6lXl18YdFRAnOY+pdPgv7LHCS3vb94gHJOwAvKa5TZ6AQmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380390;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rwM47xObREiIfRnCUz++U9fiEfumP1y5/+wStVlmRBk=;
	b=RX+JgpXxZO6FPTunFsWuoL9bFBGafsj2YpEgC/5wvfzB7UazoFB4L/J5231yaAqadY4/
	 XNreD9gMSEvpckNUxqWhKfQ9aFnOkfieH2GKSB9XwF5saD3xnC4yRFCHX/7c5ca0l4qQv
	 txzlygvBtI0ifvYPlrQMCg3kROUF5hdZVn6i0Ml5aeGKjJeK3FKzdTwIas6QnYugEbytt
	 HApN3aW8ESrptZ/fwgR7oA5MY+J8g29t25OMjR8POuwa7+nZfQZBzOuFRyKpZ/cC7u3R6
	 t+LvpElRjppgaQcYzmqzgGdDyE2K7DXNyaKdGTrENgVhk6PBlM+B11a5oppwGAWp1fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IE2aXFsD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32BA606A322;
	Fri,  4 Dec 2026 10:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IE2aXFsD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB76E1F000C2;
	Fri,  4 Dec 2026 10:33:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380390;
	bh=rwM47xObREiIfRnCUz++U9fiEfumP1y5/+wStVlmRBk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IE2aXFsDCXRVdUT9EpnC9x36JYVZCsDtkI16nAsCJB1syMrBbcbkLruB7Fh75YZRh
	 aRJjPVcnmkBHBNsncJmMiadOH0D7YX1XT0RsG2GBDf8pCuL6uj0AGOCgKaWrY2oPYR
	 bju1j+XjFHrhWXvu25itNMNEqZQPmmc3OdN/TEk8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 251/742] net: dsa: b53: use the correct override register 2 Gbps bit
Date: Fri,  4 Dec 2026 19:01:55 +0900
Message-ID: <20261204100641.728041010@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Florian Fainelli <florian.fainelli@broadcom.com>

[ Upstream commit fd2752aac6c2193507af2e96cfc1406b28cade6f ]

The IMP and per-port GMII override registers swap the override-enable and 2
Gbps speed bits. Using the IMP speed bit on a GMII port clears its override
enable and leaves any previous 2 Gbps selection intact. Select the speed
bit alongside the register and enable bit so lower speeds clear the correct
bit and 2 Gbps sets it.

Fixes: b6a8a5477fe9 ("net: dsa: b53: fix resetting speed and pause on forced link")
Fixes: 41af38324341 ("net: dsa: b53: restore the NSP IMP port 2 Gbps mode")
Reviewed-by: Jonas Gorski <jonas.gorski@gmail.com>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/dsa/b53/b53_common.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index cc42b2a4870ae..0cb1fa6378aff 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1427,17 +1427,19 @@ static void b53_force_port_config(struct b53_device *dev, int port,
 				  int speed, int duplex,
 				  bool tx_pause, bool rx_pause)
 {
-	u8 reg, val, off;
+	u8 reg, val, off, speed2000;
 
 	/* Override the port settings */
 	if (port == dev->imp_port) {
 		off = B53_PORT_OVERRIDE_CTRL;
 		val = PORT_OVERRIDE_EN;
+		speed2000 = PORT_OVERRIDE_SPEED_2000M;
 	} else if (is5325(dev)) {
 		return;
 	} else {
 		off = B53_GMII_PORT_OVERRIDE_CTRL(port);
 		val = GMII_PO_EN;
+		speed2000 = GMII_PO_SPEED_2000M;
 	}
 
 	b53_read8(dev, B53_CTRL_PAGE, off, &reg);
@@ -1449,11 +1451,12 @@ static void b53_force_port_config(struct b53_device *dev, int port,
 
 	reg &= ~(0x3 << GMII_PO_SPEED_S);
 	if (is5301x(dev) || is58xx(dev))
-		reg &= ~PORT_OVERRIDE_SPEED_2000M;
+		reg &= ~speed2000;
 
 	switch (speed) {
 	case 2000:
-		reg |= PORT_OVERRIDE_SPEED_2000M;
+		if (is5301x(dev) || is58xx(dev))
+			reg |= speed2000;
 		fallthrough;
 	case SPEED_1000:
 		reg |= PORT_OVERRIDE_SPEED_1000M;
-- 
2.53.0



