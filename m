Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434930;
	b=lBGirsRlzKMnzb8oUDw8rOQmGxcQrtKK6t3RATN9lK0A++WxLOJ+8i/maMH+Oe/BVoEW
	 UNdvRBHTiylt5hclM5FKFV82zv5ENgPjO27v4UAgicdVy4ckInvwvFgGUBq3wuU7oKYoP
	 WfK3cOfTzjbYJHgTOJCKqprP2j39jZRrv5AC3TzhQcw3ox2xGv0/PnorPezJ5Bm9Yrsni
	 sFRP99hjrct0s1XFZ5QlF+jstkpsUKYR9jJ8AmldWwmvE8zIvO3hEp/qDQxeHk9vR6g7Q
	 MCBuahxa5U8rJ3V0RnbtYrfP68Hf3D9mJjNRmnWyMCHGVWhWf4ZC18JvUOfDqcenr4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434930;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jr/jxHuhAFVN17UEJbKUDnRkcAd1bIRHInCUiOEh5aA=;
	b=TyqxByFGilebiQIPCQmdxYPP9vxbBF42nwOXWKk0KtrQuDZg2/Q/mol/jeNaalUrNCbQ
	 0yBPHVRidDR/QegHA45tWbQ+D8PQTUBvb2UA/QHISxOGAN4XMDQCRAi5yNRao0RjhyrJB
	 o5kalRbd3JTLoxrmKdPmPyA2rUFLBWz2tFvB9kit3kBtST3XXMSn9EJ19lyN73imL/HX6
	 Qoh8qPLv7P8BsAleMjL+KfZzfhNrd28gO/I8QMnibxOhJWjGvgnVPOQV3pt1ZGabUW1KG
	 X4sjG7OQM3j8iYqitddU8Io/LQEpn90SSoM8O7vM9iaXXoy0QT7LNG2dJCB1wicvFgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dG0R1ecZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1791F606A31D;
	Wed, 16 Dec 2026 15:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dG0R1ecZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 616D41F00936;
	Wed, 16 Dec 2026 15:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434929;
	bh=Jr/jxHuhAFVN17UEJbKUDnRkcAd1bIRHInCUiOEh5aA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dG0R1ecZkj6AU9dV+ejViDPPyZt10jAOoMGT24gsRRGtynWW6oak5hc98hWnthIK3
	 NpT1M7YgUai1G4jZ6D8ATrNtLpUd8x6BdvexRTlDkFPEDX0hVzDRDkIayYhig5foxx
	 cKHkeRo7D9KNmkQgBWrtM+PPQC4DFO73ssxVkhbg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shunsuke Nagashima <shunsuke@nagashi.ma>,
	David Heidelberg <david@ixit.cz>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Subject: [PATCH 7.3 0519/1124] wifi: ath10k: fix status of bundled mgmt tx completions
Date: Wed, 16 Dec 2026 15:44:20 +0100
Message-ID: <20261216145355.483969437@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Shunsuke Nagashima <shunsuke@nagashi.ma>

commit 51222df62c7af2f0f11ec25c9fa8bcaa0f87fac8 upstream.

ath10k_wmi_event_mgmt_tx_bundle_compl() takes the completion status of
each report from desc_ids[i] instead of status[i]. Any non-zero status
is handled as "not acked", so a bundled report is marked as acked if
and only if its descriptor id is 0, whatever status the firmware
returned.

Take the status from status[i].

Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.2.0.c10-00459-QCAHLSWMTPLZ-1

Fixes: 4b816f170b1f ("ath10k: add support for ack rssi value of management tx packets")
Cc: stable@vger.kernel.org
Signed-off-by: Shunsuke Nagashima <shunsuke@nagashi.ma>
Reviewed-by: David Heidelberg <david@ixit.cz>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Link: https://patch.msgid.link/20260927-ath10k-bundle-status-v1-1-a1eea048ada9@nagashi.ma
Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/wireless/ath/ath10k/wmi.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/net/wireless/ath/ath10k/wmi.c
+++ b/drivers/net/wireless/ath/ath10k/wmi.c
@@ -2512,7 +2512,7 @@ int ath10k_wmi_event_mgmt_tx_bundle_comp
 	for (i = 0; i < num_reports; i++) {
 		memset(&param, 0, sizeof(struct mgmt_tx_compl_params));
 		param.desc_id = __le32_to_cpu(arg.desc_ids[i]);
-		param.status = __le32_to_cpu(arg.desc_ids[i]);
+		param.status = __le32_to_cpu(arg.status[i]);
 
 		if (test_bit(WMI_SERVICE_TX_DATA_ACK_RSSI, ar->wmi.svc_map))
 			param.ack_rssi = __le32_to_cpu(arg.ack_rssi[i]);


