Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914560;
	b=YbaDfwn1oHTJdrtOMy2GBZyoeKuejGkhFTi4ZSax+FPfnQX4AjdIuCxVS40fy3053QP3
	 YhRR797LvZht9WMd8tvDGL8Yyn3GCp78Zj4e7OCtzJ8sNGNwYTOGNoU1olP9QGczu4WyA
	 MZMyo1jSKPO2aY2KOzOH934hdaicNOqcfjf60bPIgGHbC7cFFhnarZS/2U926XyueJ+n7
	 +Z3HqzkSvtV+n21Apr9EBaBkUZo2M6X/JBlVZYyNTjRs4Y5ta4JUUnIjhtXRs6x4FEVXi
	 RdJ97qrqVWZXVLDnnEHL87/GT4/XMcgJzqKaZBW94YmdbILCTKqqvE2J5/LhbvwwrfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914560;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MBkabrLNEpcDcyw2SaevTNUnsxoEXomJsey2YjQuymc=;
	b=sO802d4UX7MSggFC/VntfaZ9MxEuPwo1HpppvtR2lBpP8ZjKby4lawAI4ZdxU/apQ9IM
	 YOLSaRUbFiB8FxQb1S31vW0yrPpY24bYeEkpyQzzCpxCuzUXoQDOeiy/TPED72a5UjCHj
	 KX4JXUpdHSwQss4o5Dv2qvXei+a+XS2jxEFNB6JL6qRYS7JT63NeZJDJg1L5zABASlImY
	 SFbdAbsCVPrIKBxEclKVMZ88qvoGqHfnWPNCDcOys4vgJvqx8CrR0vQ7PtTJpMkqEi0kR
	 HhHSjGCbvW/rjSIqYnBjoe5FzfoqPAo2fnR7GNVunZ7aNH7/YS8CVuxB3uEgmc/NSGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AfD7agPW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578A0606A329;
	Thu, 10 Dec 2026 14:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AfD7agPW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2A771F00A10;
	Thu, 10 Dec 2026 14:55:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914560;
	bh=MBkabrLNEpcDcyw2SaevTNUnsxoEXomJsey2YjQuymc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AfD7agPWaTCOlWD8wCFIZNB8aQT3gsxkLYD4IfKVujU4J484dnY27yHZn2U8wPAvu
	 DEkGBj0X3RGqWebYpi0lNY4y2Cw6U8OZEGmp3Uf+sTDE3B1+wLItpFCdp5NxBagehC
	 sPG8YLrd360bGF/PJCCl98XCZNFjOOgNA1kXSII8=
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
Subject: [PATCH 6.12 272/592] xsk: keep the charged page count when pinning a umem fails
Date: Thu, 10 Dec 2026 14:35:43 +0100
Message-ID: <20261210134039.374046691@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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



