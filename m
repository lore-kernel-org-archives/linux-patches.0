Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383589;
	b=Xox4UONojsE4hAhUEmm/HenOaoRhxxxDO0OsekKssVPwb6WiQYecuIgGosurWnZWCyLT
	 7/6XYwky316Yr0xenJRY6iF2F2HoSzK11nlksU48AeOHTurcSK5pv9mjOFyo6oviJyHRE
	 dzyzzmEgtSj4H6QWifbf89nRPYtR87QbBOUYa5TI7EYNLEb7cLHvUEgoBZrjy5aQyngN7
	 slyxxz+ohd/kAkUsN84ERQ52a62yhmM3QQoHhpb+3kFuIvEpc0fQWFQE/BaowUek32y2m
	 zTf0hwQpO81SeDD8zoyu8rnvY53TSwqJAg1LoGLC6/4AMRvcGVq+e4qn/G8gWCNuBrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383589;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hOhE6YzjyIJaL0zoAQ0uqs/okoHSmk2PB6sCNwUe0AA=;
	b=05t+G9TXKFFbavbKJH6dB738XmY4wGMmNp6dYliMVy/ih9fzIdF4zLAf7IVT1hFR/Qdj
	 yDtz3eXk6zvmnOr043TcZgk0hIBOk17J1k8fdL4dxYvfGtTqWDxczeygevhvAEOnzQnNU
	 cDvXigJKZFSVLJNVokRuI9r5apBjweo+YDnfXPg3Vs6fslwXRn3iTFbvBJjF6T5r7u5qP
	 ELgc3fo35tVRwwKfKrFi/Ats+n4aYBNE5rw80ZJkyTGbFLa/0B6fGgni8b3/+G0DM3+va
	 jSRH884H4ZfUBHnrMq+fLY+UQhF7o7Vzc4sYE3eNnOgkywW3Yl1OYZxfr5sgr5NbHlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CH48fONU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9782A606A32F;
	Fri,  4 Dec 2026 11:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CH48fONU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B19A1F000CE;
	Fri,  4 Dec 2026 11:26:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383589;
	bh=hOhE6YzjyIJaL0zoAQ0uqs/okoHSmk2PB6sCNwUe0AA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CH48fONUrc7N1lICNINwoxnrMMtYSyXCza1u6CQdRTD3NN/YZZm0p41diMWBK1fKV
	 uBxoD4VmdDhT32OWaNJVXAkGrhZVF61Yslo/T5lrUQoKWzSpg0AFE07uLur/9VPCig
	 agt6tB86yuo/G8b9YgD2g0V/9nvMRnmjWMCDJcr4=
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
Subject: [PATCH 6.12 236/555] ice: use global queue index in TC to-queue offload
Date: Fri,  4 Dec 2026 19:04:39 +0900
Message-ID: <20261204100618.201373571@linuxfoundation.org>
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
index ea39b999a0d00..ff8edcd1afda9 100644
--- a/drivers/net/ethernet/intel/ice/ice_tc_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_tc_lib.c
@@ -1047,7 +1047,8 @@ ice_add_tc_flower_adv_fltr(struct ice_vsi *vsi,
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



