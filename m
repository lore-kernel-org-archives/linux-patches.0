Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440831;
	b=Qt1iWtGPn/WopR1XFDCszvxHvv1/P6xkoKJjWZ07h5MG1fwQVMJ90z88sux6spBQ4sCK
	 NyFtPgrraUHAWXJeOViavZD6aWK3/oEX157sl1LSYHTMBPK4YqxuHShSP0xFAiE/oysiT
	 bSZ3edfoj9bhWcUu9li8fpmEJWEUGXZa06KHqPT5bumJUdpQMbw4Q0eACKN32E+l9ZRBg
	 2VDSakYn+B8GGSPAAX7Owad1vdpXjO6EFpP81Sa1kw0cmsvJ0FFRyghaII6vwI+h6H2Zu
	 /+kvydLclglQXQ6ZezXABorKYbgnuZOWTACjxcKuefqWt7xaKe2oHe8WQDRJfMLDM2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3AZhvpUwrAyul5A9hAQxjVmXNViuvSB91GNgqsuZ7uc=;
	b=Dp/RGRboVCNbKYObAaLIqhWWy1lPtTXYNNeiloHl3RVyzTiqmkM0ucRkGp0N5FMOfGpK
	 l4CIFEy/I+sGj+UUg1442TqbN08DaWpCkwX+LmAXOdNkeHNsizRI4a9ixoENt11tvy6Yj
	 n0AlGhx3G42UfnzVCe78UaT4jRPiPH36tN5kGItGPrnig/EIObZ0e5mBOP5wMY4sfCnzv
	 6Q8mf9aXR6fv4WY3mEC2a/NXvF67HntvfM2ou6g3mJoWMJwyW4e5NWxW9faGnyRcFWP6v
	 50Z8izPSZ2W5dUYT4r8xztUJxOoNJbvV7Gf63DL3Z3DFbTnG63yxuVyGV2Zhy9kBwNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fApK0s6V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E004C606A31D;
	Wed, 16 Dec 2026 17:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fApK0s6V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F02851F00936;
	Wed, 16 Dec 2026 17:07:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440830;
	bh=3AZhvpUwrAyul5A9hAQxjVmXNViuvSB91GNgqsuZ7uc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fApK0s6VRbXLQ84y/yZj1Mga6SyQD6CgaIfkshkDAVhYy0RxCi8+kWeis4+Emu4ub
	 ihKnvNE9Q/kvNkGHnljOmMRqst8aCiEFImPjBhZJDjDIMiNITfxj0CQiJxDL1RkRis
	 mhxIPqVtI8M2NlUr6FVrcjYXldFelQ7Y4Pvr/Dcs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 208/747] RDMA/bnxt_re: Remove shared page mmap entry on alloc_ucontext failure
Date: Wed, 16 Dec 2026 15:44:38 +0100
Message-ID: <20261216145311.426987719@linuxfoundation.org>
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
index 3dbad5681084e..16b0ea609ecf2 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
@@ -4300,6 +4300,8 @@ int bnxt_re_alloc_ucontext(struct ib_ucontext *ctx, struct ib_udata *udata)
 
 	return 0;
 cfail:
+	rdma_user_mmap_entry_remove(uctx->shpage_mmap);
+	uctx->shpage_mmap = NULL;
 	free_page((unsigned long)uctx->shpg);
 	uctx->shpg = NULL;
 fail:
-- 
2.53.0



