Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442796;
	b=qrBJuZdxH8FoF0zfWA8/eqqNJAQiIa2I4/pOCl3uI2AcGepdmVUmWcCmxohYSm3dwx7G
	 GAmiOL5HteBOlmInNPcC7TgiKsr4iZlZQfPYpWwaN08OTMXJhsyhsCHhUY9SGv3W86YWb
	 UcZrbtHwsXfCeoZpJyDqdyuDRcGtFH0kbYjhdEH2nDVRp9Zqu3sLvdDCt0OCpc6RqMju7
	 BDJK+8BE4Rw4eIAbgbNqs3vpIEae0DB+g+2uBce00MerzOrYijOi61So7zqMkI/YBR9Fr
	 JLo3RyfqktfJlIRsuRZmWMD9TPxq356SNnZKUlYjW98PJLBp90h7ul01QvRCJDzS0qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442796;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u7nLzSg3M4ibhVCvtfSseB5qpnD/vBbJByI2IqALuP4=;
	b=gqu5WN+hyT4efoqKEaF5vTq4x7EReipXWx+ob9yGfw1DH8M/Myv5HVGM/4jmmbrsy4jS
	 dJsB1s+3EiwZ8bD5j9Ckqp5SZcNWPKLBVjtfFCvidYp+KLCvFeIIeTA5KXNwL5w/HhBbB
	 qOMuGUt/P57op6/csZWShJr6+Qjv16pPUvPQ2KTwIMCaTkEPU6psk3UTVi96uOLzzTTm4
	 GO44hKGtLXg/rxE+5ABk3D+YCQxRXeBwedixew+Hh8LgvWh9ESckeCdzehamp8M9l6HqT
	 pqOaul91FSL7okU3szoQPXyCjPM3EUCCuaNy1aKTmqH48oa3d6uQ/42Ve7Lq8ofsMUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TDiu2hq0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41938606A31D;
	Wed, 16 Dec 2026 17:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TDiu2hq0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96C121F00936;
	Wed, 16 Dec 2026 17:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442796;
	bh=u7nLzSg3M4ibhVCvtfSseB5qpnD/vBbJByI2IqALuP4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TDiu2hq0JlHEO+9Hd3nsts6JhdK4y9EjmMDozuwCLlF24W42xqi5815XAa8xqIMRW
	 rATZ/5Hy7qTP5aQ1d6C3vuFrUy4pWz0eYP/ZIPZVSQjki12GLQxrAPGC2HksKJ5gup
	 QjKmzMdgvPdkv25sq32hlaVe3bdjbw8SOwgp4LiQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 157/631] RDMA/bnxt_re: Do not treat CQ error notification as a command completion
Date: Wed, 16 Dec 2026 15:45:33 +0100
Message-ID: <20261216145258.313048005@linuxfoundation.org>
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
index 27405c15036d2..5a07b6ab4b5f9 100644
--- a/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c
+++ b/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c
@@ -645,6 +645,7 @@ static int bnxt_qplib_process_qp_event(struct bnxt_qplib_rcfw *rcfw,
 				       struct creq_qp_event *qp_event,
 				       u32 *num_wait)
 {
+	struct creq_cq_error_notification *cq_err_event;
 	struct creq_qp_error_notification *err_event;
 	struct bnxt_qplib_hwq *hwq = &rcfw->cmdq.hwq;
 	struct bnxt_qplib_crsqe *crsqe;
@@ -658,6 +659,13 @@ static int bnxt_qplib_process_qp_event(struct bnxt_qplib_rcfw *rcfw,
 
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



