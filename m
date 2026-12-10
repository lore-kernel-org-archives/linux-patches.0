Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916096;
	b=FXfJnoodAR9YjozjjbRerpY160ZVb2ZOODewFmn/LxUNqD/ouYrjI3iEKzvURan8S7jX
	 A9tyvD+xvFnv7tE54zTWB016M8g09KfaBpAVZWZVFFXiusdDAvPY8TPehPFwu2MoCrH6b
	 ElxoFUrByEb63WLkVX3k40qDToPxs7y67c9BYXpatIkuGcH0ybBiXN50Heg5P94xVnq8d
	 f9IMPahSoS5oQ+d/KYgWv4ETWStmlxkPcjAwdJXjzOX2gTfUE1MmbdDFTXzLIWWuUmRk2
	 f/hI4U/nmuY2wPt/Uxc+sA7qhItWDvt6n1oOiQi80VCJzaAPAS8ySv2DMoOhtH8EZFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916096;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g1b4wMl1kvuq4ADa8xfLkvm9mV+9YX+8Ojyqo+hmrWc=;
	b=X4RFx34gwK0ViZ8phOeYoF38e4t8UU9Ri7fk8PGwIn+22omXJLMWp64vVFKE96hTFIs2
	 iPgp9uJ5e0EGaJ0j3Ypbdp5a14aQxcDIUrIz3pJGsUJKpAD59mAw6CrDwlxdXAIhOuzsD
	 P9tqLyZaEnFtQBnp8pLLuEk8oS7trkTW7Qe3XW9NkocNctJkYwdqlxAdNue0v4S9M92lj
	 p9FDfkW0/IGJqpoHK08EpkzRLbfI1lkRw8xpcJEJkij/DFshhbljD3hGBQG/Y5g5mrL9P
	 F7e0XtmGRBLoEYHiUuGsDw2MVzAqz6SrsqoW/G1aR+/uefb30vrNZomd+10j+Hebz7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N43DhxKl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DAB3606A31D;
	Thu, 10 Dec 2026 15:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N43DhxKl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46D7E1F00936;
	Thu, 10 Dec 2026 15:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916095;
	bh=g1b4wMl1kvuq4ADa8xfLkvm9mV+9YX+8Ojyqo+hmrWc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N43DhxKl+Db25SbczxYrQIFvChFXpI8aaAh/bkOAZr+KZ3GJbi4JDWrcmyIfrqEgQ
	 VCVZ2PtwDgaIsBuKyjOhnGGNGt85ZXnx51rS8IqR4u4FWxgNn2w5kqX3Ujdqt8xiU7
	 Fi8BhnI2sghvRmDFM0NAipmg4rnpYZT2WUfnp06c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vladimir Petrzhikovskii <vladimir@dfb.sh>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 258/502] wifi: ath12k: dont advertise EHT-MCS15 to firmware unless we support it
Date: Thu, 10 Dec 2026 14:36:46 +0100
Message-ID: <20261210134030.044690621@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

[ Upstream commit 83d689bbe8f90ce39961bcc3a64f2ca2ec184019 ]

ath12k_peer_assoc_h_eht() copies the peer's EHT PHY capabilities into
the WMI peer assoc command as is, including the EHT-MCS15 support bits.
Firmware rate control enables EHT-MCS15 for TX whenever those bits are
set, without checking whether the local PHY supports MCS15.

Currently WCN7850 firmware does not support EHT-MCS15 for TX and does
not advertise it in its own EHT PHY capabilities. When connected to an
AP that advertises MCS15 support, rate control may still select
EHT-MCS15, and every PPDU at that rate is aborted by the PHY before it
goes on the air. TX then stops for minutes while the association stays
up, and frames sit in the queue until the firmware releases them as aged.

Keep only the peer's MCS15 support bits that we also support ourselves
to fix it. Chips that support MCS15 are not affected.

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: 17bbb8aa74fd ("wifi: ath12k: prepare EHT peer assoc parameters")
Reported-by: Vladimir Petrzhikovskii <vladimir@dfb.sh>
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222136
Tested-by: Vladimir Petrzhikovskii <vladimir@dfb.sh>
Signed-off-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
Link: https://patch.msgid.link/20261029-ath12k-mcs15-v1-1-3bcfab101f00@oss.qualcomm.com
Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
[ sashal: Added a lookup for own_eht_cap using ath12k_mac_vif_chan() and ieee80211_get_eht_iftype_cap(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/ath/ath12k/mac.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index fdbb0f4fa679d..7296a91ebc527 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -2145,11 +2145,22 @@ static void ath12k_peer_assoc_h_eht(struct ath12k *ar,
 	const struct ieee80211_eht_mcs_nss_supp_20mhz_only *bw_20;
 	const struct ieee80211_eht_mcs_nss_supp_bw *bw;
 	struct ath12k_vif *arvif = (struct ath12k_vif *)vif->drv_priv;
+	const struct ieee80211_sta_eht_cap *own_eht_cap;
+	struct cfg80211_chan_def def;
 	u32 *rx_mcs, *tx_mcs;
+	u8 mcs15;
 
 	if (!sta->deflink.he_cap.has_he || !eht_cap->has_eht)
 		return;
 
+	if (WARN_ON(ath12k_mac_vif_chan(vif, &def)))
+		return;
+
+	own_eht_cap = ieee80211_get_eht_iftype_cap(&ar->mac.sbands[def.chan->band],
+						   vif->type);
+	if (!own_eht_cap)
+		return;
+
 	arg->eht_flag = true;
 
 	if ((eht_cap->eht_cap_elem.phy_cap_info[5] &
@@ -2163,6 +2174,16 @@ static void ath12k_peer_assoc_h_eht(struct ath12k *ar,
 	memcpy(arg->peer_eht_cap_phy, eht_cap->eht_cap_elem.phy_cap_info,
 	       sizeof(eht_cap->eht_cap_elem.phy_cap_info));
 
+	/*
+	 * Firmware rate control enables EHT-MCS15 based only on the peer's
+	 * MCS15 support bits, so keep only the ones we support ourselves.
+	 */
+	mcs15 = u8_get_bits(eht_cap->eht_cap_elem.phy_cap_info[6] &
+			    own_eht_cap->eht_cap_elem.phy_cap_info[6],
+			    IEEE80211_EHT_PHY_CAP6_MCS15_SUPP_MASK);
+	u8p_replace_bits(&((u8 *)arg->peer_eht_cap_phy)[6], mcs15,
+			 IEEE80211_EHT_PHY_CAP6_MCS15_SUPP_MASK);
+
 	rx_mcs = arg->peer_eht_rx_mcs_set;
 	tx_mcs = arg->peer_eht_tx_mcs_set;
 
-- 
2.53.0



