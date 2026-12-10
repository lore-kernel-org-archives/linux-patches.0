Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910114;
	b=dX5663F4nhQhJM+xL7mAPCF3NaBjlA1tbeFkCOPhPu3gm6A66t7aHiroER0ohN7OOClM
	 7R9Z7x/aAE+1fwS3LUJAdFyw6mcvT2nzxWgN7qL80OoErMgWNb/rKWaqkF1FegfUsPUnz
	 XzjgGDFZnPm6rnVCjCTdatBAaSnBewGIaySsljChzqhrAQMRWZPeq64TgV+Cl0rgiJ8JO
	 9Z4FBIFUyvYEGbP36YX9wle9JwrJKpP3+Z+aV+/oK3dy31EhFvohQza2F7Tav4MnzGLaO
	 XPfBPUBxMcVxRJgl9IDuSJm18f/E8hEbA3Iubi/b8k9ZlLzkjmyzFYoF81WyV5T5WLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910114;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6Pwb5tmuyJzQ1acA9JwlGv0qspRk+pdXBPbFyXShsCU=;
	b=luyz4mBT77siaAgvoJzHB1BBjXa/9SqRRfv/MR5qUrlpOFRQLnGzQ7MlpVh9sINzLyR7
	 jDF//p4fz9xuz2uA3pFebnRiDrxZgeE6X4nSATXwQS3KGAis1XZz8loh0r52q70BmIMmg
	 ketBFuBugIy0jIwn8WnOJx2tWELItXlqQP/bEyXpo6nbZWtJsXqXXF7YqCe23dgjhRfrv
	 JwtlFz0BCld6Ki0WFgSmRTVLyJ/tuv/F27emhA+Mcrq9ssw7YHOpbeCyUxrvn3TAXOAxz
	 UVNCyM7n4gqD6nAW2G3jfdrFQ0v90nZx/FlsQ8//P1UTTYILHfxAt19Y5smQt1Vq5gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CAxslbIc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653DE606A696;
	Thu, 10 Dec 2026 13:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CAxslbIc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 794391F00A25;
	Thu, 10 Dec 2026 13:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910114;
	bh=6Pwb5tmuyJzQ1acA9JwlGv0qspRk+pdXBPbFyXShsCU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CAxslbIcuHrvVCwqCIO1SEVh8oJJngI41BCVvzr/UX7L2waogDfQBJ3jWOn+GlyKE
	 b19w7MTG23cbF/3SRwX6nUbTljFsyp73YiVRxIsg0kJeWdLDdvi/j/qVuo+DtKdTrV
	 EBFrobK/YLpRLM6v3buGh7DcOnTcwt0C8JZQeIPU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bernard Pidoux <bernard.f6bvp@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 001/588] rose: answer a packet on a logical channel we do not know
Date: Thu, 10 Dec 2026 14:31:13 +0100
Message-ID: <20261210134032.018211351@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Bernard Pidoux <bernard.f6bvp@gmail.com>

rose_route_frame() drops any packet, other than a Call Request, that
comes in on a logical channel with neither a socket nor a through route.
The neighbour is not told, so it keeps a call we no longer have: Data,
RR, Reset Request and the like on a dead call get no answer at all, and
the call stays open on the other side.

The same holds on a through route of which one half is already gone and
for which we wait for the Clear Confirmation of the other half: a Clear
Request crossing ours is dropped, and the route then stays for good.

With routing turned off, the opposite happens: every such packet gets a
Clear Request, even a Clear Confirmation, which may bring another Clear
Request back from a neighbour that does not know the channel either.

Clear the channel for any packet other than a Clear Request or a Clear
Confirmation (local procedure error, diagnostic 36: packet on unassigned
logical channel), and say nothing to those two. A Clear Request on an
unknown channel is not confirmed: a Linux neighbour without this patch
and with net.rose.routing_control set to 0 answers a Clear Confirmation
on a channel it does not know with a Clear Request, and the two nodes
would then exchange Clear Requests and Clear Confirmations without end.
That neighbour frees the channel when its T3 expires, as today.
On a half route, the route is known: treat a Clear Request as the end
of the route, confirm it and remove the route.

