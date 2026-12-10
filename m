Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911325;
	b=HDFOfXHkk43VmUjst+TBhCPHo8Vq/21o+RiLb4yZ3G4aBgHuHOPA4J+vbFVjBTkhlfEW
	 BKJDgzaxOyxnvmiKDe9zgssgVct7QE/r1IYpEnh7LwxyZOvHzUDVT80fB8yOQxC9CJL7x
	 kL1wKE3UAn4WAss2CXEoUBq8nIZogqqDUBUdARmvcnda0XDwABC0QxlACm+Yg03Ehq3NP
	 e9L+Lxz7efIHdySVwBYo1e7B8CeOg4buW/p2P4bK9/2UX2LXCIHy5Xyn7azTeYRTgZ+bi
	 Pg6KKRsiNl6rYg1EHKufu709h9pwbG1P03f4us/MxkMpxkbbW6ZNZzIO7NA1Iw/GrtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911325;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jXUN/GnpfkUF7w2rYoqEEQaUO8nJHZHPgMrnPA1dfyk=;
	b=hnGp+rk/0kZRF39clKKkRuq+MFcmfWLGM7YCPA7A7H7wR+kPIB3MbmhU+xquT+ZdNZoz
	 u1CzzTt9D0XSWPMjqux0FlBNgoF3l9RzZR2PrdqqxFkWqsxzqosHv/nK9Xbv3iWDZXTeE
	 8+gQSfvVMZGE47qEtIIIsurGe3Tm4lOtDl6ziPB8Zkc6Lh7UNsHL4MuiZEZIjavX8PdbE
	 30/aYdhUj0gQ84uQ7bL77XBQu5uzh8T9Pwo2Sytaid0+HWHZ7vMz0o/hcytWmdo1xXx7G
	 mozD7bJrEsjEYvgZqmy2+MhstctiEKxhXm4go/vJHXM2RZEP0s0xxBCIxzeVgNQsh1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PIsY3h+r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60C1606A31A;
	Thu, 10 Dec 2026 14:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PIsY3h+r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076AA1F0092B;
	Thu, 10 Dec 2026 14:02:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911325;
	bh=jXUN/GnpfkUF7w2rYoqEEQaUO8nJHZHPgMrnPA1dfyk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PIsY3h+rAoWyEQZIEhpVIavmoeNbYUSzkaTFJ5t8p2FMGKjP42nMVJ7Xj+yQP/Wec
	 9wJANWytuluMUqAgzYCoOD7RLqFhcwxAhp9adhNv9Qdu0gPEFeZdT0fAAP+sCXeixm
	 5PC0vJndsYqHIr+UPeghjkrmWoTiuMFrcNEbKW9E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jakub Sitnicki <jakub@cloudflare.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 426/509] net: Make skb_ext_put_sp() idempotent
Date: Thu, 10 Dec 2026 14:39:33 +0100
Message-ID: <20261210134034.666967917@linuxfoundation.org>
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

[ Upstream commit d7470cba6dfaac917710ef77192a94d57cb69f00 ]

The sec_path extension can be released either when it is deleted from an
skb or when the last skb holding the extension block is freed. Make
skb_ext_put_sp() safe to call from both paths by returning when
sec_path->len is zero and clearing it after dropping the XFRM state
references.

This will let __skb_ext_put() release the sec_path without checking whether
the extension is present first, which is needed if we want to reuse skb_ext
chunks area after skb scrubbing.

Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
Link: https://patch.msgid.link/20260831-skb-ext-prep-work-v1-1-ecc2a8542fd9@cloudflare.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 0f48b1d42710 ("net: fix xfrm_state refcount underflow and leak in skb_ext COW")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/core/skbuff.c |    8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7378,8 +7378,12 @@ static void skb_ext_put_sp(struct sec_pa
 {
 	unsigned int i;
 
+	if (!sp->len)
+		return;
+
 	for (i = 0; i < sp->len; i++)
 		xfrm_state_put(sp->xvec[i]);
+	sp->len = 0;
 }
 #endif
 
@@ -7402,10 +7406,8 @@ void __skb_ext_del(struct sk_buff *skb,
 #ifdef CONFIG_XFRM
 	} else if (id == SKB_EXT_SEC_PATH &&
 		   refcount_read(&ext->refcnt) == 1) {
-		struct sec_path *sp = skb_ext_get_ptr(ext, SKB_EXT_SEC_PATH);
 
-		skb_ext_put_sp(sp);
-		sp->len = 0;
+		skb_ext_put_sp(skb_ext_get_ptr(ext, SKB_EXT_SEC_PATH));
 #endif
 	}
 }


