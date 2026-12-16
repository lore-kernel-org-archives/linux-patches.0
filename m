Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433392;
	b=BE25QO1XdAXJcH+zfJSajL1cAHnIMY9oE9if6nDjTEdZfEG0R1L44ige0wO3R22uuatx
	 LMAJnv3wjnTCeJ+iPn+oXOjIBoXvTera+2v23WYpEThSJiSSxidZMKkt5SvZu7yj1Pl+8
	 ubGmUlxSwJdLQFUsjYWEqbPsbLsj3rAoilex30jVCEaUBvjMeRLPTKhMePNcQh+L8YFL5
	 +Wlex7AhPvrJSxP5WQC97o37iVVIyUG/C6LCaE17k7uWBGEBHv7fwVwt2d+D+XiYLo3DY
	 HYPwayGgvGuBvSFqRtLgee/JQMFS/wmpzsZtTg9UnkFSYmhEek93mfguk4EjGVV5bMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433392;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EBG0rBkyxYGEaMS3B7bDFoRx1HIcTa4BT/3JGGgOL3g=;
	b=UNZNqXzCW078DocxCC5y7zBEYQFQU8O+DpemVTMp/sxn/6RjJg0iOUUkkjwNJLprs/Hg
	 AhHPJoR7sJidZwtTlCVBraJmbED7SG3xAavj53dKawJSbqwks62pKHPAyN3mLDeMRlk3K
	 W5i5jRiDL4nkodkeGq6yvFyihAZYgmwyjS54PTvDbRPEyxfpXxDPjlONYuTpy4F47hUlk
	 uezERRV96akC6hPGocxmqOWW8UkjiXDS3wHz/g+4khM01QlLz+cZoIqmobbQFvBDnVLP/
	 4QeXgzbvTJZMRuDtGPd5HuBDUasATDS6qzM/deLXMk6M0pMYMdnC2Y9Y+16Lot4279w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ilJxuhCb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D820A606A31D;
	Wed, 16 Dec 2026 15:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ilJxuhCb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 379CA1F00936;
	Wed, 16 Dec 2026 15:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433392;
	bh=EBG0rBkyxYGEaMS3B7bDFoRx1HIcTa4BT/3JGGgOL3g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ilJxuhCbQSvdaTLzOl9Ou+N9vPvu+CqMT7taxJKokbstQddN509qed5CVimj5Or5G
	 cJ4azWiIX8Wdyq6DYEVA4iUSx6iIxxvuqO7B2X6iQWYh4zsypb5V/NCiIU/WxhcEiY
	 yGddjaSVqzOC5nqqjA4p7GCfW99+EtnKoh1Vx8MY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0187/1124] RDMA/bnxt_re: Do not treat CQ error notification as a command completion
Date: Wed, 16 Dec 2026 15:38:48 +0100
Message-ID: <20261216145347.233464488@linuxfoundation.org>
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
index 1676262468004..da6c7779ff873 100644
--- a/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c
+++ b/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c
@@ -647,6 +647,7 @@ static int bnxt_qplib_process_qp_event(struct bnxt_qplib_rcfw *rcfw,
 				       struct creq_qp_event *qp_event,
 				       u32 *num_wait)
 {
+	struct creq_cq_error_notification *cq_err_event;
 	struct creq_qp_error_notification *err_event;
 	struct bnxt_qplib_hwq *hwq = &rcfw->cmdq.hwq;
 	struct bnxt_qplib_crsqe *crsqe;
@@ -661,6 +662,13 @@ static int bnxt_qplib_process_qp_event(struct bnxt_qplib_rcfw *rcfw,
 	pdev = rcfw->pdev;
 	print_hex_dump_bytes("event: ", DUMP_PREFIX_OFFSET, qp_event, sizeof(*qp_event));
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