Tested on two QEMU guests (KASAN, lockdep) linked by KISS: A speaks ROSE
itself over an AX.25 socket, B runs the module.

  packet from A on an unknown LCI  before         after
  Data, RR, Reset Request          nothing        Clear Request 0x13/36
  Clear Request                    nothing        nothing
  Clear Confirmation               nothing        nothing
  routing off: Data, RR, Reset     Clear Request  Clear Request 0x13/36
  routing off: Clear Request       Clear Request  nothing
  routing off: Clear Confirmation  Clear Request  nothing

When A plays an unpatched neighbour with routing_control set to 0 (it
answers every packet on the channel with a Clear Request) and sends one
Clear Request on a free channel, B sends nothing back; with v1 of this
patch, B sent 785 Clear Confirmations in 6 s.

The half route part is unchanged from v1, where it was tested: a Clear
Request crossing ours is confirmed and the route removed, where it was
dropped and the route kept before.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Bernard Pidoux <bernard.f6bvp@gmail.com>
Assisted-by: Claude:claude-opus-5-5
(cherry picked from commit 7d6fb7e4d14f62ac4604f7f53602275a063e7d97)
[ v2: don't confirm a Clear Request on an unknown logical channel; this
  folds in the mod-orphan follow-up "rose: don't confirm a Clear
  Request on a logical channel we do not know", pull request #110, not
  merged yet ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/rose.h    |  1 +
 net/rose/rose_link.c  | 32 ++++++++++++++++++++++
 net/rose/rose_route.c | 62 +++++++++++++++++++++++++++++++++++++++----
 3 files changed, 90 insertions(+), 5 deletions(-)

diff --git a/include/net/rose.h b/include/net/rose.h
index b60d2dd5d2995..996732bf613d8 100644
--- a/include/net/rose.h
+++ b/include/net/rose.h
@@ -241,6 +241,7 @@ void rose_link_rx_restart(struct sk_buff *, struct rose_neigh *,
 			  unsigned short);
 void rose_transmit_clear_request(struct rose_neigh *, unsigned int,
 				 unsigned char, unsigned char);
+void rose_transmit_clear_confirmation(struct rose_neigh *neigh, unsigned int lci);
 void rose_link_restart(struct rose_neigh *neigh);
 void rose_link_bring_up(struct rose_neigh *neigh);
 void rose_transmit_link(struct sk_buff *, struct rose_neigh *);
diff --git a/net/rose/rose_link.c b/net/rose/rose_link.c
index 7fbdf9c97cc68..52bd2a8ef61f8 100644
--- a/net/rose/rose_link.c
+++ b/net/rose/rose_link.c
@@ -339,6 +339,38 @@ void rose_link_bring_up(struct rose_neigh *neigh)
 	rose_start_t0timer(neigh);
 }
 
