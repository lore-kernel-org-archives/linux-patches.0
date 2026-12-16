Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440822;
	b=V7KnaZUro2ZZKyHqJpe04bhZHwRKb2CCdP7aLSJgAHA4xrKwuHfl0sZby32oBHMpsMQJ
	 P3Jl8J2yvyG7Ad77WSPAETkgtlHD/X3IIqq6K6vRJvxdZtes7XMxT6JCS4zYY7P/sC8I3
	 UoMV2ivw7yCYokv1837xbXONg4jGS51Thfr+wdNvRoaadVwg3Yy0MHZjG0femf1/vWlHX
	 BDiA2/FPo4+jzgOiFvQvx3k1vgVgH6i1R6b/HACL+yepA0y4cjM4+aGICoM+k/B/Q5nwj
	 q70V9PcCwLIteZRG2RfuUOC5y4ZxqxRU6GaixW7Pp4F7xVkxqeP43bDT99fnxMjF9Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440822;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5IwM5sMFwZ9Cl5Z5HrKW92M8AJ9wdl121i2AbmDbJEc=;
	b=1EjVuaD7R+LJ6xHRliyN46/RWwNaaBDxLLolx0VgFLGDxKFMmQuT0GoRulcjyffEY6YE
	 xjn5eK50kYfOqRBMOxgSLGaJe3KQPQAXAzI4wpxzFALyTptZiAcFfBYOwJ0nd+fUA/vNx
	 KihI3weMtHgpR8ehEkUPOGDXUGQ7ZajL9Knht3BrvuiLzY4v3l6kvfDnpv08wm1+HmzVU
	 2/iKd/27+lk+8roFvvyaQKfozri8IgtamHgUCTsuS/I6pB7c2NpBdKNA6QuiCGhBqyzUr
	 9LdbUNRFmzx1rjjuCUnvzxT+vjFdTVUg9fFy6LBk4bub+4jCJbP1JMeiY4tVSPBe5NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1FghA5ak;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F9A8606A333;
	Wed, 16 Dec 2026 17:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1FghA5ak
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 925771F00936;
	Wed, 16 Dec 2026 17:07:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440822;
	bh=5IwM5sMFwZ9Cl5Z5HrKW92M8AJ9wdl121i2AbmDbJEc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1FghA5akj2R9DdmMz3n5nfbERIPZbAHmLVlNwLj147Pt9H7cEfOfRdJV5JB1qFY6d
	 mS9K7x9Tfv9KPckhinmw1Ie45CtPXD8tIdLiuFCfKButpqVWhIQAi63de31oEgcTHP
	 +VYfqhZcGDBiROixl7AtRYqnz3JC2TQwKtlUWvag=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 205/747] RDMA/bnxt_re: Do not treat CQ error notification as a command completion
Date: Wed, 16 Dec 2026 15:44:35 +0100
Message-ID: <20261216145311.344596333@linuxfoundation.org>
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

[ Upstream commit 02df984377d14381cdddb3d94bfc263486590d5b ]

creq_cq_error_notification has the same type as creq_qp_event, and its
cq_err_reason (1-6) sits where creq_qp_event carries the cookie. With
no case for the event in bnxt_qplib_process_qp_event(), it is handled
as a completion for cookie 1-6 and can corrupt an outstanding command.

Handle the event explicitly and do not touch crsqe_tbl. The event is
intentionally not reported to the stack for now; that will be handled
in a later series.

Fixes: 1ac5a4047975 ("RDMA/bnxt_re: Add bnxt_re RoCE driver")
Signed-off-by: Selvin Xavier <selvin.xavier@broadcom.com>
Link: https://patch.msgid.link/20261028113404.33289-4-selvin.xavier@broadcom.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/hw/bnxt_re/qplib_rcfw.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c b/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c
index 624429df5e87b..ed999c1fc8fbb 100644
--- a/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c
+++ b/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c
@@ -646,6 +646,7 @@ static int bnxt_qplib_process_qp_event(struct bnxt_qplib_rcfw *rcfw,
 				       struct creq_qp_event *qp_event,
 				       u32 *num_wait)
 {
+	struct creq_cq_error_notification *cq_err_event;
 	struct creq_qp_error_notification *err_event;
 	struct bnxt_qplib_hwq *hwq = &rcfw->cmdq.hwq;
 	struct bnxt_qplib_crsqe *crsqe;
@@ -659,6 +660,13 @@ static int bnxt_qplib_process_qp_event(struct bnxt_qplib_rcfw *rcfw,
 
 	pdev = rcfw->pdev;
 	switch (qp_event->event) {
+	case CREQ_QP_EVENT_EVENT_CQ_ERROR_NOTIFICATION:
+		cq_err_event = (struct creq_cq_error_notification *)qp_event;
+		dev_dbg(&pdev->dev,
+			"Received CQ error notification cqid 0x%x, reason 0x%x\n",
+			le32_to_cpu(cq_err_event->xid),
+			cq_err_event->cq_err_reason);
+		break;
 	case CREQ_QP_EVENT_EVENT_QP_ERROR_NOTIFICATION:
 		err_event = (struct creq_qp_error_notification *)qp_event;
 		qp_id = le32_to_cpu(err_event->xid);
-- 
2.53.0



