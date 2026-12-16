Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440827;
	b=DDJbMAcHEi5DnuYJcBb4dS0f4HNTlSyUxU+eI2X0Wo4+0CJBBkdid2fFDltI0Vhh2N1e
	 MirPQ1UDyFp3ydOnh/f7kxnWOysKBOVnDMrMfVVdrXsqG3VvNJTCr5pwUmPudd/RKCk56
	 XeQfqK0G+B8zK9suAWghaYyuYWvIs9gO5aYiS8R49xs/AbMQPjaKNEZZO4TOqoVY2hGff
	 ARuimHWAtv9zG+8f/qy2gNtOkUyRHCJcUD+zZCN4ddt0kcEqAP9UhQYUv4RKW1hEGTfg2
	 LkTnhj+hKve2m9kNsH30Yhf0JuSfM7mNpoJUNqB8g6pxnY9+33eZuMjUJk14St568SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440827;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X31trY2s9Alk6kA92rNVtvt2vDYJjSK2vaw3x3hmFts=;
	b=po7mI0i1f7GPJGfEiOBHt25ZRy7zcKg0YLQPzffgj1HBa0eJt/Hr3W43HOzhFl2kl7YJ
	 P6EMiKvpcaHkEfiVm2Nmgma+xrdfe8zfEOB62kEulmJDrhJjRO9RIuXQiPCDoRT5cSpij
	 586OtmxluRI5M/2/oot1p/rovUihrkJudSfMjfelcwDp+UQTmLAO1LRojMhA0/qwIkF68
	 8wpffNYM/uRRRKfRTa9wQ0alDbMRHLN5kwgjv3Fd5szdGUf/1ShpAuT+0CWQmOY6kW31f
	 VQeFj+qGFvRJWqlNyRz+lWyfF+mK5aYCrMc873LbDCx/w0xIKAgNOu0f//ybJMIy4qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=utOU9xlS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF0FD606A321;
	Wed, 16 Dec 2026 17:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=utOU9xlS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E9BF1F00936;
	Wed, 16 Dec 2026 17:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440827;
	bh=X31trY2s9Alk6kA92rNVtvt2vDYJjSK2vaw3x3hmFts=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=utOU9xlSsPXHm5O+VjkendBI9SyJzMotOlgDWhk7kInzzkKPAJ9nDFQhYwhVRby5R
	 ErTjb6lwO52+ffLSjYebHZSD9Q043l3KqVfm5almwDWGi15DyKGVFIbDxKkWQTFg0+
	 tQOAEe5gFOSAaq6I/XLnu30rqPq6asg/qHJ7L8/I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 207/747] RDMA/bnxt_re: Reset cqe pointer each poll_cq iteration
Date: Wed, 16 Dec 2026 15:44:37 +0100
Message-ID: <20261216145311.398226729@linuxfoundation.org>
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
index e9f47f96be1ea..3dbad5681084e 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
@@ -3749,8 +3749,8 @@ int bnxt_re_poll_cq(struct ib_cq *ib_cq, int num_entries, struct ib_wc *wc)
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



