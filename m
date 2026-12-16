Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433540;
	b=QR9hg0lsbI4UN+X5xleNPNbpR6sv0wW5/k0vc4BV4GEcJn+ujL01zgB5T9rscLaId8F2
	 JhJM7WxTY83V5vINSNJLxfJfUH9j8DeQltXKvKQ2ioy0Rburj/Sr5QZTj8kmafSBmkx84
	 cPLGagsaWdFgnMKjlUnRzgRUCVaLs/kcJIWWyHNb9A2cIpPQ7Xug89FOEJLY6QsZgCnLR
	 +9llAtoyOytLhP4wdUfhw3DoWBbEG+vJQmowXUUt+9A/UgtpwgiqQ/nJLI2yBQiZHF1ZZ
	 f1nPEciiKRFND8rqVf+0MjF/+TEMv8QmiNFd0p50TrkKObVxAlBSqKzLOY5YPV15E8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433540;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rb0vYiidZMCxoMPbPHtq1hfQ/Anu+pXcUKZYKGNe3xA=;
	b=IUr7XtpDT+mMZ1IZRVkhktfQ+WMa4VuCcSPFOzPqgcojpoSAtTI3GS1Pj2shoTw2uwbF
	 /s9v/2jqj4kOPFtM7pAnwJRBiSjAd38yRQrIMSICQ7U71NGVRTqZ9LTaFqwu0YsMMeqO+
	 n0V/KJBhopFJfzu+qaDkv2V5Lg/seSs4JBXfBYaBxB/U0c0ciEg2K1eJrTA6SDYncQbvA
	 pJkZ9TZme7MEV0Q06TnvwmQJuRzU/85U/0cq0AAePVrgPDOHamZTaUfkGVnC4uC4iepPJ
	 99HJ9COMh6PhWc2zaxpu6nIoZM6bvcujgKvXAZgrrOmlpgIR5cPIQGPa6/HOSVFCyNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oYXogWiV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB49B606A31D;
	Wed, 16 Dec 2026 15:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oYXogWiV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53BE1F00936;
	Wed, 16 Dec 2026 15:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433540;
	bh=Rb0vYiidZMCxoMPbPHtq1hfQ/Anu+pXcUKZYKGNe3xA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oYXogWiV56dl3O5TeXsqlZTxW4f2YF/rPrdYP2pKrWW1iI6aK3D7K81cpzVg2cuKJ
	 VaFNKMzO8lOxGTgf+SI2VVWyRIo0Mubu/RSrW9umwc+EL6Dafht0yZ8w86epHC3jYZ
	 EgM8PO0QRAegDrflcWFDsLypYOz/htVHZaYxupaM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0239/1124] xarray: clear the new heads parent before freeing the old head
Date: Wed, 16 Dec 2026 15:39:40 +0100
Message-ID: <20261216145348.481464172@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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



