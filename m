Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912463;
	b=XFxGmY6IcPcUtKtoh96I5KFPa3PjxkPK3s55WRVffLdarBJGEka4WKQ+wQXk0/s5dwku
	 TC1183vu0WRxQgFaMV/H52I6OCBNW+nS0ltByli4TrEFR8WlnVqx+4aGXqt5F25qpeDtS
	 MAHty0BIPHc9oPxoS10v4/VaGlVaPhTnP3zr7HpYLUkK+SrHCoWq9Opn/Nwlstur/56Y/
	 6bKGwMrXMQddl3F4bPLXcIFPHC3K9xxTvCr8A9EHNBpaK4Su/s4N/ZvvTC9BUaFgve3oy
	 ytAFujf+H0/4C5ZCFHseMUyUOFMfbbBwXMXyYH6q/BS+FKJX/c+jn4DWT2DqW9HYO0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d8ZIrVPlAB4Dhwd9tLRV3pUK0XV/ct5pFapz3fSkrxY=;
	b=aUjn6TfXI1uWDPnt19tvXM9yrA/TVAJP7tRG5L00WOq/agikNdA3PljVW0r1IxHDk7rb
	 ZGQPxhQhJpvSiShtrHZ73FzHci2TC+GEHDAGaWuakSvlmm5omre3eN789SV+YQswx1axI
	 S7mQwlSOgtFyGCVfWsLGWsGkn1PriTLRW/IN6r4+vce2Z6F1YYOOyUD2lfOQvrfyltvuW
	 lGOApYCU2hlnXLEd2eqZxKgYYtmm5L2afaQ2iKHO55jdWYT2eNBysnXePX+08qcvvGWc+
	 keWiSzkvNpNs7Kt5iQ+UFbsH10LySFAeHwBkAGWWUdKXNXIBKJGpdlr+CSa3VL/SqYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pRLOcaCf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BB0606A31D;
	Thu, 10 Dec 2026 14:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pRLOcaCf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A25A31F0092B;
	Thu, 10 Dec 2026 14:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912463;
	bh=d8ZIrVPlAB4Dhwd9tLRV3pUK0XV/ct5pFapz3fSkrxY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pRLOcaCfSj0WmK2nSs5oBI9antjuPyNDIf3jnDHxF7GTXtnyB9wjWBFeXtIKoD6Ye
	 6rguw5ojbz+pQahz4WVDhEtLuSwj8GPCi/IcfQY7DW5rtX2fgS8Xu26hlCFlJY8OPH
	 3ojsEYPMflHVLptTIu6qW6y5Gqyqjk8mi+VNyoNM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 324/588] bpf: Dont let lwt_in progs call into IPv6 when it is disabled
Date: Thu, 10 Dec 2026 14:36:36 +0100
Message-ID: <20261210134040.333650168@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Dropped the lwt_bpf.c hunk because this tree still uses ipv6_stub there, and only the filter.c ipv6_mod_enabled() guard was applied. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/filter.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/core/filter.c b/net/core/filter.c
index 49081056f925f..5e535bfb8dc07 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -6639,6 +6639,10 @@ static int bpf_push_seg6_encap(struct sk_buff *skb, u32 type, void *hdr, u32 len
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



