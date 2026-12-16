Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444953;
	b=i5u1h1zByltlQG+KyJ26KfLJqOGwou+Up4fuw13IC03PhrkgfoITpZT41MjaenPnt8OV
	 6R4e7E8zH7UXaupUP3qeJnMsdCRrw+NgHs8LTjHIFf3H3lEkZPUPA0ifkJrBrMdIi3Tqi
	 G+OU0KEC9yesd04Yd2PlH6tvOkvyPGZYAWIfewyWoPQN8PW2oZ7jNepJHyzECUAWMOLjT
	 snX+TKwp2Jm1QXuRCM3LOYMMX4/v68zOHAfeDbzpyvvnK9MJ2/g5ByAC6nweqrNDXSh00
	 2qhdxqxsx9JiilwuXhfMi2c7BaXDH+HdlNyc/JxbboUA5s6X7bomlvZHaQlI0Smi01A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444953;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wbheqTd3TqjkhwaVyhOIp9krt/SjHpmDx+WMCsnoTxU=;
	b=0RYY/AIx6GxTYZGayNyrVQ3gRMXCjHbav+GdFIiOg6cc9rlQzGe0fk+X4PmDwDNfwy7N
	 teV/+GcWGMrM5kcso/VTqinlFu8nQ2CRAUZIGNgdec/7XM9EPnugEGi8x1C9wiCmhbCDg
	 ZwAly7482XjbD2hC2NLGYbup+hbiX/+vFViQwOgIBLZhcHwP120so170lXP866FQIob7z
	 QFYpjtKiEMbqBnb0GYJg4Bws9v4eIBKGffqkRgYbvuQwQLDL4M9cRMBhxsnn3oPAiQYX9
	 1zvQvouH+1SX+Vc4akLkKr6usLXTphB7rShC6Lss+w7CvFVdIh4lL84ZjJsmBBCdb8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VkxixkGc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED6C606A33C;
	Wed, 16 Dec 2026 18:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VkxixkGc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 607AA1F01569;
	Wed, 16 Dec 2026 18:15:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444952;
	bh=wbheqTd3TqjkhwaVyhOIp9krt/SjHpmDx+WMCsnoTxU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VkxixkGcHJsfhvMQJf+M+kf8LeUtDrRdrK2FX4xnhfPbYbFxOyuO1PSyHSkfBrC/n
	 SySwpPtKi4XYhKlF2RGISey8wGRkV0Kbutid8H9gk4BgiNWwbXr3um8DOevNlXGS1a
	 667b8w9f91jpB8TqMBVQqQq9FfbgHznTQwfz/80s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shunsuke Nagashima <shunsuke@nagashi.ma>,
	David Heidelberg <david@ixit.cz>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Subject: [PATCH 6.1 287/540] wifi: ath10k: fix status of bundled mgmt tx completions
Date: Wed, 16 Dec 2026 15:49:04 +0100
Message-ID: <20261216145254.125812807@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2506,7 +2506,7 @@ int ath10k_wmi_event_mgmt_tx_bundle_comp
 	for (i = 0; i < num_reports; i++) {
 		memset(&param, 0, sizeof(struct mgmt_tx_compl_params));
 		param.desc_id = __le32_to_cpu(arg.desc_ids[i]);
-		param.status = __le32_to_cpu(arg.desc_ids[i]);
+		param.status = __le32_to_cpu(arg.status[i]);
 
 		if (test_bit(WMI_SERVICE_TX_DATA_ACK_RSSI, ar->wmi.svc_map))
 			param.ack_rssi = __le32_to_cpu(arg.ack_rssi[i]);


