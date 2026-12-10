Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917108;
	b=e6wVpME2UN2xRCui+2F6K1AlXjCix2NffyI+w4J4+fasUL6b0TM/XD8IhCQ9uJ/lIT1K
	 ep/mMf7TUwVIsF4+MLmRn9KFoHfQ5NSTjynyCVTg4+sfKhgzE9IqTzdp6t43uht8uSVe3
	 vs15EuhC5TwgdyUWdONx46iu2e3yHu6X+ZjZ8tIrdqr6cU+FhjgyxAA/cQNPAj1hQ8Ml7
	 +2LFmHcZ0KIwitmEIMOfXAwwFiBOGMzSJsVd7Mz68r5Wk+FnKKEjuuJS66H25aDMdy2N2
	 hAsZbJfVyKrZbA/UVwiIMEORZPovMVzhkJFjsP+uDsekGObshxeMXgAZ2P/VA5SuI/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917108;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pnofYooIedKENWymrdYwe3oECHd03Sf0WPMwVCTZawM=;
	b=Te4xCRkXKtkWTi8e9CdxDWuX0GBuE0oIzkbMXQxZKejannVzGY3SZihIqwL0xwsi1u98
	 td6H2zBymqwrKYfS8ydgs1FbScTDMzWT38YTEA7IgY1gsIIRThLOY0lB1++OoEEAL5gki
	 q4AlOk2JOes44pfnxybE7O+jVObFh13gLw5D0cSel4bA0eF4InuYX4jAJh0eRVsv2Ko1i
	 a0TOfhdragpUB9V6ZfIttyMwGOw01BwUWbp37TEoW7oYvO9aeztNjk+Gg8EjhEEEM0SON
	 J5IahfqWpkZEesfPjRtP2AelJgxDPhc44GJ9UjY1r7LZzlk3fsV7kCOolGjlSka5rpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W2u58ZXL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517D3606A31A;
	Thu, 10 Dec 2026 15:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W2u58ZXL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A780B1F00A04;
	Thu, 10 Dec 2026 15:38:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917108;
	bh=pnofYooIedKENWymrdYwe3oECHd03Sf0WPMwVCTZawM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W2u58ZXLI2EijNIp3z2qi2wxnSEIlv4f4ZJQeEBQr35SVcOZdqyHr0xuMiU7gA6d/
	 +twAxHZqwmxUip3IQo/S63fYbGR2OB61icm3AYDNCHdQhffEs1eROk41IZfUqilOOS
	 n6EvyaCwgD8Q0Foc2kCTc2++/RKtJLG4/mLGdL2U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hyunjung Ko <hj351016@gmail.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.1 114/443] l2tp: reject short IPv6 address attributes
Date: Thu, 10 Dec 2026 14:35:17 +0100
Message-ID: <20261210134023.060997155@linuxfoundation.org>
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

From: Hyunjung Ko <hj351016@gmail.com>

commit 3bf0ed5695638db7e57b0d42768754bf29c3bb4c upstream.

L2TP_ATTR_IP6_SADDR and L2TP_ATTR_IP6_DADDR are NLA_BINARY with .len set
to sizeof(struct in6_addr), which only bounds the attribute from above.
l2tp_tunnel_sock_create() then copies a full in6_addr out of each one,
so a shorter attribute makes it read past the payload. If the attribute
is the last one in the message this picks up whatever lies behind the
skb tail (stale heap data unless init_on_alloc is set), which ends up
in the socket address and can be read back with L2TP_CMD_TUNNEL_GET.

The commands are GENL_UNS_ADMIN_PERM, so this is reachable from a user
namespace.

Require the exact length.

Fixes: f9bac8df908d ("l2tp: netlink api for l2tpv3 ipv6 unmanaged tunnels")
Cc: stable@vger.kernel.org
Signed-off-by: Hyunjung Ko <hj351016@gmail.com>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/20261117092157.85513-1-hj351016@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/l2tp/l2tp_netlink.c |   10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

--- a/net/l2tp/l2tp_netlink.c
+++ b/net/l2tp/l2tp_netlink.c
@@ -897,14 +897,8 @@ static const struct nla_policy l2tp_nl_p
 	[L2TP_ATTR_MTU]			= { .type = NLA_U16, },
 	[L2TP_ATTR_MRU]			= { .type = NLA_U16, },
 	[L2TP_ATTR_STATS]		= { .type = NLA_NESTED, },
-	[L2TP_ATTR_IP6_SADDR] = {
-		.type = NLA_BINARY,
-		.len = sizeof(struct in6_addr),
-	},
-	[L2TP_ATTR_IP6_DADDR] = {
-		.type = NLA_BINARY,
-		.len = sizeof(struct in6_addr),
-	},
+	[L2TP_ATTR_IP6_SADDR] = NLA_POLICY_EXACT_LEN(sizeof(struct in6_addr)),
+	[L2TP_ATTR_IP6_DADDR] = NLA_POLICY_EXACT_LEN(sizeof(struct in6_addr)),
 	[L2TP_ATTR_IFNAME] = {
 		.type = NLA_NUL_STRING,
 		.len = IFNAMSIZ - 1,


