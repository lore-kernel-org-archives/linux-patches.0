Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387075;
	b=yEH1JkC5W/4IDiKItW1VB9ZVQvnQP3jFhQg4izIzW7cc+XBp4DD/CbDadZ/h3eZjnliI
	 OEyQyEftXp72jCRuGvCANUTMzw2E7rOyMjEE8o5E4AAzFpKHYF3qyj5y3LeFOkenEdbxa
	 jeAnmlWJwuXE/U8EBEAtoPnudNHeW17nm7bYQ/tlZrHWncE1fRdZMZ2wFhBkrNeGrpnms
	 xW42JV2k4qy9HWa3gR1fc16sGnJu5MXDelPHkb5hEEMjzCwFxdPAyschVdsiZytg3nQqx
	 JEABLaOASopUjW1UWMyPaimvSPqY/KrY183kvE1jYARov+AJF94pN1CRxUwzL3ol/9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387075;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N4geNujPCYatQxohPP2eYJxa2/NDgUxeJkonEnsz4gU=;
	b=h0SYsOZPn0v+ta6t5BqWbhEK/IeqZx+ZGgU2wEIZsEiGcGRoNNDeWxQ60ZsHtFO5/O5z
	 wE/oHzv+veJ6jOxdUk2lP6iOxxoQ5sLTfPNQ9mURlIIbttth047K0NQYC3seAF74wuM44
	 unIcRtVhdwlAq5t26d7MQe1ou54mGRVf93fAjoEEppp+6JP1i565lSg2nAyqMsh47nnyI
	 edUOG+b9nEbb/g6Tebcx2ayq8/6IRZyQN2ekrZuSwhO54fPADZQulybpsuU3RSZgEh+ns
	 KIfpooRxvpVWUnExy4Oq+FXOL3rhgEVgXIUQk3omQj5YbGj8/ysl5v/C4+FJPC8ixzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KOSeQ7WD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2256A606A322;
	Fri,  4 Dec 2026 12:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KOSeQ7WD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937361F000C2;
	Fri,  4 Dec 2026 12:24:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387075;
	bh=N4geNujPCYatQxohPP2eYJxa2/NDgUxeJkonEnsz4gU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KOSeQ7WDJsRzjCon12FhqmV7bSRMl21QuesUZh1WSKBrKusPSjq+34ew0Wy8a6BpT
	 WlrdgSVDLEXEVX95g9mn0x/lHH7kyGSUy3peB63xnj7cMYFmfHeSS34MRdic4OpU8V
	 0NdGVlBs2GxwJlaO6T3DnwrFxHpcW4ckx/XFje3g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0123/1059] net: dsa: b53: Force flow control for BCM5301X CPU port(s)
Date: Fri,  4 Dec 2026 18:54:14 +0900
Message-ID: <20261204100647.408550521@linuxfoundation.org>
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
index 2e40e30d1c612..b7846042ddedd 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1513,6 +1513,10 @@ void b53_phylink_mac_link_up(struct dsa_switch *ds, int port,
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



