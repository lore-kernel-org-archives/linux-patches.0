Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386247;
	b=BcInqE+kNg/GJ4EK4LZ/jmHDLJzx4rCpQs7CZUMx7r3d0loLtLBiEJdboxguWPw/UJs9
	 QRh7M/5tK+ohJgQmKp+Qc9qiPVPXVHeSGxYH3/CMKlwSfz+gaZKrzmQehkbx4gzvz8J/i
	 2IP4iO+ExJHBaOOuxWdqfybtbbltvhYh9XkZeVc8AhvfCQZfsjId5/Xpz+jYY2Vo9N2yA
	 5lrtbwXNhO3vqYKnnsPIzhaGLw7RMjtQ199ryZBvJ+KUjV9NRAEkI+bLloLH58YUrkCTW
	 lltxF3NmpsH6E234r8gRkZ5aoJoYbqbiJ50w8AjF+GnifcvjRF/AcyqmBPcAWfrSlig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386247;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S2bviJN9y4h4JyJ+KcHco9K/3Y7rrPFt3/Busp3hjKk=;
	b=w+lh8L2uWbm9L5Q6iW/wP8/AhqL8QP85elFzmqMGhxjmUe+hqY4Vg4LvSaN2ViEXM7gU
	 M+RHLYOgEcLFWSN2fniOQbUK1IYlZOtb/DtQr5RySQ4xVDZtdF5wCv1bkzPavUap64Vha
	 NODjBT9IuPlDROWohhji8GzApFSTebPgrgXq2KBk6SKopkHsHPa3c7velgW+hRjmGlIZt
	 zOdaRCJ12hwv8Dzau08xoaX1Rqe7QUYhOTk7K17I9LvEED8eXd79Tf3rxnfGL8Tx6y6Jp
	 yzE0UV8oolsWd944P1njNPDTOl3cgsuLTb63Le/gXKmbjjSyIa3Abjb0+AiF7OvpJEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lINwmsyY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F9D606A32C;
	Fri,  4 Dec 2026 12:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lINwmsyY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63D431F0092C;
	Fri,  4 Dec 2026 12:10:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386246;
	bh=S2bviJN9y4h4JyJ+KcHco9K/3Y7rrPFt3/Busp3hjKk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lINwmsyYyJcqGEiORWPKGgye6xp7GeIUj5iHfURF9jyT8kmV96DCueQCluZ89zQ2A
	 eyellnSVNQ9ftUJ7L+DkMzOMu8iZGOosUX7KTyeNcfZI0gwrwBir/fGN4QmXLjv8wL
	 t7fFyxpJFiKDbVSd8O/CBmBAe621RFjiezqQlMm8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0884/1167] Bluetooth: L2CAP: Dont use uninitialized EFS in l2cap_parse_conf_rsp()
Date: Fri,  4 Dec 2026 19:05:11 +0900
Message-ID: <20261204100725.200051695@linuxfoundation.org>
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
index 92aaa06fb613b..e8159a5275ac7 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -3712,6 +3712,7 @@ static int l2cap_parse_conf_rsp(struct l2cap_chan *chan, void *rsp, int len,
 	unsigned long val;
 	struct l2cap_conf_rfc rfc = { .mode = L2CAP_MODE_BASIC };
 	struct l2cap_conf_efs efs;
+	bool remote_efs = false;
 
 	BT_DBG("chan %p, rsp %p, len %d, req %p", chan, rsp, len, data);
 
@@ -3767,6 +3768,7 @@ static int l2cap_parse_conf_rsp(struct l2cap_chan *chan, void *rsp, int len,
 			if (olen != sizeof(efs))
 				break;
 			memcpy(&efs, (void *)val, olen);
+			remote_efs = true;
 			if (chan->local_stype != L2CAP_SERV_NOTRAFIC &&
 			    efs.stype != L2CAP_SERV_NOTRAFIC &&
 			    efs.stype != chan->local_stype)
@@ -3805,7 +3807,8 @@ static int l2cap_parse_conf_rsp(struct l2cap_chan *chan, void *rsp, int len,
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



