Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383571;
	b=R141z6nlEcnq82B9PzXCzPwlAArfCkWvPqXuqwdcWigyhkL65CKy2LD/nl/+PKhGVpir
	 FULFFx4wOTAnlU4HNAcTFgDal6tgVWLYDd9DGSrWDS1kKUzQaNEZS+JUDhdxzNrBhXQJH
	 /7S/oOSCoHBRgdok20I9LM5irz2tAAog2G9CgDHnGYGVEcME74HCxhl+Np5AF2yWndxAf
	 Z/E3hMSrNVG4PUmOIe15yU6zy6c6y3i3Lv7OdJW2V63EY/iFua6rXyC930dpK0VPiLRBP
	 h7HPlPadh9qdVuQPDkLbBxBb+TG5I9tJ7IXQ7vN35o0r8kOxKm0lDTbgFg9KfQKzkuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383571;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=El0BmebppB5NS/JMs6ZK3mPzUDo2wcwhszoBSElrlBw=;
	b=ZWp+5pAF/Is+EgdqSL8ZtBQkODJCeZ3HVBtkxJBHLuHefh8X1Zf5otAl22f1oA/IWD/w
	 J2yvLM1RH5wqCiV1xwjCgWvXqptgou2NomDOgn3734D4HMZzNWqskFpteyIfivE0fgRap
	 mfi0ZT3vkgDNMfVepl38cfPJhOA4r/BPZ2MgK6uU9LABBMiNCcjBU9HSUJSa8Uru4FVsg
	 x32BDAItReTbor7DAsjWdpBsWrYW3IXFs4NsZWBTvd9Y8CLisxIJPjGnJC5aMUg3R+H6z
	 FuhFM9QhdURcQ3g9w3PEnsfcYtuPKBAKJbj4jyWhuNhDZksFzwtYebt0MQmvXM3LmTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="fvI/GNIQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 836E2606A332;
	Fri,  4 Dec 2026 11:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fvI/GNIQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F09171F000CE;
	Fri,  4 Dec 2026 11:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383571;
	bh=El0BmebppB5NS/JMs6ZK3mPzUDo2wcwhszoBSElrlBw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fvI/GNIQvS3Ye8oEbs6oX2zYIGJ2SBpO5/Y739h0SrtdWFbg827vxlha/yKXZWtu9
	 Zky5HkF5kHe1ic409XhnXGBP0b4egFTqCfcPQkjTHs5CTvTQprn9dTbhNd/dLEBtDU
	 lEZH4SDRdm1OyjLC9hAsl++YJF1HAK0CVC++tjaM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 276/555] net: dsa: b53: use the correct override register 2 Gbps bit
Date: Fri,  4 Dec 2026 19:05:19 +0900
Message-ID: <20261204100619.658400995@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index bc74f617dc835..be16e773903a4 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1354,17 +1354,19 @@ static void b53_force_port_config(struct b53_device *dev, int port,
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
@@ -1376,11 +1378,12 @@ static void b53_force_port_config(struct b53_device *dev, int port,
 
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



