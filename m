Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388245;
	b=lMLXhQsBxADnLOdTWwn3AsCh/6Nf/AGFjoIAnyt9MgX6KnLRTDhMDgIISS6NxntL3RuR
	 73kP6o/ft9M+Hq0phF8Vw5k1EQMnIp2NFEMDNEKyld8eNSBnZfHsobEefQ/0toJECkA9f
	 HWz/q+EWJ3XStf13BhxdGEVZ1MDbW7ljcosIlZUVUB5PvNY2J9fZBVcyq67+3knksnYzW
	 8NHNZ3UES+nzvwckQYE1U3a6pFzJWRotjtuxsQ/9ICH1GR0Vzxju00JfDaOdgGwvRlVgs
	 abbGxNPlA8QynLrnS5lyMRy28F9djY74hV9m+jQ85MOmN7fYcIA1clalBB2Y9fEBD1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388245;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ojPUCKggkgr6Eo2348Pr4kzgvZgwDgFCemHmfziIYqU=;
	b=T1rsYq8gZKZnOVGcfZ6JhGISJDWgWAkfIUXgtxwFiewDOPOFHZKGNT4DlZyLD82Vym++
	 OuR5U1FiDY/ZX3yn6fcdS++aQwmJ4oLjnLKFfvnG5nuFulvxeBtdgnOyq4uhjGLCa3+vo
	 OlEy3RTLY/emhQGz5Gj0dETldRJX3fDt3R270mSjFnG43EAlFNXarGeZbXbKRm+vcLY91
	 ShBEFMNvZjZHxskHFNBLejWQWHwArtoyBK42AS8gv7Cq2On0at/+W3TkIMHT4/BplikRh
	 8ThktQCkVofqEtkicOj6UdjbJiHFxmWz8VzQxMEh7+ywhc85gqnaXErfY4Tlt3LFlWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WF7eQn8t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6EFD606A32C;
	Fri,  4 Dec 2026 12:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WF7eQn8t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D8151F000C2;
	Fri,  4 Dec 2026 12:44:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388245;
	bh=ojPUCKggkgr6Eo2348Pr4kzgvZgwDgFCemHmfziIYqU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WF7eQn8t7LUCCUQJcR5ixFsLgYnqlO1hkyrM9KbmNR6BEBmZ28BXwhqKMubvLgjpN
	 7hBI+Q6ZVGbSq6UtTerSTlJwwd8AqP9UvFOGuCwnn/Os5KV7Wophq6s18QUyD+oR4F
	 lOrs6K7fgwO3rhrXSLLYOLsN7AR8Wzcw+OxZBS/k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Xia Yan <yanxia@cmss.chinamobile.com>,
	Willem de Bruijn <willemb@google.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.1 0499/1059] ipv6: fix cached route reuse for control messages
Date: Fri,  4 Dec 2026 19:00:30 +0900
Message-ID: <20261204100657.170482904@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Xia Yan <yanxia@cmss.chinamobile.com>

commit f778e80b3daf5033fb996f45c2b5d0ce1e82c0a7 upstream.

A connected IPv6 UDP or ping socket can reuse its cached route when an
SO_MARK cmsg requests another mark. A packet can then bypass a prohibit
rule instead of failing with EACCES.

ip6_sk_dst_lookup_flow() reads the cache even when connected is false.
UDP clears connected after parsing IP or socket control messages. Ping
always passes false.

Only read the cache when connected is true. Ordinary connected UDP
sends keep using the cache. Ping sends do a fresh lookup.

Found during code review of IPv6 UDP route caching. On UML, the same
connected-socket selftest fails four IPv6 cases before the fix and
passes all 54 with it.

Fixes: c6af0c227a22 ("ip: support SO_MARK cmsg")
Suggested-by: Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Link: https://lore.kernel.org/netdev/willemdebruijn.kernel.1e0038bcc3ef8@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Xia Yan <yanxia@cmss.chinamobile.com>
Reviewed-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/20261109014400.9025-1-yanxia@cmss.chinamobile.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv6/ip6_output.c |   13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -1278,7 +1278,7 @@ EXPORT_SYMBOL_GPL(ip6_dst_lookup_flow);
  *	@sk: socket which provides the dst cache and route info
  *	@fl6: flow to lookup
  *	@final_dst: final destination address for ipsec lookup
- *	@connected: whether @sk is connected or not
+ *	@connected: whether the flow can use and update the socket dst cache
  *
  *	This function performs a route lookup on the given flow with the
  *	possibility of using the cached route in the socket if it is valid.
@@ -1295,11 +1295,14 @@ struct dst_entry *ip6_sk_dst_lookup_flow
 					 const struct in6_addr *final_dst,
 					 bool connected)
 {
-	struct dst_entry *dst = sk_dst_check(sk, inet6_sk(sk)->dst_cookie);
+	struct dst_entry *dst;
 
-	dst = ip6_sk_dst_check(sk, dst, fl6);
-	if (dst)
-		return dst;
+	if (connected) {
+		dst = sk_dst_check(sk, inet6_sk(sk)->dst_cookie);
+		dst = ip6_sk_dst_check(sk, dst, fl6);
+		if (dst)
+			return dst;
+	}
 
 	dst = ip6_dst_lookup_flow(sock_net(sk), sk, fl6, final_dst);
 	if (connected && !IS_ERR(dst))


