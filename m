Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444561;
	b=aDHFc4ESst6t0IZyJjX+0aTbewDiHRkzsxwSNkokCJMmOKNoax6NYgxTOCn5HiV+4+VO
	 djR9l2mPwQzGEEgZUgUgj3TP5w0CcSFZzU7gmcg15wlk9tP4as4hP91t11PAcmUxzS1YB
	 RhXg2lSz3rjhIBlC0jJIhoAQ1q2yNv/88ckF18hBfy0GwRB0ZV7TyMo4qrrQ5sN1y9A9k
	 dKjqArcuu1RDuQmEaV+2I/cNvYwKCm6DonC1DC56EztoW4Al4TW9BqZviTYvryy6zLVa7
	 s5Xx8BmRaJZPAiNpDjsvG3TxVymFrXf3yESUsSSSrtpWvNrKBeYzQiypmu/DrQUju3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444561;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s397ojq2vAxC/8+IwfEK2/UgVaS6kowfCAbqIuJ4p28=;
	b=seWsnJ4UDcX9Z0td1b4bcSGw0w5LXvRcPtnSzdcrChDm5zCmnne+ggQ+nMZJB/htboYl
	 OfckfcGVxzatnidD6Ki+r0136D+lxRwCg55BFQD5yvBpf5Xxs3s65qNMR3qrjK2NqU3Eb
	 tMVnVDXaOZF3pb0DFoKK4iRpR87iFGSCrXbFe9Rsbj8eQ4Ai/fb99dc5TqGNaxalvUDur
	 cGlWbYvbxbaKiWWtR4sJahBkRTihvF57ErRcWvZ14TVNDTw3Nn0BF++O+PTXvjb3kXtOl
	 XF8/VPNyOb8DhebWr7tFXNuQ4R671PdqOb6drTgV9SpA3M4m/b9/fCWJEx3ldvOCYeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YMaSwgX3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE3CB606A683;
	Wed, 16 Dec 2026 18:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YMaSwgX3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFEF21F00936;
	Wed, 16 Dec 2026 18:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444561;
	bh=s397ojq2vAxC/8+IwfEK2/UgVaS6kowfCAbqIuJ4p28=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YMaSwgX3ES7hNQCTKwz+spebJ8Fybxou0Vnv/TxaMD+a05WVkOZTXM+XrbZqENIji
	 KmSOCdV8s+Wjz+EQY9NHDO8TsNXx5DxwC2AwSTJtIVaU4emkcbvOj7UBTluhfY7OEA
	 iAPrTuZt8pJwpQbH3wJOUJg5dZvvMgWPt2CXh67c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 151/540] RDMA/bnxt_re: Reset cqe pointer each poll_cq iteration
Date: Wed, 16 Dec 2026 15:46:48 +0100
Message-ID: <20261216145250.354802407@linuxfoundation.org>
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

From: Selvin Xavier <selvin.xavier@broadcom.com>

[ Upstream commit f7da2c5c60017d2c2bf3453d5aed68a3551e9e99 ]

In bnxt_re_poll_cq(), cqe advances for every polled CQE, but budget is
decremented only for completions reported to the caller. Skipped CQEs
(looped-back QP1 receive, shadow-QP completions, unknown opcode) leave
cqe ahead of where budget implies, so the next poll can write past the
end of cq->cql[].

cql[] is only scratch space, so reset cqe to the start of the array on
each iteration of the outer loop.

Fixes: 1ac5a4047975 ("RDMA/bnxt_re: Add bnxt_re RoCE driver")
Signed-off-by: Selvin Xavier <selvin.xavier@broadcom.com>
Link: https://patch.msgid.link/20261028113404.33289-6-selvin.xavier@broadcom.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/hw/bnxt_re/ib_verbs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/bnxt_re/ib_verbs.c b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
index 35f39f84f90ea..6c93b030d56f1 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
@@ -3446,8 +3446,8 @@ int bnxt_re_poll_cq(struct ib_cq *ib_cq, int num_entries, struct ib_wc *wc)
 		ibdev_err(&cq->rdev->ibdev, "POLL CQ : no CQL to use");
 		goto exit;
 	}
-	cqe = &cq->cql[0];
 	while (budget) {
+		cqe = &cq->cql[0];
 		lib_qp = NULL;
 		ncqe = bnxt_qplib_poll_cq(&cq->qplib_cq, cqe, budget, &lib_qp);
 		if (lib_qp) {
-- 
2.53.0



