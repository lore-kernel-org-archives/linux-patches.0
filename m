Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438119;
	b=hYVe58b9jiuX9Nj9UH9cdgH7I67xWR4R97FqoOoq8vPuve0kEvaB1MgsHi52kr/aAPrz
	 anyvpu/C1/M8NWDtZlZnmG81qrURXflenYn7oAPb76POW9OT2+Y6cOUA4U02WA34/fc4s
	 KLlm6ht4XbcY0mpwPjE2Eav0i/SdAdyzieUZ9Q5g05dfUHrZWr114fNKl98sjAud7G+B5
	 FUsAId2lcAST6oZiNCExXthWz/IuLUADtx+RKls/numLZO8IaMxBza67KVfglJRDoBr54
	 eZDy/E8O/A52Mbo6L9K4KHkR3QUZEJF+poIL3YokD1lmDG9qymhNlU0nM7lCXLt/aoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438119;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NMJKJYlEJylWCptE2VHvmPDMlpgFqG/qHFBZO7r3Uxk=;
	b=XOvd8bMMCmBRs0YSz1Dold6Jpg5lp3OKwuzdkoV+6BOnaCyMF5aDDH3AI3BAUyk2/RfB
	 mNuFmHBMYxJJiLexKwUPvucqGWsG5y3suCLO/dQXgWylUMsu3KSN5f/NyiAGVH3Ris4QX
	 sc2NtfkiKGhxJ85372FbMUHEEeqI2FPywGNZB1+mzyMhn57F1JlhQVC65PfAjhEOkJ+tw
	 B8VV29X/7O4LsgoQpCuFXZJt5eDU+RmQWrRUoar/V+qAMfx1orQTEx3I7Ljw7EVAL9dX9
	 /HmM8uhx4HUXkWG4zKZJk+o8EeTZv/TdkBvvzzQZiiNHjQG6SW/UgCzGmVfEUDPrAdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OHn4vAWS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3C4606A31D;
	Wed, 16 Dec 2026 16:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OHn4vAWS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED15D1F00936;
	Wed, 16 Dec 2026 16:21:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438119;
	bh=NMJKJYlEJylWCptE2VHvmPDMlpgFqG/qHFBZO7r3Uxk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OHn4vAWS1V+wWnBSrO+BLR0+jt+8KtbIVVdLgWGx0+mtbHzzHYQDxwEg4Z6eeM62L
	 fwPd2IdTd6ET+8TPfwdqLTk2kjCKCAlWcRPnpNUAvSDY275hatSAICkA6SQ9JTEHP8
	 us9iIreVGly/QMh47hJ+Q3DMQt2QjEUdJu6xb/oI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 191/986] RDMA/bnxt_re: Reset cqe pointer each poll_cq iteration
Date: Wed, 16 Dec 2026 15:40:50 +0100
Message-ID: <20261216145334.073517115@linuxfoundation.org>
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
index 6e29ffc0704b8..256ea094156d1 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
@@ -3870,8 +3870,8 @@ int bnxt_re_poll_cq(struct ib_cq *ib_cq, int num_entries, struct ib_wc *wc)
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



