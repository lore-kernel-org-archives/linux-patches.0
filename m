Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435826;
	b=yvVhDMsfMUtSrzwKxP0J9ZEBk8w7/IzKf+eLP3ZJIFHbLW+2Od7RbzMVkRlGHnB1PsFv
	 1TYmUHzMCJc6RDjlQgKSSwA0uMEkK/xmq1kM6ph3EFSmRhxMjS1GK/kW4MBL/ZQn2SbdT
	 W/BP/fqnELlP/QWg1r3+sAzcVuXU4fH5fiGF0igv5zdmPp5RJ4mLlPpBFuaiIUqW1g1sp
	 BOpoRElVpPvyvtV8fDiyaebeoCGdCgP6hXE7RQfwXWIDRABDz59ZXsJ2XZpChnlAfZ/B0
	 fG5EHTF3paufaPvy3yFJgVDZiuzwiBUDEW6Ho9mRNXpNkL/Wemt6zG7Ylg3FEbVmUew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435826;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MfJtBJMlr3ryDkrs5/LR+a3tq/DpN73RiT/auEJ84gU=;
	b=THuIJZkSsgvkkLwkrAB488pAZPX82Q9xzPn3hairl1ZwKrWk3p1C+DphvHyFHQY4+nTC
	 VZfr0WAzofK+ukWxg4brPU5KH5B1wZEu94x3sktjj5njAnvEkhA4d9X4koJjy99eYN9CF
	 07q32UkQzCLugOKR6tRm6T29tGgNOEHDAyDpIz+TjyjbnDM3HR1UBKC6YzbOI1eOneSqZ
	 i/PRi1R15kNs4NFtW52bQuSmLo2XT1UFVX4rduGOkkBr6wmsQfQj8rH8ECoQTdqm9X2QW
	 XJOZOab6BSuQsPtwQARJ+1onvmaQ+fncVHmH12hLUzvnrtrEy8Qgye3cTlE1JWTlGXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=frDBALqA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13DEA606A31D;
	Wed, 16 Dec 2026 15:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=frDBALqA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65B661F01569;
	Wed, 16 Dec 2026 15:43:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435825;
	bh=MfJtBJMlr3ryDkrs5/LR+a3tq/DpN73RiT/auEJ84gU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=frDBALqA/YQvKqJpIgyGboCMC7x0FIUgVHPu6scdkDp2vQm3qwM5bXHbTXyysSzlE
	 bL1236Z+UUWF4z0ZlAUTTYAtwffgR5XZ88XVMjtZIXlZ18ii/JD1ed4imju+C9f+4A
	 9aJ2f5kdmm3fbOjhxIQVCqCr7QqO/lW+afU1jVl8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Clark <jjc@jclark.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 0837/1124] net: phy: broadcom: fix two-step P2P timestamping
Date: Wed, 16 Dec 2026 15:49:38 +0100
Message-ID: <20261216145403.800214261@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: James Clark <jjc@jclark.com>

commit b784a6d4d4afd6c10e00aaa35dd469921faec2f8 upstream.

On a Raspberry Pi CM4 and CM5, with two-step P2P, the BCM54210PE PHY
sends an incorrect Pdelay_Resp: its requestReceiptTimestamp is the time
the Pdelay_Resp was sent, not the time the Pdelay_Req was received.
This is because the driver puts every PTP event message in TX mode 3,
in which the PHY writes the TX timestamp into the message. The peer
then measures a path delay that is tens of microseconds too large.

Use mode 0 for Pdelay_Resp, in which the PHY leaves the message
unchanged and still captures the TX timestamp.

With this patch, on the CM4, the path delay measured with P2P is the
same as with E2E.

Fixes: 39db6be781cd ("net: phy: broadcom: Add PTP support for some Broadcom PHYs.")
Cc: stable@vger.kernel.org
Signed-off-by: James Clark <jjc@jclark.com>
Tested-by: Nicolai Buchwitz <nb@tipi-net.de> # CM4, CM5
Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Link: https://patch.msgid.link/5cefa3ba7e356bd2d3fa05cef28e875f4fa6266b.1795772837.git.jjc@jclark.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/phy/bcm-phy-ptp.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/drivers/net/phy/bcm-phy-ptp.c
+++ b/drivers/net/phy/bcm-phy-ptp.c
@@ -826,8 +826,7 @@ static int bcm_ptp_hwtstamp_set(struct m
 
 	mode = TX_MODE_SEL(PORT, SYNC, REPLACE_TS) |
 	       TX_MODE_SEL(PORT, DELAY_REQ, REPLACE_TS) |
-	       TX_MODE_SEL(PORT, PDELAY_REQ, REPLACE_TS) |
-	       TX_MODE_SEL(PORT, PDELAY_RESP, REPLACE_TS);
+	       TX_MODE_SEL(PORT, PDELAY_REQ, REPLACE_TS);
 
 	bcm_phy_write_exp(priv->phydev, TX_EVENT_MODE, mode);
 


