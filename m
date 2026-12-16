Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442380;
	b=WQmbabCVVQ8x2OMhrr6lLSqLuqxfd/YDhdbWJ5nNaS7wWdaasHZ1LuiS9g2hRyBUPSx7
	 RaNXlRcgBZ8rx51GT9G1oeSqPJvRGYd0xciTr7RCc38vUS/EqqDTg0oeiJjnZ8hifozli
	 oZkPcXZWX3YS0lx2XEHkAeRUbB+gNpPc63h5pLOUnJS9rGWKqIBRbE0orCLL7t2DR4tWL
	 gPqIuGFS8Q6fxaqbNjHaRlYi1Z+7XarG7y2FmYiMwQPl4LsA224oSUaGAc1AT8owoE9Gu
	 4Mt4mYvfM0w6CmyikVeosPOyw02U1C/Koh+fhX6s9LfVw2ai6wWFjlDFMmedOCoI88Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442380;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5X9hlgX6qOBRPoQELwhXelXPsO00Z7iPeK/dKYFXyKo=;
	b=fsO0hA2EPXCRPXqpt+lMadlThWeYZLhQFgIaAbIkIYtqWFK5VY7wXevGLF/xzvR3SHdP
	 dRuGzGywqY7lAnlnLGU4iG/x9LsWXtwypeyyHkBkeEChqP7URCf2+Rkw5pV0sskIXmL/P
	 Idvz23WxDtlc7aBbhJp2iGEV58dufnmGscBfvTKcCENtqi/Sufl1AVQUh7hOq2LUWmDSS
	 lqSda6Cv4fxYtylLBqDnrKNnXEcHZsCxLItwBlzyVG2FLvoTv7n4fY1ZjRD2qR4uw+1Lz
	 ifpy8t4lkD7QWhmDlU/NccGjpZXEoGlnnqPPXVQzzOF2qhagg7/h4hwtux0cMPczK6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r1wQfKXp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18A1606A31D;
	Wed, 16 Dec 2026 17:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r1wQfKXp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 409F51F00936;
	Wed, 16 Dec 2026 17:32:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442379;
	bh=5X9hlgX6qOBRPoQELwhXelXPsO00Z7iPeK/dKYFXyKo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r1wQfKXpNriR7iCE8lFhMCIAnu2VV4PJ5Sa0O5pkX9c2VE2kwcYYNnAhX1vry1ZxS
	 BQYzlPyaWB532prIEMR7kD+eiq1YsfR3xCFCaBbc9ArFnXbxWHQzAz5Fa2+7ye9XV5
	 uNkhRqHQ6+RtV4NONHMeJ93/e/zb+58c7gqz8H2g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Westphal <fw@strlen.de>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 016/631] net: Make skb_ext_put_mctp() idempotent
Date: Wed, 16 Dec 2026 15:43:12 +0100
Message-ID: <20261216145254.296849279@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index d38b1b7fefbe7..fea0e6a131fdd 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6879,8 +6879,11 @@ static void skb_ext_put_sp(struct sec_path *sp)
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
 
@@ -6892,13 +6895,20 @@ void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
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



