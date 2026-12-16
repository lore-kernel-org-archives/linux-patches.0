Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440839;
	b=nis+gQY1+TZ+dM8FSCB0g5pe1Z4buPrw3gO//DQdREqOslNr+HWpGdvRHp4uN6bTh0ON
	 gHLAOrinLrnQCzSeMESO0GOqiOXfp1u8Bl9An83W6IjE+vVwcIOliNZ6lRXgz+e/iYCfl
	 DZMlfBCXsvBqhtyDOuSI3qLyWrKHGHkkhYJVdG1wuwVQJvr3f8ZFka4HZaw1tNM5oBw7x
	 F/yEvCF2EotpQ3qDx8xuwR9GQ2ssgY0xaQJW3iez1q+0TgIvQXLB8yAhluxN2Z8gmKFD7
	 0A9fNZvVYNkf+bNX0mDLhLOKU/EijAEI4qrkkshtut5QvsYoj9B33eSPqnTAxfgzdPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440839;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r3tDi7QWFwhBi6kOOA2NkDmKjnzHp43mlYgQESqoDAI=;
	b=OA4iaIEWvAoPzlAVjwz6i/8asOIYZQtVAIGYh/hVqJd/kBJO9AbReeqYaio6Z47/WqhG
	 pj/kx2v4co1Rr2PqfZdr3dRNRsGqg73BnHJcD2AheAZopn/9uwyZVK53AEn5GBke7MhU1
	 7/N3kBOBa3UJSenyB2pICe619rGKzh52FvGBimEvEtZwHMpGJjE9PWJbcgMCs5InmJRF0
	 t/VGUyEY4Ny77/wLcdMeXap8RFu6lCcaciCt4aRDYW6YtZJ022HJ+EUA3ah6aREPP9Gnc
	 J0fj+GNZrKc45eelrov4zK8PWCwTPtftZtadRc/MvCh3XfMj1kA/TS97yCSO8Um71fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zd+7vpAy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175B0606A320;
	Wed, 16 Dec 2026 17:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zd+7vpAy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B14C1F00936;
	Wed, 16 Dec 2026 17:07:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440838;
	bh=r3tDi7QWFwhBi6kOOA2NkDmKjnzHp43mlYgQESqoDAI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zd+7vpAylRf+CYvl0ZkyqWi/jRuCWt04e0jIYnbtUGSd6/dGKGsCEOsJeXVf6/qSc
	 SmGhxtwme/3Ywc/m+adpk0qfRT1GWSrThwY6SH7IgrrQ37jDgMYCdSi4AsFTgj+yVG
	 aDIMOMTM+crRmj3Fh4E3NxziyFlfSQPh8Xub7K5A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jacob Moroni <jmoroni@google.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 210/747] RDMA/irdma: Do not allow rereg_mr to revive defunct MRs
Date: Wed, 16 Dec 2026 15:44:40 +0100
Message-ID: <20261216145311.486673935@linuxfoundation.org>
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

From: Jacob Moroni <jmoroni@google.com>

[ Upstream commit 6b5c8236e3008f7795ce558a9235c38f829a94a4 ]

An MR can become "defunct" if a previous rereg_mr happened
to fail in between deregistering the old MR in HW and
reregistering it (e.g., due to ib_umem_get_va() failing
in the IB_MR_REREG_TRANS case).

In this case, the MR is left in a state where the umem may
have already been released.

If rereg_mr then runs again, but without IB_MR_REREG_TRANS,
it will end up reregistering the MR with stale translation
info.

Fix this by rejecting any attempt to reregister an MR that
has previously failed during rereg_mr after the point where
the MR has been deregistered in HW.

Fixes: 5ac388db27c4 ("RDMA/irdma: Add support to re-register a memory region")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
Link: https://patch.msgid.link/20261029133121.1204636-1-jmoroni@google.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/hw/irdma/verbs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/irdma/verbs.c
index d1caa78b8184b..1182eda9c3ba9 100644
--- a/drivers/infiniband/hw/irdma/verbs.c
+++ b/drivers/infiniband/hw/irdma/verbs.c
@@ -3267,6 +3267,9 @@ static struct ib_mr *irdma_rereg_user_mr(struct ib_mr *ib_mr, int flags,
 	if (ret)
 		return ERR_PTR(ret);
 
+	if (!iwmr->is_hwreg)
+		return ERR_PTR(-EINVAL);
+
 	ret = irdma_hwdereg_mr(ib_mr);
 	if (ret)
 		return ERR_PTR(ret);
-- 
2.53.0



