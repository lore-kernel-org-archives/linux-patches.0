Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911328;
	b=tCYZCOhkcOhG6zJmqFRVbs6iv8AyGNF7bFDcq+NPhBwpcZVyDiwS0HtIYxuLzPA3LF2m
	 ayOjAPQXei1Z7IehlE91XtG5HNsMvrYdhYycvvUDCi8/87b0Xtxe24PYbtQqEqmt5HYOB
	 TpppDH77Qf5Xg9BqfenOs8HuxfXd2hwXYcRiF9q8SAMKnZzZFouhMtCCCd7b9AIh2ECPu
	 WZe3Zvh5+OwEvtpWLoju3CwpRGf7q6HjYMIEySqPtEthGbVJa7Nk4P62YJA6XxKMZMLlN
	 cRMj1jvKyb+YeTHm8GMMQJ6QpXxdkEQVZsEfN8E4HL9Fs9djhg+fA2OyeA1LdhGZclw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911328;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bZc3mfaNPTU5/ZHo/Aa8BESzz5g/cd0m5HgDmAOJH+g=;
	b=3G/h5MrUK/OLqDxSkAMgdehm4zpAysPZXjKVJQweKhwJ7pJtIjpC8OE4MbT+sjS1X6Vc
	 oBEiAXLKnjCJu1riDwsYYVbzcrHvd4ggX9NdNxxYNU958KqnXmnFfqc5DftSWCgUQERmD
	 sZRsZzIvYsxfu4sAZpcF8XcHKjE75g5V0CWYAEHp8nUDyUlS0wJqLL7ckQ+peiM8Ll47N
	 he8DHifyHdj10muZDa5vQqUCWYleqdVMqZiAUHNSW9BgrRRxrBzQ1Rlmy4NtrFsXgVWdI
	 YlDIS+jpQCbEXRtXNEKvKdU7RkqyYmmXY+tMAM+XuN6LZDFccQ6lHxOChuzQoNvZseA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v24HGGL0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742C3606A325;
	Thu, 10 Dec 2026 14:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v24HGGL0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C63421F00936;
	Thu, 10 Dec 2026 14:02:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911328;
	bh=bZc3mfaNPTU5/ZHo/Aa8BESzz5g/cd0m5HgDmAOJH+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v24HGGL0MiJbSNDvjdMhFGVKmDdAKB2T130sDGDyqtTBw3kUCoUnS6xN/HmHa+eTm
	 yj6NdliBZdOsYZ/NaETCJMssPxQksidjmwz8wBzW798vwyld7589AQ8LwJ07TwCq2n
	 bS3bLDa6CnUAH2pSE8QAGEX7bTAitGbgIW1+ktzc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Westphal <fw@strlen.de>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 427/509] net: Make skb_ext_put_mctp() idempotent
Date: Thu, 10 Dec 2026 14:39:34 +0100
Message-ID: <20261210134034.691519364@linuxfoundation.org>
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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/core/skbuff.c |   22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7390,8 +7390,11 @@ static void skb_ext_put_sp(struct sec_pa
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
 
@@ -7403,13 +7406,20 @@ void __skb_ext_del(struct sk_buff *skb,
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
 


