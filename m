Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916166;
	b=uIyv+6IXkn9EJtMsWrvSoD6NUlFWETU9QSNZuapJlzYUCjLcnuHb3BK7CNI0/CWqMxyA
	 kJu4ZCD9o4FZWQ15wNjUNvyZV20k53z1fhhZqktiyE66lRBEgtFczSkVWBebr9EsDyxDs
	 81fDGWK4XNNJSwGINBnaqBrJpe8GPxEYdALZUHq5hx68ETe6/fF3zIek1dxbKOPEw8kHc
	 AkxDhh0xyWAR5YgDtuMjEb0Va/U83jLtF1yBMOQGn5PitV6skSYGkLoRsYHV3jSN1Mqel
	 p4ZJDU4UmTMWP1gErAWIvhVtg40bRbeKl+LeuPcDVFtNpDkRbtvMUpK6iBC0H5+F7QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916166;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MNf8tqEs1kb2h1hC6YBWq/0RPv22td/FXToBw7laIHA=;
	b=MJUN6E/jq0ZwAQBIgFS1U/2zqPhghp6tCZUEu5o5k3/AREPdjggOtRtgqdMKRp0JaDZP
	 UH2FbqNZBswVQaVza97xADaWIXvHm5D6sPWYEfcZ46vENq4u5ctxbIGzNNdiSMz/EoGqG
	 zRMFP+cP7QQkE4cOmoir0BihXBWsrxNb19SNG83zxd0nguq2QwAOKedXmtyEjcl0X2VZ8
	 4bQ3Lv3hWX4KRyasTnME7ocQsxh1mYE9OkBjBWWP+5oZ8z5rVQiVOiIMo9RfW3JUmjIxe
	 OLKAjRdiYmhMfnFdtXcvHo3inc0TlPQdgeUL+NCmf6fD03g+0ykC1icnnZTMVNB5khQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OEmc6pvF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85F5606A6A0;
	Thu, 10 Dec 2026 15:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OEmc6pvF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CA5F1F00A18;
	Thu, 10 Dec 2026 15:22:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916166;
	bh=MNf8tqEs1kb2h1hC6YBWq/0RPv22td/FXToBw7laIHA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OEmc6pvF5M8F2hN0Ffa5fx53ruEVO+Pe00V7Dwq0i2QQg7tMX42aBW6nJIXiLmnh1
	 82cqTIEG5Hz41xR1TU1bZkw6ed9UV5VkmZtu6NrP8O8WVkaKyFs5cBsuLrAv5O+EDf
	 hELZfmKlGqgs0HaPrijCTQOh4ZQ4UWGjzUubAOts=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xingyuan Mo <hdthky0@gmail.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 284/502] netfilter: nft_set_rbtree: check catchall_sync return before queue_done
Date: Thu, 10 Dec 2026 14:37:12 +0100
Message-ID: <20261210134030.705312085@linuxfoundation.org>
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

From: Xingyuan Mo <hdthky0@gmail.com>

[ Upstream commit 1cec19d70bc282a8e7f7c42697d44046f60dc506 ]

nft_rbtree_gc_queue() passes the result of nft_trans_gc_catchall_sync()
straight to nft_trans_gc_queue_sync_done(). When the catchall path flushes
a full GC batch and nft_trans_gc_alloc() fails, catchall_sync returns
NULL and queue_sync_done dereferences trans->net (NULL+0x10). Guard the
call like the pipapo GC path already does.

Fixes: 7d259f021aaa ("netfilter: nft_set_rbtree: prefer sync gc to async worker")
Assisted-by: opencode:deepseek-v4
Signed-off-by: Xingyuan Mo <hdthky0@gmail.com>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
[ sashal: Moved the batch finalization guard from nft_rbtree_gc_queue() to nft_rbtree_gc(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/netfilter/nft_set_rbtree.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/netfilter/nft_set_rbtree.c b/net/netfilter/nft_set_rbtree.c
index 4ea4b65a4d793..1414a27e0eb65 100644
--- a/net/netfilter/nft_set_rbtree.c
+++ b/net/netfilter/nft_set_rbtree.c
@@ -706,7 +706,8 @@ static void nft_rbtree_gc(struct nft_set *set)
 
 	if (gc) {
 		gc = nft_trans_gc_catchall_sync(gc);
-		nft_trans_gc_queue_sync_done(gc);
+		if (gc)
+			nft_trans_gc_queue_sync_done(gc);
 		priv->last_gc = jiffies;
 	}
 }
-- 
2.53.0



