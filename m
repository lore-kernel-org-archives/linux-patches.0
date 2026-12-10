Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917284;
	b=BIog9IiA4GpzHTNzCva2hNj2Ra6LogYtLiHq7vGENbPkkikBEGgf5okTUZcmmexVU88y
	 LoAvL+XxzHniHet8WapkAHB31PGBcNnIzfnciSLHbvrXuo8rvh6cvg4fGftGkCy15Khvw
	 iTKeWB34Cvr20g9T2NBh/uIlTLrae6xNPsJOGIg4U/hoHhMANC0KEk57qEy24Vv3yl0D4
	 9/IfOnCqz4V6OXe6YhQ4QA0GOZw3SlAARsWrb3pHjmS9QbyM1LfwUYPDOVEl1V6QmFxWt
	 IINtuNum9TF/ccSJEvPZPGw66TPxOhAPE5SxphDtNFN+lJWg8Vyxe2xIfCUek8Fo5QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917284;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Hl4MLQ5oT1RUGyyELYyaNBFckobqKvcYiFGQ1WPFbaw=;
	b=06mR/9RHTvKCwyme3oZky0qVm/XdA8/KYpZORNoXJ/MFGliylOrmJzbWOECB5Zh6Vwcw
	 uKMXx5yTPij3KXQYFPhRCeD+kcndJu0LomvRYgIohUCHFvNhAhlnOli2ze2dLCNTTU6In
	 dRO383F/PMY9kw3pOy5imlfdEEXzWmICdG0YlaXYEDYvVfw0WV1tOecRNFv+nbI2Fp2AG
	 rUQECAr6H5qBQFCUQwVAwL+5zmNZV6yPC+c/wt7Iig9bMUpkBl3AMkMlyXqHWPSitZjXU
	 7l4pH6P0/wkccFb+emh3kvNL6Y3alff4BDnNGHYN0GqWnOrXaxEMGYA0qLPhKnBhm6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HC5IxEYO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30CDE606A327;
	Thu, 10 Dec 2026 15:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HC5IxEYO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B4721F0092B;
	Thu, 10 Dec 2026 15:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917284;
	bh=Hl4MLQ5oT1RUGyyELYyaNBFckobqKvcYiFGQ1WPFbaw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HC5IxEYOFTWD4AlHTjTHxqDiwFFHiEAV4MjziYO9ligzsZVjPaX/TSvtj3tmuxBf7
	 ncIL4a20hHKcB9qIPE6FO+gDe7V3tvDU2aC27p2zfjNYHrSM3m53i+++5OS0M0JVuA
	 5ndIoQ5hCAARfljhG+JyPu/8V34pQxnt26Zlp+1I=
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
Subject: [PATCH 6.1 174/443] xsk: keep the charged page count when pinning a umem fails
Date: Thu, 10 Dec 2026 14:36:17 +0100
Message-ID: <20261210134024.702194103@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 561290f9e68b5..2f69826bdf3a6 100644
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
 			      gup_flags | FOLL_LONGTERM, &umem->pgs[0], NULL);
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



