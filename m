Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916061;
	b=E1Xn+OQtWeNaAHK7EzGMlKy43qTxK9WItlfooGWq/7ewaG+5XSGIJRxfSgLnaYok1VED
	 59mLWsxqnzc8nrwCnGmfUSyryZzpukA+eZlKaxroge0+pGcE+3MUFM8SQCAHRzKcDMUvI
	 FKMkWfJBNFfzDmU+OE+a769EmV8ld316ixs4tqEDA18dZWOhokXGSi+Q1Ohi3KzXEWVtC
	 MmxPyOMLeOsoRYpPgs/uoffik6h6lRZ3+QVT2jS9lAuWF6snYrAe37pGcE4kMID77bBiQ
	 SZKiAzzdso21zsgJ/TPXlyBchhKGlAyu18CV90dKUw/UxroJEE4JVbG7wuzFltSwBLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916061;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bU+zDgfpeDy94OU1X2KziIIgvR6NVkzx0lvNLrgJctA=;
	b=Beua5S5Haothn1pkDNMnNdDyXycsfrD0IW8hLYebC3nVIn6JGF1BG6TjnJ2tgPMarNBl
	 VQ+tvPfCAXVDt8rmaJBeShdbyAYWq672Q6DU/RkYW/U7l3K22g9uEQzmlxo59DhpS5WOH
	 ynh8t3er1BKROlIZEzUdlCd+W4LF051E4VFV3740cseBI5NtXSflsgVvmBLkuJnOjMNRI
	 eGOicuMudA78+XFQmQjUO+ghE2/kk2G8X/H9FiHZxMNdegtv8P/apS7iEn/dDl7LhZsqi
	 nQu736Rvm42dveqzaeKmaoBLEchUrbhQwpIYLMDeYELFTeaUaVaqkmDb/+zPr3bz/Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oImAjoW2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 599F1606A31A;
	Thu, 10 Dec 2026 15:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oImAjoW2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A74101F0092B;
	Thu, 10 Dec 2026 15:21:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916061;
	bh=bU+zDgfpeDy94OU1X2KziIIgvR6NVkzx0lvNLrgJctA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oImAjoW2cS6jbEO/4zxtVgCsr4ja97MU0CJ3I380clgkOqPNAZgX5DzKewM1Qi/+b
	 DSdAgSyM6Lrw6EYl+iyq8x3n7ps66RJS7zQJQZpMrLVS5bk2KdI8fRJfrW22uYwru2
	 K6VqpPkydIDUBGBzqu3re0GiHzrgHL2iDpF5decs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 247/502] bpf: Set a dst for test runs of lwt_in progs
Date: Thu, 10 Dec 2026 14:36:35 +0100
Message-ID: <20261210134029.760334220@linuxfoundation.org>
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

[ Upstream commit c1ca06e48e8848743fd876a1dc6b0f57bc76d23e ]

When an lwt prog runs on a route, the skb always has a dst. To push an SRH,
bpf_lwt_push_encap() reads the device from this dst. But
bpf_prog_test_run_skb() sets a dst for lwt_xmit progs only. Thus the helper
dereferences a NULL dst in a test run of an lwt_in prog.

Set the same dst, ip6_null_entry, for lwt_in progs. When IPv6 is disabled
or not built, their test run now fails with -EOPNOTSUPP too. An lwt_out
prog cannot call this helper.

Fixes: fe94cc290f53 ("bpf: Add IPv6 Segment Routing helpers")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261101190535.1454146-18-alexei.starovoitov@gmail.com
[ sashal: Retained the existing ipv6_bpf_stub check in place of ipv6_mod_enabled() to support modular IPv6. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bpf/test_run.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/bpf/test_run.c b/net/bpf/test_run.c
index 92f2606152343..61fdb4c687f58 100644
--- a/net/bpf/test_run.c
+++ b/net/bpf/test_run.c
@@ -1134,7 +1134,8 @@ int bpf_prog_test_run_skb(struct bpf_prog *prog, const union bpf_attr *kattr,
 		skb->ip_summed = CHECKSUM_COMPLETE;
 	}
 
-	if (prog->type == BPF_PROG_TYPE_LWT_XMIT) {
+	if (prog->type == BPF_PROG_TYPE_LWT_IN ||
+	    prog->type == BPF_PROG_TYPE_LWT_XMIT) {
 		if (!ipv6_bpf_stub) {
 			pr_warn_once("Please test this program with the IPv6 module loaded\n");
 			ret = -EOPNOTSUPP;
-- 
2.53.0



