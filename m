Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438228;
	b=DIGnn4st2vMf1l+5NVduDqrwFI6SDzJep643byQxbbc3+vkcbTS4yd+1TaatVD7Hrptw
	 NH4RRRndJ6Nzgcp8DUomDJQdY2+ycHB50ZWA7p94coaNdMJAwYxPse9BhDmIFqdllHmri
	 qti2Hlbm3f2yb23d7K6ux0U5VYMe2IwgycP+ceBXX97YFUuWwzx3/e1LUZBlWuxSLXBDs
	 M+aMCy1DUNk9XqJyjjkLUhy+Ejeoi0Xm9voPyNtw5NcabxRxRLyQsLgBcSlNZRTpEy8zy
	 I65dLikt8pL5PgWZj34HtLj3OYTz10mU+Zf5txaPaP3SSEEueq8XV8gKqSAljncSrhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438228;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G75VxQRQZmh4DCPuHpUy0V9tsUzN639my2bDJ0hswFQ=;
	b=ir/16kbkS6t5xJXqui+Cltd9TMeAQOMevQcbg+atmyIZpdXGy2aYxhpoAgFXseFFxc/M
	 jUOH6B/VlM3PDbazDhEEeb/0E4/+oegvhgdo3eIaKHW2nNiQXEMHP9P+IMKV2zVM32prb
	 shnY3vgCtxCdCACz5uFE+vzqTehab3nmy+8vvL2G2DOZ+tqbmz5Yc05OcLv1JlNtW6njf
	 ETCdlGyfmCVev8r359A8CwjWZHspU/Zncz7dT0wFi4DdJ9UHvCEzDhLnIrCKGrtqUBtNt
	 IA2UPO2zWEg+zmPx5TMaLPUOPr2OH/LzWvyuaK+kr1JhRfvWT7uTqisTNN9igENCj6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="mgz/wqRh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6AD606A31D;
	Wed, 16 Dec 2026 16:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mgz/wqRh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B85621F00936;
	Wed, 16 Dec 2026 16:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438228;
	bh=G75VxQRQZmh4DCPuHpUy0V9tsUzN639my2bDJ0hswFQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mgz/wqRhs5058eWAOHBqGJ8C5XMZVtzW+ya1V9Xra+nYxRzkGoFiH+YNZCUmt/7y0
	 UoRCaDdNxawgSSfRlQzimlbYZ6WEcqYqYhIghZrtN48riXnP2RbzCxzvwoYF4LYp4V
	 QxiqgNILyoOvKqP+rZ2gm3oc7q1THn6hR8gedahc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 230/986] xarray: clear the new heads parent before freeing the old head
Date: Wed, 16 Dec 2026 15:41:29 +0100
Message-ID: <20261216145334.950366954@linuxfoundation.org>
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
index 3913c8d6486bb..48f440d114e15 100644
--- a/lib/xarray.c
+++ b/lib/xarray.c
@@ -471,11 +471,12 @@ static void xas_shrink(struct xa_state *xas)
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



