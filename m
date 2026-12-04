Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383566;
	b=QRMUXPxGK3Q8GP92qlPA6AJm12ktfIcxwV5P3IaB9d0yGAYV/ny3N4eNLnEwmFRVcgBz
	 Sl4vtviH57Y/cO18bQSCehF/GqXVCSaEK5JRId5X/q0h2udJdr2rd+3aSEtbOFJRA8c1Y
	 G59KDyemzyh7zICvHQU+WK8TQeoOkDEck1aZNpnLY6indWPWoic+PU+JvOGu6g7VI+K99
	 drcbko7cYQrQeMItzC9akKHt8fR7PZ8jGiboD8vUPXLLEldWiDcFoRplHbswve4TY8jz7
	 /CuP+LF+ThpXqKCwuGioZu/WWpftlsKiCR1vaNuLhcGv1p6bhp0A8G0YMWYZz+fz60Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383566;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OzXayNybKI50d/bY83LqYctiNCtYAPiNOjP5xEdhZPo=;
	b=nDhxFVXkSeivclM0aZHGJnd+VLVZQbCFTdDw/KKpnQdA6HRSCylkRp5/yDfZ7mNvebX3
	 9jZsPwxTCEb6kuZLPIUIjZ9zpEvk8nMCEboG6agWCYIxehUt0i1iTdrXS40z5Hn2pw4y/
	 WWWK08gHlRVtC1f8lr+deO2Ep7avjOXAs8sQANBVH9OTSWdoh4S+I462uSxaPZpQgxDOm
	 Y5dwM23yZPw+Z+IMNEYZL9bLA7OvvPKypkmYJE1Zy838UWl71X0BkD1B2Wg8pUrcOZvfL
	 Q5zYz4nX1/zLsP04UvrSPr7Z3Pnp9QdvXp4mfUpxLvLdG1U/g7GUH/zykxTq426db2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ecFMQkf4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5197606A332;
	Fri,  4 Dec 2026 11:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ecFMQkf4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F2E31F000C2;
	Fri,  4 Dec 2026 11:26:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383566;
	bh=OzXayNybKI50d/bY83LqYctiNCtYAPiNOjP5xEdhZPo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ecFMQkf4CKELH/DT0X8er9bfdfsb0nI1lwUKgxVpyCXk4WvasKrEJBuD6FPRrBz7E
	 SKvUq52mWHPctsDN48UtKzb9b2ySObHn/SxU6Zs4INtyfpY1Dg/xI/l0as2u0UOSda
	 Af/HLG+Ys35Rt0qW1mOWUnSHl66Xqvr+TQAP8wmo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 274/555] net: dsa: b53: initialize the jumbo frame size register offset
Date: Fri,  4 Dec 2026 19:05:17 +0900
Message-ID: <20261204100619.587715650@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

[ Upstream commit 5d30a02245c375a9c5e557b1b7476710c4a94a2d ]

The chip data specifies both the jumbo port mask and frame size register
offsets, but b53_switch_init() only copies the former into the device.
Since the device is zero-initialized, b53_set_jumbo() writes the frame
size to offset zero instead of the chip-specific size register at 0x05
or 0x08.

Copy jumbo_size_reg from the chip data along with jumbo_pm_reg so frame
size updates reach the intended register.

Fixes: 967dd82ffc52 ("net: dsa: b53: Add support for Broadcom RoboSwitch")
Reviewed-by: Jonas Gorski <jonas.gorski@gmail.com>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/dsa/b53/b53_common.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 0ad48ef3ecfc9..bc74f617dc835 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -2898,6 +2898,7 @@ static int b53_switch_init(struct b53_device *dev)
 			dev->vta_regs[1] = chip->vta_regs[1];
 			dev->vta_regs[2] = chip->vta_regs[2];
 			dev->jumbo_pm_reg = chip->jumbo_pm_reg;
+			dev->jumbo_size_reg = chip->jumbo_size_reg;
 			dev->imp_port = chip->imp_port;
 			dev->num_vlans = chip->vlans;
 			dev->num_arl_bins = chip->arl_bins;
-- 
2.53.0



