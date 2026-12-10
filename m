Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915533;
	b=imWF51DC5OY55gKxS1EcTVr5DgXa++dadzK72MPYj9pb6tzTyP0apEkyCYFKFGcTPGFb
	 r2BjM7wQFgYatdcR2BVEyGy+oWpR42Lri5K62odQdBTbwszaR7qAZT/e9rH3ZiDUT2pyo
	 L8iDQwffP1OWvz3D5CzDlxM7h/AsjPhphDQ5VOY89QGJs2WepPlx+Mbmt+bfIIXQLvsYL
	 2Artjkv6R4wgzGItGszJyyG7ZQ6GQ88PDmVY6O/uhttU67gizt6q8hQz21QuVj8OE3Qjm
	 7RP7FYbUCjY8CbBEYkugKJ4flj8zFYM292qswXLvv3NhHjx/NECYVyw+6ul/TwerZog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915533;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IY+8NFOpiDrij+Rmk63PgvNEt+HuILkFVpR2QTDWGTk=;
	b=xA0hv6tLqXRulZSGBD3PQEAuWUvkLBc36LKco0TdwASo3vaPGpnYQdlyz6nYemR6o0Lh
	 f1weXZImdXzZMbBTR/N2gf50pcvEZZFqbxrYuQG+Kj5vBk4rpGEeVbr/e21BqiqcfbdJg
	 j2SNX+ZUmdQSUdrO3E2uKqa9nNZkI5svkhL+NaeYSvzeQw+4C6ehvYj9NVas66d+spkTY
	 Q4DuewVeKOcm2xhCIqO8XcwKyrjoIGMQgfhnuscvnl14hMUiJTExbdVmRu3c0wmu+4jOk
	 piJYqC2Iwj9fqdncrvsS+6ABVaAVkmbQFJQraROToOZcd8YF1A+0i2blKIo01l2RPZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eIP+mn4X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C4DD606A31A;
	Thu, 10 Dec 2026 15:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eIP+mn4X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E96BE1F0092B;
	Thu, 10 Dec 2026 15:12:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915533;
	bh=IY+8NFOpiDrij+Rmk63PgvNEt+HuILkFVpR2QTDWGTk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eIP+mn4Xah6SK7cEVqVI9DzgvS+0726JuC/M13r/ox9XRQpRJEy1sCSKMPehFhaLQ
	 CvVmF5nNRpf3XjkZ/4EdPmLn4hr8RO2p9aYLzNat36upYLzxi/1S6Jf/xQFHi+u3sj
	 AEpHtTmp7dkLOykUAaalMfGFUX4LvtFquTL3YUF0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	Aaron Conole <aconole@redhat.com>,
	Justin Iurman <justin.iurman@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 068/502] net: openvswitch: use skb_set_transport_header_careful() in parse_ipv6hdr()
Date: Thu, 10 Dec 2026 14:33:36 +0100
Message-ID: <20261210134024.978639174@linuxfoundation.org>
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

[ Upstream commit b9b77e2430032c21cc82b7da3a0bc0d8e74e6c26 ]

skb->transport_header is a 16-bit offset from skb->head, and U16_MAX is
reserved as the "not set" value. skb_set_transport_header() silently
truncates an offset that does not fit.

parse_ipv6hdr() stores the payload offset found by ipv6_find_hdr(),
which depends on the extension headers found in the packet. Should the
value be truncated, key_extract_l3l4() would parse the L4 header at the
wrong place.

Since commit 3744b0964d52 ("ipv6: Implement limits on extension header
parsing") a single chain is bounded to IP6_MAX_EXT_HDRS_CNT headers
(24576 bytes), so this needs a large skb->data - skb->head on top of it,
for instance after several nested decapsulations, each of them possibly
pulling its own extension header chain. No reproducer was written,
this is hardening.

Use skb_set_transport_header_careful() and return -EPROTO if the offset
can not be stored. As for other ipv6_find_hdr() failures, the caller
then sets the transport header to the network header and does not
parse L4. While at it, use payload_ofs directly, since
nh_ofs + nh_len == payload_ofs.

Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct skbuff")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Ilya Maximets <i.maximets@ovn.org>
Reviewed-by: Aaron Conole <aconole@redhat.com>
Link: https://patch.msgid.link/20261113124625.4010206-4-edumazet@kernel.org
Reviewed-by: Justin Iurman <justin.iurman@gmail.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/openvswitch/flow.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/openvswitch/flow.c b/net/openvswitch/flow.c
index e4dd04408fd44..a100b1bd55951 100644
--- a/net/openvswitch/flow.c
+++ b/net/openvswitch/flow.c
@@ -443,7 +443,8 @@ static int parse_ipv6hdr(struct sk_buff *skb, struct sw_flow_key *key)
 		return -EPROTO;
 
 	nh_len = payload_ofs - nh_ofs;
-	skb_set_transport_header(skb, nh_ofs + nh_len);
+	if (unlikely(!skb_set_transport_header_careful(skb, payload_ofs)))
+		return -EPROTO;
 	key->ip.proto = nexthdr;
 	return nh_len;
 }
-- 
2.53.0



