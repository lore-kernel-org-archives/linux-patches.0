Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439464;
	b=BIivVaANp+CwWSL00bddi8CXsocyXUCwkFsc5ooSg0F9JtL7F7eL3vI5N2qdVf6vqTWP
	 7XuRrb4ZeXTHyhy0pHTV7Hal1YSZ3P4Rv+y0o1E6gtwavbApvGViK0W42KTENnyL9xv0j
	 AmMXu5KtYKixnrgl/jpxUHq5AVvcMXMmfzx1OvCukRg/F3TAOkjoyBI3/ko7IKMwO9nNy
	 Jq6E+6PuX+w9SGN7IhrHD3Pc4m/w5U3Q0Tw8YV6o2C4cjgBVH8vizBfAy/pBzpPVmbZvP
	 4Fb/Io8Ydc+knSoi0ruXOoG4M67vF7wkbbDF1MwL0IiMWWMHCCi4SbUKNovjrGU+3DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439464;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4KWCuX/o5/6oXL6jzAODKGbqMJOQMF/W2oK/sVR1OQ8=;
	b=2z1FaIYAUv4USrv/AiUQmLyIts1LbGsnTMa6+N1iFWcXfwXINNOZA8BlhoAknkEXWPrX
	 93dA+Axkn5iQqSJgM8uAnsPbfKjUFddiN2jBHL8gH18Www/xGqmERbjjhMu6Jz0OOSfDJ
	 HzI9PUqeoq/+yAe+8+C6GaMvYS1GJSWcvRuavt8v5AteCd+t8iJIJLXxVFM3Cf3Ojth0w
	 fKZw0JZtqfbB9CC8fyKFlmTe+8hLB7p3YOS67eXZVmzVU+Ex7ybJISCITJAZpqe/iVEwh
	 1zSrDILDV/Ybye/bw39C/GWiUygNvzssj9joE/l5ZCns1oJR68bd0eWolVGnX72GhtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SVqbwi5x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED9F606A31D;
	Wed, 16 Dec 2026 16:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SVqbwi5x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC4131F00936;
	Wed, 16 Dec 2026 16:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439464;
	bh=4KWCuX/o5/6oXL6jzAODKGbqMJOQMF/W2oK/sVR1OQ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SVqbwi5xkqpdng6C2MH04psLk75F5h51pgtjfupUId3UjIUkNr4c/QYLUe4XzE/zL
	 C63ftiVrMt/zbQtPEx9llbYy2jrZlXawqX6+NnusVHHTcghjciOamrYwjUS/0sh0TS
	 H7175Rfcb/rRppA9PDRafJ1YNumBGkhruxqpC7Bg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Clark <jjc@jclark.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 705/986] net: phy: broadcom: fix two-step P2P timestamping
Date: Wed, 16 Dec 2026 15:49:24 +0100
Message-ID: <20261216145345.802137072@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -814,8 +814,7 @@ static int bcm_ptp_hwtstamp(struct mii_t
 
 	mode = TX_MODE_SEL(PORT, SYNC, REPLACE_TS) |
 	       TX_MODE_SEL(PORT, DELAY_REQ, REPLACE_TS) |
-	       TX_MODE_SEL(PORT, PDELAY_REQ, REPLACE_TS) |
-	       TX_MODE_SEL(PORT, PDELAY_RESP, REPLACE_TS);
+	       TX_MODE_SEL(PORT, PDELAY_REQ, REPLACE_TS);
 
 	bcm_phy_write_exp(priv->phydev, TX_EVENT_MODE, mode);
 


