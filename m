Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385957;
	b=UjwpCLDO3sNar5cOBf5kA1H7XolU9nli8+5Z14mjZSQX6Ypx6kkdOZdpt+Z7HwW/RSD5
	 nmtuM421d6HT4q01R/V7RA0PA1f0Eya7VDae9GH9CBlis1B6csTGh1by2IfnGnXp5rlZ4
	 MB7r49/jGfVQq1wpqlfwNabTP+Lv9xImfwLL9Ray2uXVquBin04sQ7Cznt8HXu3c8I4l0
	 vOC8JN7oTUlGww3+Gqr2MQnVZ8K/XTP4YOTfD2jxBnqQkl7/f1s7IoOJUTbd7ERpuGtyo
	 DXhAbQyV1KY6BMuXFn5gWNb9Cys8SeBQtuHkSqawVXE8COGYz+aWHqi0H1Yt2EN20VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385957;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t+xx35XNXVDDShtS5A1T4Z9tMbQxnrmg+LtQTi9ViXE=;
	b=t/37FnjR65sVMRsFi+9GIduct34GH7K3jWMwXEmaYXB5w1wkYM0QbKOJBrJbvgJwp64s
	 HUuo81ijgGkxsQzJAJDMtUIhxtu/lr8gKAiy/oWdeZ9untp0n+IwSA5Kei/GivjmpBcjk
	 h94hpMocFz2S6WnqoK7dCL7mAucsBotSDk3TIz83Nfv6D0qDCd6eBvA6rqwZQZcwFgdh1
	 BmifHU0xhvNUuIv6tRt+ywrJ/qpRqDKnLLtVvBY1r6xswnxvU9vRu16yLyLCA2m/o2sbK
	 nkT+08qKDzm5jAhKwLX4c434ANvVXSpqIrFhQ+HZJkdtIVYce27p5rKXk1f2gaIrYyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XCY1Jwln;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A37606A32C;
	Fri,  4 Dec 2026 12:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XCY1Jwln
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C3421F000C2;
	Fri,  4 Dec 2026 12:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385957;
	bh=t+xx35XNXVDDShtS5A1T4Z9tMbQxnrmg+LtQTi9ViXE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XCY1JwlniuXx+zLiNGtUzYqquQ3YubSWqgfCozwGM/P56R3OhNPA9rM+srEv17HDp
	 E6lZ9kNe/X+XnykFNJSuE+F4I++MaPhEOrezu//rx9XApyWPLiPKUyqIqQTkrJ1Lo7
	 ljUM+/WKsE/e+HKxNKwlIkdg+lvXYPol3DpZJh58=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0723/1167] net: gro: do not undo remote checksum offload on merged packets
Date: Fri,  4 Dec 2026 19:02:30 +0900
Message-ID: <20261204100720.906465722@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@kernel.org>

[ Upstream commit c817ec1b06875b98460fbd19591be541bc3fa924 ]

skb_gro_flush_final_remcsum() calls skb_gro_remcsum_cleanup() to undo
the checksum adjustment done by skb_gro_remcsum_process() when the
packet was not consumed by GRO.

When the inner handler merged the packet (NAPI_GRO_CB(skb)->same_flow
is set), grc->offset can no longer be trusted:

- skb_gro_receive() either gives the frags or the head of the skb
  to the held packet, or uses __skb_pull(skb, offset) before adding
  the skb to the frag_list of the held packet.

- skb_gro_receive_list() uses skb_pull(skb, skb_gro_offset(skb)).

grc->offset is relative to the original skb->data, so the 2-byte
read-modify-write done by skb_gro_remcsum_cleanup() can land in
the payload of a packet which now belongs to the GRO packet.
pskb_may_pull() can also be called on this frag_list member.

With fraglist GRO, this can also be a use-after-free:
pskb_may_pull(skb, skb_gro_offset(skb)) in skb_gro_receive_list()
or udp_gro_receive_segment() releases the first page fragment if it
only contains headers. NAPI_GRO_CB(skb)->frag0 and frag0_len are not
updated, so skb_gro_remcsum_cleanup() takes the fast path and writes
through frag0 into a page the skb no longer holds a reference on.
The non merged case, where frag0 is used after this pull, is handled
in the following patch.

For skbs merged by skb_gro_receive(), the cleanup can be skipped:
the skb is freed, or its headers are rebuilt from the head skb in
skb_segment().

Fraglist members keep their own inner headers, as skb_segment_list()
only copies the link-layer and tunnel headers from the head skb.
Their checksum can not be right in all cases: a packet forwarded with
its tunnel header needs the original value, while a VXLAN packet
decapsulated locally needs the adjusted one, as vxlan_remcsum() only
adjusts the head skb. Make skb_gro_receive_list() refuse packets with
skb->remcsum_offload set, so that fraglist members never carry an
adjusted checksum.

This affects VXLAN (VXLAN_F_REMCSUM_NOPARTIAL) and GUE
(FOU_F_REMCSUM_NOPARTIAL).

This was found while fixing a report from Taesoo Kim and Cen Zhang,
who used LLM assisted code analysis and provided reproducers.

Fixes: 26c4f7da3e41 ("net: Fix remcsum in GRO path to not change packet")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261104151042.1157782-2-edumazet@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: adjusted the placement of the remcsum_offload check in skb_gro_receive_list() because this tree lacks the pskb_may_pull() call that upstream has there (the pull is in the UDP caller). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/gro.h | 8 +++++++-
 net/core/gro.c    | 7 +++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/include/net/gro.h b/include/net/gro.h
index 439aa18578f69..886e267528d26 100644
--- a/include/net/gro.h
+++ b/include/net/gro.h
@@ -352,7 +352,13 @@ static inline void skb_gro_remcsum_cleanup(struct sk_buff *skb,
 	void *ptr;
 	size_t plen = grc->offset + sizeof(u16);
 
-	if (!grc->delta)
+	/* Once merged, grc->offset can not be trusted: the frags or head
+	 * of this skb now belong to the GRO packet, or skb->data was pulled
+	 * past the headers before adding it to a frag_list.
+	 * skb_gro_receive_list() does not merge packets with an adjusted
+	 * checksum, other merged packets do not use their headers anymore.
+	 */
+	if (!grc->delta || NAPI_GRO_CB(skb)->same_flow)
 		return;
 
 	ptr = skb_gro_header(skb, plen, grc->offset);
diff --git a/net/core/gro.c b/net/core/gro.c
index 755496f53415e..4a5822591a7de 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -244,6 +244,13 @@ int skb_gro_receive_list(struct sk_buff *p, struct sk_buff *skb)
 		     NAPI_GRO_CB(skb)->flush))
 		return -E2BIG;
 
+	/* Fraglist members keep their own headers. Their checksum can not
+	 * be right both for a forwarded packet and for a decapsulated one,
+	 * if remote checksum offload adjusted it.
+	 */
+	if (unlikely(skb->remcsum_offload))
+		return -EINVAL;
+
 	if (NAPI_GRO_CB(p)->last == p)
 		skb_shinfo(p)->frag_list = skb;
 	else
-- 
2.53.0



