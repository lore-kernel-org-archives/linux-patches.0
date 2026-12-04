Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381934;
	b=YZSUxwSVb1rv917xmzUuYRE5SOP4CeyZRMFah7F01evfBqtD4uc6bA3AW0OKVGLrT4oU
	 dNNzADKZJRP3K9MWj2fvKYt8hD3sMV/MXJdWEuMzIm+6ZuI0yg5PwBH6Gb75JNfoY8lFQ
	 T+6KWEPrseNTC5kJgCW2fFHMy1Tj1dRrdrdGWgWCyTostrIA081Nt59Oe1G+sOcHTXUfu
	 0OVSYQ9f0E5YBNCDjd8VJTkW0t9demNOnFRiUCww1/AxmTMc1HUrfXuJ50dJwuf4vQCZG
	 y17zqBR/S06u9yPFT5OinHCtfj+qufC8qIqAMx/HYi9RXHzV0uaMQu1D6+hIopfEM8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381934;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V3sNOJgUZ2bklsn7bqWFVEyL24zez07bPXLvq9I9Hnc=;
	b=C5dhEMcbeVYN4NC0QohMPOV2NOogDNcSgPFGSnR+kt1TcqEZtgr+rT8orTU4YSPakX50
	 q3UmSogPjcG+eIW1D3ZgmfKD4+AMquGwPAFJZqffEO5Hk5yDfMrT4w8OzOEXtSYfi0L1Q
	 ekzoTHKgEBAY6rGko6VlWqAoIWZLIuwftRi7EhhFusYffpvW65Z8R7dV9rO9z5SY/K4WX
	 rzG3xkBhotqK78unyj9J4zQuFWn0sFHgT2nCfZJpkQLDCahESZdp/v8jMDC3kRK3YN38a
	 yjZyt+OWIlZaE5vQY6ST1wrn7e/6SP+/ZZLxT6uWL+y5S31iESkq6dO2lv2L0Rw+I8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="sFbQ/Igi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D36F606A32C;
	Fri,  4 Dec 2026 10:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sFbQ/Igi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 963FB1F000C2;
	Fri,  4 Dec 2026 10:58:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381934;
	bh=V3sNOJgUZ2bklsn7bqWFVEyL24zez07bPXLvq9I9Hnc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sFbQ/Igi/1LVfw7w0P1K0v/mjjqOvC9rGhYs4SpTZJvEfIXXcGuQiPzuUF2JQwtDF
	 7OF6C/iH5ftOLca8j6hi7iaK/vSkEKxPLmNpCci/8UCbtCx+dVtF5KGRls6kQjQvEg
	 a81LNHV+XsnibBV0D6fF6QSuAhG2wUFVhoOw2I2c=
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
Subject: [PATCH 6.18 229/703] ice: use global queue index in TC to-queue offload
Date: Fri,  4 Dec 2026 19:02:08 +0900
Message-ID: <20261204100633.916309129@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
index fb9ea7f8ef444..9ce2aba9b59b1 100644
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



