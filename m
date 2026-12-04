Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384466;
	b=zgT8Rwo5GgvLxBxFCeqbj1dfFHJ2MGdQvDWD5hRviyqfxagNBdR6nr+tf6Fn7jCex9UP
	 w+KpjnxwtmFV1MtOPFGnfscPXgNO7AVaa75MvvLPIp5wJFAyIrcgFTyCSPAlWH9WQdRNG
	 vAzf1P/fcgyx761XtsrXLPgjOgp3dAnnbr7ndzlljc8X4ZcPWDMhHu0jcGZLnt88e6QpJ
	 9KiEzAFt+9wE3vzLpaNc4c6Zfs3dfHB2J6g8STHZJKhpsk+J6zxcKbw2A3HQsUeIuZfvi
	 /80W9YCf+9vaS5qKPJDjHfXWUX+wesf/aG3Btx8F0SV/epqdhJz8jdvuwrxc8aPSA7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384466;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6wW6+KK7Y5YqBLdwZXaLaX1UbCe0emyRtV4ZZ+I7Gy0=;
	b=GCA7qB9PNTCtlyNxlCXnKiHrYj7EUnvpubVfnnwXZaZiOMGnxM3me5GdJW5/cafJ46kc
	 WFD7XqcDPy9QGhes28zuc74A+JxEiuVwoSKvBEdAfPeuLEJKCTs31LZkeVGAKiveBErtq
	 RX2QJbAobiUtf7X2KazB3mKzX1LcUJ1MurxSc3LO2fjHi/3KMEX9NdIqcPTLAjxa0wD8m
	 tz/Ckr8AkInKHXWLDbw9kUBaKwqzd6GYQRXROReVX7VEqtSzVcFww2XFlQmgJP/OxVPgy
	 Tb8NrdYX2vLtKecxl04datX0Ortf13u1KJU+ZgyAGLLWQwUTH/ujtLduseIs/tgwACw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yk6ypLTR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DDA606A322;
	Fri,  4 Dec 2026 11:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yk6ypLTR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7979F1F000CE;
	Fri,  4 Dec 2026 11:41:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384465;
	bh=6wW6+KK7Y5YqBLdwZXaLaX1UbCe0emyRtV4ZZ+I7Gy0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yk6ypLTRzbdxMP3H1LetPrVepm64ye0Tn5yVln5P9weAHxP5PNmG9xDo+hXzqd8BT
	 YsBf4jr7MD8MTCXeRsS+Z85lI3+W00cV1hDWK4izo9gP1qxqrC4iJNcfsaiKvA0A+/
	 zYUgOSgUR0W5tgVBMCDmj45b67JzkKruWClbQ5fk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0163/1167] net: dsa: b53: Force flow control for BCM5301X CPU port(s)
Date: Fri,  4 Dec 2026 18:53:10 +0900
Message-ID: <20261204100706.325526266@linuxfoundation.org>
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

[ Upstream commit 93a2579ed08c76835514d2a7f6e5bf3a9bc377ef ]

Just like what b53_adjust_link() does, force flow control for the
BCM5301X CPU port(s) by forcing rx_pause and tx_pause in
b53_phylink_mac_link_up(). Preparatory step for getting rid of
b53_adjust_link().

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Reviewed-by: Russell King (Oracle) <rmk+kernel@armlinux.org.uk>
Link: https://lore.kernel.org/r/20240423183339.1368511-5-florian.fainelli@broadcom.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 41af38324341 ("net: dsa: b53: restore the NSP IMP port 2 Gbps mode")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/dsa/b53/b53_common.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 83d73fcd733bc..3d98b1e892c78 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1544,6 +1544,10 @@ void b53_phylink_mac_link_up(struct dsa_switch *ds, int port,
 		return;
 
 	if (mode == MLO_AN_FIXED) {
+		/* Force flow control on BCM5301x's CPU port */
+		if (is5301x(dev) && dsa_is_cpu_port(ds, port))
+			tx_pause = rx_pause = true;
+
 		b53_force_port_config(dev, port, speed, duplex,
 				      tx_pause, rx_pause);
 		b53_force_link(dev, port, true);
-- 
2.53.0



