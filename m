Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432864;
	b=Vgud60zFjJ9MinabTAUoGwVtdKNtLGLgz4MeCRBGO5wvYccnRPTQYBeEg9AqVELLmBFQ
	 XLn2G1+uHG/18DWd3zBsemphD5zmlxeycVgV02vyX2npy+CutBfkCXvWAfNkwMmc62hTt
	 75yOT+j8Xq+EHFl6k45QVew5DfuZ7n6zK63pdGqbWl7/dUx1GMd8U6sUVd+LtdeNmyaU7
	 3JIEEJJHiUgiWVwJfAoR4qwics4n+6ITUwJpTb/Q0tKUptLXnhSSrHlo3GvcQkPbq5HAq
	 Tka84EooklCSXq4hgya90ubcQGMGJ28K7MQMKyCRbRSbUoVY6AhL7t85JtVLu8pNMHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432864;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NU9a5d3BpD8cN1maw6ZpgrScO/KmZSoUY9z8X3Mx82o=;
	b=v9oIl/P6n+Z+9OruuBEFrjHEQOLJ+jjseB8I06IKU+Fp7ZDM2FQFTnI2xu6zMWfUtL9Z
	 DQU+FIooF3exzGBI1iINnT+E93GldroF2Oi7MQ11bDsHF//KZqI4ANZt0W/vQUvFADop5
	 10Mwz5kU3ww+VaguItPOUFd/26DNOSd/8jcJ4z5wbBXLFI1IbseoyubXCXJn+NNFmUKFu
	 +xZLRDcW/yVqb1nG3o0FwZtmuGUmICBHT79h0wQXsrzQNTQJIrAPRdOd7e0yVDqCrmvrx
	 kC4hLp5S0oSnjoCO/agsZJuI+z12/i6BqGDFSyfMRSuKtps3YVGFhREac9ZKvit/jZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1ANbdnSM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F77606A33D;
	Wed, 16 Dec 2026 14:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1ANbdnSM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A2921F01562;
	Wed, 16 Dec 2026 14:54:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432864;
	bh=NU9a5d3BpD8cN1maw6ZpgrScO/KmZSoUY9z8X3Mx82o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1ANbdnSM2+G82nTeDjavOD0U5EX9rfmZWSLheOloA3ZYxfR4ROGNtsL74fPg/Fh9u
	 ODx32U5nIoVDl/oPP5M7yxZjT1W8k3E59zMgAxXvPsEbP9sglyVIvkrTys3XtyDdC+
	 odIzh8mOq2KF3MOTA3qNyBu4yn00leDb1zjWYEwA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jakub Sitnicki <jakub@cloudflare.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 002/986] net: Make skb_ext_put_sp() idempotent
Date: Wed, 16 Dec 2026 15:37:41 +0100
Message-ID: <20261216145329.423024849@linuxfoundation.org>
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
---
 net/core/skbuff.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 6b9b11f8d067a..0a2131b0b1f77 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7286,8 +7286,12 @@ static void skb_ext_put_sp(struct sec_path *sp)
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
 
@@ -7310,10 +7314,8 @@ void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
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
-- 
2.53.0



