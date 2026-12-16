Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442377;
	b=jbgBVOb8IahW/2s8H122TKBSyY/gS2y2SecZyY372cs/FZE6+oQn2tWQLH0FQGM0/8nu
	 LA8sRb6Ke8Qn6++Uh9dssfQKwrpWrjTUuLfNTy/LO0ZMgJ1+3v6H/kPfXjbDHmFDmpJVh
	 kWyoMiyfeoxHURONokbM9tgP33+0rqIFDd9KHMDTcyY7sFTHB2P3ZBAM0etKdld6HyS+X
	 EVwb1tey0ulmKnbNorcGOq30ajhYKKWIZeVr7kzX30k5tY2oBOsAgGTQZsFPWOjsNm+hI
	 CU6abkzWjGcHfd0nb2o/ccSozKITqQ0/CLh9r6ruIIxXgNITNhWSPap8vkc7pdNeXWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442377;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ndKQS/AEyS2vBgKI3uOu7MOMFXBKVukSslBEwi+ICLw=;
	b=tCB57iD/beTK3WjG6zB8mdoaWu/P3LbVutiADfRS9gKQmliPtrWeAcNM40RkIFnQ244w
	 UPBFYPIOs+WI7ddxmzz6ZQ96Ihhoks6hKlckPqvArvBdZG674nYRRMSZhzcLxDGVBHtho
	 GYtT0ZbC1OHc3xBMPu6lyf+LeLdjG6xKYmNBLjqx34vF2E63gUanYedBJLqUQsYxiqTLO
	 h5MaTKMFqk7VoYw+mSIjXFUywFERus+tiqhPqRofxj8YTL9lKKMZR4dOKwILg/81Ps1F4
	 LFooKxsBJmbIaSJU65/n1LCKzTCOy7LqFiVUD+luPqGJh42xSIyxe9rVUFiMNeeP+dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E04joTYY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DA6606A31D;
	Wed, 16 Dec 2026 17:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E04joTYY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B1081F00936;
	Wed, 16 Dec 2026 17:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442377;
	bh=ndKQS/AEyS2vBgKI3uOu7MOMFXBKVukSslBEwi+ICLw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E04joTYYU2p3WIcdQQi08lqCdkLBbvgivoQjfbDFOYwwvctPJ0Z/L9aZHIZ0Y0ubq
	 MOAArzJD4Yx6jWSW/QKoMOGtmbMbGYBbMlhaWXgQsTWiJswqv8nb51dDmz2B5Vf9lZ
	 nDE2OslVkjoYLpe/wV4vbFjeDn8gkrQYozSMI5Gg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jakub Sitnicki <jakub@cloudflare.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 015/631] net: Make skb_ext_put_sp() idempotent
Date: Wed, 16 Dec 2026 15:43:11 +0100
Message-ID: <20261216145254.266799106@linuxfoundation.org>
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
index 457485cdaff07..d38b1b7fefbe7 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6867,8 +6867,12 @@ static void skb_ext_put_sp(struct sec_path *sp)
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
 
@@ -6891,10 +6895,8 @@ void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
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



