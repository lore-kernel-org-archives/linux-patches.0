Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917374;
	b=PScm/n0XhBRf4P+5kwikPKs8Pm5pCJEzcWFMGBzqzkx5eApQfhrkNQyG0I5EZmpT4ms0
	 cHS9ouiZQWBe0xuc1WYIFMatQHI1k9x1gTlL0tydHq+MAeyVrrhlFdfMQJ9StYJ6f2Ixf
	 BVdoM/ooadK7dZZ3HAiDJWHkmtxAWkM/2kmEOHZ294fALhZKP/EU5ekvkIHrigyWm/SGY
	 Eeh4fXQ573/pkGUs1OdRdxVHuERFdrHcDhI0a0xLdX8h80+44KdECaA22Ukpn9WmG6DoY
	 sMUip0h1VzsLjhwF63xKBdYhGCh11/P2g+kycLmBcaKEYWLRJmMVt9Agwzcz3sDmmqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917374;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZK2mUAkSA7MZx/85VlcRULBZuKJJHOHswR/H5ZRqtiE=;
	b=vboAylc2+dYYP/JwBxayjmAuXyZQlgWEBWhuUaOs9bg/3ID1IvGSRlhgL4TIghdl0bU9
	 yi25P2Ip4SXvg0Wx6XS5UdYzT8cm1aZ45eAlxyXEG6K4D0At5P1VG43t6xs3G5Ht/4ibO
	 UB7/OW855vRa/F8TxVhtTau7KM9cAl4YGSG8AOIAiILj8eE+Fi6c+TZLlAu9LUN+aD2Zh
	 ZNLTBGNcuC0HGYykHHFVoFoQJSyT32FfBLI+6Skyv9U1/VdLuolt5sAhcvhWephZqPrte
	 B2BkhYpoSrcpDB+jNQbMwOxXNhwjErjfL7rjfCNWiXpd1NHpwDL8Qqy8BQO3wtc5zBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xM0PDLvD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B9D606A327;
	Thu, 10 Dec 2026 15:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xM0PDLvD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C3361F0092B;
	Thu, 10 Dec 2026 15:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917373;
	bh=ZK2mUAkSA7MZx/85VlcRULBZuKJJHOHswR/H5ZRqtiE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xM0PDLvDpD7EmvP+8BxIXTbTh36fb5afjKUnyHOf+cPS38JOUJyk22D1MjkwizAv/
	 4sDAN/c0n29bPe4ansFW8rh18dndTfAoNsiIqpibBL9llrmpfioUMAj8kL/cf4X/cU
	 ZBOj4CClk6w2wnB9RPcEKzzEbtLdItN75LGNzR9U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 207/443] bpf: Dont let lwt_in progs call into IPv6 when it is disabled
Date: Thu, 10 Dec 2026 14:36:50 +0100
Message-ID: <20261210134025.642192979@linuxfoundation.org>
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
[ sashal: Dropped the lwt_bpf.c hunk, since this tree still calls ipv6_stub->ipv6_route_input() (which already returns -EAFNOSUPPORT when IPv6 is disabled) and applied only the filter.c hunk. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/filter.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/core/filter.c b/net/core/filter.c
index 1b63f294ec3f3..08bea559f0136 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -6412,6 +6412,10 @@ static int bpf_push_seg6_encap(struct sk_buff *skb, u32 type, void *hdr, u32 len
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



