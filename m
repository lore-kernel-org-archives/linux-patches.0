Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914602;
	b=0iibNuTRjxuxro5YLM4YPdXDnoCgvprjKhU5eFf5DMvZ8tJkzxOLmiBL6GahoMbfNjaO
	 G/WEymRVYKKsj0x0SfAd/lN6tSL53G6TayJuYO+UFsBt67nqAbU6sGc2HIMZl59nDVJdn
	 FySSnYUgnE29dzUN2yTNZozcNdb3gHby3FZxEtJbEC2IYwzOiXPb+aeVOKWlZvi2UU7/X
	 S/e8T4+hiX/TqlRubsV9/ZCBZRe08MRd74Ot222R/RWJR18Gfkf0RW49SIjq8GFqKeP/t
	 wiNFpD6ItGQXrLG0cEVDLOG6YBy93jtmnKtBOYSnRIv2pO5EdRClHXh7oUN7PvZPU9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914602;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IC2JQzWQyBSZFrxrGvGWFLrvJOg0TNLvVHa7YMB7NYY=;
	b=oZcJqWNGkoXwigwob9Pcp9AHY049v/4b5bnW0xsnv4MtnvrdjEN/oo0Qz0iJtdjf+lyQ
	 PdiogOR8rtfwPZWzAQK/6IICV+goCLe3Mc5E9PNsqx1fMPG0LT8PnTLSIAYOFWR91Z6f2
	 6mJ2GeXUUQXjZ8OaX41zevu0slMWyRq/w+NoIb5vH5IKpQEFj/CpY16+gaYmL0lLq5vRA
	 jxPfRbV7x5zZwznN2GN7wvB6Ig4aJtTDWwrlytxtsFHHjx1tcxAL1Ijz1Cs6E1nnJxD+N
	 g1GD5X+4zfNeQgTvDXJbHv6LpPTHd1lwPyv76VjethegnYayqVmoAYbQtRXU+yRnhXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CNd7Br+u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403A3606A68F;
	Thu, 10 Dec 2026 14:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CNd7Br+u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 725A71F00A15;
	Thu, 10 Dec 2026 14:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914602;
	bh=IC2JQzWQyBSZFrxrGvGWFLrvJOg0TNLvVHa7YMB7NYY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CNd7Br+uGzbsmxirYfjds4ZW73HxiOcztKAYMQtGvK+00Pj7wqdc8I+DzHQpBSeBp
	 bjzwoM1h7lruSx1u10H6wFEILDs7Z0qz/n8/naZ5nFyy3d3oGbAWDNBYemaS+6gqLz
	 G0haxWgXgJQll0nMr0KHNxQSQChCu7vzsx5G+9mg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 326/592] bpf: Dont let lwt_in progs call into IPv6 when it is disabled
Date: Thu, 10 Dec 2026 14:36:37 +0100
Message-ID: <20261210134040.681406376@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 95f1d5e4abb79fe85a54f7a46b41f297ce533c31 ]

With ipv6.disable=1, inet6_init() returns before it registers any pernet
subsystem. Thus net->ipv6.devconf_all and net->ipv6.seg6_data stay NULL.
IS_ENABLED(CONFIG_IPV6) only says that the code is built in.
bpf_lwt_input_reroute() and bpf_push_seg6_encap() call into IPv6, but do
not test ipv6_mod_enabled(). An lwt_in prog also runs with ipv6.disable=1,
and skb->protocol == htons(ETH_P_IPV6) does not prove that IPv6 is enabled.
Thus the kernel dereferences NULL and crashes.

Return -EAFNOSUPPORT before these calls if ipv6_mod_enabled() is false.
BPF_LWT_REROUTE then drops an IPv6 skb. With IPv6 enabled nothing changes.

The first Fixes tag is for bpf_push_seg6_encap(), which never had this
test. The second tag is for bpf_lwt_input_reroute(). Until that commit it
used ipv6_stub, which returned -EAFNOSUPPORT with ipv6.disable=1.

Fixes: fe94cc290f53 ("bpf: Add IPv6 Segment Routing helpers")
Fixes: ad84b1eefe28 ("bpf: remove ipv6_bpf_stub completely and use direct function calls")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261101190535.1454146-25-alexei.starovoitov@gmail.com
[ sashal: Dropped the net/core/lwt_bpf.c hunk because this tree still uses ipv6_stub, which already returns -EAFNOSUPPORT when IPv6 is disabled; only the filter.c hunk applies. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/filter.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/core/filter.c b/net/core/filter.c
index 976ea971dc2dc..3f1b0c528e705 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -6570,6 +6570,10 @@ static int bpf_push_seg6_encap(struct sk_buff *skb, u32 type, void *hdr, u32 len
 	int err;
 	struct ipv6_sr_hdr *srh = (struct ipv6_sr_hdr *)hdr;
 
+	/* With ipv6.disable=1 the netns has no seg6 data and no IPv6 tables. */
+	if (!ipv6_mod_enabled())
+		return -EAFNOSUPPORT;
+
 	if (!seg6_validate_srh(srh, len, false))
 		return -EINVAL;
 
-- 
2.53.0



