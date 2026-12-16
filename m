Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443273;
	b=BRegTdmrkTNriQre4r/gvyBvu70/ooZasEg8U+nBvgvgeyar9cR+4ny88c43gieB3pRD
	 k04G2e6UOAbmCm7EPYtvJ2c+Zqz6C46jKJW5VwTZ6d83JIbKdigS/9A/8uaDEwDaigLqr
	 to8ynkfX6XIjfuc5pp6ctuHdS3nfvwZVWPrs3HV3KF1kuLCj0T5t6lyNEML7jht8XdiOe
	 AAqSXwHP0QlO+2LsrVyi2lgUcx5wVXqWH2ehk6K7TuNXynopfJrjCwcxN6AKqD7VaRFtr
	 aKD4dvh9dQ/Uw7Wdnr4IuYIP4BL87iyA1XQmPjGzq1TOEYHL4pTwjKv3YLbCL/HwdDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443273;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jaIcRizLR3Flsn4GxXoJtTP2cb7G9XTgWt6voTf1z40=;
	b=kFMHDLTYLdlK5Psvazoy3hcGg7KrbMORuwv2ZHHxouZtWbFQ8Qgousq97Zf/tkwcZLTz
	 VFOlKyYOkbeNJpfA6taMjJKIO7Pq17xuLHhCRiuueW4Vv5KMpIfL3CgzzU8Jl4KekU1VH
	 gfXrLtofjN8JRYfY9yJ9JfH08aHqNfxaD7ZSf84/QnzESFt1NcRKKOxYjZzRTnZHTnlcQ
	 vJeb+0GA8t6IqZ13afZ6l97D/MJJrvl5Fy+LngO3ggt8MRth1fbRfPAwoLI2hAidSf5uL
	 1gLRFaOCA7kB5gj4tvRL2Vbb47kc2JV+FvRbPhNB/CwiC4n1y2ZAEl24FpGzNjL897w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g8LMVPeT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98136606A31D;
	Wed, 16 Dec 2026 17:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g8LMVPeT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFC5D1F00936;
	Wed, 16 Dec 2026 17:47:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443273;
	bh=jaIcRizLR3Flsn4GxXoJtTP2cb7G9XTgWt6voTf1z40=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g8LMVPeTmMldCIftP8JpHUe0A3Gxwq9rLPYzOiygjaAIu//oV0BjK+4uBwHnoLvOj
	 2wnnn65PM2ddSDhAY6WKe7f/pin2yjPdLTANzBUjHethoCBR1TUgQX9+Q6QTdp7AsV
	 pKt08uFMN6T7O8+2q2ZqUNGbgk1q174IGy7FuYMk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shunsuke Nagashima <shunsuke@nagashi.ma>,
	David Heidelberg <david@ixit.cz>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Subject: [PATCH 6.6 320/631] wifi: ath10k: fix status of bundled mgmt tx completions
Date: Wed, 16 Dec 2026 15:48:16 +0100
Message-ID: <20261216145302.618437320@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
@@ -2507,7 +2507,7 @@ int ath10k_wmi_event_mgmt_tx_bundle_comp
 	for (i = 0; i < num_reports; i++) {
 		memset(&param, 0, sizeof(struct mgmt_tx_compl_params));
 		param.desc_id = __le32_to_cpu(arg.desc_ids[i]);
-		param.status = __le32_to_cpu(arg.desc_ids[i]);
+		param.status = __le32_to_cpu(arg.status[i]);
 
 		if (test_bit(WMI_SERVICE_TX_DATA_ACK_RSSI, ar->wmi.svc_map))
 			param.ack_rssi = __le32_to_cpu(arg.ack_rssi[i]);


