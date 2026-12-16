Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438122;
	b=eErhmkyZzGk5EhCJFjnFyDqbT8NdS0Xmqma0l4tCBowDNSLb6x7PZLYyu9jkOL3jrK5r
	 hro0FogtUAslcqwA+8q1UOe5fW5VmHTGqMHP3cGJp4KSlA0UznFjfPQFqStcMshB82jpF
	 m9BZDhxEOE8PH5FP4KfUGe6vG/bDu6YNT0m9j4z6f/p/BQ7PtG091SyhSDg6t5z27Yv6/
	 xvTLwP6CYiHlC6dZtyNxBP/bVaFNZWEtSHhJ1VuIaaMJGgVHSoCW2oKp3+W04eXjXnUXs
	 8cFyuO2RVfsJcG5g0gv35Jzj//3GvUVFZOPtvPjuvsppMDmLk0ZhF27OpeHyPmvpUpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438122;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C+UooIHjNvNj1kyMVCUb86L+iumVEym7dOjRTj6FWjo=;
	b=Ax3G2+AVWVxr+ZNWbH2a0lx4bdGHyEpQgZcjIiXfO6NFCzTbW+3hhyQQpI9t2/V29cgl
	 YRQDaGQC9mf6vBw+T1Wz2uGTPs06kCroTaeNGWrZS/xMP4iLXSRxOXa6rwCzgVBNd2Ah4
	 qyWUDZSPozP/4AUMZ/S8RCSpLiVTYytAMQnKQ15RfYwITwuhziGXfi6yLajtGM2TxBMQC
	 anMspBszI8yGEUd3eoH8mrWsj0L+VoT4+UoISI03IjmxuKW5hq4Uz1J/BAskoTRrB59BO
	 e7HL8L9n5QiltoH3DlCQ1umlaJK97WjMz014VmEgmoMtODnrwG7XS6fuOeMSkPyPFDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Yy2W/3Ag";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DD7606A31D;
	Wed, 16 Dec 2026 16:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yy2W/3Ag
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D20D31F00936;
	Wed, 16 Dec 2026 16:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438122;
	bh=C+UooIHjNvNj1kyMVCUb86L+iumVEym7dOjRTj6FWjo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yy2W/3Ag12LoDpPox9/dkQOAXPR8APLlE/AIInUEmO2ddl5te0sUIE3HoWFLw4FKn
	 LRHT77uW/alFN8fBr+2Ca+hlUjIPWcQpqF9seNe8ljUgzHDdyg8s+R0rhqUzkNaLa9
	 fukcwGp52NuF4p1toXAaNNLTx8Kw3pzjtijPKArw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 192/986] RDMA/bnxt_re: Remove shared page mmap entry on alloc_ucontext failure
Date: Wed, 16 Dec 2026 15:40:51 +0100
Message-ID: <20261216145334.095960382@linuxfoundation.org>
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
index 256ea094156d1..01f01ec63e568 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
@@ -4429,6 +4429,8 @@ int bnxt_re_alloc_ucontext(struct ib_ucontext *ctx, struct ib_udata *udata)
 
 	return 0;
 cfail:
+	rdma_user_mmap_entry_remove(uctx->shpage_mmap);
+	uctx->shpage_mmap = NULL;
 	free_page((unsigned long)uctx->shpg);
 	uctx->shpg = NULL;
 fail:
-- 
2.53.0



