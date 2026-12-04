Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386845;
	b=4Af+IvOWgQKalwFHpL88XjXsxIut7nWwz+x+Fu1/A9oSNTQB4au4XBP6N/DYblxgVw8B
	 oey+P9MqS2STPGcI64u5lVT3xIJXQ4iPiCzXtp9E2Qd4h/+Ma08lUXcim5zzXQLJ7hm4b
	 WiqdO1gmeMtd1QBZcKJ+yUGftc3Bv/NW0z8wGDc1JfaFm6043eFc+xGh7j5w/FMhkoCZg
	 AR1DRNPYOVTyIqfFnBt5/Q2GKdmUXCtu3XP48M1taQcLUvVkSZJNpaEOAuV6ioMXgx+6+
	 IdwDSSO8T80uW4rxGF6PinCiq7CGY4EF3D5KCvJqBCtY8abAHoTfnNS4hjCWMOs5DWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386845;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WTlkdk0yasH+Eny1bqMqZbtf0f6c4Avpxo8wAMowhPk=;
	b=OE8Pd3HcFJUerr4icwU9MsseZ2A0I2DqZjnLFbeSP5Jw6wbxOyM30aYNSG3kQfEHpWCM
	 evXnVs621ZEgfgg4bMJYenuolIQx4Db3cxXd3mwR4l4IFUQWisl6o0OLJ/5ajZ1gajkbO
	 xiFO/zC54T2mSamrQAQfYmcegmXFeeiir1+QW2MFp6dfwyVT0lEHNo2PBBwQ1LDKwBfXx
	 g3govE0cVlXZvS8apVKFzw9R9o9I+CQAM2Wfg2RwDlmrYFShaeSpI2GLExGRlExMQVIPH
	 nFTdV0o1HAz6CAeDkPQjscPu3eqj6z5Yw8vQJjqWP1w5XdB1pLW+P/5usWI3qFA1jkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cwa4cjIs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B84606A32C;
	Fri,  4 Dec 2026 12:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cwa4cjIs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCF0E1F00936;
	Fri,  4 Dec 2026 12:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386845;
	bh=WTlkdk0yasH+Eny1bqMqZbtf0f6c4Avpxo8wAMowhPk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cwa4cjIstt4PuBac37H6EnD2Luh9G1z2WkiDZ7YkspneQAaqDKANthdgEmattzjx2
	 lELNdvF1j2gheH+g7kNXL2B4asyFfMdowapxmVFGUdNlkikj0XaW+i34/CnT+hfG5L
	 +bH7dCNfFkHshG4BauXwbOqZj5Ed56uIQKjeGAYw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lingbo Kong <quic_lingbok@quicinc.com>,
	Jeff Johnson <quic_jjohnson@quicinc.com>,
	Kalle Valo <quic_kvalo@quicinc.com>,
	Henry Zhang <henryzhang62@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 1138/1167] wifi: ath11k: modify the calculation of the average signal strength in station mode
Date: Fri,  4 Dec 2026 19:09:25 +0900
Message-ID: <20261204100731.828534146@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
index 2661d2bc8f259..267daf287c317 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -8544,8 +8544,11 @@ static void ath11k_mac_op_sta_statistics(struct ieee80211_hw *hw,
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



