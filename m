Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380237;
	b=cRi+xUTRFnhWygfbGIwq5oZIhFPApy73KYuq3cOrekmKrSEo4lGaUmm+tuBgLKEX1UwY
	 SBAJQ1sCO8H+xj0X08d2vss8j3OxvdXDbOrhSVSWAROSUmX3UZfZRbJN81mgTsSr2esDx
	 F2dCdZytp6ZkhO+m9naj57F2oOKPJ6nQM+7emUShJSl9FHoOScpdgFu94mfMKvCEKIq+P
	 BJTPRhpnoCh7w/v9Rlezx2gP2VIX1P+KPeJ8LWmqfoie4z5mzoEFKRx8RCNjrDikZmffi
	 GbF6VOaaJQwwIr6cSlRhomS/TC8tWey1hqIESdVhrVAdJ4GfYIApHdeQ6LZEeZTSL8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IEcwrGqOvAWQ3oOFLppF46Z5IymI7eoGAFqYSVna844=;
	b=QlJTtKBF7bj5s76BSu2b1Vz6TVS+qpgRf7P7nWMAYtv9fsjHdYOzUYNsg6RUlIV0g2w3
	 oJTDYcr6PD18HejD0C3MevN9MiRMCy2DHYrwv1WIT5rE2LsgGwUjumNFr/KlPE+ym1DbZ
	 t84XlnxN+1SY/vgNDvzCxkDqCKheeVG5skM5Be7wsLjjFu15fmh3u1+YRruRVkHQ/RBdL
	 q8WtSGOVShgameeu6ggbjveFcu8X6sB52s6bRkE2bvTyQ8R7b28o6utOnu6br0Q/hF1VR
	 EzduaIQinJr29yO1W7mlLjDfqD+n3C3cKiDnExTopSyUGhd3oBlxYCY84N/4JF3o7Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fI9hYaQn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5ED606A32C;
	Fri,  4 Dec 2026 10:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fI9hYaQn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64FD11F000C2;
	Fri,  4 Dec 2026 10:30:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380236;
	bh=IEcwrGqOvAWQ3oOFLppF46Z5IymI7eoGAFqYSVna844=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fI9hYaQnlLWcSASDlLBltDXbS8Qnx1nkHGwnIjGk9WcD1UblSHkgYGQDCitKoDxQo
	 fsruFfHd+n7ljh6IJKVSsCcAaX2M0DGahDZCcwvJdjlaU5qfndJn0qy3alfwHVLvnw
	 ru26sp/alXl6a3ZiE8wP0LdLXhVzXyH3iiMyAiDI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
	Simon Horman <horms@kernel.org>,
	Alexander Nowlin <alexander.nowlin@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 187/742] ice: use global queue index in TC to-queue offload
Date: Fri,  4 Dec 2026 19:00:51 +0900
Message-ID: <20261204100640.047591530@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Michal Swiatkowski <michal.swiatkowski@linux.intel.com>

[ Upstream commit 9175e1d6d2f0d4f353682833f78188cb35b80e4d ]

Previously index within PF was used, which caused rules to fail on any PF
other than PF0. Switch to global queue index by adding first RX queue id
from caps.

Triggered during code development. Validated on HW by adding different
set of to queue rules on various PFs

Fixes: 143b86f346c7 ("ice: Enable RX queue selection using skbedit action")
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Michal Swiatkowski <michal.swiatkowski@linux.intel.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Tested-by: Alexander Nowlin <alexander.nowlin@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Link: https://patch.msgid.link/20261113231225.1864810-2-anthony.l.nguyen@intel.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/ice/ice_tc_lib.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_tc_lib.c b/drivers/net/ethernet/intel/ice/ice_tc_lib.c
index d20357c041273..6f49ecb4165b2 100644
--- a/drivers/net/ethernet/intel/ice/ice_tc_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_tc_lib.c
@@ -1202,7 +1202,8 @@ ice_add_tc_flower_adv_fltr(struct ice_vsi *vsi,
 		break;
 	case ICE_FWD_TO_Q:
 		/* HW queue number in global space */
-		rule_info.sw_act.fwd_id.q_id = tc_fltr->action.fwd.q.hw_queue;
+		rule_info.sw_act.fwd_id.q_id = tc_fltr->action.fwd.q.hw_queue +
+			hw->func_caps.common_cap.rxq_first_id;
 		rule_info.sw_act.vsi_handle = dest_vsi->idx;
 		rule_info.priority = ICE_SWITCH_FLTR_PRIO_QUEUE;
 		rule_info.sw_act.src = hw->pf_id;
-- 
2.53.0



