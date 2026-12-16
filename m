Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436226;
	b=CoEtdHTkvT71QKIuqOBDNT/cRov4VySF/ogpumYa/dyobOBPq14NhmF6cWFIBrds82eG
	 Fvf9ZKQO9GibRaReFAEOGFNpcpcc9ZtsoLNbcDlrl3qB4HxNtOMXURxtDzKValWQZ0cG8
	 YsI6rFBRZ0GoXH6TgpNwsDPnzaZ7aa+hd6l5uKq73/LvtiwwgT8k2PI3x7NukWz2upIQp
	 6XxY7oncx2gVbW1nYiLZNqx78Zl0UARuKMSQYM/DuVW3sQiVBoajBM9Gh+FvRphNWxTlW
	 ffzOxNB98x2AssDiNRZaN9fOBngzmX80irysiHN1M4ql54f9h8u73DvnfyUShycgLTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436226;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vMT5cVk8SxDXYZwCj7DT+wKXTmdXWmyEkflY1oQeMv8=;
	b=QXuQwLq5ahBRd5wUn1SIj6VYv43zxoBFVTgl0tkd1ng7Z7SxNGgcC7dzJYXrawsvMZ0O
	 Xa15BPVR1IQ9ptLb2iiz3yws34OXrVnHb2uTN4RQJBCFEhSQljD48/JBYvMnFhCmQArh/
	 ZELlIv7KUurS0Ydg5psFgzQYNRMCM5lKCeNgWdpYl0RaWVFIuAZ0k6nXm7YcH9SipiUpu
	 gu/pUbyb4JLL4c5nHCw0iOsJTbsPOLTvqxtvDb4A+PAim3654y66mERozwBEv78EgHFXg
	 Ula0F/xWIQ/IHXobzh9P1uDrupR+aJrX/7Hnp/G/kvCsNBVHwwNZ0kA8s1C33Ahs62Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AXzw3iUQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7BD606A68C;
	Wed, 16 Dec 2026 15:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AXzw3iUQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC6501F0157E;
	Wed, 16 Dec 2026 15:50:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436226;
	bh=vMT5cVk8SxDXYZwCj7DT+wKXTmdXWmyEkflY1oQeMv8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AXzw3iUQRZv6WZ5BGWsPN73AVJnsMyXr5IAzBX10icz3iqm4FL6ykv3DlL/PS06mu
	 3pk8Am33CxsEMfJk283E/2zxNQMyLurMs38attJG0OQricj9Gb91aO7ZqVPvt7XRrB
	 U9dOBz0SFfzBQUDn4DswhCWM2YoCYMQKoHhYQLJY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luo Yifan <luoyifan@cmss.chinamobile.com>,
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: [PATCH 7.3 0979/1124] wifi: nxpwifi: validate TID in ADDBA and DELBA command responses
Date: Wed, 16 Dec 2026 15:52:00 +0100
Message-ID: <20261216145407.326076647@linuxfoundation.org>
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

From: Luo Yifan <luoyifan@cmss.chinamobile.com>

commit 7433b6cc9afcd26fb2211a837f977770efdf9033 upstream.

The TID field in ADDBA and DELBA management frames is four bits wide, so a
peer can put any value in the range 0-15 in it.  The firmware forwards the
parsed frames to the driver as command responses and events, and
nxpwifi_ret_11n_delba(), nxpwifi_ret_11n_addba_req() and
nxpwifi_11n_delete_ba_stream() use that TID without validating it.

The TID is then used to index arrays that only have MAX_NUM_TID (8)
entries: rx_reorder_tbl_ptr[], rx_reorder_tbl_lock[],
tx_ba_stream_tbl_ptr[], tx_ba_stream_tbl_lock[] and aggr_prio_tbl[].  A
TID in the range 8-15 therefore reads or writes past the end of these
arrays.  In particular, nxpwifi_del_ba_tbl() takes a spinlock at
priv->tx_ba_stream_tbl_lock[tid] and nxpwifi_get_ba_tbl() walks a list at
priv->tx_ba_stream_tbl_ptr[tid], so a peer can make the driver operate on
unrelated memory.

Reject out-of-range TIDs at the entry of the three handlers.  This covers
the DELBA response, the ADDBA response and the DELBA event paths; the RX
reorder data path has its own checks.

Fixes: 73b01e57ed3e ("wifi: nxp: add nxpwifi driver for IW61x")
Cc: stable@vger.kernel.org
Signed-off-by: Luo Yifan <luoyifan@cmss.chinamobile.com>
Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/wireless/nxp/nxpwifi/11n.c |   16 ++++++++++++++++
 1 file changed, 16 insertions(+)

--- a/drivers/net/wireless/nxp/nxpwifi/11n.c
+++ b/drivers/net/wireless/nxp/nxpwifi/11n.c
@@ -99,6 +99,12 @@ int nxpwifi_ret_11n_delba(struct nxpwifi
 	u16 del_ba_param_set = le16_to_cpu(del_ba->del_ba_param_set);
 
 	tid = del_ba_param_set >> DELBA_TID_POS;
+	if (tid >= MAX_NUM_TID) {
+		nxpwifi_dbg(priv->adapter, ERROR,
+			    "DELBA: invalid tid %d\n", tid);
+		return -EINVAL;
+	}
+
 	if (del_ba->del_result == BA_RESULT_SUCCESS) {
 		nxpwifi_del_ba_tbl(priv, tid, del_ba->peer_mac_addr,
 				   TYPE_DELBA_SENT,
@@ -143,6 +149,11 @@ int nxpwifi_ret_11n_addba_req(struct nxp
 			& SSN_MASK);
 
 	tid = u16_get_bits(block_ack_param_set, IEEE80211_ADDBA_PARAM_TID_MASK);
+	if (tid >= MAX_NUM_TID) {
+		nxpwifi_dbg(priv->adapter, ERROR,
+			    "ADDBA RSP: invalid tid %d\n", tid);
+		return -EINVAL;
+	}
 
 	tid_down = nxpwifi_wmm_downgrade_tid(priv, tid);
 	ra_list = nxpwifi_wmm_get_ralist_node(priv, tid_down,
@@ -624,6 +635,11 @@ void nxpwifi_11n_delete_ba_stream(struct
 	int tid;
 
 	tid = del_ba_param_set >> DELBA_TID_POS;
+	if (tid >= MAX_NUM_TID) {
+		nxpwifi_dbg(priv->adapter, ERROR,
+			    "DELBA event: invalid tid %d\n", tid);
+		return;
+	}
 
 	nxpwifi_del_ba_tbl(priv, tid, cmd_del_ba->peer_mac_addr,
 			   TYPE_DELBA_RECEIVE, INITIATOR_BIT(del_ba_param_set));


