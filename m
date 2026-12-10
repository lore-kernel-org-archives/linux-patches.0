Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916064;
	b=kaGHklAZcFXPES129HkSoJOvMFgywnYF8AzJZs0zHHA2zGNQlJrKAoYTYgYb9PJ6rzEL
	 1IKLbNkx8NT+odGeZBMjAcep2gU/tjF8E5hb43Z+51/7YmPGUxJf60wpy8V0RLFyX5fLY
	 eGLdKtFn8r8JXiiQAhiKqXc2/ZQ2nH5VJFuWtFyaKTtKzPDx4JIQ0clImLwo6DRzXU5Uu
	 LqHc3qwEyFZor8yE1/B1aPFhPa9dLoFyywB6zEFnoxUTBACvvJGMI1shP4AatIWLJOBn0
	 j8y8fM166ZPVaMsg+0M//wqThXBiyg0IemcmxD5reugdnjuvcDu2LKR7/rfKGTn1YXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916064;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JJjzZ+wc3qIbVLZwRl73CE3Y7zH7ZV1DJ2DqFv4NpnM=;
	b=w4SVDbgveD1B+dyyKMRmhVmX7VYcRpsgy6vgfm+gS+8MC1NRgxWx/WE+a77kKMrWDCZq
	 j73NIUCpFtiQHo3CdCxL1KgwizfwIQihq3JvP3s8YpkFzFA5wXJbaOnTBmqmuYyFgx+W5
	 kGC8zOi/BADPM4q8mOvRyiwhjTLHa4LhprCxL97Ou8nGHh47Vjs/7DqYdBPuilVxTVHNt
	 H+vpOtBhCJJysYdnDNIEBSLRmhUtXes+FusxkEQz0ZSBvP0voKJY6Qu1iZBOPH/ZlPat8
	 xNjN90glKkKWB5luHOvYRR17QSwg1dvkEcLxrhUuXTBk323deb+PTLtEZo7QvFIkQ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MGVCh7My;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57615606A31A;
	Thu, 10 Dec 2026 15:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MGVCh7My
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7C891F00A04;
	Thu, 10 Dec 2026 15:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916064;
	bh=JJjzZ+wc3qIbVLZwRl73CE3Y7zH7ZV1DJ2DqFv4NpnM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MGVCh7MyG5O4xSdTUc0XBR8JadKCPgFRporLB4GErqrvWpmYu9LpOb21rTI4YH/zu
	 g4BaRD5hCa4xGrWWfUaNrFHBsmfnP1E/Izqq27aGI1iga617jGe85YblaBypn3jcxv
	 npi7tF/cybOmy965vA70dLt63fajPzELbRZ28QDQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 248/502] bpf: Dont let lwt_in progs call into IPv6 when it is disabled
Date: Thu, 10 Dec 2026 14:36:36 +0100
Message-ID: <20261210134029.786028876@linuxfoundation.org>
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
[ sashal: Omitted the runtime check in bpf_lwt_input_reroute() because the routing stub already returns -EAFNOSUPPORT when IPv6 is disabled. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/filter.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/core/filter.c b/net/core/filter.c
index 0104ae44fe95c..d845f2ab8503c 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -6502,6 +6502,10 @@ static int bpf_push_seg6_encap(struct sk_buff *skb, u32 type, void *hdr, u32 len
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



