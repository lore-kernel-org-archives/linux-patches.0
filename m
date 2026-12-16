Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442890;
	b=up1+TIJNc7J7DxE7r2S6UtvLjp06ElGtjURBWTXjfWvGWDDkM9cn7fh3ZC468qnR6Pjf
	 +NIou31sMVATbeDrL2C4UnouHkSMF24zqJNKgJQsJsLHDINTFLxlq9xFTMegLJOVK4K+6
	 4YQzBJolOXLcYg/kd+foM682Mg/nxY3tUXGEAtLghByLAaZfjHtJ64hZVhTdtutQ514Sh
	 zLW1XdYsAAdkuKgbkutQ2q6V6xN12YZFjsDVSX6IKXOZVgSEDIrX+2UbTHPrbWLLWZZ0g
	 vchmswuxpVK1Bmyzhz8eg4U/bqWXBolgCD+T2HMkDeAwpfVunv0r4c5lRHqkjVlV/EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442890;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dyt8LLH+GmtZqSWzuhxwBrRUfjmHdQYInQUeRqBqSys=;
	b=Ayr9vqadTcRzNmP+HAvFOrvNDW7mCzh7HYXzHaK8ywuCWTcGoGW5S/vl5wVsYYXa3+OU
	 NhzMzP4EZ0o6smST/6/+4QVvVCY9WAz+B582chtCkLcA2C7rfwZ4mFoZE3BTdViJlZxr5
	 xE9TOt8c4/AyPWeIlIJK+RcfOW3iHLh879EHwqEjhs8HCPILBQPN8JaNmGqh5XavvNqm6
	 NgY8/zZHZ7nXCtfk1pFe9iKnwowSgsxocANsLIQe/qpoQlgsz2FvO/WCAqDBm08XvONLB
	 jCw3Vtx/bQqGcvMJop5dJDxfv21Z//zbtTT9OdCZYcZl2+U8PaxeBIA3594pe9IGQbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hMl9AAD9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C00C606A331;
	Wed, 16 Dec 2026 17:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hMl9AAD9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 692E81F01562;
	Wed, 16 Dec 2026 17:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442889;
	bh=dyt8LLH+GmtZqSWzuhxwBrRUfjmHdQYInQUeRqBqSys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hMl9AAD9Tau5JJJ9MONP6XGRjBD7V+IOAZNCnv0qE9cNN0J6GNwPRWnFsq7J2PGBd
	 skXkHyePwV3KO7yjvHh5S6QADslUDZA/F9RR2f4rgIZsv2FalvoHShkWjadrVFnIK7
	 YD9QWbZgXuoCYws4fcPt3T7vDchtT2f1zjzOf4rY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 160/631] RDMA/bnxt_re: Remove shared page mmap entry on alloc_ucontext failure
Date: Wed, 16 Dec 2026 15:45:36 +0100
Message-ID: <20261216145258.391611226@linuxfoundation.org>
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
index 98518b1bc3a73..fdc87cf82aa37 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
@@ -4215,6 +4215,8 @@ int bnxt_re_alloc_ucontext(struct ib_ucontext *ctx, struct ib_udata *udata)
 
 	return 0;
 cfail:
+	rdma_user_mmap_entry_remove(uctx->shpage_mmap);
+	uctx->shpage_mmap = NULL;
 	free_page((unsigned long)uctx->shpg);
 	uctx->shpg = NULL;
 fail:
-- 
2.53.0



