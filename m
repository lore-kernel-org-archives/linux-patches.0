Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914174;
	b=FabwNGt3FJIwCHosLP0W8EVjMtDub+LjShbRVKasWCWuDEQV9SPQ/F0t9LE44Wdcx48S
	 Ze3WlqlxpiefT9a0lgtn7wjSHP5AmB8EsLPICvaPQ37lkKoiKcjYIqKyj/ZuDJOlM4tr3
	 ZpikDBbsPZc3r2crg06xoI+w85hW54RvJT2CKaZBFteBjyyqMwS34eE1Js+QRyTRtwdOQ
	 VdAcC7TH5MnXU+wgslbmeB7j3rlpqUpcQWMMEp/gTWLG+Xw8YbR3sHFWiFR0+NdFGcDQB
	 GZf5P5V8lpmmTwMu3fA07Gs0N6N2rSqkiJjGmUqk+CZ+gBbWGqDap3NUz8z5nCdSCeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914174;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xz+KAfCSuQ4bPBvX4AB6XJtxyWsGlf6ENF16hYw8k5s=;
	b=VWrWxpwj5FLuZYq2DMraAFl5y3sMGOQWuap8oEEdWZAufDZ6qQn1cT6qxZBSy+V3M9qR
	 wHe/kAQpaNBUm2Bry2H3hzBWtZtgHDZtuiwcOZqZLsua2654UfyZAhbV+EX27rdg7ev+G
	 QidEYzI2pFmQXmZCBSrCjSDrgkh+T5+VxPUSuw4zbFAUfdUmcObsTz8OU+QrO/9znZ8cm
	 9GedgpsPm+wPRs/jR3WtrBIypO2IZcp40u9yvz/n9C4xDzL2K9NdRMUBfLyzPacDkayIW
	 OTh3CxguPHOl+hRkBpIAlEgVumfLmMVy5uJl6GkE+fT5zo1bKIiCKgnhf7AxoQDat3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1UUxl4Hx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30C9606A33E;
	Thu, 10 Dec 2026 14:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1UUxl4Hx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04B461F00936;
	Thu, 10 Dec 2026 14:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914174;
	bh=xz+KAfCSuQ4bPBvX4AB6XJtxyWsGlf6ENF16hYw8k5s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1UUxl4HxhiSFy5nlRkLF04I6/Wmj5p/cYcpuOjVJtB89WxfbF3pcBFg53YsMQbVZ6
	 8qSAS3sV9tfc07IviwJNIEOlKLLEAVqlM82Sz9PDAMJanjDuEQXRWUm8lf9gYPZXHs
	 dX4Mj3RA1P93Zeli87Y245ZuG1eboYWz3Ljc+6Qo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hyunjung Ko <hj351016@gmail.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.12 173/592] l2tp: reject short IPv6 address attributes
Date: Thu, 10 Dec 2026 14:34:04 +0100
Message-ID: <20261210134036.875006372@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -907,14 +907,8 @@ static const struct nla_policy l2tp_nl_p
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


