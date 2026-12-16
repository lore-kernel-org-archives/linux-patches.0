Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442771;
	b=B4Nj93ldnaZjWWH0H5pk8gaw/fsykDlxqaMkj6dvFNGIYcZ/DE6DwLiboD7Z+fUQa9Zj
	 PiE7wWeRReX+woV6q3BWlw842/v1no1k0fK+huwmFMjtT9DnpKUgfhqr2bAkTEIBpIBUl
	 jSQMd6Po1CufcRdAhl52+CX+PQRuWbzrLy/z2PoJF1JuAurviASg7RDphSoUwjZwmSCw/
	 wmK9RuHnJQd9SLvlJXl5lCdUy6pAu2p8mJyT6TpelmJmzMWNIt2Ti71+dBZrMi2w5X8bM
	 Mb2h2VT7lR8K47zSJ3Tty3sMDsSxxoMoUOYL7ndgES0dXyGUTjSPcJTb80DAL2LkW1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442771;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Oh5ULlduDbMHsx3XcLcXge1QSUHw/rMpb5FKhvrVhBk=;
	b=AzmlGFdvWchBQOF6d88bm5X7nlca6UCXAiX6V77GQv8ypGz0FEklH7a29fRFCDYWLrn5
	 2oSkH+fSMgBVTbDn2e9JOy86gHFnkVAhO+CftTla5HNwfIKZbfx+uhJx9Z+I28W8a6zWv
	 MKlFUkkOs8aWXCl5fA9z65NuNiSL7L3nyo8IOYtcFFmyYg3alMlCPSZqAgZ7gdemeYVXO
	 qNxWcnbSKqwtkuMrTa5r564wP8O7WTr1m8BvZii4E+GLDQGG56W34FC0LM63FIYu4ffSl
	 I6ZvkSfXIQ6jDnWZN6IsNS4ZCC9sDX5gfzsav7OPDRQEtUs5RCcRGR8m4LfGTtQYBkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XBWPqEHA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662D9606A320;
	Wed, 16 Dec 2026 17:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XBWPqEHA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7EE61F01562;
	Wed, 16 Dec 2026 17:39:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442771;
	bh=Oh5ULlduDbMHsx3XcLcXge1QSUHw/rMpb5FKhvrVhBk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XBWPqEHAR8GK8KKVWdvvnO6lK//e2DrwgT2Lwk7JuOulsG8eXZfzMvQ0RCHjsSAiT
	 gvO/zv/uZHlRy7w8a2ysl6TFmTMW2PIW0bcEGteMxzCKXk+iD8JHQPOoBmxLfIPZDH
	 rjQ2lxItVsXFVIfQzTvk/B5XtbOFGV40+Z3pouq4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Serhat Kumral <serhatkumral1@gmail.com>,
	Chenguang Zhao <zhaochenguang@kylinos.cn>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 154/631] RDMA/mthca: Fix off-by-one in mthca_map_user_db()
Date: Wed, 16 Dec 2026 15:45:30 +0100
Message-ID: <20261216145258.234053103@linuxfoundation.org>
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



