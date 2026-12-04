Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380085;
	b=2i57qJMASXeSb+XQZyY9TjCf7OcC5o3zCPr0Lo1NRhviqhQCRcaNc3DkK+e5G9Z02KU5
	 yjZtkWhnXQpRBEW9+aV4DZkTwM+q+j61Egx/y/8xCSXRfl6BZMoq8aFhbGDX5uiroyCro
	 1W7MozwUoQHevyJrr0Ldjk44R27BS+g2eQ6Q6axbH0P3EEZevHmlQ7XXiHpsL58pV/jkN
	 AVangxodzaJAoFUkkIE1hMj+3LIfoLaV416v1/pi6/MLLYjOieRKVBKCtcBpgrubJeYsw
	 qUQRE/YykCkZtNHmz9NiswPBWOgrG8OWCT5uE8XBejWGOxVT0G0OAv6xc1iCiQnhhCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380085;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5SFc/N0S0HLX+DMoO5HcvW/ripKb2GujSs3mhlB3ugo=;
	b=k9FqtZaHdT/bg8cqJgUx8gzhXh0K7eVxyr0iWEbhNQl8bDE2bRk24tWZel7BYbtP+PKP
	 lCIc3kYOPcBuLW0NmC8gxv5Svud7byVWlRaINYZ//sx9sAv4my4zl/LgE4LMvmMrCz8uE
	 npYnrL6SdgtbDWNZi6mCpsPnyR1Ysag0Uk2Ges/dzb57/vI3aSHiBJEo12qhtcBX4sMlq
	 +NPjQ1BvBx807BrF7BVIU5mUVl8Mso+edXRgVe7qizdHKmr+AnXEmalDhbYZgNNDU/Y1x
	 z/mQAxbYBdzkaqffEKE+U6UMM2EGtrgAQ9rFpEa9HiWTKwLRvUiTcfQPGqFzEhyQhtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oZJRd8IL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B90606A69A;
	Fri,  4 Dec 2026 10:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oZJRd8IL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F6341F00897;
	Fri,  4 Dec 2026 10:28:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380085;
	bh=5SFc/N0S0HLX+DMoO5HcvW/ripKb2GujSs3mhlB3ugo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oZJRd8ILYtLUGgogtoYvmbkKM8IBEGXsCwBijl/YHRnZ4fKJzppZsTVCGNHy7JdKB
	 j5HzfPYF/B+UygkB0uU/7FdFdAlqWrK9lZY1AWV0fuRy5Y2cXNh3Ye7Z/htBy2h0kJ
	 zjZ/28FT3Vw0dtSfGWsK9m534uUScKoJvccf32AY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 119/742] Bluetooth: L2CAP: Dont use uninitialized EFS in l2cap_parse_conf_rsp()
Date: Fri,  4 Dec 2026 18:59:43 +0900
Message-ID: <20261204100638.290129481@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
index 59ae6ee4ff345..6eb919f943b49 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -3805,6 +3805,7 @@ static int l2cap_parse_conf_rsp(struct l2cap_chan *chan, void *rsp, int len,
 	unsigned long val;
 	struct l2cap_conf_rfc rfc = { .mode = L2CAP_MODE_BASIC };
 	struct l2cap_conf_efs efs;
+	bool remote_efs = false;
 
 	BT_DBG("chan %p, rsp %p, len %d, req %p", chan, rsp, len, data);
 
@@ -3860,6 +3861,7 @@ static int l2cap_parse_conf_rsp(struct l2cap_chan *chan, void *rsp, int len,
 			if (olen != sizeof(efs))
 				break;
 			memcpy(&efs, (void *)val, olen);
+			remote_efs = true;
 			if (chan->local_stype != L2CAP_SERV_NOTRAFIC &&
 			    efs.stype != L2CAP_SERV_NOTRAFIC &&
 			    efs.stype != chan->local_stype)
@@ -3898,7 +3900,8 @@ static int l2cap_parse_conf_rsp(struct l2cap_chan *chan, void *rsp, int len,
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



