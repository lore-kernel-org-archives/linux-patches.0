Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915972;
	b=ibC7tHpfW0bPoDlzFQLRm/EtepKiWGwy0bJz80NqS9bT/1tQttj7/awgt7MuxXC8sXVh
	 utxvVENy7wun0Kvr+7LAF08SgKPjAjgdYWxYIZEodtLYtXpmhpBMVwIf9YyL1wOK7xpeh
	 2GJg3qBvY2qCsNGTU6zPexUun+TLGqT8YzBFL/VNNrVfQKcpS8kHO1Gv+kyt1fBOPuSIL
	 yB22ofpL4uOzO5eYjaVcfJe+gaJctRtyq7rfHuhUnJCuG5+CiV4zqHDxUvY51r1fj539w
	 m6TRYCla9scYqLFnAK+h5C2cKgliWn5G42r1AbefcMYCRn6UyxqDgdV1nApA9Z6XM9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=78I3gp/qa3ois5pU13/+m4kANMQESYV3j9eT735psBY=;
	b=CasurEIhFYelZlV/tgUpYebJWhMdkbZ02vy+uD5iG+wA0QpYoVMUQiLFTZ5Kzcv3fIzr
	 AFFgGBZb5sROhspfLEzMDQl29QuAc8IsSRQEDjQ6YRct96OX7L6XJlPWifIsunYzHNajL
	 cv/dTkfZ4i4Ka5f6n2xlfPkC2jNxQS3hgxvUy5Yo6jHPPg2SLUpnk3oEnotIlOI8eKjVO
	 6SasKl0OWNz3JFumLlGjp2lEcTGvGxtKvJ7KY4z6iZQ2nXrjEcIbqi+Je3Dn3aRo99Ofj
	 A3E0OCsdxJ47wIaUgy3Ox1bCtd58P1p2aGqSLA3LUmtj4DSDO7P1+XEEKaninQVgBGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WYaEMq+z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 184EB606A31D;
	Thu, 10 Dec 2026 15:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WYaEMq+z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28C2A1F0092B;
	Thu, 10 Dec 2026 15:19:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915971;
	bh=78I3gp/qa3ois5pU13/+m4kANMQESYV3j9eT735psBY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WYaEMq+zhUDMlU2WBTm7PRa5NrMLwpxlBzRYtil3gxuOm7Plln8fJK0XGwPQa0tPA
	 8iM9WcwXwGWZn/7MHy/V1oyThgxVhbqflfGEI84+SrmnBo35Rj7mT57WpJ1C00I2Sp
	 kIfp9uCbaLnbSLXGFr1/iDZGC9M3LaHs6B4WaepE=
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
Subject: [PATCH 6.6 216/502] xsk: keep the charged page count when pinning a umem fails
Date: Thu, 10 Dec 2026 14:36:04 +0100
Message-ID: <20261210134028.944287035@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index e3c3bab76a5d0..75a2c294eac38 100644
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



