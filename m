Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379743;
	b=XdaPAwrEM9sKz2/6WmMcnf8g459NrB34qHIOAHO4ht09/d6thO3cIPsLPzOO6cpG6Yg2
	 OrFUf738LPYkXyA7I5C8XdZbH4SndXmAyQUfZz9jG6LcC+exRy8ZKQwAUaoPus8B0oHjn
	 ogWOkVTfDueyTOmy8vbFLQ1mjQ3lJQe7S3UtH2TFZoGWflbBZzsRv3H1iifvvxDt+miR3
	 VrkNRA1y/zLvIPIYcRUPwRGYfC2GpJ72OQ7NMtBkFoWXc3V4qlGjtUpeH+uYxIG4amfnv
	 2eMhFsldqIfB0hnCs7rz2TN1gSl30NsjE/GPEr5ExZwjYwb54t2MWnUqJ3582bQsYSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379743;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GrrL+lVnL8oqilgzfJCWxmVnRICo7lTAZG1K6GR+5Xw=;
	b=fzp4ON7T121SimYhKgO9FW2XiZdrVXsexIZ1wAwSwZEJTTph7vKssV384U4A5K5NmUtS
	 YqHtHYL5Q61HWRXNOS7aDiMKJq06mxJ7f3laR0ubf4/fzwD4njjnHuiO86tivCWHZ4jk+
	 uUhf5CJjcS6b9QORG9f/sIQMCqiScLW2JUyCdhJrZKAqJRBrdhqvH1WCoISKDYuCMDXCl
	 nfSLUfKMUr2e5EPa6gdmUapCRwiGdPIT/cbEIqAy0+qRuoarMFKNTWDFfVW7VxaPJANMH
	 opVJoH6XMr9sEptE+MB0xuwG37Xt7VkSWB69OFa4g5LL1XdPd/vNt65lRaNhQBQw1aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JZy9e0Na;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE550606A322;
	Fri,  4 Dec 2026 10:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JZy9e0Na
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BE931F000C2;
	Fri,  4 Dec 2026 10:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379742;
	bh=GrrL+lVnL8oqilgzfJCWxmVnRICo7lTAZG1K6GR+5Xw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JZy9e0NabTGgP4JvZR7QI4QxDYfqEHBcF3riXkWVQQj67v2xdJKM+j2zLeJ6pUVAH
	 RGo6sYx2xYCwa3e4zZtQzvjIMtVrDQXGZ7rZoDMDed9Rk4fhfjQMRYfBqWfQcx4ph4
	 bfwKf3RHATtXTPc1GgWTfNt1QnZteIFIYo2t5qKc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0043/1167] wifi: ath9k_htc: start ANI when an AP interface begins to beacon
Date: Fri,  4 Dec 2026 18:51:10 +0900
Message-ID: <20261204100703.179487861@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

[ Upstream commit 5c1b202d67a212c87e7389aaa093ce77828fa98f ]

ath9k_htc_vif_reconfig() re-arms ANI after a channel change when an AP
interface beacons. mac80211 configures the channel before it enables
the beacon, so during a normal AP start that never triggers, and the
start from add_interface that the previous patch removed was cancelled
by the same channel configuration: with hostapd, ANI and the periodic
calibration it drives did not run in AP mode until a later channel
change.

Start ANI when the beacon is enabled. The channel and its calibration
data are in place by then, which is the state vif_reconfig() re-arms
it in, and remove_interface() already stops it with the last AP
interface.

Fixes: a236254c35f0 ("ath9k_htc: Add ANI for AP mode")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Acked-by: Toke Høiland-Jørgensen <toke@toke.dk>
Link: https://patch.msgid.link/20261005072209.4101009-3-mehmet.fide@gmail.com
Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/ath/ath9k/htc_drv_main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/htc_drv_main.c b/drivers/net/wireless/ath/ath9k/htc_drv_main.c
index 9a9b5212051af..7fe304c9b5fc9 100644
--- a/drivers/net/wireless/ath/ath9k/htc_drv_main.c
+++ b/drivers/net/wireless/ath/ath9k/htc_drv_main.c
@@ -1552,6 +1552,9 @@ static void ath9k_htc_bss_info_changed(struct ieee80211_hw *hw,
 		ath9k_htc_set_tsfadjust(priv, vif);
 		priv->cur_beacon_conf.enable_beacon = 1;
 		ath9k_htc_beacon_config(priv, vif);
+		if (priv->ah->opmode == NL80211_IFTYPE_AP &&
+		    !test_bit(ATH_OP_ANI_RUN, &common->op_flags))
+			ath9k_htc_start_ani(priv);
 	}
 
 	if ((changed & BSS_CHANGED_BEACON_ENABLED) && !bss_conf->enable_beacon) {
-- 
2.53.0



