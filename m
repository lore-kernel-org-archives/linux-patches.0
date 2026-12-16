Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434938;
	b=QUKBV2tlZjx7xiD6W1w08yyJpiYTE5s2FIr7rh/Vf+6LLIEYUMBqbRtHKpRwKlXxgnBn
	 Agjx8d2oKqCWIIlnK3WPZbl5/sagdS/a+k+WODj6EYWWnSxnTORiasgXeI4cUvV95R9by
	 H075vjI2bJz4ruG+cLnCoedVrPL8PyKbUq3xNjsLfsRKpmrw3zKU3PnFxfCnJT9X/Lt06
	 zY1/F+B4rcFjTzVchktmRUvKbb6ZGJ/bzAQ2lj40gxHbTJjav3OOcEnztKhY7+QHeMLQ8
	 26fK/QvTyrHZ69AYmQ9FDIvxQHqGXlQ5jxN5xFGqO3hhx5q+6nUaE225hnO09eHNSJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434938;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fITvjCRsgZU35UmgKVh6yIHQ1ZNlnKp7dDcWqzQpinw=;
	b=ANKuoMLY8oqkKvxdHm6ElAK/KyioI17WQ7YEPxNI7t0F492ximdgBBh915N3FQIfXiCK
	 LBhhBCVOIjTlchvolCtRiS7XPBzD4lZwXaMLfmuHRucNFkIN7IieWZYOBYjvNA1un1KXg
	 gcK7wTJQdJnsE1kZoYagAfDyJvQvlhBiv+c+/nZFIO3xzdVJvMUbhDfYOcmED176GLuk1
	 QPWIq2eH6nKFgXdSDrlhKPJn7MbibaGWVYFvAQ3Tq4Hm7yCE4F2ApRRgeAB1qDX43+r2x
	 5sSSXmLQNEFlxqXWnHCJEkIKoOajTb/dxXB8vqmDx6m0JEErSTCA241Axp3zi4MBWZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iFcLkNMl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B24606A31D;
	Wed, 16 Dec 2026 15:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iFcLkNMl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E32BE1F00936;
	Wed, 16 Dec 2026 15:28:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434938;
	bh=fITvjCRsgZU35UmgKVh6yIHQ1ZNlnKp7dDcWqzQpinw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iFcLkNMlhVAN3jEzEBLw/S/rLGaP+irADW3mwp10/eHBIj1XnEZHfaJqGD7KciDlE
	 rEVbJsP47WbzHI8UOhcRUXk8/o+34+9SF3NS52KGsDkfjwJORtr+YVCE+YKbMV0HLx
	 2Hhjk6JauMG4yIp8HwXVn0hprQ/boWxCZa4PF6yU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Felix K." <fk@mutemail.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 7.3 0521/1124] wifi: ath9k_htc: fix beacon slot selection once TSF exceeds 2^42 us
Date: Wed, 16 Dec 2026 15:44:22 +0100
Message-ID: <20261216145355.532978528@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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


