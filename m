Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386361;
	b=PJwv0glkN5av1fqVjYTr/8Joi0qZ9ZuwdAalBdJIJ1WivJVV0aXezhLRK4CyJ7Y91J2K
	 GzfmdC3rp5U91JAN77RAT/9dBvfRRHAFetUK8VgqYLpaSM08xi6FaRlRytoOkjFMLjZ8q
	 xPJsKhYjNjTceyAylH0HBXcXrFC8d48r5+YVShXtX3EP0/zni2kFF1B28Uokr+kPOOGBQ
	 e9PMRKxE401Imn+DGJtV3bOOA6qezJUd0jvxMi0zS/UqqwTB9a9u+ZQIwUohvmhHrveu4
	 +MBj6EwnHphFyQlACo6TZuZDwr0nN/zZy5/nkFLRVlgTQX3K5euX/0wgN/zTSAeV2dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386361;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kzsf1v+QqMj96zavNZAWHEtfV3c+7FKlJFrZvkJUKz0=;
	b=riI3tnjSenBNBN5ZBVkQzZvS2LF+wG79ujzF7Q+P5+pNGwT3iewBUuEIG0gqL9v5n5qg
	 zE64JlZJtsYP3uyWpcnkF+4iDuXQZYcsbF31OEKfrE3+yMFiUMk2aSXZkXIJAjSFP3x6A
	 0gbpfC1Yn+lzKDLtctUG4ae/A4Y419RjZni/HF1Ay4vicdMgfp6zSGMrZxZ+R1fb47wNA
	 nbO7kKlvn74YXdMW6bPfo6/G/OaviP7DVhh8fDWL930/vhsoOReH1QwoUvGupJQ0WcRjF
	 B/IiBp7NmkHX4ZyuGmoI5VnPOvC2IOc5rcIfp1+ls5vltdRTd+cxv+250KWe6/xshyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UD9joHyQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F6C606A32C;
	Fri,  4 Dec 2026 12:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UD9joHyQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55FAC1F00897;
	Fri,  4 Dec 2026 12:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386360;
	bh=Kzsf1v+QqMj96zavNZAWHEtfV3c+7FKlJFrZvkJUKz0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UD9joHyQFhSFEPywDDPT15SluV+mnp0lSMuXEqcg20O7jvYZg380i8oZjCrBihdfo
	 A1pWraj32Mozh6Rfm+OolDs7RKBLVoY8Yejz6s9bbne4F8oXGl9Nd4+PjwwEqXYXpI
	 I6gWnYqUaJqnG1cjK5BIZzNye+MR2rAnxZaYyRRo=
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
Subject: [PATCH 6.6 0929/1167] ice: use global queue index in TC to-queue offload
Date: Fri,  4 Dec 2026 19:05:56 +0900
Message-ID: <20261204100726.391685284@linuxfoundation.org>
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
index c213121aa5010..b82518b4e2b3d 100644
--- a/drivers/net/ethernet/intel/ice/ice_tc_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_tc_lib.c
@@ -1005,7 +1005,8 @@ ice_add_tc_flower_adv_fltr(struct ice_vsi *vsi,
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



