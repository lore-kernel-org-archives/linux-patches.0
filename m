Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438636;
	b=3nRIWUnCBu1JfFoywm5UqGEy0rVCqqKEThF9oo5ziGA50jVf0Edj1eZVBrPNutKO0gCp
	 gPLRHLVaz5akKnEs2HaIUCaP8/f5XvzCzRtgA/nD7tK7wJSrWVzYmUqtiljK7vhaGNTHd
	 TYNoSEicgWUs87LBylf5x6EMYjDBTOJE0IWsWqMtDB4lNy380UaOT7Zw5Gcc8swVhBu3F
	 Bi9uJHnaJ4ZloiKG+oftzV2U94soskfWWhMfHtCt/6Shj9EVED4iWQm/FNeDavDzREB+n
	 MTRJKu9iS4yOQlepIa8fwQfw+GvsjwWVYccT5UQKN/Bs8vPm37dfSc6WTqAu2tsFAEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438636;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wafsQT+LDF8VJx4EBUtMKYEKgnidxIrfoKK3C/egXKs=;
	b=teMstICYLbzASupdsRHoL/wzGsQJBOL+i9zlguPS9E/aTuix3mGLG9H8H/HCVHWjK8CV
	 Q0c2p8n7xlk4sdkAsB7ch53RJ0SJzstPTHEgmzJVcxIm8c8btkZ2gq8agS+yUM4w23ekf
	 iuYQNLQwRY/O13N9ua0UgEOxd6xvn1Nlzx44MrF6Yav3EOGKC3xkyae8dxeTFiBi8TtiX
	 lF9P4leJvqoyHDz6ptoUO7lXp4fz9DOtae0HoEYaZrUmKjlpRH9BmMCHsfjfiVzVL94ep
	 QKnpxoLr7s1NiZ3fDLne7wAncQV9aS8IWf1NRq0oLDV6ALyVgjyAsEfImapouad8qKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i6OYt5EF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCE8606A322;
	Wed, 16 Dec 2026 16:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i6OYt5EF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2D191F00936;
	Wed, 16 Dec 2026 16:30:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438636;
	bh=wafsQT+LDF8VJx4EBUtMKYEKgnidxIrfoKK3C/egXKs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i6OYt5EF4isVTB5Tco5pQWee6vnBmmu0c2C+sfjIh88uT5ZY/BZfPJ7Ix7X4ZQcFY
	 oGFesDNaDXD4p2HZj9yo7uOxNSDxozgUp3HKsscXln7IxAJGoSREHJTdhAbm9lUvUA
	 CMSZTFZwp5P+q4yvxA2ZW7CHDXpkXr8CrOQAmuNs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Todd Freed <toddfreed@meta.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 413/986] ipv6: icmpv6: dont quote decrypted payload in icmpv6 errors
Date: Wed, 16 Dec 2026 15:44:32 +0100
Message-ID: <20261216145339.050219122@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Todd Freed <toddfreed@meta.com>

commit b9fe7a5d3164330caa2b43a12bb59771b147d1fb upstream.

An ICMPv6 error quotes as much of the invoking packet as fits in the
minimum IPv6 MTU. If the device had decrypted the packet (as indicated
by skb->decrypted), then the ICMPv6 error is sending part of it back out
onto the network in cleartext.

As in the previous patch for ICMP, don't send an error about a received
decrypted skb at all: PSP also encrypts the L4 header, and telling it
apart from kTLS Rx device offload would rely on SKB_EXT_PSP not being
lost on the way. Linux receivers would drop an error whose quote stops
before the L4 header anyway (icmpv6_notify()). This covers ip6tables
REJECT and nft reject in the ip6 and inet families; the netdev and
bridge families are left to the nf patch, as for ICMP.

On Tx, skb->decrypted is also set. An error about a locally originated
skb (skb_iif is 0) is sent in full as before, if its route goes to a
local address (RTF_LOCAL), like RTCF_LOCAL in the previous patch.

An error about a received decrypted skb is dropped before the rate
limit, so that it doesn't use up the peer's and the global ICMPv6
credit. The check of a locally originated skb needs the route of the
error, which is looked up after the rate limit.

Like the other cases where icmp6_send() doesn't reply, log the drop with
net_dbg_ratelimited().

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261023234640.1459291-1-toddfreed%40meta.com
Suggested-by: Jakub Kicinski <kuba@kernel.org>
Suggested-by: Björn Töpel <bjorn@kernel.org>
Fixes: 784abe24c903 ("net: Add decrypted field to skb")
Cc: stable@vger.kernel.org
Signed-off-by: Todd Freed <toddfreed@meta.com>
Link: https://patch.msgid.link/20261124010601.3995693-6-toddfreed@meta.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv6/icmp.c |   23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

--- a/net/ipv6/icmp.c
+++ b/net/ipv6/icmp.c
@@ -585,6 +585,18 @@ void icmp6_send(struct sk_buff *skb, u8
 
 	np = inet6_sk(sk);
 
+	/* Don't send parts of a decrypted skb onto the network, see
+	 * __icmp_send(): no error about a received skb. Before the rate
+	 * limit, so that such an error costs no credit. The check of a
+	 * locally originated skb below needs the route of the error, which
+	 * is looked up after the rate limit.
+	 */
+	if (unlikely(skb_is_decrypted(skb) && skb->skb_iif)) {
+		net_dbg_ratelimited("%s: no reply to received decrypted packet [%pI6c > %pI6c]\n",
+				    __func__, &hdr->saddr, &hdr->daddr);
+		goto out_unlock;
+	}
+
 	if (!icmpv6_xrlim_allow(sk, type, &fl6, apply_ratelimit))
 		goto out_unlock;
 
@@ -606,6 +618,17 @@ void icmp6_send(struct sk_buff *skb, u8
 	if (IS_ERR(dst))
 		goto out_unlock;
 
+	/* An error about a locally originated decrypted skb is sent only if
+	 * it is routed to a local address.
+	 */
+	if (unlikely(skb_is_decrypted(skb)) &&
+	    !(dst_rt6_info(dst)->rt6i_flags & RTF_LOCAL)) {
+		net_dbg_ratelimited("%s: no reply to locally originated decrypted packet [%pI6c > %pI6c]\n",
+				    __func__, &hdr->saddr, &hdr->daddr);
+		dst_release(dst);
+		goto out_unlock;
+	}
+
 	ipc6.hlimit = ip6_sk_dst_hoplimit(np, &fl6, dst);
 
 	msg.skb = skb;


