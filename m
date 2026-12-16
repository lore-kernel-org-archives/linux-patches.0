Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433395;
	b=u5mGdqdEFBFL3qEQbWXpOACs5m2Rnwql8poy9aMhrNEILOtj7P96jiUqLPjNJkgE8jLP
	 k7b5X4XJ4SPrlY9zkxOc1JruiJM6M6iDWQJDd8NjFDWSgIrUnQLN8/uvl5dK8uhcb8J1y
	 mFxVr8+jhaNA0pjzL38qy5+/Kw5aaJR46RMxhBxRDxo5cYhMc0YgO4G2Yjm8GmGAMU+/z
	 n4OFmBkWxi3EuJLi0V3cysNJiTUx+3r81+InD8dcv/wmmbecwor0Zk3GGccl5g5fJAmuZ
	 ygNiwCmCBoUCuzMkYCVYOv0kMvKqQYfUvx76ztaZeybBIC4sk28uzoC7oKZDs4BncHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433395;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LhIBVgDvQl4fxHms1ScSbI8sNnuBm/phImEf6B2bi1M=;
	b=g0UtRGHsSS+taYMio1jTFVuOU0pzRm0r7dTkXZH/a8eSD4ZJipKy8ioIZF5/6b9VuRX6
	 X5+W28uZ9xbjgYQvS5WXmncGQMIyUsgTG+DJJU5+xokFh77RgnqYBB4FK1W40BDjiyhRK
	 8rzHLfTgNCN2CG42mKflLHLMDpOfSlLAVd2wlrknGhpgtnKTBtHeLSLi7rnKHBvdEbEh4
	 7Jb384PfMJOus3eExh8XldUdGPnjl38ycubbCyRqLKfQ84t8rTb+xFSUen9i43OKQ4T3Z
	 /ArJf+vOi2O9uLFfYDgbDjCc9oQUu59ApQFNJatwbR95y+TjobOiNSz7wkEcShSuRYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T2jny7iC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F3B606A31D;
	Wed, 16 Dec 2026 15:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T2jny7iC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C4731F00936;
	Wed, 16 Dec 2026 15:03:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433395;
	bh=LhIBVgDvQl4fxHms1ScSbI8sNnuBm/phImEf6B2bi1M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T2jny7iCxClMWvJk9/C/Q16snYrskWI4WJ/RGKNck7ZPr7Wy25WjFexxGP6ukgxi0
	 lbja59sisFIKC02Sw/mmFVhdkFK6NAg58VYfXPGqTxOfsmcjKfBPyCqit+y+opA2sF
	 zqXXCOAxFRZJ1Pset0u0pFdUzd1bZ1Ji2dQjKMqo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Saravanan Vajravel <saravanan.vajravel@broadcom.com>,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0188/1124] RDMA/bnxt_re: Drop RCFW completions for cookies with no outstanding command
Date: Wed, 16 Dec 2026 15:38:49 +0100
Message-ID: <20261216145347.256688943@linuxfoundation.org>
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

From: Saravanan Vajravel <saravanan.vajravel@broadcom.com>

[ Upstream commit fbe33b99673d25cdddb6a019b0b237a3bc39054e ]

A duplicate CREQ completion for an idle cookie slot is processed as a
command response. It can decrement timeout_send a second time and, for
CREATE_AH, send a spurious DESTROY_AH. Log and drop such completions.

Fixes: 691eb7c6110f ("RDMA/bnxt_re: handle command completions after driver detect a timedout")
Signed-off-by: Saravanan Vajravel <saravanan.vajravel@broadcom.com>
Signed-off-by: Selvin Xavier <selvin.xavier@broadcom.com>
Link: https://patch.msgid.link/20261028113404.33289-5-selvin.xavier@broadcom.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/hw/bnxt_re/qplib_rcfw.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c b/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c
index da6c7779ff873..7278e85a8a409 100644
--- a/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c
+++ b/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c
@@ -718,6 +718,14 @@ static int bnxt_qplib_process_qp_event(struct bnxt_qplib_rcfw *rcfw,
 			return rc;
 		}
 
+		if (!crsqe->is_in_used) {
+			dev_warn_ratelimited(&pdev->dev,
+					     "event %#x for cookie %#x with no outstanding command\n",
+					     qp_event->event, cookie);
+			spin_unlock(&hwq->lock);
+			return rc;
+		}
+
 		if (crsqe->is_internal_cmd && !qp_event->status)
 			atomic_dec(&rcfw->timeout_send);
 
-- 
2.53.0



