Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915617;
	b=bHz7Fe1QjHxAERq93ec84fBeHNBZW90UvYip4WEyTQ8iF1b3RoUJtaEuocaROfs65yWE
	 nK1c7dx4lFw3qok81irkEki2yVaeaqQ455C0JT5oSnRJj6QsPNl2US5SMmHWJh7opqGZY
	 b0iV4wL/KgopflX7PnTRuby1WbUrEZ3H6v2uZOZOEW1mkETg95N6IekcxJ1dKP2itSKaA
	 G7ybadKt+6qlnnc5AuftzCRq46swGmfI1RU8rcM0GDz+dTvzMCUEGhPsEukeP7vv0+N3a
	 //3UR6bLGmXNv8jX9r3IzHtDyixY4qA0U6/vbMhaSUN2rQYji41b4S09w+xw/NCTpMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915617;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vG2TCmqBev6G/s3cogHnh7EQNYdicJJZnLs9UNEDoWY=;
	b=eoKJ6FbdDvp+Ocu7+vOqvhX7Q/7+MxV2j9whYvCrxK9h+FZ7cezLCxSUXd/MhNXuDXf0
	 xI+I847KlB60tMYJc30Ojb12uD/4Gr1s+Zdpkq65q0LT2OUNYwgdOHkW/LuZYDDzNr8T+
	 bytslNaAL2ZGg0d00TptijGVSOFS8sTKLFXBEM16ebaFNNPc3I8b/zfBxZEnmuB/i+woO
	 L2IFhQrXCif8BYdVAdiBbgixbrOYb70N0VBOujSNI90fWNTdQajS1V73cZji4iv7l780C
	 wRbv/ItNCnQbXQKD3VDYfCW3h1lOj9TPZpqbS85/iiU1M7q2tAvLSvxwtNcbKLeO4yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zm6da1Y1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A8A606A325;
	Thu, 10 Dec 2026 15:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zm6da1Y1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5D261F0092B;
	Thu, 10 Dec 2026 15:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915617;
	bh=vG2TCmqBev6G/s3cogHnh7EQNYdicJJZnLs9UNEDoWY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zm6da1Y10tQwlyfNW1XwUXiyGbLmIICpwHfsgMC96GdFJXoFyZb1cdLF+YzpVXHNI
	 i0iA/HY1cXi4X6FVJujfKlUxW5ogRO+j14qwH3j9lBpeQeZjjbr1lFB8qKSxkqeZL6
	 bLBY7Gf03PuH6lIy9ioLF5RqWwzZsKH21Ig8g1xk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Stefano Brivio <sbrivio@redhat.com>,
	Justin Iurman <justin.iurman@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 096/502] udp: use skb_set_transport_header_careful() in __udp6_lib_err_encap()
Date: Thu, 10 Dec 2026 14:34:04 +0100
Message-ID: <20261210134025.751051150@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

[ Upstream commit 02f578b736f1524ed73ef879fb1cf1ba4a875aa4 ]

skb->transport_header is a 16-bit offset from skb->head, and U16_MAX is
reserved as the "not set" value. skb_set_transport_header() silently
truncates an offset that does not fit.

__udp6_lib_err_encap() stores @offset, computed by icmpv6_notify() from
the extension headers of the packet embedded in an ICMPv6 error. Should
the value be truncated, the tunnel encap_err_lookup() and err_handler()
callbacks would read the UDP header at the wrong place.

Since commit 3744b0964d52 ("ipv6: Implement limits on extension header
parsing") a single chain is bounded to IP6_MAX_EXT_HDRS_CNT headers
(24576 bytes), so this needs a large skb->data - skb->head on top of it,
for instance after several nested decapsulations, each of them possibly
pulling its own extension header chain, since @offset is relative to
the IPv6 header embedded in the ICMPv6 error. No reproducer was written,
this is hardening.

Use skb_set_transport_header_careful() and return an error if the
offset can not be stored, in which case udpv6_err() ignores the
ICMPv6 error. Do this before changing the network header, so that
nothing has to be restored on failure.

Fixes: a36e185e8c85 ("udp: Handle ICMP errors for tunnels with same destination port on both endpoints")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Stefano Brivio <sbrivio@redhat.com>
Link: https://patch.msgid.link/20261113124625.4010206-6-edumazet@kernel.org
Reviewed-by: Justin Iurman <justin.iurman@gmail.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/udp.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/net/ipv6/udp.c b/net/ipv6/udp.c
index efda97a61b8b5..bb7030ba5abcf 100644
--- a/net/ipv6/udp.c
+++ b/net/ipv6/udp.c
@@ -578,12 +578,13 @@ static struct sock *__udp6_lib_err_encap(struct net *net,
 	network_offset = skb_network_offset(skb);
 	transport_offset = skb_transport_offset(skb);
 
+	/* Transport header needs to point to the UDP header */
+	if (unlikely(!skb_set_transport_header_careful(skb, offset)))
+		return ERR_PTR(-EINVAL);
+
 	/* Network header needs to point to the outer IPv6 header inside ICMP */
 	skb_reset_network_header(skb);
 
-	/* Transport header needs to point to the UDP header */
-	skb_set_transport_header(skb, offset);
-
 	if (sk) {
 		up = udp_sk(sk);
 
-- 
2.53.0



