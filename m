Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913386;
	b=qS/nWXdrSBwLNmOHpVFxFOMKUjTHw1kUW133V5zw4x0XAdrLxGGoH7DEjrO//e2rY1jv
	 VEHhqBj7Z/ZEVsaH/4P7k3zWRDsTfsSaj1rDBW95xkS2L3Yb04fZOGhIiwIhUrwgBYjrZ
	 aVXH+eMHeeOwHHI6uGPRWBicXQdH0z/8qSN7DjXaPX9rG3ySKuiRrgww8lzRJBrYu2LvB
	 rgeQd9k4XQvaXm1VHTTnxn3n0ihIMGM7OHzSQTZ9IVOFY73Bj9s5fV9HnRyjrxU2jSDUK
	 cK0QDoYlVyBNLyqz1IOCAGejdkf9E0ixTiVKgWfCoo5EF4EJXcGjk3l88slSJDeexCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913386;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qumCCUrLQjpPy1j7z4lLT/SS5nIbKw/zaM/j77vAhHM=;
	b=oIV5tkjBDwjWRQvGD5Fg5OfKbUPKGnI5CenvtbCtYK/5DglIm9RCw6WNGQ8oQyaKzzau
	 JVCDsE2N0W8ai7ztvxMubfxrbdWuWHA6BWEdvwAEPt++xhEpdAxVnml5VveoZb67mVcFA
	 568zid56tw9q/kDpcF9+n0mHYE2FwGKhCDrf3hS1IVO0Y9+7frLQ29Sra8TwGKVu3Ws/s
	 09PJ9sr9eaVIjmh1EBoXxW2SX9vDQbV4k+wKj7KocOAj3c5cF7wj5MJeasLKnIVwurmzu
	 5LMo4ojPsfN63PwZ/v4Ugovfi+vm1oZMh5sAIIoA37RgVNX/SGR4lcp8iEa3Ym1KuRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BZb2+FaS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDD6606A31A;
	Thu, 10 Dec 2026 14:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BZb2+FaS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 775C41F0092B;
	Thu, 10 Dec 2026 14:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913386;
	bh=qumCCUrLQjpPy1j7z4lLT/SS5nIbKw/zaM/j77vAhHM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BZb2+FaSLPx7kbXHPgUp7snzpemgQpcICgsupNSqx1fg+dlbaKmLyBjpqcgwYBIrb
	 D9227NZSq43+MuL5ENBuVYXA3Mtx9PjFBaWAWHy7QC3M5IcgMcheBIaMPethU1E7GS
	 Lrmf/e/qj/ZAQusResHHAe15TCPFp2zHv4kLaLj0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 439/588] wifi: ath12k: Fix failure to create ath12k_dp_peer on MLO reconnect
Date: Thu, 10 Dec 2026 14:38:31 +0100
Message-ID: <20261210134043.091568509@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>

[ Upstream commit 843a011534b007a609ae25a91581c5c535e78741 ]

In ath12k_mac_op_sta_state(), when transitioning an MLO station from
IEEE80211_STA_NOTEXIST to IEEE80211_STA_NONE, after ath12k_dp_peer_create()
succeeds, on is_sta_assoc_link verification failure, it takes the
'goto exit' path instead of 'goto peer_delete', leaving a stale dp_peer on
the dp_peers_list.

On the next connection attempt, ath12k_dp_peer_create() finds the stale
entry and returns -EEXIST (-17):

    wlP4p1s0: failed to insert STA entry for the AP (error -17)

Fix it by changing 'goto exit' to 'goto free_unassign_link'.

Also, there is another error path in ath12k_mac_op_sta_state() that
jumps to peer_delete after ath12k_mac_assign_link_sta() succeeds, without
undoing the assignment through ath12k_mac_free_unassign_link_sta().
As a result, the link RCU pointer remains assigned and a stale bit is
left in ahsta->links_map, which can trigger the same -EEXIST failure
on subsequent reconnect attempts. Fix this by redirecting that error
path to free_unassign_link instead.

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: 0cd46d1f36ce ("wifi: ath12k: identify assoc link vif in station mode")
Fixes: ee16dcf573d5 ("wifi: ath12k: Define ath12k_dp_peer structure & APIs for create & delete")
Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Reviewed-by: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Link: https://patch.msgid.link/20260915080053.918500-1-miaoqing.pan@oss.qualcomm.com
Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
[ sashal: Dropped the ath12k_dp_peer deletion and rerouted failure cleanup to unassign the link and call ath12k_peer_ml_delete(), since this tree lacks the dp_peer infrastructure. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/ath/ath12k/mac.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index e644922f17cdf..7563ec0ecff31 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7177,7 +7177,7 @@ static int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 				ath12k_hw_warn(ah, "failed to verify assoc link setting with link id %u\n",
 					       link_id);
 				ret = -EINVAL;
-				goto exit;
+				goto free_unassign_link;
 			}
 
 			arsta->is_assoc_link = true;
@@ -7232,7 +7232,12 @@ static int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 		if (ret) {
 			ath12k_hw_warn(ah, "unable to move link sta %d of sta %pM from state %d to %d",
 				       link_id, arsta->addr, old_state, new_state);
-			goto exit;
+
+			if (old_state == IEEE80211_STA_NOTEXIST &&
+			    new_state == IEEE80211_STA_NONE)
+				goto free_unassign_link;
+			else
+				goto exit;
 		}
 	}
 
@@ -7264,7 +7269,12 @@ static int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 		ath12k_mac_ml_station_remove(ahvif, ahsta);
 
 	ret = 0;
+	goto exit;
 
+free_unassign_link:
+	ath12k_mac_free_unassign_link_sta(ah, ahsta, link_id);
+	if (sta->mlo)
+		ath12k_peer_ml_delete(ah, sta);
 exit:
 	/* update the state if everything went well */
 	if (!ret)
-- 
2.53.0



