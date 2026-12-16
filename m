Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442788;
	b=v3C/J3z44BsOFIUvPX27cOX7orLtJm2WR0j3R7hb7Ehh6NJvGhoFQ64PMixmGpcGywuB
	 IJDeIJ0kXuScI9iwzeE/fsf9JHVLVKVbtMAX+XVOBcau/Bq2DxGTzJnJMfZ/0/eePgHuj
	 As76wgIAZK1xRFQToxIgohE6q/2FhcZL2yJDw8cIv8MAFP8p2o19nTalPfeFHhnPArM7V
	 IXihnGRjDWsxevz9iOBuGFo4+1S3gIag4s/a41Gxn1+Tk/nQIjWYY942lVTGiwoRj4OlG
	 t08bMOn19aMw0n/oQPjcH4VvHylG6YCC76uqnzjskgaNWNI8UxtcR2bZXnYUSOfvmbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442788;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6P9gwrf2bXdX+scvTuvu/WSL9fUKvhY8Lz1xQ5ugtHA=;
	b=5Vb2R8EvAekDPVvw3kBtl0Z2UD0UPT5QfqwVaSDveFSGXKj4HZEZVXKzm5bmC6W/lvGP
	 mPxRd5UXpSxOL5+AvrhRgPhk1nrnt5146mUkUcWGl4AgkZotB+pgJi8462igANc6ASQPt
	 R9W20KHfZKQvbqZzRnyKZbZb2iwILqDk/HR4yJSkFC2/NhRyA0Z1iEWzw4smhlc1Ofrd0
	 dbRRvLlXlpzQNwwdU0TSCLM6LmsTmvqZUY8pnwN2GtSspWIgpBw6Oa18UEK9LXaxQavtv
	 AHQdkiiXycTKUgsVvsdAbNpOVIqZHvR+FTY5V6FxrO/45apZkzynHx1Pg4vYso5cV4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y5A4clrg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2BB6606A31D;
	Wed, 16 Dec 2026 17:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y5A4clrg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51BCA1F00936;
	Wed, 16 Dec 2026 17:39:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442787;
	bh=6P9gwrf2bXdX+scvTuvu/WSL9fUKvhY8Lz1xQ5ugtHA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y5A4clrgRFApnVvM4gclpKffZhR7r9DpaQCxDkJ7RheOzcVXvYKXaMaZs+HLU0TNO
	 LH+C1uVFkqOo+elXMyRODaDBF8s2cfuajehOWkrkn7AHON9mF1kBr5FBF/qY0C5GF/
	 89L/8x+AS/pGLFG60+6qrZgAQedxFNFEPOwrD1vE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Clark <jjc@jclark.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 123/631] net: stmmac: xgmac: fix disabling flexible PPS output
Date: Wed, 16 Dec 2026 15:44:59 +0100
Message-ID: <20261216145257.354354547@linuxfoundation.org>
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
index 3f595702d3fe6..c3a5b356f7e33 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -1252,6 +1252,7 @@ static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
 
 	if (!enable) {
 		val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
+		val |= XGMAC_PPSENx(index);
 		writel(val, ioaddr + XGMAC_PPS_CONTROL);
 		return 0;
 	}
-- 
2.53.0



