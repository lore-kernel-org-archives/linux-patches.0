Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438076;
	b=dgAzqyE3LzaCiweNqn+lRHWUlfYH7eEienI2kl3Dr2hM0L6KKz9aWyaznvH5lDx9kRsV
	 /yvtvGAVtJQZSa5lRAVkHiHpHl4/639rBVhykjblsbiDAUc6F+wj8Hk2czyx6/AKerh92
	 +JAkPXaI5f4HiW2uLArifGVkxvAiFReKpAH82qlc7P2GnYIO5UZ2G1JP7yvonpfssoT1m
	 j8Awv4SaOEULkZ7qNPv8uS9Gz/lQHAPy7XaRFcaD8PW9+RLUTmX4Q9cQi42yaW0aVFpDj
	 nbhhyY3/ZQYLbMYSKU2+c92dsY8rd0XcolSKd2Fm11cLyzD8HlbKVjMOre51Bz4moTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438076;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+JPDkmHfB/VsG5uK8MxOe3sPC6Uq8L2IhbMuQgr77IY=;
	b=X2J+h9QOBBlIuXKGfec7XK7HL9diUT74hEbkGhNfeUznn9YgVzSPpX7sLW5IZLCaQRGs
	 gNnYafl0lLPpzKcw22XMhR46qSxt3f2h6kPR9iVrEpBLGGlT9YBv0PssWNbR6WXJelbcn
	 7/yEhgF6PJrcnx/e2u45WiKwy1bSMEI2hyt2+6NIVdjxbyCamPhFyLIt4sVeewH+9RFB3
	 W2noon/UYi9XsKEKdv+nrmSnr3VLSs6qI0O+9YneXmzfj0yBnPuQ/DcojjYEvN4MUZP2O
	 KbxhqVEnH2VUnuTEHt/PogKawGhd8WWEqghxQPeJBK4Bxdz9GchZl8G7UU+6LAZmBUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bakahgqk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1820E606A324;
	Wed, 16 Dec 2026 16:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bakahgqk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6763D1F00936;
	Wed, 16 Dec 2026 16:21:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438076;
	bh=+JPDkmHfB/VsG5uK8MxOe3sPC6Uq8L2IhbMuQgr77IY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bakahgqk7jeeBQ1PBXaleNd/sc/4o1R5MB2ovLPwvo8D3Osanqntg4RcxXT3leOyn
	 g2pj03dDmE/hVvr2HI1b1r643jm2cNM8uN+ueNb95BZCxiGDv9d62Q4BTtabQSA4BY
	 FoOExerr5iUeveCG1VuUdJKRi4SudDf9XiFzC0hQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Serhat Kumral <serhatkumral1@gmail.com>,
	Chenguang Zhao <zhaochenguang@kylinos.cn>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 186/986] RDMA/mthca: Fix off-by-one in mthca_map_user_db()
Date: Wed, 16 Dec 2026 15:40:45 +0100
Message-ID: <20261216145333.964507487@linuxfoundation.org>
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



