Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912387;
	b=fYlirPsdkonm52fr+HpiAYe08P3+MlkCkRNgD25pwDYOkhF5xMC+UmjB2hfMeMcdTm1o
	 Qy9tqVjNdvVi23srVobVi23bXZMMleCTnf+NPsrLtjiIK1RYQND4BRsVBDD9YcI9WQzOz
	 e26UZqpacuVbhvcZUcGLfKcQ5cs7EKz2xg358nWCZKVdWeWzG14ITDLLhf2iK41Nh1fUS
	 XyB0g6ETD73I2blK08DRkLjlROWcznsREM07NmDSYAg0mSxKrAxNnENDy4mqz5mwj6+GU
	 Al8zNYsCFKDrffTKjXk4/c7jGHruHGRXdU2IeO2Fb37ZV+SUhJQsSaOnlzPFLYexIqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912387;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ro/Qy5mrnkuzMxcgBcnhPEw3OApCCPJbMrvVgRojPeE=;
	b=KYenGy4Ek5dbQbcmjEw72yD8PI7bk7KaBmtMAXUAB6BC2wfMtwON/nbQn5RfxREA0sT9
	 I+qP7ahQIewIcGUFAzp+/gveotfEKB69S4cxk3VeaPS5LLIfSJdLqeEdH1TFdKU05I2lq
	 OjKI1mjLUjJzkryj744Dd6b8WZne1BG5JS+I8wprR/HUDyiqAcjttNWocl8WkZ7+FE22H
	 KWHjPhVTE6ndXhckml98RWKZrLLJmVtjnYG3++ZxUn2s6u2puBvMOjV4Uq3gomXUxUgUQ
	 YfkZbFCRBiv1wUr22oIZttlYo7ZI+ZUAeny3FPUos+UAUCTXuqoH0DSyTnQtAkeZ0TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EL7s21ez;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16EB606A32E;
	Thu, 10 Dec 2026 14:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EL7s21ez
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F6861F00A04;
	Thu, 10 Dec 2026 14:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912387;
	bh=Ro/Qy5mrnkuzMxcgBcnhPEw3OApCCPJbMrvVgRojPeE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EL7s21ezH/t1wGvLea5qX27rjyfoMuwyyt4aPh6gbLwcxY74s464iICPXFrcMiqTr
	 3tbFfR3VGtLHQFIZafvw6xA7xYYgJNTMlVWUe7YPT+JP5wFOoWbSM3nzyfZvSxiE3m
	 wQVzwQJzquJBPGptDGxcvisronB0/GsaKB07BVec=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 269/588] xsk: keep the charged page count when pinning a umem fails
Date: Thu, 10 Dec 2026 14:35:41 +0100
Message-ID: <20261210134039.017246052@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit 1bff9e356e997676a19d3fe439a36b8c5d7668c7 ]

xdp_umem_reg() charges umem->npgs pages to the user's locked_vm before
it pins the umem. When pin_user_pages() pins fewer pages than asked,
xdp_umem_pin_pages() overwrites umem->npgs with the pinned count so that
xdp_umem_unpin_pages() releases only those, and xdp_umem_unaccount_pages()
then gives back only that many. The rest of the charge is never returned.

A short pin happens when the tail of the umem area is not mapped. With
RLIMIT_MEMLOCK at 16 pages, three registrations of an 8-page area whose
last 4 pages are unmapped leave the user able to register only 4 pages,
for as long as the user has a process running.

Unpin the pinned pages directly and leave umem->npgs as charged.

Fixes: c0c77d8fb787 ("xsk: add user memory registration support sockopt")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/20260421172951.A7052C2BCB5@smtp.kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
Acked-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Reviewed-by: Jason Xing <kerneljasonxing@gmail.com>
Link: https://patch.msgid.link/179562059260.3381969.13546710565371160648@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xdp/xdp_umem.c | 22 +++++++---------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/net/xdp/xdp_umem.c b/net/xdp/xdp_umem.c
index 81ffda5501078..46d14af2bab31 100644
--- a/net/xdp/xdp_umem.c
+++ b/net/xdp/xdp_umem.c
@@ -95,7 +95,6 @@ static int xdp_umem_pin_pages(struct xdp_umem *umem, unsigned long address)
 {
 	unsigned int gup_flags = FOLL_WRITE;
 	long npgs;
-	int err;
 
 	umem->pgs = kvcalloc(umem->npgs, sizeof(*umem->pgs), GFP_KERNEL | __GFP_NOWARN);
 	if (!umem->pgs)
@@ -106,23 +105,16 @@ static int xdp_umem_pin_pages(struct xdp_umem *umem, unsigned long address)
 			      gup_flags | FOLL_LONGTERM, &umem->pgs[0]);
 	mmap_read_unlock(current->mm);
 
-	if (npgs != umem->npgs) {
-		if (npgs >= 0) {
-			umem->npgs = npgs;
-			err = -ENOMEM;
-			goto out_pin;
-		}
-		err = npgs;
-		goto out_pgs;
-	}
-	return 0;
+	if (npgs == umem->npgs)
+		return 0;
+
+	if (npgs > 0)
+		unpin_user_pages(umem->pgs, npgs);
 
-out_pin:
-	xdp_umem_unpin_pages(umem);
-out_pgs:
 	kvfree(umem->pgs);
 	umem->pgs = NULL;
-	return err;
+
+	return npgs < 0 ? npgs : -ENOMEM;
 }
 
 static int xdp_umem_account_pages(struct xdp_umem *umem)
-- 
2.53.0



