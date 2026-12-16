Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440813;
	b=yPdQzBt3lJVDMGnUI/Xzx9hUWsa3KSQjWjOhRvgnD0WA2QqF36qSumE4zU5oBjtmzUhL
	 atHywpc96SZ3pPlerBmt/zJlo4GC+B0UNJl4J/knHNGNSWWnjmL7SDDo/Q7pUkQkkJNFg
	 L3k2eIWrK7Bfl2c6CCqx0VjPeIxc34XgP9ln3CM99xPH4h7FszJ7l0DF+04AQZqAk0KKE
	 GiaC+EOrWohARdhximm5AG4PvtD5bTddt+q7n7lr5QeRi8RET3wEMQPnueHF08Y4n5qrA
	 GaSkPNC8cFp5yGwFzWgE8wbTnIDRVS3/pJopm0TLYwiIKB368VLnzgYpLRPXBeE65vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440813;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HpAgZ/XUbyCQLw4AqHRD1U0a2A9HW1AjIF9w8CKGS9M=;
	b=JkiPg9rs+Po0hDrMAyegTYB8T12Ht6MvrJiqepx41Gwef+X+Vq/wxE/joh3gNXEuoMLZ
	 Br5VFBW5DNcm8zzoL7Wq9Ze/mvMe3flAmszvg1K041n3OHmb1B1J6iVAcvZY2QyIh6mfc
	 OQppnHaPBzgS3o9Hn00roZT7iYJRiWrhBVm6TWBLnFLOCj/qMXwZ2zsk6DWrk7vZ2YLt4
	 nqCbsf6faqq0vf9/vIIzdRpVnIxpncpRAGDRrgiSZ0tRHYzvI4bjj4IfXz6MTqWkG/JRY
	 /FRfnDwUfJjWx16g39zlMshdcumP9SSnr53Ns5DqsVkS+KnK5koELy0LRGPNOpe6amw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hA3llTkP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE060606A320;
	Wed, 16 Dec 2026 17:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hA3llTkP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C8A91F00936;
	Wed, 16 Dec 2026 17:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440813;
	bh=HpAgZ/XUbyCQLw4AqHRD1U0a2A9HW1AjIF9w8CKGS9M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hA3llTkPYfDtvYky43N/a1W/gwkB6ozoVwu587eMXp1YzEsTApgkwipIFirpCQOVC
	 Iir25DI0aNwteBP6ZhpzAvy9Dwv9uLzKVbDiRkc9VkHwu+en0pYTgXc252lsptWZSN
	 yg6D50JTB2np1WFEgsVdHNOuAzRhPbZX3pNXv/qg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Serhat Kumral <serhatkumral1@gmail.com>,
	Chenguang Zhao <zhaochenguang@kylinos.cn>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 202/747] RDMA/mthca: Fix off-by-one in mthca_map_user_db()
Date: Wed, 16 Dec 2026 15:44:32 +0100
Message-ID: <20261216145311.259664253@linuxfoundation.org>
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



