Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433401;
	b=Of+h5hIXw5EmWEYScGqDAeEKT7cVahEomqRSuj/yfzJ7NEmN3Ncln4XRZ6MjxlMIrXyx
	 Rei9EcEfUxCGtxx1AJp1+mPAGmEUmJmDLchz6iM8wABzGXZLFmtQa6vkNBPjKPovhJI5q
	 L9C4w0vnmVTLYLaAR3H7saFn3N6+LR4K9dGdNyfovnCU2Eq7e6HJ/Hu1sTU5aE4AwaLod
	 dWS3AdQW2VwGb4K9zdebtqwVuDPMU/tt9rbhzSi1FlhLYf3IkEbApuzG/ZpgGrZ/Tdj6L
	 mTTJZbpac1NuGKqH4ZgFATM3QTiQFNVvgV4vEBU6Wo+BvLheewD/hzY6mZfEneByXvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433401;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dwsLX6d10GioWWFFaWKrPRZmuCushIN36/fkwlLVOaU=;
	b=KVgz3Y0Nc7Qlc2+zYsWvx6IavIu/zTnNy6xtGzAAmtcnOcIyLXkVCPw3Ma0XmZPp9+dZ
	 aGEeUUaoJmTKgQpq84pnboMfBvlVoZhT8fh35jrPbQX+BRe9xSMjgNbSdxRl4aeBuFTlb
	 WpQz7QDRuNS0UtJgrfjrfOWK0wHD9XRDYOO+kgJr7WkHxHLSfzHa20b5vTYlQ4s51HdyW
	 9cFZGGe7t3cjJQnsx3+vsbpU/tl81q+zHJfauPXOhuscEVFyyZNRWDKxxXDKrIV2h4fJn
	 R40cxLgC859ZzF7Mi8YCkkVDGOo83vozdpuSNS3dAI7LdK1jJE0m50GAXCSB0boKlAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zyJa1C2q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78FB606A31D;
	Wed, 16 Dec 2026 15:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zyJa1C2q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B47631F01565;
	Wed, 16 Dec 2026 15:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433401;
	bh=dwsLX6d10GioWWFFaWKrPRZmuCushIN36/fkwlLVOaU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zyJa1C2qjp4aWuZg70HKokOuX5N8zwTxevjKWC+XQ8jM+eaHBBNe0ZirZSqWsX89m
	 Bqdpac90XboMhtHf3JAisbZM0loTulidaOzRCjqJUCKnhLuBTMJlZ1lgkqUJDRa7SZ
	 k1Owty8YV1jzu0ZYwwc64FO5M82kkRE32Di6BP3M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0190/1124] RDMA/bnxt_re: Remove shared page mmap entry on alloc_ucontext failure
Date: Wed, 16 Dec 2026 15:38:51 +0100
Message-ID: <20261216145347.302658443@linuxfoundation.org>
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

From: Selvin Xavier <selvin.xavier@broadcom.com>

[ Upstream commit 6be33e5725ee7f0db72577104daaeb569f5938bb ]

The uverbs core does not call dealloc_ucontext() when alloc_ucontext()
fails. If bnxt_re_alloc_ucontext() fails after inserting the shared page
mmap entry, the entry is leaked. Remove it in the failure path.

Fixes: 24ce94782c48 ("RDMA/bnxt_re: Use the common mmap helper functions")
Signed-off-by: Selvin Xavier <selvin.xavier@broadcom.com>
Link: https://patch.msgid.link/20261028113404.33289-7-selvin.xavier@broadcom.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/hw/bnxt_re/ib_verbs.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/infiniband/hw/bnxt_re/ib_verbs.c b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
index 3dbdea5f246a4..03e33c0fd8344 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
@@ -4908,6 +4908,8 @@ int bnxt_re_alloc_ucontext(struct ib_ucontext *ctx, struct ib_udata *udata)
 
 	return 0;
 cfail:
+	rdma_user_mmap_entry_remove(uctx->shpage_mmap);
+	uctx->shpage_mmap = NULL;
 	free_page((unsigned long)uctx->shpg);
 	uctx->shpg = NULL;
 fail:
-- 
2.53.0



