Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389112;
	b=hS5wlJTBeNw0ywQWZ56+pjMZjPUuA1FjdAOgqf4wi5LdyaVfjPAYC4GC8pbAfdMH9E4O
	 +211Ncm5+qRdouyd6GPZVOxEBWZYK+nzxyWkOu2vw0yb86kO4SqegqngIaQRGCfvglsbK
	 MrhFLjr4RWmFlLH7UOdTsPTCZTrbPhR0Ovw+M4KOUhSfuYsb3QELPAaEFZEUfHbNZCz1s
	 gEvrxbJiOQTlu71TEQR9/k61ZHcSzw2gxXzuStWib0uBGjKcgoc9Q2t9YQ99f1HPRLKOK
	 DDWvAh96LJWEfTJptT5cOQTCwND07fDKP4nQCVKCfAW/QFBkfPl9bRqY4oMgaDUzkJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389112;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aSRnj9IsM/EeZaFFXhYyWIxXx7Gh6+7IQlSiqY6XxKk=;
	b=dXmF62taTDgF3RmxjFj7qx2Tq7cuNqwZHOxrgP5aDX/YIZv7th6cRfsfrfYGow34Jmwy
	 zSAjDqMIwqfddc8cL8YK+ZOYM+cu6fEpECUHPRC/EoFjvHxI6X1QwiH9GKy3V/HJB06fv
	 Yo3G7zlaJZkl6MjI3E6nzOJtLW7WOktJx9uubJ7FcHCsONpMSykOoJLM4xocmjiahL2iS
	 WJl5qLLPj24ykMJNcL8pzFLKUHfkKRjLoJj/YXYdwD+Cr6C8uBJ3OQpcSU7HFFcmUBACZ
	 GHUdIzVDti5B5IsVXtwEx8vPQeyZl4HlaJvAFKZmdqHje3fMZ7Bj+RwvtH2uecIMuFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C2KbGKHD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E0A606A322;
	Fri,  4 Dec 2026 12:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C2KbGKHD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAE1E1F00931;
	Fri,  4 Dec 2026 12:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389112;
	bh=aSRnj9IsM/EeZaFFXhYyWIxXx7Gh6+7IQlSiqY6XxKk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C2KbGKHDFXswX0yEyV+8y5P0j1NXAu63VCUj9Ny4NOvNnPqPGm2pvKmRf45y3Lgwr
	 H90jcGY+Suhe1QWs5JF/7IBCP9Ruo2xCBEUnJcMySpzCFYWj5KNfOVMCAz1Ot9futX
	 CbvxZ2CFsZOn3x9R1ncTjMc/JseMB65KVky1l1uU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0870/1059] net: dsa: b53: use the correct override register 2 Gbps bit
Date: Fri,  4 Dec 2026 19:06:41 +0900
Message-ID: <20261204100706.554204348@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
index 06d01f1de4164..d8a9c02c279e8 100644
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



