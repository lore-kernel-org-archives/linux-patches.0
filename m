Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383348;
	b=CJoIjw2/Kqq0smv9J6PI2D+FTjSsG4wt0ZkwIhfJC0+Zq7YtCXfB1l90LO9/BHn+p/ij
	 ajQtOLWaIPAbq3I7ebmQC3NpNvyjTArq5i6HGDEv46jQqfaeAMZbQW0WprHrQyVgZq6RN
	 0TWqZzxcTERSnWLSou0JyCT4WKvPttrseKYvn6DgpAVM9kADJpp7cpVnGMUswUuqCO4/e
	 Eik4Ov815hl+2vA4mQwd+M3qAYkfUsQzJi0iuwv2RE98scVLxMqVc4pkPMG40WjaBgwr7
	 qp2kuu+WYQeen7h9snkBl27xxWVL4MTS/461OzDxaPz3fyT8Sg+hXCRpi6Fv95O6Jcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383348;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MWB69sgIDMp0WYd/BxXslYUKj9lHQzZuNxn+IVe5Ej0=;
	b=Q6QL1sc8pOKWOnt6Z9aBiLJiyfHjS+JyR9cTUpgzFNz+1sJ/b1QtN21tKEdbOqtdo0ya
	 CMdFVbTevaB3Bhzs+EtAuhWRSvrUmRdnlixXu/agCSQOTBXeCCeq9DxMXEWjpm1MfsyBb
	 bEqztfReC++gbJjgAjZhYi48Wbcr/nxI9oSyzxaISKR0owEKZT5oWRGShMrli/3crkCSt
	 ixD6PtnwHNblGV33O8m7a+UFbKtld1q+ZU5INrILGTWFrGy/0v42Wx+ZfcClQsy1npMUc
	 /2xWSQbmd/dexZ6KXYDZy2PTllrL6VEfg9HNj38UdFBWhM9Otg1pY7yyi3m8EPPGySw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VeBxIdQo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E09606A322;
	Fri,  4 Dec 2026 11:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VeBxIdQo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE3FA1F000CE;
	Fri,  4 Dec 2026 11:22:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383348;
	bh=MWB69sgIDMp0WYd/BxXslYUKj9lHQzZuNxn+IVe5Ej0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VeBxIdQoJM0DJz26YHSDMFY0GoEdzv0872ORnxtpIN/u/xCh7GwrYcIohzXz9fd6u
	 KK3431QU+MRe6COWDD9IX5EXY17e6vu6EN2SVYgb4WdAXzmfHV2Wi9TI+ovlm30DEq
	 qFc+qAIbuDpSiPbEvgD0LiGZLVynooj3T9NkmC7o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 189/555] Bluetooth: L2CAP: Dont use uninitialized EFS in l2cap_parse_conf_rsp()
Date: Fri,  4 Dec 2026 19:03:52 +0900
Message-ID: <20261204100615.361775986@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

[ Upstream commit cb3251457da29ac1118f130bf45ac696421594a8 ]

The local EFS values were copied from an on-stack struct even when the
response carried no EFS option. Track whether it was received.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-089f015e-6251-4fea-85ef-7d6761e8c457
Fixes: 66af7aaf9edf ("Bluetooth: EFS: parse L2CAP config response")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/l2cap_core.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index 541986a5cf0f7..7325111518a79 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -3727,6 +3727,7 @@ static int l2cap_parse_conf_rsp(struct l2cap_chan *chan, void *rsp, int len,
 	unsigned long val;
 	struct l2cap_conf_rfc rfc = { .mode = L2CAP_MODE_BASIC };
 	struct l2cap_conf_efs efs;
+	bool remote_efs = false;
 
 	BT_DBG("chan %p, rsp %p, len %d, req %p", chan, rsp, len, data);
 
@@ -3782,6 +3783,7 @@ static int l2cap_parse_conf_rsp(struct l2cap_chan *chan, void *rsp, int len,
 			if (olen != sizeof(efs))
 				break;
 			memcpy(&efs, (void *)val, olen);
+			remote_efs = true;
 			if (chan->local_stype != L2CAP_SERV_NOTRAFIC &&
 			    efs.stype != L2CAP_SERV_NOTRAFIC &&
 			    efs.stype != chan->local_stype)
@@ -3820,7 +3822,8 @@ static int l2cap_parse_conf_rsp(struct l2cap_chan *chan, void *rsp, int len,
 				chan->ack_win = min_t(u16, chan->ack_win,
 						      rfc.txwin_size);
 
-			if (test_bit(FLAG_EFS_ENABLE, &chan->flags)) {
+			if (remote_efs &&
+			    test_bit(FLAG_EFS_ENABLE, &chan->flags)) {
 				chan->local_msdu = le16_to_cpu(efs.msdu);
 				chan->local_sdu_itime =
 					le32_to_cpu(efs.sdu_itime);
-- 
2.53.0



