Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443952;
	b=l9E09p5JSHqiIMa45+q8UwWu5fWANzJ2zRrH7Jzv6bM/ThdsSQTb4nDV6rlwMirfdL77
	 Sd0ry4Zhpxmv8FKYCv+zXZ9PwP6Uk6/zPcBsxiWaF3wrZja8hO9JQgryxKZdU9VTtVyJo
	 KsNcItoVjy2WndRcBSNkPV9YLrGW4DQUyMtMgbjM75WQY+YJOy3yZ26wGqPP2421RkQ2v
	 U/l6t1s02hD6/OICIrBJqscfAJIOGwnXjZFZ5dZ7Ckcn6j3ufdAJ8mzSMaOAY3DPlwHE2
	 31R5K64Axu7FDC0nYfSBb22Yb2lgscdCBJXeGgJEi0kCV+ESSLGHUMlytnuziqpAMOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443952;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qlJUiI+NaVw3o2hmsjZITBHegqoNANduwzmmpiqKrEI=;
	b=iHgUGynQQkDQEf36jZJ0vDg4KBauS34J2VkUdx0sjvf49L2U/H51VPLmCxfiJnV212G6
	 JtloQ7HfopoqssItnA6eQ1cSzqGzJ0Pptl2GMtjR9Apyk+/pHdF+VzwZJH8rvkB42W59d
	 8zAEGLpZfqSop5NR1qph8sXLQKHE1+If1ZyoIwVJPVo+pDkninZYgl78G+9VIP/LTkSJN
	 vRERtM/n8dIEihbGHmNlKFA9LkOHIswNMP3xTgWHcf3ySSGO8IBXdCVIwlTluoJeKWFNK
	 w/bY6xyE7SnmxXOnQmftrkJYpWtg+XkXvpPv+kVUIlIaC+iHufIexc/l+yVrnhoYfuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uWu4YMKt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8162B606A33A;
	Wed, 16 Dec 2026 17:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uWu4YMKt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 834571F00936;
	Wed, 16 Dec 2026 17:59:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443952;
	bh=qlJUiI+NaVw3o2hmsjZITBHegqoNANduwzmmpiqKrEI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uWu4YMKtdjgO9OiQA1z+Fn523/lykVkoDwdxKDlF2HZDKNWdP9ohdUTBqkIYJEpmF
	 HH0H/w+Oj7zs3JS43A/WxiUolpnqNwMntzB7KJwZMcEPamaXJroeNad4Q64vY1Le5r
	 sYIT2PnEAOm0aSxyVAqevxxC09MxtWjozF+Evcxk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Clark <jjc@jclark.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.6 530/631] net: phy: broadcom: fix two-step P2P timestamping
Date: Wed, 16 Dec 2026 15:51:46 +0100
Message-ID: <20261216145308.293412426@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
@@ -818,8 +818,7 @@ static int bcm_ptp_hwtstamp(struct mii_t
 
 	mode = TX_MODE_SEL(PORT, SYNC, REPLACE_TS) |
 	       TX_MODE_SEL(PORT, DELAY_REQ, REPLACE_TS) |
-	       TX_MODE_SEL(PORT, PDELAY_REQ, REPLACE_TS) |
-	       TX_MODE_SEL(PORT, PDELAY_RESP, REPLACE_TS);
+	       TX_MODE_SEL(PORT, PDELAY_REQ, REPLACE_TS);
 
 	bcm_phy_write_exp(priv->phydev, TX_EVENT_MODE, mode);
 


