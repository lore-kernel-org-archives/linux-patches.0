Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444958;
	b=mJAQJ5nwuUpivtsGCWVHiYA2RCxudGOhyaPHK0F1GA1DQr9O06yYWtcN+HGR9RCuD903
	 S+znYepTV8VAhrxMoIyRcTkfp8Zn1YB23+xi8wGQVR8CXqh2AtnP6Gbu60fxO0w6jjzwY
	 HWjkXlmLpYXFUFd3kf/mFzu1ZwpE1g+1Sc1NGxTreo3MUj73gDzz/ZiNZIX/F1GqagRJ6
	 DjMWmdeOiPGXl7Wz3F5zaXQm4f84vN1eAueTtRC+w6PkNfkew2Y8O+olpkPpYbAUNKLnR
	 21eRUTdgnsAT100ENFdLIKtpLsDKcyV6QubcxIwHBEIR03rimKofTfyuarQNtYiAMWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444958;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=moWjXeyq+nUrCyoQ8XWO38TbV+rgVhdKJuetbufPBU8=;
	b=KJZkODD/QooYiff0IZyRCV7tnfwQkEfYlbvL7Gehb8DaVZhWUocdWebQM4fp/WPbc3ia
	 T6SD1tc/NFhooBHv6zJqXOO6mPm36FXxbWFZ4310CCADevOnZ9xyNVd760WKxBP1Dx7uw
	 e8D3x/+d22/tDLsdHcBh/WNEIVlRg8yJQEGbGkC9m7zbixoXn1g7LEw28g0DEa/gikxjn
	 FoTAF5bdKUMNIQy7BxkmeFe5aUgPtOVcTxgL6A7FtKvGj4xEq2+ei5850RX1+6Wlmofrh
	 GzPFJnfD4WpYAlYo6gr6cvpcf8kIX5uu74qk1BXu6txbdf07RPL/n6hr4rGBWOBV8cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a0++ZRY4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86245606A326;
	Wed, 16 Dec 2026 18:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a0++ZRY4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB4E21F01562;
	Wed, 16 Dec 2026 18:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444958;
	bh=moWjXeyq+nUrCyoQ8XWO38TbV+rgVhdKJuetbufPBU8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a0++ZRY4X4DnRtNSROpgq2QLOlMr36BWwBO2vBUAj/LIy9DPalwF86pmGZHGqyIpA
	 E4JkdjB1bbopsNXoCc6pvXTIVQZ45kiHXmHukJXlGhi+GczsQ0PtjfmKOB0ulMamV3
	 gNfdLv2Zegy9JRPg/mA5wcWKxjKXswLOspTZRBjo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Felix K." <fk@mutemail.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.1 289/540] wifi: ath9k_htc: fix beacon slot selection once TSF exceeds 2^42 us
Date: Wed, 16 Dec 2026 15:49:06 +0100
Message-ID: <20261216145254.182221383@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Felix K. <fk@mutemail.de>

commit 05497f91c322d00c9cf8f27255090a544223c5fd upstream.

ath9k_htc_choose_bslot() derives the beacon slot from the TSF reported
in the SWBA event as

	tsftu = TSF_TO_TU(tsf >> 32, tsf);
	slot = ((tsftu % intval) * ATH9K_HTC_MAX_BCN_VIF) / intval;

TSF_TO_TU() truncates its result to 32 bits, so tsftu is
(tsf / 1024) mod 2^32 and wraps every 2^42 us (~50.9 days). 2^32 is not
a multiple of the beacon interval (2^32 mod 100 = 96 for the default
of 100 TU), so every wrap shifts the computed position within the
beacon interval by 4 TU. Depending on where in the interval the SWBA
event arrives, the wrong slot is chosen after one or more wraps. The
state only recovers when the TSF is reset.

Compute the offset within the beacon interval from the 64-bit TSF
instead. For TSF values below 2^42 us and an even beacon interval the
result is identical to the old calculation. TSF_TO_TU() in htc.h has no
other user and is removed.

This is the same issue as in ath9k_beacon_choose_slot(), which is fixed
separately. Compile tested only, I do not have ath9k_htc hardware.

Fixes: 832f6a18fc2a ("ath9k_htc: Add beacon slots")
Cc: stable@vger.kernel.org
Signed-off-by: Felix K. <fk@mutemail.de>
Tested-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Acked-by: Toke Høiland-Jørgensen <toke@toke.dk>
Link: https://patch.msgid.link/20261022105656.4175421-1-fk@mutemail.de
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/wireless/ath/ath9k/htc.h            |    2 --
 drivers/net/wireless/ath/ath9k/htc_drv_beacon.c |   10 +++++-----
 2 files changed, 5 insertions(+), 7 deletions(-)

--- a/drivers/net/wireless/ath/ath9k/htc.h
+++ b/drivers/net/wireless/ath/ath9k/htc.h
@@ -39,8 +39,6 @@
 #define ATH_RESTART_CALINTERVAL   1200000 /* 20 minutes */
 
 #define ATH_DEFAULT_BMISS_LIMIT 10
-#define TSF_TO_TU(_h, _l) \
-	((((u32)(_h)) << 22) | (((u32)(_l)) >> 10))
 
 extern struct ieee80211_ops ath9k_htc_ops;
 extern int htc_modparam_nohwcrypt;
--- a/drivers/net/wireless/ath/ath9k/htc_drv_beacon.c
+++ b/drivers/net/wireless/ath/ath9k/htc_drv_beacon.c
@@ -266,20 +266,20 @@ static int ath9k_htc_choose_bslot(struct
 {
 	struct ath_common *common = ath9k_hw_common(priv->ah);
 	u64 tsf;
-	u32 tsftu;
+	u32 offset;
 	u16 intval;
 	int slot;
 
 	intval = priv->cur_beacon_conf.beacon_interval;
 
 	tsf = be64_to_cpu(swba->tsf);
-	tsftu = TSF_TO_TU(tsf >> 32, tsf);
-	slot = ((tsftu % intval) * ATH9K_HTC_MAX_BCN_VIF) / intval;
+	div_u64_rem(tsf, TU_TO_USEC(intval), &offset);
+	slot = (offset * ATH9K_HTC_MAX_BCN_VIF) / TU_TO_USEC(intval);
 	slot = ATH9K_HTC_MAX_BCN_VIF - slot - 1;
 
 	ath_dbg(common, BEACON,
-		"Choose slot: %d, tsf: %llu, tsftu: %u, intval: %u\n",
-		slot, tsf, tsftu, intval);
+		"Choose slot: %d, tsf: %llu, offset: %u, intval: %u\n",
+		slot, tsf, offset, intval);
 
 	return slot;
 }


