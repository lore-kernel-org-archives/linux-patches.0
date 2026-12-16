Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433690;
	b=OuFeDBpDAa4wltI06/tJ+ub6m+nD1muCNqNWws/8i/UF/v0ydWqAja6k/y1i2wskRuU9
	 PLSO+kcXsZB3FYWFXJJJsu4vPHJW2Wcz2Spga+JbyQuoUXRspgtF0QsoYXkqHDbdoNAYh
	 iPxkpLna6BGbZ1+oK0ydmGC13OJvradUPd9PEiplO2r6+piyv2IUt9DQ+97EceauPnDMS
	 O74fzkGMUyznAogjOxc1PuWhJIO/9CaIggkRigA5vR8GZ6DvHoETpGZKbQmAWknl7OGvv
	 +sgVwsBTY05PKExc7/QNw8KHLWWW0gTB+CCPRv34t4+TET+IeoSWW2MQ276QpW2OqUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433690;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+lW8X7T6OXopBVi4RUzBwEViM1BzSKoWO6bwX7SadJM=;
	b=stj4kfiNcoOsJU89UDbjSRMB6+KCXT6nEh+A/SO4PyAMajocC2kd+/fVAD2BMDB2HeXm
	 jvQ7q1GKtbmCbypCLZJSmRdF9fwIHPiub7NJLOZpRachgzlhi/eFUtSxaGDsrwB8IedMZ
	 WBaEf15Sk2iHE8GP75A/YWGABaLfMAONvKkAibm3HDW6Vm7ddZY45jMVGY2gsFF8wo+0P
	 xtGlnondfAz93Lhf725OHh2dyyGzziCceMg+RUBR0vjJKvTpuuvlbyqVrhcnUZfhwhlIu
	 rvzS7Wl2WPJWzarDfy6wcDw3BdkjpwoetfnpHC482ZRWAYGkC6Gn8ZRI+ux+KqGWBoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="D/me6E7K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 623CC606A321;
	Wed, 16 Dec 2026 15:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D/me6E7K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 690AF1F00936;
	Wed, 16 Dec 2026 15:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433690;
	bh=+lW8X7T6OXopBVi4RUzBwEViM1BzSKoWO6bwX7SadJM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D/me6E7KCZezOL6K8xOUUFhBKoJSgcm5cGOsQ07YrZjx9BcKOPXo6X1k+GULPoE5M
	 1C/Pmc4EOcWTVdOXkGGy+8plBdabVEQ5/x4+592YbBZxtP9eGXIFUbRmOt9/UaJmlT
	 pg9W3M3s7h40M6XVUxabRBKcgu0j+s+myCZ5eMNU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0295/1124] net: stmmac: re-base EST after PTP settime64
Date: Wed, 16 Dec 2026 15:40:36 +0100
Message-ID: <20261216145349.831208041@linuxfoundation.org>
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

From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

[ Upstream commit 4cad287cb13c1fc32e4afa590e4148fa288d5741 ]

stmmac_set_time() initializes the PTP clock through
stmmac_init_systime() (TSINIT) while holding only ptp_lock.  It neither
takes est_lock nor disables and re-bases EST around the step, unlike
stmmac_adjust_time(), which performs TSUPDT through
stmmac_adjust_systime() under est_lock.

Both operations change the PHC system time, so both invalidate the
absolute EST base time.  With settime64, a concurrent
tc_taprio_configure() can read the pre-step clock through gettimex64()
and program EST with a base time that is already stale once TSINIT
lands.  Separately, a taprio offload installed before the clock_settime()
is never re-based and keeps running with its old base time until taprio
is reconfigured.

Take est_lock for the whole disable/step/reprogram sequence, as
stmmac_adjust_time() does: disable EST before initializing the clock and
call __stmmac_setup_est() afterwards so the base time is recomputed from
the reserved taprio base time and the new clock.

This keeps the established est_lock -> ptp_lock ordering:
stmmac_init_systime() only uses readl_poll_timeout_atomic() under
ptp_lock, and __stmmac_setup_est() takes ptp_lock through gettimex64().

Fixes: b60189e0392f ("net: stmmac: Integrate EST with TAPRIO scheduler API")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Link: https://patch.msgid.link/20261111-stmmac_set_time-est_lock-v1-1-da1554f233e6@oss.qualcomm.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
index 31a66e855d6b1..6370bdc6c58b5 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
@@ -129,10 +129,19 @@ static int stmmac_set_time(struct ptp_clock_info *ptp,
 	    container_of(ptp, struct stmmac_priv, ptp_clock_ops);
 	unsigned long flags;
 
+	mutex_lock(&priv->est_lock);
+	if (priv->est && priv->est->enable)
+		stmmac_est_configure(priv, priv, priv->est,
+				     priv->plat->clk_ptp_rate, false);
+
 	write_lock_irqsave(&priv->ptp_lock, flags);
 	stmmac_init_systime(priv, priv->ptpaddr, ts->tv_sec, ts->tv_nsec);
 	write_unlock_irqrestore(&priv->ptp_lock, flags);
 
+	if (priv->est && priv->est->enable)
+		__stmmac_setup_est(priv);
+	mutex_unlock(&priv->est_lock);
+
 	return 0;
 }
 
-- 
2.53.0



