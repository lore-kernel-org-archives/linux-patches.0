Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433562;
	b=zkj2AXMYg82JWEGwk/cmrQkQl0RYFnCRdqX+osGc4DggZc66N+Mv/Yw+HGjsCC6h0iyQ
	 yJR/y8uRKU+GE8TU+63WEZF45/rfWZ/wenafakFF4UIedXuhNE0po2fMubC4Xj3ZRzDOP
	 XXvfyonGGd+CCbKxw2J3YWTGM9OvNBCKeMhLA8ZXGTxXKil2I4FZIDqxfVFOAnQo6PJsh
	 XEptjk8fIksPwQMMO6VWvtIRUWnAeL8993qHHBwMyR/QYdhm8nKG3+kM73uds2jUm5Y2g
	 N+FEX6zlPp9tsGVefsjXAllhalFOAUknG5jtxZBrC2s6g71Qn+YHv0Om13yblTlNUCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433562;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nH+5+YImNYczJl1ZAt3r46DjIyz5pTmwDdp23uSXjVk=;
	b=zHwodN+C5X4LOiDDlQhyGfCK73C8IzRVnJY/UgZhQrDE2OKC2igvfhLtv0oBUshSwK5H
	 qeRymDIBDu0v+GXllNtVn0cZa/Q+pLbSugNOT0s1w29uDc2Hf3jx9hemqXIaNxxT5smP1
	 X7s4hKFW8rjjPZpo/JLOzdA8mwggrl/NM7R4HHxKUab/OO79nNxx6DYOCsvLXpZgfHUBm
	 W2C/rpa8YwyYNDlg1FKQuCY3UZFvohXvNHCQPlpWcCSRkwxaIoRb8yzHxz1J2ErKn4Hz3
	 jINCWzj7OyZZU6HUB5MZtEtAEzGOkkaGbMprNCfhr1aZWcQ4Cya6sn5t2x9FbShYapA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wb3daVv+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA15B606A31D;
	Wed, 16 Dec 2026 15:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wb3daVv+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2959A1F00936;
	Wed, 16 Dec 2026 15:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433562;
	bh=nH+5+YImNYczJl1ZAt3r46DjIyz5pTmwDdp23uSXjVk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wb3daVv+5TotzhyTBYZuy8vKNSNwYxdSzhR4iiUfLf8e0+NzO33lI0dHw2VhTmaWj
	 760CShqWImG4nsoN2RUcCR179KspoBbo/PWeOP6chlYqCGlX8ushf9DQ7eWmqYfGpS
	 Pk/przcnFIh4QwXyoig44Mqen/WTfvSwi5Z1Wf+I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Joas Antonio dos Santos <joasantonio108@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0242/1124] Bluetooth: L2CAP: validate MPS and MTU in ECRED connection response
Date: Wed, 16 Dec 2026 15:39:43 +0100
Message-ID: <20261216145348.552081381@linuxfoundation.org>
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

From: Joas Antonio dos Santos <joasantonio108@gmail.com>

[ Upstream commit 1645edfa8c29e43239cca615cefcb19959d3aa36 ]

l2cap_ecred_conn_rsp() stores the MTU and MPS from the peer without
checking them against the minimums required for enhanced credit based
channels.  The other LE and ECRED handlers (l2cap_le_connect_req(),
l2cap_le_connect_rsp(), l2cap_ecred_conn_req(), l2cap_ecred_reconf_req())
all reject values below the minimum.

With an MPS below L2CAP_SDULEN_SIZE, the pdu_len computation in
l2cap_segment_le_sdu() wraps:

	pdu_len = chan->remote_mps - L2CAP_SDULEN_SIZE;

pdu_len is then clamped to the SDU length, which l2cap_chan_send() has
already limited to chan->omtu, so nothing is over-allocated and there is
no memory safety issue.  The result is that the whole SDU is sent as a
single PDU, larger than the MPS the peer announced, and a channel is
established with parameters the specification does not allow.

Apply the same L2CAP_ECRED_MIN_MTU / L2CAP_ECRED_MIN_MPS checks that
l2cap_ecred_conn_req() uses and drop the channel when the response
carries smaller values.

Found by LLM-assisted manual code review.

Fixes: 15f02b910562 ("Bluetooth: L2CAP: Add initial code for Enhanced Credit Based Mode")
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/l2cap_core.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index 6eb919f943b49..77f10bc005f21 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -5584,6 +5584,16 @@ static inline int l2cap_ecred_conn_rsp(struct l2cap_conn *conn,
 				break;
 			}
 
+			/*
+			 * Validate MPS and MTU per BT Core Spec
+			 * Vol 3 Part A Sec 10.2
+			 */
+			if (mtu < L2CAP_ECRED_MIN_MTU ||
+			    mps < L2CAP_ECRED_MIN_MPS) {
+				l2cap_chan_del(chan, ECONNREFUSED);
+				break;
+			}
+
 			chan->ident = 0;
 			chan->dcid = dcid;
 			chan->omtu = mtu;
-- 
2.53.0



