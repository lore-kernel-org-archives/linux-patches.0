Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433850;
	b=rx0WZRtxV8FpnWDx+6liXvojb7beJLp/YaIE0O8NSZKNX4qqTQmTN5qFXSqLvdebxeNK
	 FICjEdGMbMsucQ7USRXDFXrM2v3z12CVFEHDqrqi++GfZl87fgQobWnmkntkx9Cnkggzd
	 lUDtbQdpWoWWzPvjJCdboIHkjBCL48Jt3YeIjRSTDyCBmoToss6CXksqCgT89yk1rcimp
	 BZynlLZfmaDuQxmOxXA2RXc4c6unEqD8HeTD/D8FSrmuqfyv+KkPaGECx8AthihuGDsTw
	 PY6r0+DjyxK1ojwrvAIUPXCWRdARs2xHQ+IifonceRW4QwnKBSpmGvfBpuluhY7cLNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433850;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WtxiETmbwNbFk+l5fRjmZMaVH/+NsD/ifJ8N6VBggE0=;
	b=berrfbS3AxJ3IIRJhd1Te9y0KdYQw5AScse9Kbh5hxbnyXc+o52zt3WwhvNijleu1rHS
	 WFTGzXI4axyGcONukGtruhf4Gz+0hJ/B9dpVbCGjVGD7J4ri3WnGFsWdT0WnRbwEkG/sC
	 YNhXsZRteavUiRUAwuaapZVqkmg3Y6lYRvl/vqNetJOCPYsuUWTlJHONUzsJaKQw6NgHr
	 YLmB22BVvbQZK7jwg5pf2d3ZeiOZCuwibysBzuofg32gIuVHrfKZr7zp5fUkUz5zggkC3
	 d6XKw+A7r5ob/mgOEIxzyMncidpb/r1bud0dpOpe0K6RPBxC1IjrLfuQGkrG2dpRczg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AMLq9kap;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1032606A31D;
	Wed, 16 Dec 2026 15:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AMLq9kap
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00DD31F00936;
	Wed, 16 Dec 2026 15:10:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433850;
	bh=WtxiETmbwNbFk+l5fRjmZMaVH/+NsD/ifJ8N6VBggE0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AMLq9kapLbWjlARcnrgp2ZZqiniZG86GItL161khTdnk74oiK4Hj4MeI/U27BLzkn
	 A0Z3ajHS3dSZxk0vZQ3ZJUU4ofVQdbPoL3wk8b1gh3Rb/3HoPrGMypvXc6COnxbqd7
	 6NWOx0Zaazj2Oc7A5XZoEaAe0qeaTClEqnbi0txU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Omar Ramadan <omar@blockcast.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0343/1124] amt: reject a gateway Query or Data from 0.0.0.0 before a relay is learned
Date: Wed, 16 Dec 2026 15:41:24 +0100
Message-ID: <20261216145351.029660623@linuxfoundation.org>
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

From: Omar Ramadan <omar@blockcast.net>

[ Upstream commit b4fa7f8daed658c122bf0407dca9d5a26863f37c ]

A gateway's amt_rcv() admits a Membership Query or Multicast Data
message when "saddr != remote_ip" is false. remote_ip is 0 before
discovery has learned a relay (and is reset to 0 by amt_dev_open(), by
amt_dev_stop(), and when the gateway gives up after its Requests go
unanswered), so a packet whose source is 0.0.0.0 would otherwise pass
the equality check and could spoof a Query or inject multicast data.
IPv4 input accepts a 0.0.0.0 source only on a limited broadcast or a
link-local (224.0.0.0/24) multicast destination, so the sender has to be
on the gateway's link.

A forged Query must also carry the gateway's nonce. That is 0 until the
next discovery tick re-randomizes it, because amt_dev_open() and the
give-up path in amt_event_send_request() zero amt->nonce along with
remote_ip. The Query handler then sets ready4 or ready6, mac and qi, and
moves the gateway to AMT_STATUS_RECEIVED_QUERY. From there
amt_event_send_discovery() returns early and amt_advertisement_handler()
rejects every Advertisement, so discovery stays blocked until the
Request retries run out and the device is back in AMT_STATUS_INIT with
nonce 0. The Data check is defense in depth: amt_multicast_data_handler()
already requires AMT_STATUS_SENT_UPDATE, which a gateway with no relay
reaches only after such a forged Query, or in the short window in which
the give-up path has cleared remote_ip but not yet reset the status.

Reject both when no relay is learned: a 0 remote_ip must match nothing, so
guard the check with !remote_ip. A Query is queued before its event worker
processes it, so the relay address can also change in that window. Recheck
the packet source against the current remote_ip in the handler and discard
stale Queries. Discovery is unaffected because Relay Advertisements are
validated against discovery_ip, not remote_ip.

Found by code inspection while writing the IPv6 receive path for the
AMT IPv6 outer transport; not triggered at runtime. The Sashiko AI
review of an earlier posting pointed out the nonce condition, the
blocked discovery and that the Data check is defense in depth.

Fixes: cbc21dc1cfe9 ("amt: add data plane of amt interface")
Fixes: 30e22a6ebca0 ("amt: use workqueue for gateway side message handling")
Signed-off-by: Omar Ramadan <omar@blockcast.net>
Link: https://patch.msgid.link/20261110210538.217936-4-omar@blockcast.net
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/amt.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index a56248d0ed07d..2ef1153563d2d 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -2516,6 +2516,10 @@ static bool amt_membership_query_handler(struct amt_dev *amt,
 	if (amtmq->reserved || amtmq->version)
 		return true;
 
+	/* A deferred query may outlive a relay address change. */
+	if (ip_hdr(skb)->saddr != READ_ONCE(amt->remote_ip))
+		return true;
+
 	if (amtmq->nonce != amt->nonce)
 		return true;
 
@@ -2994,7 +2998,7 @@ static int amt_rcv(struct sock *sk, struct sk_buff *skb)
 			}
 			goto out;
 		case AMT_MSG_MULTICAST_DATA:
-			if (saddr != remote_ip) {
+			if (!remote_ip || saddr != remote_ip) {
 				netdev_dbg(amt->dev, "Invalid Relay IP\n");
 				err = true;
 				goto drop;
@@ -3005,7 +3009,7 @@ static int amt_rcv(struct sock *sk, struct sk_buff *skb)
 			else
 				goto out;
 		case AMT_MSG_MEMBERSHIP_QUERY:
-			if (saddr != remote_ip) {
+			if (!remote_ip || saddr != remote_ip) {
 				netdev_dbg(amt->dev, "Invalid Relay IP\n");
 				err = true;
 				goto drop;
-- 
2.53.0



