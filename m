Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440912;
	b=31FcymsSspFTN2kPe/VyXP97gxLP1xISbST876pFENrA5eDYroJ16kvv/dpX6oboDWZx
	 OKd47MbjUY9RJSF54iEkDs7JhUw8Qw6RTwSTMd3EyaQsAU5agyBbGQXmFhbGQVVc6+nvn
	 E5PJyMu/dCMbWJzrwwswpUbKjrfQdUwIwgtBDGdmWa6xqPRH4Cfrol9zbPTYvuzoRVdmR
	 SKYRHBAYc7Mo+EzrQ/4DCoGbAm/RKkd+U/DrgPgc1fKsLxWU5TYo/vsyn3tocaXEHxxUN
	 LlMCaOnjvKWslYAR3446qTMqECs4qrro1hGEt7WkEeY59YNrrG8UNQ2k+pJ/popB3Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440912;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oeMz8r36XSej4Se5LHCZhGlzGBDhchhHZZjwDuGYfY8=;
	b=39KIwS44DgPTJkM7HnXWM0um+gXdQObJ8lyxBlCC/NPb+HqD3k9tHyC0NMhOLmzEG99Q
	 /kkB0D5UejnUASwW/y+lyX+mCBJzHyspa2pQeGl9zrV09gMphGGxMox13hD9OKaEJbWj8
	 BwR6tg0i+UrisAJ8zkpPSFYFUhSmrxVogDsp12cJITvn5BoVGSAXcbTv4e6kkZEfxmo33
	 Gv9Fb2cHJmNEJNTdZlMKYniZSYazEQfpkGgH+9R8iBmtAtJ3IY0z0uDhgOCTrrtmcHOxx
	 yXH19O2nDP0Blfc8Udw8zkRKVTMPHGJfx32PnWEUkei+1SPOMRmnIeYGVdeZ0GCEImA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VJ4jWwIg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7B2606A31D;
	Wed, 16 Dec 2026 17:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VJ4jWwIg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B18991F00936;
	Wed, 16 Dec 2026 17:08:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440912;
	bh=oeMz8r36XSej4Se5LHCZhGlzGBDhchhHZZjwDuGYfY8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VJ4jWwIgNCD5+qDlHI8PPfc45esRfeHOAePd08ch/6M3glwFy7GJONUwpxopdUrb6
	 nKX+KR1RraD186R9EQiFhgQd8yXHZqqxaVw4Ik9D26p/7MHvFNbkm/1ZHaj4qNJm1h
	 JR8StP6m88QrcbZBHU0Q5eKKVNWz+SZoDvV3fwnA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 238/747] xarray: clear the new heads parent before freeing the old head
Date: Wed, 16 Dec 2026 15:45:08 +0100
Message-ID: <20261216145312.258925602@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 8eeaa9ce212e8..e791781dea82f 100644
--- a/lib/xarray.c
+++ b/lib/xarray.c
@@ -464,11 +464,12 @@ static void xas_shrink(struct xa_state *xas)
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



