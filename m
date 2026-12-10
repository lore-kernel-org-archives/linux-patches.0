Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917816;
	b=cOSyoDP3A5KFczyJNJBK6qNsoLe6+OAGAQNEsr2Iy1FS/7QysU1zVQoevvQZtmawv/so
	 DAigf7/YDMthagS6JE3n5Ez8RP/T08ttL0nUWDN02PdkGmj5DimF3kcVYcClCqduM0Eb8
	 R1UZt+ccRBgbYI8EO4JYy5stHU+/5fV5pqCDXk0YrqObTEmIBmzmKbchHYB7imqoTVXQx
	 cCrQdwhU2eNy8cp/TpDOsJr2ssV0q/EtkDxJHMSUbuv5tTSmc8+Fkd6ENKAEfCcZzxxBz
	 OmZVm0hH6II/gZLTwKBAW/9NwqwetHm+rZjKHg+diXrK6UIRuiYbkE5XctqyheOSTGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917816;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=snDWYaAjAs89Yi4fsaEZcJX/77vtlucztIna0PjwaHo=;
	b=KJRuqPicG67gS6Cz/cLTJI8DM8wi48wh0JUKNYQf+/oOgrIyazoJ4qhWcleaKf2hOnzK
	 Ds0syQMz/FmVgmrublVuxroFu4tN758jJejQ2JiSQhdBRJjFb5mtYxiIARrmKLbTjW2/A
	 aT30ZYs5Zi2H2316OrwHfjdTwcyTrwjRGP2puDWjUpUjrfJSkVY4y73mzUFoVljoAI+33
	 wHFwLPt0W0pRAtii11sExntZR423DB12JaJIaKgkpDFxL3jH+fy+24bCOLcC53pst3+Qz
	 ibOnM/ss5kZEdS/H5QDko/GVuahJE46GrSG5iWv8SZ/6vN/e1PVfrW944kSEc1DFyUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KM9hPR7w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF1BF606A325;
	Thu, 10 Dec 2026 15:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KM9hPR7w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 252991F00936;
	Thu, 10 Dec 2026 15:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917816;
	bh=snDWYaAjAs89Yi4fsaEZcJX/77vtlucztIna0PjwaHo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KM9hPR7wAqGx4HSjrQPwfIDNFleSOwzYKx19Qm1AlwUeswjtJN6fGYhjbQRQvLZ5Y
	 80lhwwcpc63XQQQprUbwgirBazpLvzD3Gy6Mh8rjlbS2TfMKxNigO2ghZBKj4iDzH2
	 UM9YslvNB0B7cHLPtBz+AEG4tEs4xBjZztlNjyNg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Stefano Brivio <sbrivio@redhat.com>,
	Justin Iurman <justin.iurman@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 365/443] udp: use skb_set_transport_header_careful() in __udp6_lib_err_encap()
Date: Thu, 10 Dec 2026 14:39:28 +0100
Message-ID: <20261210134029.797020637@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Replaced skb_set_transport_header_careful() with an explicit 64-bit bounds check before calling skb_set_transport_header(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/udp.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/net/ipv6/udp.c b/net/ipv6/udp.c
index 565a0fc8f7cc1..85f6712a71651 100644
--- a/net/ipv6/udp.c
+++ b/net/ipv6/udp.c
@@ -594,12 +594,14 @@ static struct sock *__udp6_lib_err_encap(struct net *net,
 	network_offset = skb_network_offset(skb);
 	transport_offset = skb_transport_offset(skb);
 
-	/* Network header needs to point to the outer IPv6 header inside ICMP */
-	skb_reset_network_header(skb);
-
 	/* Transport header needs to point to the UDP header */
+	if (unlikely((u64)skb_headroom(skb) + offset >= U16_MAX))
+		return ERR_PTR(-EINVAL);
 	skb_set_transport_header(skb, offset);
 
+	/* Network header needs to point to the outer IPv6 header inside ICMP */
+	skb_reset_network_header(skb);
+
 	if (sk) {
 		up = udp_sk(sk);
 
-- 
2.53.0



