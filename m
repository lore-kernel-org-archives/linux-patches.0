Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444558;
	b=h0+n0hnv2OieC3C7u7r7M6oZvcGWK11vJdWVq6iUoQnpj2sUcIA3GEwWvqQaErmGgN6i
	 SxQC0pL60C61TLaT6ABgCOsgytimpeYMf7kVFm8lsfIW343jIKML7WYCZl6SN8Q/A7Uyr
	 u8LdA4c0/jGrLlVtHM6wAuN4K9pyQvhMgbKpfAcaipJgrXONBrGCTFmxsB409h8NMgluH
	 56kQh1waoCCGnm4dVMNA1GnocQZHT1UFheQToManEghWr8cpNpaVn8o3oVa61tg5/s9dA
	 ZlkW1Uy5O8OefnR5OgzEF2l1nQOjUCuNvHs6yogaIOvd3n0gvlFSdAdwZFv6M4o2C8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444558;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8QzrgGzxq4E2u5Ny2Ux3xOyGXTfIW6Y7YrghtegSEFM=;
	b=5PU0hTUAuZ6a8Osudb2bTu2lV1hmQy6ioaZXmBzXcWhMtP3A+h+BVrAV+ZMTE1IUzDPC
	 p/ZbMmndOMiZHNJ7DEC708qwBcwvIL9LVj7DMrpJvzpxirhkTgsRWpgph73ExksxJFTyi
	 B4eVlGOSjplTS/Qkr7hOvwhMA1a6bMh7b00U8IrqJ+YTXTuw1IeiWFnWiZKfx8kxD/Lg8
	 NDUMXmUDlWPPXD6olSFwI7lxL7izLqUBHVOi3tpEsjnt3X12y82vRAKmyrgHAK8L15O/w
	 3TJhDYvVpaCymLB4lCZQu/1AT4xn1rDXMl0Zg+b/p9nsOnR76bdM2FswB7xMyyS5pGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Eqoz8MYR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD77606A68E;
	Wed, 16 Dec 2026 18:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Eqoz8MYR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B3C91F00936;
	Wed, 16 Dec 2026 18:09:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444558;
	bh=8QzrgGzxq4E2u5Ny2Ux3xOyGXTfIW6Y7YrghtegSEFM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Eqoz8MYRtAQcnyW5tt5azYeIn9WRbQd4rEZB9FaY4QqJOArJX9vKgGj+IfbOTIR/u
	 GR2+VaTeIr5jscpI4VmCMpnTfc3qZrNLgyyKSZ6SxTHMsWLtGUNOo2ZmD4zAnKHjl/
	 thhAe13FaZUmpy4Fd9OtlC/F3yh1AqXwCFEh2vTM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 150/540] RDMA/bnxt_re: Do not treat CQ error notification as a command completion
Date: Wed, 16 Dec 2026 15:46:47 +0100
Message-ID: <20261216145250.329552125@linuxfoundation.org>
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
index 69eb6408ce86d..fec05e6b97455 100644
--- a/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c
+++ b/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c
@@ -302,6 +302,7 @@ static int bnxt_qplib_process_qp_event(struct bnxt_qplib_rcfw *rcfw,
 				       struct creq_qp_event *qp_event,
 				       u32 *num_wait)
 {
+	struct creq_cq_error_notification *cq_err_event;
 	struct creq_qp_error_notification *err_event;
 	struct bnxt_qplib_hwq *hwq = &rcfw->cmdq.hwq;
 	struct bnxt_qplib_crsqe *crsqe;
@@ -317,6 +318,13 @@ static int bnxt_qplib_process_qp_event(struct bnxt_qplib_rcfw *rcfw,
 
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



