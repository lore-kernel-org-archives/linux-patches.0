Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440694;
	b=mIHQWlYh0IbWQDSUWrLvc6/xeT4K4yZybw+RI8oBa0Uqk92fYF6JMn8WnaNOBTNzeJFC
	 SDiockEhGdhOdcaE/WQ/Vmba06xM87yeik1cx3uD2RgeY2TU/KFuPXs+PDwEGlTgkXQ/M
	 IQEXRNK4rbYTM2IAJlmks8N5LAqE50DUhc0dXpA28x8ZkOATA/AYANEzTUxoZA3N9TAOb
	 +0gf3d0vxCpGkACQIzBznMKI4Y/NhOLAAjNrhZObX+QDqwzz7THg228g2cnnbS8/gFmhb
	 rNhRQsS0QBZo2h3tkYGViNLhOw5Mp0THfnWSwhKnsk/SGyZeS12HZcueJxEs2VURd/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440694;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A0tHQOPNch8rpRyIKvUXo8dskdPihQniyvaiA/aLIs0=;
	b=EjfRKfYYDbgKMN8RZgAy3w2WHjaXyU8yeCVmOngdNENK4qCa8AcrtCdAv1AvF9pcklxc
	 GIUfpeybMXJYYR8cwrNm1WUkR3If+juockJCiJ9c5KALB+t8U5MkEN7/E6RHfmeHU/caN
	 vKQ0Hg26Gk7RuZYvv7JTqKxllPJlHbKThN3BWId4ga7pXEcVB2Qtv8pnWJQlO7bsHApr2
	 kJTHaSQ88wl+tcmyLId6TsIoBLsjzz0Y9rrFHHV+g0XmdsNIAhRdTAk4IpJioWfqm+u/K
	 IdyI++d6ix1TemrYTbhf5Ka8nfnmyq/RsF17UaWUiQ3LC7v4Z2rXI0UCAuZuU/Q7hug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HYVtBhXe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 067CD606A31D;
	Wed, 16 Dec 2026 17:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HYVtBhXe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B1C41F01562;
	Wed, 16 Dec 2026 17:04:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440693;
	bh=A0tHQOPNch8rpRyIKvUXo8dskdPihQniyvaiA/aLIs0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HYVtBhXe9pwV1Omabau+MLCPArve7dU1iAilmRVNpMHa8sHBTzeu/mnsqk0roThIk
	 vofVebkX2IvEV9EN8xItQu/8SXNJBWQr3bXd43ji8034Li1tD6BOFAYdiCR3nvCevi
	 b33uXCqo5LdySQW+84APRZQFqbaT1Huez6F3XbZI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Clark <jjc@jclark.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 159/747] net: stmmac: xgmac: fix disabling flexible PPS output
Date: Wed, 16 Dec 2026 15:43:49 +0100
Message-ID: <20261216145309.973213379@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index 93186c354cde0..51973d4dd52a7 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -1251,6 +1251,7 @@ static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
 
 	if (!enable) {
 		val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
+		val |= XGMAC_PPSENx(index);
 		writel(val, ioaddr + XGMAC_PPS_CONTROL);
 		return 0;
 	}
-- 
2.53.0



