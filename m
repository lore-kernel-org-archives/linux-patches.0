Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436691;
	b=5RDlYRiHIFOAHKZTcYiZN2TRy/Y916WhiGNtU3eXE3RTvf6oOw9IQ1iLfVz26Pmn4H28
	 4s+oqMqPwUbehvWhPP9dTpSgmiVQcGXoG2VegdStWcs9T08ayvyaFoE3CryGAMc5eWm3b
	 5D8HB/3eANpCXH4OtNJPCeRiw9zWqhPIza6zpmjiq+Vb5hOmQhAO2KQYdTDykeidnaZgV
	 gkGkrRTCvD7jwmJmEBQzr5jjk7JGKOikHRi1wv67nCafzVAjqQpoRvYU8WAChiTMPo7/x
	 WGq/6GLYoOtjhSmT/E5Ii677+UfQjCq4835wThcLjVmGuiNCCosmnWnKI+HGCTd4HNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436691;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wF4gzuABT4pLP2gsK9IODJ2e0zbkPtwgNlEriwltCCQ=;
	b=wTbxJ2JXmmiHkUxnzwZWbjZ9uvKRWhTcYXodosNyqHzGMEnkNPX9fmt7kcRITKaXcldC
	 6LFfrGCd34u7XdjLxNMRMII6yQONFoqOWJPyhL+hO3w9+0mhq2c7d03MIDdYsLFopXY6D
	 94L/eiwrQx289IaTupBtqfa+y3AJ97Va8FDrN+YjtqW2IxsceGdcyxXpXlh1JrjDX/4uE
	 M4lQa6qDKurpmhtbGi3XMcZc97FtPj3WsB/DVvgzcVgIqHHan6SaQrf1c5su5iGxzmDBi
	 fripVj749zusDeUSzB0uc8YyMV21AWgutIzFRo2L6iEklEH+AzJi+Q/AWjrxtrMZjzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n3f1c5QN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 093CE606A321;
	Wed, 16 Dec 2026 15:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n3f1c5QN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 605031F01562;
	Wed, 16 Dec 2026 15:58:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436690;
	bh=wF4gzuABT4pLP2gsK9IODJ2e0zbkPtwgNlEriwltCCQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n3f1c5QNNTrd2gaPGL4+P4EfUMbg3h/imGnuk00d44IgfMHt+Zrr0G7jFRVuDDdki
	 5LqOMhA9XB5YBOwqOVlDoMnkv4uCrwcBbDjt/4Fc4OxcN27E7FPN8Wmh3nUddDLy9J
	 ZZKbsFn1i6C0a8Nlfy7GrJHICEJUodwjWPG0z7Eg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Westphal <fw@strlen.de>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 003/986] net: Make skb_ext_put_mctp() idempotent
Date: Wed, 16 Dec 2026 15:37:42 +0100
Message-ID: <20261216145329.447161037@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Jakub Sitnicki <jakub@cloudflare.com>

[ Upstream commit dbe45b209edf9b43ec56a1e6858c055c1eb332c3 ]

The MCTP flow extension can be released either when it is deleted from an
skb or when the last skb holding the extension block is freed. Handle the
release in __skb_ext_del(), which is currently missing, and make
skb_ext_put_mctp() safe to call from both paths.

This will let __skb_ext_put() release the MCTP key without checking whether
the extension is present first, which is needed if we want to reuse skb_ext
chunks area after skb scrubbing.

Suggested-by: Florian Westphal <fw@strlen.de>
Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
Acked-by: Jeremy Kerr <jk@codeconstruct.com.au>
Link: https://patch.msgid.link/20260831-skb-ext-prep-work-v1-2-ecc2a8542fd9@cloudflare.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 0f48b1d42710 ("net: fix xfrm_state refcount underflow and leak in skb_ext COW")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skbuff.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 0a2131b0b1f77..f0c45d58594f0 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7298,8 +7298,11 @@ static void skb_ext_put_sp(struct sec_path *sp)
 #ifdef CONFIG_MCTP_FLOWS
 static void skb_ext_put_mctp(struct mctp_flow *flow)
 {
-	if (flow->key)
-		mctp_key_unref(flow->key);
+	if (!flow->key)
+		return;
+
+	mctp_key_unref(flow->key);
+	flow->key = NULL;
 }
 #endif
 
@@ -7311,13 +7314,20 @@ void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
 	if (skb->active_extensions == 0) {
 		skb->extensions = NULL;
 		__skb_ext_put(ext);
-#ifdef CONFIG_XFRM
-	} else if (id == SKB_EXT_SEC_PATH &&
-		   refcount_read(&ext->refcnt) == 1) {
+		return;
+	}
+
+	if (refcount_read(&ext->refcnt) > 1)
+		return;
 
+#ifdef CONFIG_XFRM
+	if (id == SKB_EXT_SEC_PATH)
 		skb_ext_put_sp(skb_ext_get_ptr(ext, SKB_EXT_SEC_PATH));
 #endif
-	}
+#ifdef CONFIG_MCTP_FLOWS
+	if (id == SKB_EXT_MCTP)
+		skb_ext_put_mctp(skb_ext_get_ptr(ext, SKB_EXT_MCTP));
+#endif
 }
 EXPORT_SYMBOL(__skb_ext_del);
 
-- 
2.53.0



