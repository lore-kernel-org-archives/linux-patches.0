Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445453;
	b=n4O/4W5q6QmWXNoYkfcmyvF8WT0asx1ilqyvYLxXmURxFTIOoVhIJcs8x2wt0P+lCEjU
	 6ZzlZj8zg6RsUeVSzRhLwRMpLStFJJAfBVq01pCq3XoE2UHFvTxCyXcb0xU3haRlsKNwd
	 OFF7Bovc6YwU087lon6oHcfNoDxognldcRKN1y8w3aOHbKdKLCmZK5Rd6vkcFQHByIOVf
	 pPLP87tYW1/8gLQuCOMHxeuUEfAdALHFXWyqPwjzBU6MSYBE64hOtCQFNzabVo9/oImzm
	 8rsgJME2P57Dh1tsxUxXp9tIQr8Mln21OMR1GjeXB+g/6KyNTLFkUx8VcklQqgUsxaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445453;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sb6GOiTgVRau8xz9BSO2/7bjSh6TFCCQTez+oTpddgQ=;
	b=41TvhsJ06Y+PzI2P4i0RoW399DAqyTs+5yDzCEbJPRd0Sa8npahxhDeRT8dFBm9YRHLS
	 Rs6gDwTBScgQPo+TWbS5dGOXmEtNUKFMYr5/Gj1mf5zSKdMkJpOWloJZ+qdVWa3dlOu7q
	 SSny9mYkzr0o3bNYQcNwcaNgbVuw9AkYXwmpPWgcjITF4Kilc8yJ79N/CkvLdCi1M8gfv
	 EmSH9EeYh8ntzC4K8rdSUWU5qSMbzWJpVX/agdQmbcSLno0Mh2DSpzsDJQuk8XFGemDTc
	 VNdehTEKB1oN7fWJy8ldEHMXX92o21CVVp8vjDg6XBmVEKFz604e5WfVNgFip5k6OoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xR3fTjJ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B135606A31D;
	Wed, 16 Dec 2026 18:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xR3fTjJ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9F211F00936;
	Wed, 16 Dec 2026 18:24:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445453;
	bh=sb6GOiTgVRau8xz9BSO2/7bjSh6TFCCQTez+oTpddgQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xR3fTjJ43SdvwVnSewyWQxJaZV8srT2e99prZGvLk8KDHxjrtyl/v3FTkFQuduRW1
	 7o0Jj8hwe2mWomm/sdEyIv8128Iw1Cb4NcIpsD8QECSZ3rDuQgn51mKP7+5BuMcwAa
	 gGkNSbPN8OW53tk/Tugdq7y0ytnpC3/ev1JhXWco=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Clark <jjc@jclark.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.1 467/540] net: phy: broadcom: fix two-step P2P timestamping
Date: Wed, 16 Dec 2026 15:52:04 +0100
Message-ID: <20261216145259.168225650@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
 


