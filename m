Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433381;
	b=OYUyPCY1YgGOd/fmIZ1U7/EhLT9A4JOMg33qBcJXbASQ4E+Qu2Fp88RmUOkFFDSzVBRb
	 DwQJjBHq6ptO6K9AfvKCxwelEzN5AuZuLxxmSIjh23AML30/hFFJVzTE0Q/izgBwG11DM
	 w1OzJNm/70zpZrE25DufLhvV9+E3Qv9aMm0oBlHsmtki0J1lnEbiPVLYrZhfRVvs56fh5
	 fpzbegifhUn+ntIAGwOq39UL5VNGM8gdPA/y8pDvXwZ785uoyqB62yXpbWwfJPNzFAGN0
	 UkQzwMV/QTeGYElkwi4Adk+JPzufPlC9tNwYpdCoWtAG6wGvkN3rZXxp10t1msYtMJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433381;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g3WlcYqdqgZiIj4TB+HB6GfsHdTs8NbciYRp/WTmh3I=;
	b=cPXD650+ytEFBPgQ3dKNtU+zpRdW/8jOWA5DKz5HsyfcPCclgLffeJBRTncU9egRPjjv
	 7OAGr/0QesrI4zAkGca6EA0Kk4iLyKx4qPyRAntg6u3GCNA2842A8ZJ5DOLAJcxYBrLcY
	 mIdffWTk7UZ3EwjMzGx1A3qT5jo1Tya7qSE1Oa9yT5hdBkHrEm2N/EnuqMxknjO4FCwoM
	 nrvCNjxR5t60S32k4sH2oeO4BJ7iwjG9wBNjK1ST9UJuOYc6dePMBM/gK2CMz1j17DflX
	 lWgU+gOjET6vzsAat20Ig5oZDibuUWhNx6n/hm+CWvjrnLqNRqn03sfkG3/4+JENOTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NM2X3G0M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CBD606A31D;
	Wed, 16 Dec 2026 15:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NM2X3G0M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17CFA1F00936;
	Wed, 16 Dec 2026 15:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433381;
	bh=g3WlcYqdqgZiIj4TB+HB6GfsHdTs8NbciYRp/WTmh3I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NM2X3G0MG+4egL/lvhGKojdn0Ofo/Baow9R1NArjRn9ziH+GpVxWE+MOFoQoGaM16
	 sEj+s1Z6BIjzO+fn+SsTlseyNYl/9rkOgNr7wmnubI4zGBoJq58vpR+lrpk/ABrHxn
	 Sty9cEASxvI3jf0VieeYHyQID0WGfPPA3/shDHuM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Serhat Kumral <serhatkumral1@gmail.com>,
	Chenguang Zhao <zhaochenguang@kylinos.cn>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0184/1124] RDMA/mthca: Fix off-by-one in mthca_map_user_db()
Date: Wed, 16 Dec 2026 15:38:45 +0100
Message-ID: <20261216145347.159741763@linuxfoundation.org>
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
index 9c5eb03f354de..39d82dc73807e 100644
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



