Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917822;
	b=T9JA/jMpT8dcR+x+NL9zloHUWyf9EsmyL5DyU2Op0JvzVAqdiMJ1Fc4vSd7GTj/HAuvV
	 jAXi/gOFRiSDW1GZhTcrtAV4q8ey4xX+y9LIg7OTrm02C7eGsa4tc0Y5P20hqOuAiUp9G
	 8M+mx9H2JLRaXulwh53XjbXhkdNJlzdJHJxtUAEwHz8S9XJXsh7qIhPAEQBIOl2pUdVR6
	 hF3xCHIkPac2u1GPtsPKObuJkbwfjr4OjlfgrpmK3Ae+DR1bK2E0Gl6XPl8v9XwWagYbY
	 f1cfdrZBzwaM06pMkbzSwhaK8BGK6lpiz6dbHuwitflCKvxEPIee7vWEV9yAj/XjFdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917822;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RT2C7sRf9GFkmcqjuwPn1PNioqgJdlEdQXcFVcngNkA=;
	b=H7l1Yvwq5UhE2o52Bk4Hm5wjq4UA7OI4Sg/MBCqAZvl6jx+bmuc5L9IkVpPRvXnCzrXy
	 a3WN1AxVzPm9V0BGu1JEwkhZPCMUKX9Vw5FsYdB2iKzo4N3mWmcFH9iRmsSddfFK2WRzI
	 PmbD3oSqHU7laOpZP++dqlAtrticKG3DSHtwVM2cQdSeG32H42F7qOfVKGpAPe30OVhU+
	 YyY+/mir2KH2nz8GKGq5Lax2atavParjpZSB2pQTEvrfKR8+y9/F2OOx5q048GNcRyQkY
	 rohYiVX+pc+qQ8wbVVOnh0IYWCm/PjB+Qx75kPIBwLXuZECJHTliZiosBGM8U0/wAZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H3+lWId6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69210606A325;
	Thu, 10 Dec 2026 15:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H3+lWId6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB8B11F0092B;
	Thu, 10 Dec 2026 15:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917822;
	bh=RT2C7sRf9GFkmcqjuwPn1PNioqgJdlEdQXcFVcngNkA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H3+lWId6+HDFh4Wp4vBrWWLEl4Vmt1IyNvBrAjYctiCkm7SAagm2lzq4bkg8rrAUG
	 XEWPu4tlfY0VT0mfx/MeMmZ4GqoExhEN0rnldaLbGRIroIuyydBkrjR+KflGlyW+qt
	 /IIhUsrY30VWmX2xm45YYBIO1gchzVH7/lTU+1Gc=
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
Subject: [PATCH 6.1 367/443] net: openvswitch: use skb_set_transport_header_careful() in parse_ipv6hdr()
Date: Thu, 10 Dec 2026 14:39:30 +0100
Message-ID: <20261210134029.850557024@linuxfoundation.org>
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
[ sashal: Replaced the unavailable skb_set_transport_header_careful() with a 64-bit bounds check followed by skb_set_transport_header(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/openvswitch/flow.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/openvswitch/flow.c b/net/openvswitch/flow.c
index 5b8b7b54e0c56..a9100e0e50e66 100644
--- a/net/openvswitch/flow.c
+++ b/net/openvswitch/flow.c
@@ -440,7 +440,9 @@ static int parse_ipv6hdr(struct sk_buff *skb, struct sw_flow_key *key)
 		return -EPROTO;
 
 	nh_len = payload_ofs - nh_ofs;
-	skb_set_transport_header(skb, nh_ofs + nh_len);
+	if (unlikely((u64)skb_headroom(skb) + payload_ofs >= U16_MAX))
+		return -EPROTO;
+	skb_set_transport_header(skb, payload_ofs);
 	key->ip.proto = nexthdr;
 	return nh_len;
 }
-- 
2.53.0



