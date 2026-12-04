Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383591;
	b=BM6X8e3On6xZ0sVVnf7ZcQO0n2MtHU42vPG4c4TraIOfUtTmze8KjDS4CqU9OhTqPRde
	 eKIrXl/lpuPsfH6PP5Y2CmSGwVGyl5zvIqFa5lKoMTgJkRUKEBqLs9BcTIqp+F8ExMVIV
	 sxyvSE14D2wxYi/HzEnV6I4B1c41tdvJq/+eX1HnOMWUB6R5ARKf7QmHn4DXOpbDxWTJf
	 b+A/y5T3xRGGHyaQWZFzpMfBmpNrSOjyzvxowaCnFW7/6T4GxboUgNd8NYTN8kNAhK7R1
	 5DH65peOESVn642YDScMy7FoTDNV4LNcLneZ7MQ/9lgbaILUPUVc8tfORnQoDmOZ2gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383591;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6TZkxuvQ1I7Wi6xy7OmSMb/5gYZ4UUSvlx/4P/mBqlo=;
	b=ZmHMcmFdJdslIVGOZ3p2iRpr7uV/+sGxhNZSr59GPW14ClM5R0lnKIF643Rsu8HDqjq0
	 iSFqS2Kk+1gadXx7eb1U6CRn5HnHZQ8sc/9brEGqVaPTdGy8g7y4n0d7kot122MlHQpV4
	 ilZ+mKYBAC8999jT94Z2muYiOZLPgIKTVnA9fEVUdTAZgFWMetrXosbo5S/Sqw+GPcZjU
	 a+jXBG+AYy2aePyv+6icpFweG1YdhHEKH4UHYZDMSW5o8hh+CSQ0wMf4QStu8D29TF7PW
	 vZi4vHDAAtegerpVxjbiYWLBsXWOfmHTvWMj3PJVOjvk7+3Cu8N4qvIWrCbsEFV+yug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="QwMTQKl/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFCCE606A32F;
	Fri,  4 Dec 2026 11:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QwMTQKl/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A6C51F000CE;
	Fri,  4 Dec 2026 11:26:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383591;
	bh=6TZkxuvQ1I7Wi6xy7OmSMb/5gYZ4UUSvlx/4P/mBqlo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QwMTQKl/nMpcspPz+AQekcgGvPjOR4YeYHbs0ypiuMskchJF6TfLIO+6NUUZN3C6z
	 +XVdxeE/vcSyJON+DKAY4esKSzme4IgKOvBP3KWnx1+ziW+xtWy3zVpw3bcPtYXtB+
	 RpkuFSqbo7EhSLcoOFQKfRjIr3pjIw0h8iX/+nNE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Imre Kaloz <kaloz@kernel.org>,
	Elad Nachman <enachman@marvell.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 227/555] net: marvell: prestera: disable port before changing its MAC mode
Date: Fri,  4 Dec 2026 19:04:30 +0900
Message-ID: <20261204100617.747903241@linuxfoundation.org>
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

From: Imre Kaloz <kaloz@kernel.org>

[ Upstream commit fdb6fcabdbb8247f1647d54fb1b9dc3575d7fcc8 ]

prestera_pcs_config() writes a new mode, speed or inband setting to an
enabled port. The firmware can then report link down until the port is
disabled and enabled again.

Disable the port before such a write. 2500BASE-X and SGMII share one MAC
mode, so SGMII sets its own speed and the speed is compared as well.
Exercising this needs a link partner, so no in-tree test covers it.

Before this patch, the SFP+ ports (S-RJ01 module in sfp-52) on
a Delta TN48M (98DX3265) with firmware 4.1.0 come up in 21 of 30
attempts. 30 out of 30 with the patch.

Fixes: 52323ef75414 ("net: marvell: prestera: add phylink support")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
Reviewed-by: Elad Nachman <enachman@marvell.com>
Link: https://patch.msgid.link/20261115230812.29644-1-kaloz@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../ethernet/marvell/prestera/prestera_main.c   | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/marvell/prestera/prestera_main.c b/drivers/net/ethernet/marvell/prestera/prestera_main.c
index ebd42fc263fce..f81e5343eb559 100644
--- a/drivers/net/ethernet/marvell/prestera/prestera_main.c
+++ b/drivers/net/ethernet/marvell/prestera/prestera_main.c
@@ -306,13 +306,14 @@ static int prestera_pcs_config(struct phylink_pcs *pcs, unsigned int neg_mode,
 			       bool permit_pause_to_mac)
 {
 	struct prestera_port *port = prestera_pcs_to_port(pcs);
-	struct prestera_port_mac_config cfg_mac;
+	struct prestera_port_mac_config cfg_mac, old;
 	int err;
 
 	err = prestera_port_cfg_mac_read(port, &cfg_mac);
 	if (err)
 		return err;
 
+	old = cfg_mac;
 	cfg_mac.admin = true;
 	cfg_mac.fec = PRESTERA_PORT_FEC_OFF;
 	cfg_mac.inband = neg_mode == PHYLINK_PCS_NEG_INBAND_ENABLED;
@@ -328,6 +329,7 @@ static int prestera_pcs_config(struct phylink_pcs *pcs, unsigned int neg_mode,
 		cfg_mac.mode = PRESTERA_MAC_MODE_SGMII;
 		break;
 	case PHY_INTERFACE_MODE_SGMII:
+		cfg_mac.speed = SPEED_1000;
 		cfg_mac.mode = PRESTERA_MAC_MODE_SGMII;
 		break;
 	case PHY_INTERFACE_MODE_1000BASEX:
@@ -338,6 +340,19 @@ static int prestera_pcs_config(struct phylink_pcs *pcs, unsigned int neg_mode,
 		break;
 	}
 
+	/* Firmware may not report link up after the mode, speed or inband
+	 * setting of an enabled port changes until the port is disabled and
+	 * re-enabled.
+	 */
+	if (old.admin && (old.mode != cfg_mac.mode ||
+			  old.speed != cfg_mac.speed ||
+			  old.inband != cfg_mac.inband)) {
+		old.admin = false;
+		err = prestera_port_cfg_mac_write(port, &old);
+		if (err)
+			return err;
+	}
+
 	err = prestera_port_cfg_mac_write(port, &cfg_mac);
 	if (err)
 		return err;
-- 
2.53.0



