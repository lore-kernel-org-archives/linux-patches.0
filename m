Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384461;
	b=5K/w2i/HZoGTlaoP69w4SciJyHg6JZD3NCYYVCO2NY6lpoc4TUR3jzTTCk8nCN+cy8yG
	 0DLx5FehZ7FPJ8DSQ90ptvJFSNazin9GMxUYQERdTyhayHKTiHBat5Ei+bKQxrYExq/fn
	 pk5D04DQn6Xq+FCWPvrVbjrxnHwvZOcTP3Do3Df3kcjJkdJzbcQHhH4D2zktsO15kbI6d
	 o4YVW0dO+ABdE61vO7NzMhryJ8svro0RW8119afa/ZS7/hTWYWYHRMbMAqYXMCiBM/9aB
	 BGHAFIDcLJqyLFmgnLPSF7qYnegs6Xv3erkkd3stlBo6jtqz5otx8dHRnrGeFHVVXKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384461;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5ocNjbMkliMDnLCAuHtKmt5EBv578X7cUcVImvfTQuU=;
	b=xzvYCw/FwcI4wG6xE8kctL5XHEptkzJeXUJk3TcUR6B9XkiZ5443GFoalr44wHGnmfcI
	 eh9lXZFNXwYcb1WxoMl7BowqEbMQw4APke1YcU94+AoKmgRnDcYuo5Hgm96X6zGSqxVnW
	 gUCWh/V5RwyBU1w4I8XiWnOjowWOgbZBhsqW7GA+XJwF/+w8/QWP0uC/sdAeFpdUUthhu
	 Co+TtlPTzQLPN4nwap21LOg0amcoUfumYgqrC9kaQx5enZIswezWvexp1qwvqrkcYnh82
	 eR1bRphNFRKRgnI2cfHS18Inpt74jBMqBOwJnr5AKfDy/bz4miP40EJigKFYQYOur+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kBY7jha9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A5E606A32C;
	Fri,  4 Dec 2026 11:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kBY7jha9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD6271F000C2;
	Fri,  4 Dec 2026 11:41:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384461;
	bh=5ocNjbMkliMDnLCAuHtKmt5EBv578X7cUcVImvfTQuU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kBY7jha9PdHTr4+vUkZFTvv0VbksoyOFAGGfBMPHp4xKfTWTPmM4cKkMoTPtEn9yR
	 VnEB/EQ7ATzlRkKsPrw1SnZMsyUoK67i+Jb5ejaAFLWTiBMXaIq/dgDwU4omx+o+R6
	 lyanADOFZEP74pgL8CF73DcG9WcpftfEW0+j27AA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Li <enderaoelyther@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0161/1167] Bluetooth: L2CAP: Clear request identifiers on incoming LE connections
Date: Fri,  4 Dec 2026 18:53:08 +0900
Message-ID: <20261204100706.275086148@linuxfoundation.org>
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

From: Zhao Li <enderaoelyther@gmail.com>

[ Upstream commit 15a80cc8263abd50132a05d1b06824de8e28abcb ]

Incoming LE and ECRED channels retain the peer's request identifier
after an immediate response. The deferred LE response also leaves the
identifier set, unlike the deferred ECRED response.

A later ECRED request can reuse that identifier and include an unrelated
channel in its shared-response handling. That walk matches on the
identifier alone, so an LE channel is selected too. If the old channel is
closing, the checks can refuse the new connection. The check at request
receipt rejects it with L2CAP_CR_LE_INVALID_PARAMS; the check before a
deferred response returns L2CAP_CR_LE_AUTHORIZATION.

Store the identifier only when deferring the response, and clear it
after sending the deferred LE response. Keep deferred ECRED identifiers
until the shared response is sent, since a partially accepted group
still needs them.

AI assistance was used.

Fixes: 27e2d4c8d28b ("Bluetooth: Add basic LE L2CAP connect request receiving support")
Fixes: 15f02b910562 ("Bluetooth: L2CAP: Add initial code for Enhanced Credit Based Mode")
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/l2cap_core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index d6dfcb197365e..3fec67f521d10 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -3867,6 +3867,7 @@ void __l2cap_le_connect_rsp_defer(struct l2cap_chan *chan)
 
 	l2cap_send_cmd(conn, chan->ident, L2CAP_LE_CONN_RSP, sizeof(rsp),
 		       &rsp);
+	chan->ident = 0;
 }
 
 static void l2cap_ecred_list_defer(struct l2cap_chan *chan, void *data)
@@ -5090,10 +5091,10 @@ static int l2cap_le_connect_req(struct l2cap_conn *conn,
 
 	__set_chan_timer(chan, chan->ops->get_sndtimeo(chan));
 
-	chan->ident = cmd->ident;
 	chan->mode = L2CAP_MODE_LE_FLOWCTL;
 
 	if (test_bit(FLAG_DEFER_SETUP, &chan->flags)) {
+		chan->ident = cmd->ident;
 		l2cap_state_change(chan, BT_CONNECT2);
 		/* The following result value is actually not defined
 		 * for LE CoC but we use it to let the function know
@@ -5324,10 +5325,10 @@ static inline int l2cap_ecred_conn_req(struct l2cap_conn *conn,
 
 		__set_chan_timer(chan, chan->ops->get_sndtimeo(chan));
 
-		chan->ident = cmd->ident;
 		chan->mode = L2CAP_MODE_EXT_FLOWCTL;
 
 		if (test_bit(FLAG_DEFER_SETUP, &chan->flags)) {
+			chan->ident = cmd->ident;
 			l2cap_state_change(chan, BT_CONNECT2);
 			defer = true;
 			chan->ops->defer(chan);
-- 
2.53.0



