Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442868;
	b=f4C1IXBYOspwuPletHiE04vTQYDJ+HVDHkQJh5o9RtFYxfzzwBqUDkHQx8p/mDpvx0CR
	 KcDkp4CIAnuGLai9liJbgIMri+SW7Dw5rKEsk9lDeskY3xH87fq40dkHPuAXd8z6G2z34
	 Sw6+/V/2aPJ/H8CAzBWiNl+wY74PTWCPmBI17o1kSzqDrNe5qJqvi8lPK61y2KAlL5seV
	 5ybTjisIxG7pVuv/9GP2YuLMD1Myh89DTvbqjHI1leDAFWkIS+uyDx5oD4KW391MuOxcf
	 HWtJR1jD9eT5v4O3yTSgb9WPIdx9rrZADR201J2RSTv2+d1CIyD3iV1r2fnSQ7IW2FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442868;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nce4j5aq3bah3Dvnd+MlSNT0G5QsySt6O3+keykvAQM=;
	b=bCuz4oStvWLuo8n50VYQfKFqGUMf0gw73et3uRvu9e7Tbj8+lm2i5ukiAZkKVf0gtnFS
	 Hujn2xwyphw/5gWOLHJxxdLS/nmmqE162CiEWqb632RvmbOCaqf2Fyoj0/ydpFnVyfZB0
	 SfxJ5unQYqML+TBLJ7ujnKCRMSG+9qdctQwNohkw1KmXbrG2k2rNn//7Bs8rjgMUFmV90
	 SgFHBqJk6DfWU6IyYQbEy/zH7Mzs3WL6Jb/o8ojEoHx32zH1EwsQUiBf76lSN+HkzrP6X
	 YN4xyZSkzlyEqaoxnA+Z2d9GSPGTrMY3qwwHgy9m53x/tgu1x9FN3qGc+cgEmRBue+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n4MU4Ix3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D98606A32C;
	Wed, 16 Dec 2026 17:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n4MU4Ix3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62B311F01562;
	Wed, 16 Dec 2026 17:41:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442867;
	bh=Nce4j5aq3bah3Dvnd+MlSNT0G5QsySt6O3+keykvAQM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n4MU4Ix3aiLXt5JztsjaOD/oCfI6iI8dwOlsAKKAn5P6aaICASeDmhlo09z/304C/
	 IJcfQ+3Yq9F7rf6nwzbi0W45C5uSKFcjBgVLASYE5tW/rwexSbDxVFo/ycgPJFtNxi
	 aH+Y6nnlZlSye1hAzMQoHEhAzrfj8GesWftAi/p0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 188/631] xarray: clear the new heads parent before freeing the old head
Date: Wed, 16 Dec 2026 15:46:04 +0100
Message-ID: <20261216145259.145017004@linuxfoundation.org>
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
index 111b307e0a53b..80018993b12d1 100644
--- a/lib/xarray.c
+++ b/lib/xarray.c
@@ -463,11 +463,12 @@ static void xas_shrink(struct xa_state *xas)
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



