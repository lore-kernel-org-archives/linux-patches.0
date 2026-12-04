Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379738;
	b=lQMOWlXV3wOMTNY69Esle7pSQUf+aHnj7wMLWobmtNY+lcz/rD4nkSPulwwdyxgewyv8
	 rwxylGA0Hb9M1kyOtUO9ucGWXNndOrsUqjAak+YWUkhvNrnNnjlluqAgN9V2T0cdg2vtW
	 lM8TODiljuFXz/B2B+1p7u75SnNDdAS5zspCG9QFfdJ6ta5K6BLt1OAqTddgPAt193I16
	 s57TiNY4vQJzrfsS+5NXEY6FNQwTfSQ7R8Mbzk0+p8+2puFUUrxCT5zWPQFCPtaDYf7Q+
	 WuBLKxCPjUMrR+pYfPoix3vVgBTs0AbjqFZt35Ti5k3ACezo/Mx4/sllvouFLC4m3LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379738;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A/6Q4l27jRZNdcqjNKrrC96qeugNxpJ7tsQ3x3kIJ2U=;
	b=RzG3aUcaOPkP4BF5ln06VhavWOdKWttsb4+xUOScgACb7pHDhyrcT5cbEVkANfsV8tvl
	 24hplGAvklAKzBLQOd0XlP9rTxf8BC7Uv6fTQH1ZYvso57HNNdsl0twLG1dn1ptTFyFuQ
	 L331tUta5xxo9Ky94tp024gFK8Dgbne4C/zZu/ZPHWjfa3EZiDLnlSW70+ZmDrZd3xsr7
	 q/BgUi+c4K8o1tURDM0leL9wdrZf19YrKjzEOR4nvAIUDFOJnLBjMxH0cnP7jmsECzJCS
	 k4kqdAwqgBuDv53kMOqSomHhWnwNgLT1f3RKguwx/LGbXue2OwApJtIssS2jU270PCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VcOMG8Hm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82582606A322;
	Fri,  4 Dec 2026 10:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VcOMG8Hm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F11811F000CE;
	Fri,  4 Dec 2026 10:22:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379738;
	bh=A/6Q4l27jRZNdcqjNKrrC96qeugNxpJ7tsQ3x3kIJ2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VcOMG8HmloK4EQj8eDZtnt0aUByDQfvwsUzrISWxkaM7fx2q7R8Zmcr/320dLVAQD
	 A9HxNFnV1h6Gy2TnG4Jp9qJ30gVkpNTLQo6qJMACCk9b0uajzY7sSWt+gr4j8qPYJk
	 KuOFU+oL8aIUwPTkz4FigCioVr+I1aIVe7gsbjvY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Giovanni Vignone <gio@octane.security>,
	Shubham Antil <shubham@octane.security>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0041/1167] xfrm: zero-initialise km_event in the replay-notify path
Date: Fri,  4 Dec 2026 18:51:08 +0900
Message-ID: <20261204100703.122919339@linuxfoundation.org>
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

From: Shubham Antil <shubham@octane.security>

[ Upstream commit e35a12dffd5da67b6ca12bd23eebdd0570592205 ]

xfrm_replay_notify(), xfrm_replay_notify_bmp() and
xfrm_replay_notify_esn() declare a struct km_event on the stack and
initialise only its .event and .data.aevent fields, leaving .seq and
.portid uninitialised. build_aevent() then builds the XFRM_MSG_NEWAE
message with those fields:

  nlmsg_put(skb, c->portid, c->seq, ...)

so the netlink header of a replay event carries uninitialised stack
values rather than defined ones. This was confirmed at runtime rather
than by inspection alone: the .seq and .portid carried in that header
hold values that nothing in the replay path assigns.

The request-driven paths set these header fields from the requester
(xfrm_get_ae() / xfrm_new_ae()); only the kernel-originated replay path
leaves them unset. Zero-initialise the event so the header fields are 0,
the correct value for a kernel-originated notification.

Fixes: f8cd54884e67 ("[IPSEC]: Sync series - core changes")
Reported-by: Giovanni Vignone <gio@octane.security>
Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Shubham Antil <shubham@octane.security>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/xfrm_replay.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/xfrm/xfrm_replay.c b/net/xfrm/xfrm_replay.c
index 7f52bb2e14c13..ad54fe0b89ada 100644
--- a/net/xfrm/xfrm_replay.c
+++ b/net/xfrm/xfrm_replay.c
@@ -40,7 +40,7 @@ static void xfrm_replay_notify_esn(struct xfrm_state *x, int event);
 
 void xfrm_replay_notify(struct xfrm_state *x, int event)
 {
-	struct km_event c;
+	struct km_event c = {};
 	/* we send notify messages in case
 	 *  1. we updated on of the sequence numbers, and the seqno difference
 	 *     is at least x->replay_maxdiff, in this case we also update the
@@ -304,7 +304,7 @@ static void xfrm_replay_advance_bmp(struct xfrm_state *x, __be32 net_seq)
 
 static void xfrm_replay_notify_bmp(struct xfrm_state *x, int event)
 {
-	struct km_event c;
+	struct km_event c = {};
 	struct xfrm_replay_state_esn *replay_esn = x->replay_esn;
 	struct xfrm_replay_state_esn *preplay_esn = x->preplay_esn;
 
@@ -356,7 +356,7 @@ static void xfrm_replay_notify_bmp(struct xfrm_state *x, int event)
 static void xfrm_replay_notify_esn(struct xfrm_state *x, int event)
 {
 	u32 seq_diff, oseq_diff;
-	struct km_event c;
+	struct km_event c = {};
 	struct xfrm_replay_state_esn *replay_esn = x->replay_esn;
 	struct xfrm_replay_state_esn *preplay_esn = x->preplay_esn;
 
-- 
2.53.0



