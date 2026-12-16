Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438725;
	b=NqB0n2u70QNLYRSyiNgJNxpeMIIBxgvYQ07hf6W/QFmbIRdug2sjX3305m8vHrS9/7SJ
	 2EBBRNDWal5W2XpCZ44XtqkEssG6/zxjMpYuyBVJs1GJ6bzxqwvs7T0af1R2jax6j6MI6
	 Qx6uSlME5ERjz7pWwOAgEaZ5sDzofxRR0jYCVjARCeIR8dt8KbOXjvsAyygMwshWM4l29
	 7Vy524LZXu9+RQkVy1EPrkqKSRRYDoQSQWn5cESBwkmzVJUtssQciEoYHcojHGLOBmbGK
	 870aOkegjMXtp/5gqUb1YkLIggjkG01yEhR28XshcN8MFeGhNnb9e0SnAcZkuiiTKqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438725;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GYZ6a8//8qV4q+lVigiz/BZDmgQmB3E+NpDceZ8rhTA=;
	b=ohiwstsc3gma5+Jy0PaiXvBQR0R8qswfXDHKAhfWlRlKodM12ZEH4/j5DQ5DO3ppfzp3
	 kvBsE22ZJaHRAjn8tXVpTnsAxihOskKQAf8OPiG1gcSAjo8gZ/lsjDQnOV6dwS38ApU9B
	 Abvq28l16Fx6Z4kehGIwEMZCZKffiIuZD33NuAxvCS/ERjmsoj0zm5CQ0FM21N6eicQ2h
	 m02wwV7YMkkYJ3qNXBMvEJkb49Ox1rpHMsqw9Tdpw6OUqLq3e9j1/gK08uieCz3/aJwFC
	 h7IKzRwPq1mCTOnTJ1K96szVXpSEL5F6UVo3QAWO80tmaol71c7WkBxnzJ696+i+aXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jtj6gEqy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F24D606A320;
	Wed, 16 Dec 2026 16:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jtj6gEqy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36361F01562;
	Wed, 16 Dec 2026 16:32:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438725;
	bh=GYZ6a8//8qV4q+lVigiz/BZDmgQmB3E+NpDceZ8rhTA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jtj6gEqyhNUYtfqjU1YBCsThZbrz/gqSfk50KWU93NKk6HwdogL591+RM0mUgWsgY
	 OUFDM9APsCEWYYLgo+Tsv4xiSifBQhND8w2K2livFWg5YFk/EZVv4VdpKit1cW57UU
	 C2B/I17TCmfWCnA8zSAAGcC9nx241Jxga5999hX8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shunsuke Nagashima <shunsuke@nagashi.ma>,
	David Heidelberg <david@ixit.cz>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Subject: [PATCH 6.18 446/986] wifi: ath10k: fix status of bundled mgmt tx completions
Date: Wed, 16 Dec 2026 15:45:05 +0100
Message-ID: <20261216145339.789545518@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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


