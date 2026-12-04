Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389530;
	b=puLbSJBpgHYT8ehT+0Ndd2XZeNUFdiqqq+9ESw5YDrxXu9udjaaGMcZ3ZbsvbeTnmizS
	 KCIt2epCiT2y59Be9KYZEKXSs8Yy2C/d9vFlnPo5yirmynquZ4+GFvJx7ylVhUtgCYWD6
	 YJZoPkK3cM9Aj+EJ+eKyVQveQN2KKx6Bz6DX8YJv4FK0lsyP+BFcmKbSnGpyhAe5vZmTn
	 Rw6bfp+9yad06qkJDr+2BcEBbnT/DhhzlvpTVbqxpsRmIf4sKVvxYsluA4gJhwcNhkD+4
	 j9kGQmo8Iq7JFbSe4Q4MF2DnlzbBkkfaTZHrVWwluP46pWOO7dkMnR2Rou4hqF7wCIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389530;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VBc2/xACv6EWAFAPLSN+m1pZGr709tiC+BRXrlb5uUU=;
	b=V/hrAt7lZxVSGUrdSyGc9G79Ziverom+Sfuu4KpT0pMlQiYE4j6Jdk/9F876Gv6Vp/Ng
	 8nyoK3IQfqviv9LU91xUWZb07tq8nkJTHDYWF4jxUndj3nweY2O7ExTO5/d5YfQAKKAWH
	 nP6KkTeP1QaMP/1niqcZ8KxmgjhkUzrGLYSgsgDxfMaqaEaafz3ROOOSfYEJadsu6cDWB
	 IYNha9Vq28qNeyfRdGbT2Ufp9zQ/+Ga5klF7h/PXq6e+ZCYBomGYiFdSEETPGLFgebnvB
	 MbJcqh2nM2etyW+YLEU9Fb0dsi3yVeKqP0MCzITbPpEZnnS9wE+hIcf/NmPUH4MLWlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HzcTLBzW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327BA606A322;
	Fri,  4 Dec 2026 13:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HzcTLBzW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0AB11F000C2;
	Fri,  4 Dec 2026 13:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389530;
	bh=VBc2/xACv6EWAFAPLSN+m1pZGr709tiC+BRXrlb5uUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HzcTLBzWfa6R8hZtN5f6MoZhD2LsYlAuLE8dcI/mvFekq0/cEpJisNLAhtD7fxda8
	 uCnthxSoiOkiRTHd0skGC9cWcShPY5u6zOuDETCUirvJ7RVg6ikRAy7z3vMIK6BwU2
	 F97B1uKAr06ysSTs85Blz8fw3VQefqSXJWlpmcTU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lingbo Kong <quic_lingbok@quicinc.com>,
	Jeff Johnson <quic_jjohnson@quicinc.com>,
	Kalle Valo <quic_kvalo@quicinc.com>,
	Henry Zhang <henryzhang62@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 1028/1059] wifi: ath11k: modify the calculation of the average signal strength in station mode
Date: Fri,  4 Dec 2026 19:09:19 +0900
Message-ID: <20261204100710.600476048@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Lingbo Kong <quic_lingbok@quicinc.com>

commit aadeee47e9d7ae98f7116f63fa63fcceffffc65c upstream.

Currently, the calculation of the average signal strength in station mode
is incorrect.

This is because before calculating the average signal strength, ath11k need
to determine whether the hardware and firmware support db2dbm, if the
hardware and firmware support db2dbm, do not need to add noise floor,
otherwise, need to add noise floor.

Tested-on: WCN6855 hw2.0 PCI WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.23

Signed-off-by: Lingbo Kong <quic_lingbok@quicinc.com>
Acked-by: Jeff Johnson <quic_jjohnson@quicinc.com>
Signed-off-by: Kalle Valo <quic_kvalo@quicinc.com>
Link: https://patch.msgid.link/20240309121129.5379-1-quic_lingbok@quicinc.com
Signed-off-by: Henry Zhang <henryzhang62@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/ath/ath11k/mac.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index b4b977d29edb2..e626435cf584d 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -8201,8 +8201,11 @@ static void ath11k_mac_op_sta_statistics(struct ieee80211_hw *hw,
 		sinfo->filled |= BIT_ULL(NL80211_STA_INFO_SIGNAL);
 	}
 
-	sinfo->signal_avg = ewma_avg_rssi_read(&arsta->avg_rssi) +
-		ATH11K_DEFAULT_NOISE_FLOOR;
+	sinfo->signal_avg = ewma_avg_rssi_read(&arsta->avg_rssi);
+
+	if (!db2dbm)
+		sinfo->signal_avg += ATH11K_DEFAULT_NOISE_FLOOR;
+
 	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_SIGNAL_AVG);
 }
 
-- 
2.53.0



