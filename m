Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441365;
	b=MEdPruZvmhbF8Kb7Td3i3IRjhjPHTMDjSSJKO4peW07dKAfzePLSvC2oCVtO1ujSpwTH
	 fhS6yA3uKM+tMbiEhgMKiDJKzr9mvhaAsLuXwekjFOArcqxr9FTYqSO3SHG0puzog11W5
	 odAMkbbgBT+EOSUlyINcrdz1Gh/AmUlOm+H8YtMFSE9NkyYCS7vqAW/Ej85eK3gWcU516
	 M4ZoF0wpm3tZiD6hS6sQ3NvQawDVvBsEryNbxsbMJVtOdI2tCqFo2zAceydOHIiFDLUTR
	 GHEPezaoB0eyziLAnF/OH+MHf+3xRpvyPVY7VrHJIy0PjGfQgFjxBH/dwpVuPR6yh5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UJeBPPuWoZY3aPST2fhS37xxEntBCv+zfwAjqJdyMxc=;
	b=OeviwS5onEAWnNICxhUGDkhbpKrb9iG5HvAWq5FQBSyc9G7uvnmeKN4s00C+kn7yyW/j
	 krt95I+eVfDwB0dqGYq0ZB+AjVxHCv87kSxSREr6oc0W0Gv0g98pqSW31Z5z+DhsrDbQO
	 MY8HU7rHuqXuigVg7bKnDiaH+oQYgsiT3hPl4AYeQSf0lqPLvcFVh76ERp2boHSf1qvyI
	 WJ8229b5oSE2KqQH3g7/2F8tKvtT9VCwMHu6kjoo11gWbVdVmAEOX7zI1Lnvrz3km+Rrg
	 KQHOR764bfdPBQ2cOfNy28cuAc17zIRYucPDCIrZ8fAq9W+4rEzyYa9k6ezSN7CX4tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JS1+rY9h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41F7606A31D;
	Wed, 16 Dec 2026 17:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JS1+rY9h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F6181F01562;
	Wed, 16 Dec 2026 17:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441365;
	bh=UJeBPPuWoZY3aPST2fhS37xxEntBCv+zfwAjqJdyMxc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JS1+rY9h0cwT8buuVz6mING6fZ6+1aW37rLGfOAwNUc8z3bg5dg9N03Jjezm0vLwQ
	 rUD8aq5BjzqI07WpTZz0IGxsyF3mB757Ws91OA1fPHRhlzFiO+XB06KRYY54tGWTvg
	 5pq7l1YukQo1y0pfCgiPkuLVmIR0hVesp4o1SoQI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shunsuke Nagashima <shunsuke@nagashi.ma>,
	David Heidelberg <david@ixit.cz>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Subject: [PATCH 6.12 399/747] wifi: ath10k: fix status of bundled mgmt tx completions
Date: Wed, 16 Dec 2026 15:47:49 +0100
Message-ID: <20261216145316.810115786@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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