+/*
+ * This routine is called when a Clear Confirmation is needed outside of the
+ * context of a connected socket.
+ */
+void rose_transmit_clear_confirmation(struct rose_neigh *neigh, unsigned int lci)
+{
+	struct sk_buff *skb;
+	unsigned char *dptr;
+	int len;
+
+	if (!neigh->dev)
+		return;
+
+	len = AX25_BPQ_HEADER_LEN + AX25_MAX_HEADER_LEN + ROSE_MIN_LEN + 1;
+
+	skb = alloc_skb(len, GFP_ATOMIC);
+	if (!skb)
+		return;
+
+	skb_reserve(skb, AX25_BPQ_HEADER_LEN + AX25_MAX_HEADER_LEN);
+
+	dptr = skb_put(skb, ROSE_MIN_LEN + 1);
+
+	*dptr++ = AX25_P_ROSE;
+	*dptr++ = ((lci >> 8) & 0x0F) | ROSE_GFI;
+	*dptr++ = ((lci >> 0) & 0xFF);
+	*dptr++ = ROSE_CLEAR_CONFIRMATION;
+
+	if (!rose_send_frame(skb, neigh))
+		kfree_skb(skb);
+}
+
 void rose_transmit_link(struct sk_buff *skb, struct rose_neigh *neigh)
 {
 	unsigned char *dptr;
diff --git a/net/rose/rose_route.c b/net/rose/rose_route.c
index d23f8d30067ba..a76b70135c633 100644
--- a/net/rose/rose_route.c
+++ b/net/rose/rose_route.c
@@ -994,6 +994,34 @@ static bool rose_same_call(const struct rose_route *rose_route,
 	       ax25cmp(&facilities->source_call, &rose_route->dest_call) == 0;
 }
 
+/*
+ *	A packet for a logical channel we have no call on, neither a socket
+ *	nor a through route: tell the neighbour, as X.25 does, so that it
+ *	does not keep a dead call. Any packet gets a Clear Request (local
+ *	procedure error, diagnostic 36: unassigned logical channel), except
+ *	the two that end a call.
+ *
+ *	A Clear Request is not confirmed, although X.25 would: a Linux
+ *	neighbour without this code and with routing_control off answers
+ *	a Clear Confirmation on a channel it does not know with a Clear
+ *	Request, and the two would go on for ever. The neighbour frees the
+ *	channel when its T3 expires.
+ *	Never called for a Call Request.
+ */
+static void rose_unknown_lci(struct rose_neigh *rose_neigh, unsigned int lci,
+			     unsigned short frametype)
+{
+	switch (frametype) {
+	case ROSE_CLEAR_REQUEST:
+	case ROSE_CLEAR_CONFIRMATION:
+		break;
+	default:
+		rose_transmit_clear_request(rose_neigh, lci,
+					    ROSE_LOCAL_PROCEDURE, 36);
+		break;
+	}
+}
+
 /*
  *	Route a frame to an appropriate AX.25 connection.
  *	A NULL ax25_cb indicates an internally generated frame.
@@ -1109,7 +1137,11 @@ int rose_route_frame(struct sk_buff *skb, ax25_cb *ax25)
 		}
 
 	if (!sysctl_rose_routing_control) {
-		rose_transmit_clear_request(rose_neigh, lci, ROSE_NOT_OBTAINABLE, 0);
+		if (frametype == ROSE_CALL_REQUEST)
+			rose_transmit_clear_request(rose_neigh, lci,
+						    ROSE_NOT_OBTAINABLE, 0);
+		else
+			rose_unknown_lci(rose_neigh, lci, frametype);
 		goto out;
 	}
 
@@ -1174,7 +1206,17 @@ int rose_route_frame(struct sk_buff *skb, ax25_cb *ax25)
 				res = 1;
 				goto out;
 			} else {
-				if (frametype == ROSE_CLEAR_CONFIRMATION)
+				/*
+				 *	The other half is gone and we wait for
+				 *	the Clear Confirmation of this one. A
+				 *	Clear Request crossing ours ends the
+				 *	route too: confirm it.
+				 */
+				if (frametype == ROSE_CLEAR_REQUEST)
+					rose_transmit_clear_confirmation(rose_neigh,
+									 lci);
+				if (frametype == ROSE_CLEAR_CONFIRMATION ||
+				    frametype == ROSE_CLEAR_REQUEST)
 					rose_remove_route(rose_route);
 				goto out;
 			}
@@ -1225,7 +1267,17 @@ int rose_route_frame(struct sk_buff *skb, ax25_cb *ax25)
 				res = 1;
 				goto out;
 			} else {
-				if (frametype == ROSE_CLEAR_CONFIRMATION)
+				/*
+				 *	The other half is gone and we wait for
+				 *	the Clear Confirmation of this one. A
+				 *	Clear Request crossing ours ends the
+				 *	route too: confirm it.
+				 */
+				if (frametype == ROSE_CLEAR_REQUEST)
+					rose_transmit_clear_confirmation(rose_neigh,
+									 lci);
+				if (frametype == ROSE_CLEAR_CONFIRMATION ||
+				    frametype == ROSE_CLEAR_REQUEST)
 					rose_remove_route(rose_route);
 				goto out;
 			}
@@ -1238,8 +1290,8 @@ int rose_route_frame(struct sk_buff *skb, ax25_cb *ax25)
 	 *	1. The frame isn't for us,
 	 *	2. It isn't "owned" by any existing route.
 	 */
-	if (frametype != ROSE_CALL_REQUEST) {	/* XXX */
-		res = 0;
+	if (frametype != ROSE_CALL_REQUEST) {
+		rose_unknown_lci(rose_neigh, lci, frametype);
 		goto out;
 	}
 
-- 
2.53.0



