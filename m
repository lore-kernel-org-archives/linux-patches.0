Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910497;
	b=i+dEKDH0t7/JzZctMkZGlC6ejdXtk27UwHV/oNu3w++8tt9yL9daIZH+f+ZHUMx9YdBp
	 jfoKPw/0nGkwFjKhG8DGv4N7+IlBMnx5x1+MXUl+fRtCSBbH0zMvQHvTF6/adCsn0MdL+
	 +TxaFEHACW429S9rX1cMBu2Rp8yQYt55K8ovyYNhHFM64FvTo7nihuxHmR55W0wXjuAk+
	 lAf/4faQPA8BI98OmD9WmBVTgDzRR7QowLRmasosReTY4uRU/MBuDbls2wMBXcm8SSWR/
	 cswo5L8xFzM9yrwltWNpSUwhkt5U88Sb0jiuKUzZZbz8oEeQ2xL4u5jv8IAuxcRWIOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910497;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZZPxlnb4P7tHPIeD8MrFeM5dRpgs/2ZuzGC3m/x7FAM=;
	b=NlvQX9M4MZRQcWh9VapQ7YCA75FLf+q1PivMkw1IJMWjmbam0XGoIu3iq2OIbA2zGy9A
	 3DSrSD3VTUaTbdL2BhMi+wV6bk3hQSKjvUCZVr7alEsO9rWBdRPvdp2/6VV3YPDSk76R9
	 QcHR/5GIm8gbsJFGwzUfjD5rz9eRHNQJTni+GeyrW4LZKM1MUQ9he+05v8uWKuMePk0XH
	 t3KlDWySDQE5YRX7jJx289UqHdCeSEk8LYCpDJuCM7DF15bPZFU3R0NY9Rrah9KJWEp22
	 wVpHy5XE9YcI9EmmMtvo3DnGri5pog/ugEahHWZs7WBE2sLGaTtxADtbhFShn1t5jFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m7jtqrhb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB434606A327;
	Thu, 10 Dec 2026 13:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m7jtqrhb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAA6F1F00A07;
	Thu, 10 Dec 2026 13:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910497;
	bh=ZZPxlnb4P7tHPIeD8MrFeM5dRpgs/2ZuzGC3m/x7FAM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m7jtqrhbfP5NMbbMCM0VCgCbfLGzMOwI6RJYENiU3GyokEZid00MlFjiSxLOd/SbT
	 rj5460fUxtA2Fkdtn4CaSCxEtgP1M8W5CLXr5QgXzLn7280HoQJEOdQ3nzRQcvOqJB
	 9IbzNBtguppj0DbMGjWpba90gpQ0Zn4QbpoYE9Xk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hyunjung Ko <hj351016@gmail.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 7.3 134/509] l2tp: reject short IPv6 address attributes
Date: Thu, 10 Dec 2026 14:34:41 +0100
Message-ID: <20261210134026.918801291@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -910,14 +910,8 @@ static const struct nla_policy l2tp_nl_p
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


