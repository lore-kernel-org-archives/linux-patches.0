Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869352;
	b=1zEepE8nryXCj3/W2JpDuVuij/+O5Iy1ZTY7JiQT6OQauWeIrG3HKm0XhAAiMyWb01Xh
	 VQyvMMCeKBPWKjr5Cl/Bb8NIB/13FnMWEUKUasdkMhmBDAZm/o/ruzvAPFb0k8VXrcgWL
	 Ev6m5o7rS04wxuU4DGk+7NsBNH8HZQgRdaNha+5fi3Q7iKUBrXCGbvh0Hf/b9NRLxz2Zr
	 JCHTmeeprYZYwOAjs7EBw+JSYtrchF6S11ru5MpcItiIQZyoRYtFLNJruM6DhB5MPb843
	 Oqtnyh6/3DlMbyqIrBA77QmWPAdsn3ETWkmsjV5XPNQznKLuaf3alN9QBybP44Sr6BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869352;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h2Tapy2sbgS4bWCzyjQ2QxF2HB7QzZeCFKM4yYa0jL4=;
	b=Tcv1tljWV2nsF5JUHmdZ2A3c6O8MG9Xl8X9lNLVThpzcQodTiwGpPi59rQAxOolSSI19
	 x8s/WxjsR9So4HAQawc20uze9MiCw8XMoVk0HHzzsr1oNRR8+FykbCzCbBFcb2bKwVYrl
	 LMCyiY+TCB+QmLa+II5n43AK9vfJNFbm5BVL8/LONgWYlQuj/xBh/+jLuIPu/35y6yk39
	 QEdvkY9hvLvAwOch7WxzP4d+3JakT07EWgbNOtyLPKkrtWVaAOtKydxEmJm7nNw96f9Su
	 uqPvb27Xuf2M/5rGv4F4ZAMURHcS0gepbaUswAIqCoabMOmxMxe4UW+8abBfm7SDUlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WCNnBqiD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71F6606A31A;
	Mon, 21 Dec 2026 16:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WCNnBqiD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 342401F000D9;
	Mon, 21 Dec 2026 16:09:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869352;
	bh=h2Tapy2sbgS4bWCzyjQ2QxF2HB7QzZeCFKM4yYa0jL4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WCNnBqiD+JxBjlIkk2zUARbah9MmAN+XniVvSuKT5XJPrLgYKKPOYIu5S2uywu8Vo
	 ehjNgEN9Mj8+JbuJ8BsFDab6NML/8QP5GL8k39M9Cgrg1Yl4ntOVJ+ligJvcLLKEci
	 uA6Y1AvLSFW/m1mXn3/uHWGTWxwpKHwqprM3N+O0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 319/359] octeontx2-af: cn20k: fix X2 rule in X4 slot matching all traffic
Date: Mon, 21 Dec 2026 16:53:39 +0100
Message-ID: <20261221155113.440197567@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Ratheesh Kannoth <rkannoth@marvell.com>

[ Upstream commit 888dd019ce958f2257393b3bbfd7080c828db621 ]

In dynamic profile, ntuple slots are X4 but an X2-sized rule is written
into them with the key type ignored. This was applied to both banks, so
bank 1 (KW4-KW7, all wildcard) could match on its own and steer every
RX packet to the rule's action, ignoring channel and VLAN.

Ignore the key type only in bank 0 and keep the X4 key type in
bank 1.

Fixes: 9000cada7aa9 ("octeontx2-af: npc: cn20k: Allocate MCAM entry for flow installation")
Signed-off-by: Ratheesh Kannoth <rkannoth@marvell.com>
Link: https://patch.msgid.link/20261210031941.1808953-1-rkannoth@marvell.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c b/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c
index 2b67671a2bd8e..ff5a5f14c0bf6 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c
@@ -1005,7 +1005,8 @@ static void npc_cn20k_config_kw_x2(struct rvu *rvu, struct npc_mcam *mcam,
 	 * req_kw_type will be x2, and kw_type will be x4.
 	 * So in the case ignore kw bits in mcam.
 	 */
-	if (kw_type == NPC_MCAM_KEY_X4 && req_kw_type == NPC_MCAM_KEY_X2) {
+	if (kw_type == NPC_MCAM_KEY_X4 && req_kw_type == NPC_MCAM_KEY_X2 &&
+	    bank == 0) {
 		kw_type = 0;
 		kw_type_mask = 0;
 	}
-- 
2.53.0



