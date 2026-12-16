Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433398;
	b=sBjSZtu8YGwgVNLa2g7b61qzUnbjMiEWBJvTJnScSbiuhIGP/WcYIiUs/M3s4/zo4Bt5
	 eplR9THB24iyAoeFq9I2ankU9svOmjt2G7yWcKZKHLsAQjNp7Rn/82zPJzvGIMWqC8Jko
	 glF3cXNP46Xj27nYRnbqVj6ZJljU0/3fIPWH0ZbQGyTZqJ04qwmz35UBE/ptlzcrJqE1g
	 hpToPkkmXvmVaMEK9Jtz7jJSDLHMzm9PyI0XOw7q7e6AFbDb0M0/uzTe+yKJW5l2q4w2N
	 9xc22nYfRidnxQFxxusCvcGSM/X8EYCEHvYDYXxPcwfPLuopsWGqRzDYDMNgjZwsD2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433398;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yWo7MF8iBr3C+iaN/g5T5ZrDFtZHKFP2Rcr2DfxaAPI=;
	b=cISjTWQL2VjEFKsfHHQluH1cbkhVxHUvOvB8y77M/JoAnFr2TnPzo4wlZoZWP+xhDycn
	 LmTrYas/30WyhKJVy7zvmvPZdqvKIaFR93nFn/aabBjEaDAOeOMn6/hpjSNI2Hkq2X51d
	 IuMdcGo4ERjX7AmFqQVJEZryjdYq0o3cSMUzD6BTqg7w3crEHxuB8fo8kt95rLMla4Y9X
	 jVQ0crwO/mQYTTk+rR/gikiQTiR6vP1p7NtZBkDHz42le33d6xjohfWnhno1ciSmfC2Ia
	 n3a1G50EgNhawQV452ml2K8frzupWeatrzFy0eKT0fpQqvSgePAF0Ikf4nsKrUirM5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GPUxoaKu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B70606A31D;
	Wed, 16 Dec 2026 15:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GPUxoaKu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E92D51F01562;
	Wed, 16 Dec 2026 15:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433398;
	bh=yWo7MF8iBr3C+iaN/g5T5ZrDFtZHKFP2Rcr2DfxaAPI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GPUxoaKuWiN6LkqMac+/NE7IEih+liJljHoXGy6HoRouZ/oPyd/Ty3wkAU/wvPsBX
	 7HHNFuj5nL/Nr8ps2xF7dYwFPu427R8B7TrU7XP9hpOGfuuP3yWrkUguapZ2Rzypbp
	 3wjwyWjMGANFOkzkAR6UGtpCHmQnQ3fpNFtIEYLM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0189/1124] RDMA/bnxt_re: Reset cqe pointer each poll_cq iteration
Date: Wed, 16 Dec 2026 15:38:50 +0100
Message-ID: <20261216145347.279286229@linuxfoundation.org>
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
index 22583d2d361d8..3dbdea5f246a4 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
@@ -4327,8 +4327,8 @@ int bnxt_re_poll_cq(struct ib_cq *ib_cq, int num_entries, struct ib_wc *wc)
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



