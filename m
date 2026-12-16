Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444552;
	b=30d0ni2X2myfHPLr/3zxOI+BkcSNDxkdNQkFyvF+8x53SU4ZQdJ5g+93FhsDhVzAF6/3
	 yRSrDHVzAwB/PBFK/hfJxyTWOks7qIbQ9KQ8C3eV0Y3MgKnMZO2CvpGCjESm0grQCzo/5
	 rwk0BWPO0d/lYhwtcxW+ukWIGPK++VD2l0nO6/3zyQXGZP3eYy8amv4b51vtTfGXFqUVg
	 NRk68MHe5VB0Ypv+pi/By0CMuC560lgKR0xzFzWYdtRCUDuPNvkaI2Yv4Bd1MULdPx/13
	 yUlD2pIrAflo6uUbpWaO1I3wrRCDwcteVN8g/htsui31bVM8tjIk+YzmZptlk3S51OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444552;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A7E3Ymc8LcvfWT5nNMBrtdSTS8XG92JZE3HI27D3H/s=;
	b=DAFP0waQG6GK5J33N22BWonNtWkDoCHomlthv3xoth2Z2Sm0xKfO+PWjQT6Kwgm1DGqK
	 iMkLrgYtqxXIrGlHlYC2R8CzK4d3yrqyV1KtM6hRmYFysl5bqHCJdYvdE02XEbmdai1DS
	 kC4XudNGpqttfJrwRESOn9btcARw1cGVldfxbx0P6Mi//XTWzF43ZrU1u9tiWmEXcR9RG
	 G5qH7V0d3A7WeXoB1BUQcMmGWq6JykL1nPAvRs+HpNjFP1c4fRNUTfYDm0WnQpkS3nssO
	 Bsi63eadgYYGUlEXqbHKcIeunZjViFa2PpjspCiiBPVPQkqvgZb49DmmtH++TkFy+mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H+0ouz1Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E66606A690;
	Wed, 16 Dec 2026 18:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H+0ouz1Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5BD01F00936;
	Wed, 16 Dec 2026 18:09:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444552;
	bh=A7E3Ymc8LcvfWT5nNMBrtdSTS8XG92JZE3HI27D3H/s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H+0ouz1QveVZgSh1qfrymaojOyiAFzHAfJUMluhBBYB6jqLXjtE3b1yW2V9O3MVeS
	 IAgXgrnweAJXU/ZRPmLbj/LIzQGR9dFi4qilsp9hKh85GSbTr+WkcMRLifFUAqWC2t
	 JZK/kQNqFJghjsk/Q0Bycsq9EsyRtDqpJCBxsraI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Serhat Kumral <serhatkumral1@gmail.com>,
	Chenguang Zhao <zhaochenguang@kylinos.cn>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 148/540] RDMA/mthca: Fix off-by-one in mthca_map_user_db()
Date: Wed, 16 Dec 2026 15:46:45 +0100
Message-ID: <20261216145250.274738576@linuxfoundation.org>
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

From: Serhat Kumral <serhatkumral1@gmail.com>

[ Upstream commit 0246639e79a4132b68cb41ba28e41333d7c742d0 ]

db_tab->page[] has uarc_size / MTHCA_ICM_PAGE_SIZE elements, so valid
doorbell indices are in the range [0, uarc_size / 8 - 1]. Allowing
index == uarc_size / 8 results in an out-of-bounds access at
db_tab->page[npages]. Use '>=' instead of '>' in the bounds check.

Fixes: 56483ec1b702 ("[PATCH] IB uverbs: add mthca user doorbell record support")
Signed-off-by: Serhat Kumral <serhatkumral1@gmail.com>
Link: https://patch.msgid.link/20261023192348.11070-1-serhatkumral1@gmail.com
Reviewed-by: Chenguang Zhao <zhaochenguang@kylinos.cn>
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/hw/mthca/mthca_memfree.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/mthca/mthca_memfree.c b/drivers/infiniband/hw/mthca/mthca_memfree.c
index f2734a5c5f26f..7ce36ed1c5fef 100644
--- a/drivers/infiniband/hw/mthca/mthca_memfree.c
+++ b/drivers/infiniband/hw/mthca/mthca_memfree.c
@@ -453,7 +453,7 @@ int mthca_map_user_db(struct mthca_dev *dev, struct mthca_uar *uar,
 	if (!mthca_is_memfree(dev))
 		return 0;
 
-	if (index < 0 || index > dev->uar_table.uarc_size / 8)
+	if (index < 0 || index >= dev->uar_table.uarc_size / 8)
 		return -EINVAL;
 
 	mutex_lock(&db_tab->mutex);
-- 
2.53.0



