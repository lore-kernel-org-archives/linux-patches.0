Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388913;
	b=NRwrd50KQrFdemqUcRnhZ+nL/YiaIsmqoPaIImugGLEDA7bWbQnKpVAOo8bbgI78C6Fp
	 dtgiq/o7I3IdiVTLzlgPgPD7gpFvMLsIT+gQPFC++q+mRvgndiDTNgeJxIZ1XgBRBRa5R
	 en8gpMUjknl+vXEMq9lhbojeNTSDzcMSZ9uDP7vm5EtxWzCjtst+Jb4DYNYCvgEOHhWDl
	 0dlNIHtssA8N0qF/q52iyPE9NC6gevR0nRy+WMnml8YP9QR01GPgYT3SPU6MfxmWOPAqG
	 vbWubx5zQTwz71zk/UAXg36+XF81rFuM/e6aXhN36OdP2xqdfeinH1yThepNZOQXP6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388913;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+/EYdESsvzmteV9Rwtjpi1NJ1fG2pWSyTwWQkbWT9QQ=;
	b=Vm5nVFiTTRvKnTWdni+sednrTJ8BE7eG5V3MeK86aiuoVAdMk99GEAy8OyZj7miLReun
	 4QUFKSt6iZ4+ZNOESt0RtNAom0B3WKS2TXaQluz5HUdIkAHGhtj2DaH4dTy39h+jKS5ml
	 fldwY0BXi6ofLcGXBu2b5997ruMcL7C/Prl4l2HcjVSyKi4/6L9vLIfUc4hvZvip62+RB
	 pJfg8cfbN34V2mxOFkShOtiVpnhMJ4wJ9zFcOxKVXIhst5GeoobbwrVvzAbP1XFIx4h/x
	 BXvtEiqL2m7jJRYaWSuhNdxzKWqRP9q1qW4/hPzWgax2oofUOEQLsaUrZjcacWYSJ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x9yOBDjO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1B7606A32F;
	Fri,  4 Dec 2026 12:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x9yOBDjO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DDA51F0092C;
	Fri,  4 Dec 2026 12:55:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388912;
	bh=+/EYdESsvzmteV9Rwtjpi1NJ1fG2pWSyTwWQkbWT9QQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=x9yOBDjOFXSBkvIRRGDNB79IVsCRuNw8PQgs0ZT8Wdr3ry4QRpiKA6B6523L9esFU
	 D+1bpSr/1NNJTi5gVciAoyxdFJAIbRgVSC2aohwvaNUnd1iNT7FAfQjGG65gpn4zYV
	 m5NPZn0CfDm1wrf1OCTVM2QnlwujX7tE/sceSQWo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0796/1059] Bluetooth: L2CAP: Dont use uninitialized EFS in l2cap_parse_conf_rsp()
Date: Fri,  4 Dec 2026 19:05:27 +0900
Message-ID: <20261204100704.648390749@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
index 1d5365b14ec3c..cb85493110039 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -3721,6 +3721,7 @@ static int l2cap_parse_conf_rsp(struct l2cap_chan *chan, void *rsp, int len,
 	unsigned long val;
 	struct l2cap_conf_rfc rfc = { .mode = L2CAP_MODE_BASIC };
 	struct l2cap_conf_efs efs;
+	bool remote_efs = false;
 
 	BT_DBG("chan %p, rsp %p, len %d, req %p", chan, rsp, len, data);
 
@@ -3776,6 +3777,7 @@ static int l2cap_parse_conf_rsp(struct l2cap_chan *chan, void *rsp, int len,
 			if (olen != sizeof(efs))
 				break;
 			memcpy(&efs, (void *)val, olen);
+			remote_efs = true;
 			if (chan->local_stype != L2CAP_SERV_NOTRAFIC &&
 			    efs.stype != L2CAP_SERV_NOTRAFIC &&
 			    efs.stype != chan->local_stype)
@@ -3814,7 +3816,8 @@ static int l2cap_parse_conf_rsp(struct l2cap_chan *chan, void *rsp, int len,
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



