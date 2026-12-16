Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444624;
	b=uB+eBR6osnsbU9BcB0q2QoO6opKM0SGg+opKiWqDcn95zPi4NjPbxPPbKM8I09HeBfpb
	 kk/PtHiOq4n6v+rpDgoaXxgk/wrMpIEWu/TsBcko5UwfNLgv/NLR0OD1oOqqEXlN8hRJP
	 whEXShV7NArheIlk1jPoXXd9k0/1SYG9BY0VVSHfUToA/R9h8CuxLi+I9B5W4P3H3AofX
	 0oxeU2SBGd8VREH8ldz7b2bukoDVj2cLtWCDGbjaGqySYRiuDGbA/ejwx4VJpsiQfOzgt
	 +Lwn3jn++0ofxVj8Pd7Md29YBG7ZQq5RjAH4CnBcIxEsu4iE5rL4k7+T0HAUT86FrxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444624;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qJtgoddIjaQoqM1Jv3tcCIkZ1E1oyaL5DuQGe8zBZuE=;
	b=zheE9ddz6EY8GIiv5l3qYNZ8f16c0OACV+CKFX7VM3jrM3MihbPk3Qnq65VoWP6hGDlb
	 Jd668puyrjHvdvIPimYL5yox2ihDzM4VtVYQbQSxfWdKA8zzcOBTaSMCu5LC8ppVL2MuW
	 FSZWYG3HRCeuqcT7jOtXpgg11tPGktO7UJ4Kpj+9zA6p+A0WbbXlxmrHvf9X7VYxRNLKM
	 9JOTCCg/x1nJ3L6vZUgg/sMjeMYivp5SJHLXdlgWlId/p4gn/kpp15rYbHxSpiVR4FXu7
	 Ghw9sYU+RZsl03eaj12Dl3d52Y9MvHQz9Q1BmowPNMUlkbwrEvsSaMhPPOx+AXgj9iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="c4/DH+nF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D848606A6B5;
	Wed, 16 Dec 2026 18:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c4/DH+nF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20BC41F01565;
	Wed, 16 Dec 2026 18:10:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444623;
	bh=qJtgoddIjaQoqM1Jv3tcCIkZ1E1oyaL5DuQGe8zBZuE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c4/DH+nFhocOchqz7QMBlIIxtvKHSDteTgVA89HVcTZW2YbscT2xysPG8tAIzan7F
	 QeRf0qVtOxletcDUSEgRaVDqNm5dmFU8ksBBo0W6KrEBFFJPAGmAuusuIbZj5kt7oW
	 MScnGdOVL7i/M7UqRthfhSSbD711Ar0M2ihlM0GY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 175/540] xarray: clear the new heads parent before freeing the old head
Date: Wed, 16 Dec 2026 15:47:12 +0100
Message-ID: <20261216145250.997020043@linuxfoundation.org>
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

From: Nickolai Zeldovich <nickolai@csail.mit.edu>

[ Upstream commit 9378306c5d3db7e733d60a8b85a22b2b143ecffd ]

xas_shrink() passes the old head to xa_node_free(), which queues it with
call_rcu(), before it clears the new head's parent pointer.  A lockless
walker that loads the new head after the grace period has started can
still climb from it into the old head through xa_parent(), as xas_find(),
xas_find_marked(), xas_next() and xas_prev() do when they step past the
end of a node, and read the old head after it is freed.

Clear the parent pointer before freeing the old head, as
radix_tree_shrink() does.

With a delay injected after xa_node_free() in xas_shrink(), KASAN reports
a slab-use-after-free in the walker; with this patch it does not.

Link: https://lore.kernel.org/20261027192014.844878-1-nickolai@csail.mit.edu
Fixes: 58d6ea3085f2 ("xarray: Add XArray unconditional store operations")
Signed-off-by: Nickolai Zeldovich <nickolai@csail.mit.edu>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 lib/xarray.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/xarray.c b/lib/xarray.c
index 42d7622069785..95e64de010fd2 100644
--- a/lib/xarray.c
+++ b/lib/xarray.c
@@ -465,11 +465,12 @@ static void xas_shrink(struct xa_state *xas)
 		if (!xa_is_node(entry))
 			RCU_INIT_POINTER(node->slots[0], XA_RETRY_ENTRY);
 		xas_update(xas, node);
+		if (xa_is_node(entry))
+			xa_to_node(entry)->parent = NULL;
 		xa_node_free(node);
 		if (!xa_is_node(entry))
 			break;
 		node = xa_to_node(entry);
-		node->parent = NULL;
 	}
 }
 
-- 
2.53.0



