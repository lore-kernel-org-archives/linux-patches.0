Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381775;
	b=IPLpbgHtpOu4/YAfcJGHb5ZJs5KPCYgD3yb8b+IPyCAOU2W+LlE5J0LwQFoB3so7FAnh
	 66ybF1oB+Olxw0Y3uHaeuff7F9pnCH9dZ5MSsLDtmh3xrgXr5UZnG4K1o7Sz4gOsjt8MU
	 O2hAD+DG+oeiGzHUAY06Xr2V1cvWJULmk2WXJ6fY+K48++lk2JV0g/02pCAQooEWoRjBy
	 Yr73kaWP5yYhLFu/rwXMrOHlNv7xYlUZjl98Stx0FgwPrq2UWnAhbPMr8vs/8puaW0fm/
	 ulZ+uZkRDYFLqxHsouD9MX/macWoBHc4l6MpmtWqtdXyreg4KGwvv2uo3aeOzEyfjMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381775;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O5lpT02Ft4iZz9yDj4fcnWCtQU9Yde19r4N45rX9sHg=;
	b=GGX3+Fj5rTh9HGrbFT033iar2YnGHhOciGVBdY/RK8ZTAwR0resQTmiZ98tjogLUyamk
	 +vOkbWh98QmwgSxAI2oHa2Q7/AUGlv9ncbZmzcd7n82tTY6xhw0ZTabdgegZTv+AC5XD6
	 rh6C07XC6mBHBPs62unFJ4xlsgDBojYBjXYrrOov7SakS/KXdyVWRhSultwxrIsW6NQLv
	 M2a5xmeSE/rqQKbRlbP4qFmGnpAth0VZDIMFCh2Q/Rc0mF/vkEe2VXKDzBl5gN5Qhhyf6
	 Fl1Qnt2a1LdQUMrdCpnyC4iA8hfcYHwiqIFCN3VsmHLbKO9YEDw2WD8pY9t+mXP6e4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RJEiFPsy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30C8606A322;
	Fri,  4 Dec 2026 10:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RJEiFPsy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B3561F000CE;
	Fri,  4 Dec 2026 10:56:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381775;
	bh=O5lpT02Ft4iZz9yDj4fcnWCtQU9Yde19r4N45rX9sHg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RJEiFPsyubRKwiWXrGCWb4mVg2uwb51kqA82rCF3/Qxat6y9nedJRjEwyrow8S0I1
	 q1/p6rxHmU62GmNRHFSWHq1lZBYhms+fDgP2JJBFOoamxSqIT1EJ+tYZdjG7aeEdfw
	 yaD+zCN57vKbf+Kiwi+wwiu2mfzXr1kgf01zGE4c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 168/703] Bluetooth: L2CAP: Dont use uninitialized EFS in l2cap_parse_conf_rsp()
Date: Fri,  4 Dec 2026 19:01:07 +0900
Message-ID: <20261204100632.353320614@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
index 801367941642d..687967dad5ed0 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -3759,6 +3759,7 @@ static int l2cap_parse_conf_rsp(struct l2cap_chan *chan, void *rsp, int len,
 	unsigned long val;
 	struct l2cap_conf_rfc rfc = { .mode = L2CAP_MODE_BASIC };
 	struct l2cap_conf_efs efs;
+	bool remote_efs = false;
 
 	BT_DBG("chan %p, rsp %p, len %d, req %p", chan, rsp, len, data);
 
@@ -3814,6 +3815,7 @@ static int l2cap_parse_conf_rsp(struct l2cap_chan *chan, void *rsp, int len,
 			if (olen != sizeof(efs))
 				break;
 			memcpy(&efs, (void *)val, olen);
+			remote_efs = true;
 			if (chan->local_stype != L2CAP_SERV_NOTRAFIC &&
 			    efs.stype != L2CAP_SERV_NOTRAFIC &&
 			    efs.stype != chan->local_stype)
@@ -3852,7 +3854,8 @@ static int l2cap_parse_conf_rsp(struct l2cap_chan *chan, void *rsp, int len,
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



