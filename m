Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914929;
	b=R5RgGuN5+hRZ6lZ8bWBZEVm1fjds07o9QrQUreaqvt6JZnoJfBG0/k2IxnB2vESKyf6Q
	 0SyFr8V1oX889WPdo/8UsCK5lBgKOfsI2cFjtEBLWZthK24X8qVNLWNowvWo1U7CrnJNI
	 6y/Hx0Csf6sNdrYtbxfyxQQEfWwXf2I6fLPS//NOjakj2i5EV8p7Zd4oh3gCWEFzFboHq
	 VV1ciTZ18DpqY9118X2tWkS3e3h1zfrEUDjCm4dR0N560FPmKIKsERNMlspQ5nhEUmHL1
	 qROAn0plHItEi9gooEz4kGW+NSDAPohSu9RnlK1zKRw9QEDYXI1CrsAjHogDXySFdsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914929;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CN86GeRmxvUgIPNfHGUzPAd8YYWApkRT6nKVJtudQKM=;
	b=W4lClUuTxSefiymgGwaT5g1guA+9+I2RCO6Dx6QA9dX1eeeDoOlcr0VNHmQzH/Oj+zQx
	 7S7/x5+/vYDvyoatPplnhLQDz24RT632b7QtQSRjA1DuEItt+Q1GSg1IeDhnC8eydz5xG
	 1WF2HOi7fITGBA1ES85TUVs0yrQPZM3V+Mj1nLR3Pc2KZ3L/tbwadfevWqgKaQfpTaJVM
	 rUbckABuROw0LglhD7bDioNZ+mFRuR8QJX5YXfO9pCqmA1sFYayVGe1Va/9u52ZmLSN6N
	 zbKYgE/tkItoOQ8IfFP91PX96J5dvR7mdQP0SWPHMiY7vDVanXjCj2+wVJesCw8AGJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1TgbKmA+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 560A7606A32E;
	Thu, 10 Dec 2026 15:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1TgbKmA+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BFF51F0092B;
	Thu, 10 Dec 2026 15:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914928;
	bh=CN86GeRmxvUgIPNfHGUzPAd8YYWApkRT6nKVJtudQKM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1TgbKmA+yZcXMWaLDsiIqtqh1U76i1yibdN0/7f5Clt552HYadIKAfYJ8ZNnVfsB8
	 wW3e5dFKTF6YqmqF8SF8M8mxUj/cDj1GKIh83xsrpBHXq5s2/LwBGsUbe5du7vzM1S
	 r18A3dyQTAiqv+fNPiTR0IKO+4/k19XXPgg0JjOE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 443/592] net: dsa: b53: clear stale state when creating an ARL entry
Date: Thu, 10 Dec 2026 14:38:34 +0100
Message-ID: <20261210134043.490275736@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

[ Upstream commit c6f0992ff6c2c138ffb1b64f406a66d42615770b ]

When an ARL lookup does not find the requested MAC and VID, b53_arl_read()
returns the first free bin index but leaves the entry populated with the
last bin examined. The multicast add path then ORs the requested port into
that unrelated entry's forwarding bitmap, potentially forwarding packets
to ports which are not members of the multicast group.

Clear the entry before creating a new one. Also return without writing
anything when deleting an entry which is not present, instead of writing
back stale bin contents. The return value for that case is unchanged (0).

Fixes: 5d65b64a3d97 ("net: dsa: b53: Add support for MDB")
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/dsa/b53/b53_common.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 18f13b739237d..6e19312c896cb 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1927,9 +1927,13 @@ static int b53_arl_op(struct b53_device *dev, int op, int port,
 			addr, vid);
 		return is_valid ? ret : 0;
 	case -ENOENT:
+		if (!is_valid)
+			return 0;
+
 		/* We could not find a matching MAC, so reset to a new entry */
 		dev_dbg(dev->dev, "{%pM,%.4d} not found, using idx: %d\n",
 			addr, vid, idx);
+		memset(&ent, 0, sizeof(ent));
 		break;
 	default:
 		dev_dbg(dev->dev, "{%pM,%.4d} found, using idx: %d\n",
-- 
2.53.0



