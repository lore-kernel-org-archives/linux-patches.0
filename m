Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444170;
	b=MxGCqqPZxlJA+I2AVdd7owJITSqmpzSQppcXPFJLiZ7Asf3WU+1+r4C+ayNtRF+wocPe
	 4HrP5LJfFyZyCgEOYn3c+Vk3HgU7MSIfB02azFBJVOv02NRCh8aT6468G0cX3K7xcTxP+
	 +KzBr61LNX2JQHP7kG+x4s3bsF8AGGYXr/Tl45tED8YiSaE0B6vtyoMYqNlPm9LGs72G/
	 I2tBCGFkDmnj5tUJMnmvUj0Pc/XuV0tikaU4hAUKI6rSs7eyf5YuJ9zHkYjDQBXGpAGr4
	 64DOFje5drYSN6jKRGj2XNziWcfDyDhYXyEaN48kkC633G7hFd2ySGM/N6391kXJyqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444170;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mFMXHicMTs+11sQcgILzEr+AQCmvwAY3XE+b7ZjR8v0=;
	b=bTucsCwZ8uBln49GYXL+L5froQD7V9OXv3mQpGonu5GfqNarxfT4NAg6Vj8CrDTg6xIa
	 v/oi/SgcpJg9at8tLbSqdYd1a2KbALg6KzdQ9bSM78emhpQr6VwOZeBIkiGL/dvzICtWD
	 U4hcLUdtLDjvXgeDr2CNAtTyRHIC2bZtfwGIG29lVv9VTaGEojS/negRGuDT7PimwXeYU
	 VkaDERLpyryn7Pks6vsuheYl7FAVU2GvgtukEMJgFytw3EjZtoundCQbsROeErV9KlQuc
	 E7FgWL3wvYCpM/m7PgJbJnOEWdtP6I9xT5ZiCvCVVu3319dRLoZVWLX5HgqlZR4Gv2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jk4gtHHw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C38606A31D;
	Wed, 16 Dec 2026 18:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jk4gtHHw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 592431F00936;
	Wed, 16 Dec 2026 18:02:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444169;
	bh=mFMXHicMTs+11sQcgILzEr+AQCmvwAY3XE+b7ZjR8v0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jk4gtHHwXxZZugQD2g+LXIo6PtLEL6ve39W6d0RzmigJUChreF85VsXYndtH9HRbt
	 oozZEcPKL04xDK8KryfHUwZ2uYfhqSD5A8T40DyD+Ywoa/j1gMlAhxNYvBmg4gTuei
	 ThSUHidVPa5DAxiKofQkdmuGi+aApA8jGSzFDXMk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jakub Sitnicki <jakub@cloudflare.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 018/540] net: Make skb_ext_put_sp() idempotent
Date: Wed, 16 Dec 2026 15:44:35 +0100
Message-ID: <20261216145246.716693849@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
index 423b329161df2..b72d6af920a0b 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6673,8 +6673,12 @@ static void skb_ext_put_sp(struct sec_path *sp)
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
 
@@ -6697,10 +6701,8 @@ void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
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



