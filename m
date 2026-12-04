Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382040;
	b=eZuu6iMjSFDkuMFhNj4KTU5YPFy5KKEMksFvLl916KUBR7phUDxfPS6O1bXYrKTr2WnP
	 vf7w1CE7nQq2oLq2fejiyUVy1nbG6oX/ev0r9wiDahDY63+aGx20cI0ZknlJK6zAzSTKt
	 FNR2tY7sb4lEEwAP3nitddEIEZs3laq0vNXkTderDkFI9aFKPNbSdHYGrqKLRTIVLJiMX
	 E2PdKJHD9ciqP6PDdbXdBSK4dEYzO2nwDSnJL3vUXxVcE1K8LjnBrwKsGRvVjut9d2Hgi
	 cFOfK1rakuzHl+IFUCkIquH24DqjWRZm6+hnEtn6FPBqpxHw0nC/tJLiLUlp2WMnjAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382040;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aCjQRcG0F9zbc8xjFIhnvjJXwBr4xbIv3RhvRTRcexk=;
	b=Y/2m4a7/gEK03cDtiWEEsletKVAzvtX1kiYnypbHORpolnUD5KiFUG/6eYmYZWNQmGLg
	 +EbiigKTCyXcNkid45lzEXnZpqyc/AuU1GxCWM9sQDTdDmkJGI+VYK1tP3JrLoCbXq9hr
	 XnTQLG2jpuijO2jjo2qOZ4hXDj6kZuR1G1LU3j1fXxJdTQNfdflVSO/IQk9yX17WobxUD
	 oa24sIbpwRetOfE2Kop5ihqUi/m2tzDznz2PcMjeaPdv1dkHVflJxRuEQiTNmhALzrAjE
	 GYtdBL/pN+abKuWKZaGnH+kh3YddR/ouTMU4uEDeXSYh4KUnWZYH3B2MHJ0EpJgbBwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U3ZGr6RN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C6C606A336;
	Fri,  4 Dec 2026 11:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U3ZGr6RN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9BCB1F000C2;
	Fri,  4 Dec 2026 11:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382040;
	bh=aCjQRcG0F9zbc8xjFIhnvjJXwBr4xbIv3RhvRTRcexk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U3ZGr6RN0TAEUW/2MeUqEuJOF/ukReK4rS3UqSK08yT9H37yF6SG+kjDpb0uAPe7c
	 tQCzEy9UfZTSv+yPCJmoG4DcAWh9mlGBPJBU7nb/Md7VWXyzHYHdNG3V/3aOVslP7l
	 vvdnwUKPeOXATkcu+vHa0fm1gUuVFrKDWspgiHXA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 283/703] net: dsa: b53: use the correct override register 2 Gbps bit
Date: Fri,  4 Dec 2026 19:03:02 +0900
Message-ID: <20261204100635.314878312@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
index af66b6b1b2b16..ab27e5d52c88f 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1409,17 +1409,19 @@ static void b53_force_port_config(struct b53_device *dev, int port,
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
@@ -1431,11 +1433,12 @@ static void b53_force_port_config(struct b53_device *dev, int port,
 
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



