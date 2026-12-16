Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433209;
	b=nlcESTBZZPGcwjlFdz+QrxGsbC4ZpzDOVb7DI1mhtm4qahtZDU6APS/n5CLCdzMIAjE5
	 U146USxBf4N0TDHdch1lBcfRPkMJzCN1JVohpcbLSdBisRHpt0x07xIhb7TOmH+WiRvGF
	 Op+utaoNdB9naNDoTS+iPzLpyca+sP+ZtMJYqSoBaJFkWqIzVgzf0EE/bN7rV7xJo/zMj
	 A2c5VRwRybLDPvteISyAoqrPjNZAAoEiN0l3xZ9zONWIft85JL9OFZn4CL6tNq+ZLREJj
	 g+Hl7rkUzMgw/VpzNMnB/jUQT2AUe14R9pyZH0/OOXzTSs/hhI71v1S4+tQ3NNrq76w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433209;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=myewpzYQjEzcFuv5gRfKqXsdRCfhS6PytTkRmzPFA5U=;
	b=F/PDF+07I2dwMQeTV3T6IaF6j5VBcs9+Z4orUIstNpnYgA34EfcT1KU/7qetMe9lKtaw
	 6QFQ/4aG4+Q4+jvuAC3im7O2kR8SqLpwoWTqap2fJ6na37rx8Ncq84qL5SmhmwY9AnagM
	 cynjVm0OyL1OfhCFW06dY7mTt1mUQmz5s7p3LeGOz0XDuOlrfD6BrKJXa6RRwODWv1Nyf
	 qPW4qEwpPUR4ATJot9H6jwupwNWM5dT6B1YuT4crrOeC52ou9DUatlLv1i+Xx1E9VAWxX
	 e9l4uJtoqOuDvWpw/L1606cUA33UxxwcCk+cwaO9RvZHco8SHjw7j8lXadk4vquGvtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HiyOQGZ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A91606A33E;
	Wed, 16 Dec 2026 15:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HiyOQGZ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBA461F00936;
	Wed, 16 Dec 2026 15:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433209;
	bh=myewpzYQjEzcFuv5gRfKqXsdRCfhS6PytTkRmzPFA5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HiyOQGZ1DWLi6I7ZErUf+yxrgaBcKjFnEHr3PRHzKIQGe9qDb/AgsiNe3UwjEAAbg
	 y2r8xO5+pS+xDOyFNUQNCz76no2lDbTI0ulnJ7a9tjfhgODj+NlityI4bSHzOXluJe
	 nqGRYg0Si/GhNbRbeYhbSmbe7c1HGqdZ92njVork=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Clark <jjc@jclark.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0124/1124] net: stmmac: xgmac: fix disabling flexible PPS output
Date: Wed, 16 Dec 2026 15:37:45 +0100
Message-ID: <20261216145345.711152116@linuxfoundation.org>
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

[ Upstream commit 5b9348168b132b7880362fa4e1013495ad389665 ]

On a Terasic DE25-Nano (Agilex 5, XGMAC core 3.10), disabling PPS
output 0 with PTP_PEROUT_REQUEST leaves about 15 pulses a second on the
pin instead of stopping it.

In the XGMAC register MAC_PPS_CONTROL, bit PPSEN0 selects what bits 3:0
mean. When PPSEN0 is set, they are PPSCMD0, a command to the flexible
PPS logic. When it is clear, they are PPSCTRL0, the frequency of output
0 in fixed PPS mode. The disable path in dwxgmac2_flex_pps_config()
clears PPSEN0 and then writes the stop command (0x5). The MAC reads
this as PPSCTRL0 = 5, so output 0 switches to fixed mode at that
frequency setting.

Set PPSENx when disabling, as the enable path does. Commit 520cf6002147
("net: stmmac: fix disabling flexible PPS output") made the same fix
for dwmac5 after the XGMAC code was copied from it.

Fix tested on the DE25-Nano.

Fixes: 95eaf3cd0a90 ("net: stmmac: dwxgmac: Add Flexible PPS support")
Signed-off-by: James Clark <jjc@jclark.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Link: https://patch.msgid.link/20261205092716.17734-1-jjc@jclark.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index 9862f9a393565..31e26833eca53 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -1171,6 +1171,7 @@ static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
 
 	if (!enable) {
 		val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
+		val |= XGMAC_PPSENx(index);
 		writel(val, ioaddr + XGMAC_PPS_CONTROL);
 		return 0;
 	}
-- 
2.53.0



