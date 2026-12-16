Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442859;
	b=l8goaLjVB53k1in2koiiDJwlzOprQBbgYg/04BoxBSrAnEE6SaUUV2saqYI2r3oOk86V
	 O2442aGrfdDh490tug3XaQx+39hZm/4cTiNsv4wgDfJgrFJKijlZl6hE/eMf0g49MNMde
	 djpUHEoDMPu5zKGtMjClqjRyXcaBKppkQL2E4z8HsktnXN3kEbLo8mlMrk78NdA/bn60w
	 vYymWLisQBRpTwrRBrwFV14CvgWe9tn8PdtHbH0b0K8oG6fL9Pz2lSeN0VZPg3n01d+Ye
	 7Hb/2GFQuxYDD1VQwdAlEM07c6yi1tl5GcDhjvCY1dZaJoUZs1gVy1ql2P+F6gkzEIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442859;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1RkMkEdNZJcpk4uGUls4Bv2Hj6LCcLovZnZAzzn/mLQ=;
	b=qmilY+hDPa+DgaXr/Hvkqf1+5ymizIJ9vsuujY6QGPw0DkJmkP+5xsDOHiLbjud8IPMf
	 aS2/SG2+zxjXc3/OXVaT9OIc0ijMm4KWiHkaZwWIGC4O93rUEslufmHUUhvlptjSxNp3T
	 4aFDGOaZGuLFB+6eKlgUPN1pYZYnwHVPNSjo3M4Ov9DQEVIDjJPmKvyeBccjvusAIG5pH
	 i2iS8p7vFvLHLDSfkhudWcttMKBNPFYUJdnX6xXE2ezd6MrXdscq2V+g+bGS8kNZKNnQL
	 H1njl1Ft/YCFstHR2jsHZSOPEU0mKSYVhPEVknEbN0FzdFO+mKObekcHr+Nk4ejWDnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MuEWizu+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96157606A32F;
	Wed, 16 Dec 2026 17:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MuEWizu+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB4881F0156A;
	Wed, 16 Dec 2026 17:40:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442859;
	bh=1RkMkEdNZJcpk4uGUls4Bv2Hj6LCcLovZnZAzzn/mLQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MuEWizu+LHYgujGOnF+RLJYxiPN7XyoymlYI7cH/1TXNrUXz2wPP6n2lb4PQSCF8J
	 t9O4FA4PMigqRQMFchSmGCrN4QfN5mUwD/q8aj2S2n/Vfeg0RoPu5yWlZj+TGmSNTr
	 +utjRT4x48nkB1nnO/AQBd16JcBraZ31hWSsi0JM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 159/631] RDMA/bnxt_re: Reset cqe pointer each poll_cq iteration
Date: Wed, 16 Dec 2026 15:45:35 +0100
Message-ID: <20261216145258.366982041@linuxfoundation.org>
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
index 536f8beb1fc07..98518b1bc3a73 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
@@ -3685,8 +3685,8 @@ int bnxt_re_poll_cq(struct ib_cq *ib_cq, int num_entries, struct ib_wc *wc)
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



