Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386417;
	b=ZARGc4NRN4vCHS/iQ+K/aJh7VROV26M0/eWHlVNtlAU+p5s7R6nkmDFP5KMZXb4bkky2
	 s/pa3rS9R9NayllwRLBPt0vA0RzN7gYEgoUY9vgKuw0HvC2+AM+ByO8Q2bzn3yNNO2XJJ
	 ks6IuNORk0gERsN8PJPMpWTv+hAS2iysr9UWg5lunKl6ti0iqzF8cH67leHmdVeDknKBz
	 /9WPIs7SMqUIgBS0Vt73SX1onfonSqLLERvxRBoe2STcE7fL3eDye+Kd8etGpQQMlafBa
	 rNAvuor9XLa96yR5Yzlh7LjuvH3orI4tSpIBTh70G6MN0GcGR4RgdSneWYQZG5zf7fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386417;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZSgjDqMpqZOdRLR/lQrMImEoU3PjOqqbQ+omHm/e5Bc=;
	b=HjlfXVm3CL2COb99/hRE/CAPgJUBtJUWlF5llXyRdRsLHOOwmAziXN6Ylq3PCoA+0+N6
	 F56zvhqhz5CPQXCS6X6z+sL3LwsQQ/muzPpiRSeNHdUtuIIMDXrgL0qbn68xjhL1ZE72q
	 c0+LFxMqI5ePLfGoa03DFVTe4FQuQM0WdKAHNvPJkwFrqZgS/6N/JbpcoChVxBA0fW+gA
	 Gilquqded/uDvZgKl46+1mKYdL1NTVVBrPWYpy9DXr61bzZJ6Out6ckyleLL58M3KnxWI
	 MGXsY/nDw/sZEIhzY8+dEdQSsGqhKSBppOAULgSVTiNSnn3kHc0wh56TX3ielCDnNWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cb3wQonn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14537606A322;
	Fri,  4 Dec 2026 12:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cb3wQonn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80FCF1F000C2;
	Fri,  4 Dec 2026 12:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386416;
	bh=ZSgjDqMpqZOdRLR/lQrMImEoU3PjOqqbQ+omHm/e5Bc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cb3wQonnFgHe2NJpk99WcQFuLqGEULXVKDBMDBW7C+3fHN4ZmArENRbDzRjppSxeq
	 aBRCgeoyJ10kVX1MmuoWqbaQzhM3OhfqSlssLz3WimmGq+8JtbLKpI/8o7//4Vtofm
	 c58J9qT0f79IxHo/45X2yUtfOHSVABgK2MvreMd4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0954/1167] net: dsa: b53: use the correct override register 2 Gbps bit
Date: Fri,  4 Dec 2026 19:06:21 +0900
Message-ID: <20261204100727.039258581@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
index 48d51616e8314..23363bcbf9c60 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1252,17 +1252,19 @@ static void b53_force_port_config(struct b53_device *dev, int port,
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
@@ -1274,11 +1276,12 @@ static void b53_force_port_config(struct b53_device *dev, int port,
 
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



