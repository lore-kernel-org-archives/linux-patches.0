Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440455;
	b=xx4OiXwJQlKfiZtuyJCSsWC9r9i4ecP0shHkoQP9iev4PO3SbnW43o+uE6HzXR4S3Bdr
	 I+XlZDqZrgC3UUaDhaa5droaS8KAbnd3atGPmVExylURB1I7A2t137eLOsZYTNHiDnb9v
	 gvBEiQutj45/+spTObYACgVBKVJd85Bi8w8peTiijRxKJCX1niarQEcLx8AnQdKr6O2aF
	 6WQigCwuHMrqf/+BhyrjHa4u17NjXzKDB5e/i4sDpPzOQXRrEO9NukmHISl50ptlC+K/x
	 hvIqDydNm5eCRBGVvVAZT1vgqk3F8/ncz73XjNvao/JkcgfSfYIh/VQZrf3az1UR66Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440455;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vJCzEb8d5xe1/NDBob4lQ+OCHgAEVck0kHVEB3SeSiM=;
	b=AN8DJRqK72ItbCCz0L9qL9+lYkuwpZUi26pqx1lRk1eNzHm5x/2ObYu5GfwVaTcj3nro
	 7szWNBwK6cvHNndWLEJyWHLZJKoiT/lcmnrQSMqgjPiU9dkxFwUrUQwxqhDdiKl+1SgoX
	 kvHYy02uOfzP8P2MlJ+JPvywWfxJ+vxgkQ5N0Bp9fRWtt4CNB72NFu3xGrfQljzbUzebM
	 jCgyH3cfJSlQ9fyoe+RlAmYS/FeiI0gd4gkJ08aPburVwzVaHuea/fRLJLjqZu8w9XIux
	 iOtKLV1uTVEG8deYuQANA542vpI7Sl/YVYsF4DmRiCRrYHCZd5/sQKBLmy1F1cIcxEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EhWx6Nx8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DFD606A320;
	Wed, 16 Dec 2026 17:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EhWx6Nx8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8EC61F00936;
	Wed, 16 Dec 2026 17:00:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440454;
	bh=vJCzEb8d5xe1/NDBob4lQ+OCHgAEVck0kHVEB3SeSiM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EhWx6Nx8QQ092iWokc9PROlLrXgr7eprgCY8MzokeV6+bV0VIIl7vx8+937tqYtPv
	 ENmTM+of/wDD0RX8gs2RGHwh8xFMHTYPXWtq4G1AWAeOAUpfqxaGmYwb6dSkwukXTp
	 DfCI0GYRpt0Bvw8Rzaoe7ojuALEw1GrSHoaAQGGU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Yehyeong Lee <yhlee@isslab.korea.ac.kr>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 074/747] usb: gadget: f_tcm: queue the BOT status requests with GFP_ATOMIC
Date: Wed, 16 Dec 2026 15:42:24 +0100
Message-ID: <20261216145307.672306763@linuxfoundation.org>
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

From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

[ Upstream commit 69b3b657087f9e85ac6c50c36561bf6165f15f1c ]

bot_send_bad_status() and bot_send_status() run from endpoint completion
callbacks - bot_send_bad_status() via usbg_data_write_cmpl()'s cleanup
path, and both of them via bot_read_compl() after a BOT read.  Those
callbacks are called with interrupts disabled and must not sleep, but both
functions queue the status or drain request with GFP_KERNEL, which can.

Queue with GFP_ATOMIC, like the other usb_ep_queue() calls reached from the
same callbacks (bot_enqueue_sense_code() and bot_err_compl()).

Fixes: c52661d60f63 ("usb-gadget: Initial merge of target module for UASP + BOT")
Cc: stable <stable@kernel.org>
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Link: https://patch.msgid.link/20261118124005.2428068-2-yhlee@isslab.korea.ac.kr
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/gadget/function/f_tcm.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index 3ab985a29f843..33e8b9f015e8e 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -137,7 +137,7 @@ static void bot_send_bad_status(struct usbg_cmd *cmd)
 		req->complete = bot_err_compl;
 		req->context = cmd;
 		req->buf = fu->cmd.buf;
-		usb_ep_queue(ep, req, GFP_KERNEL);
+		usb_ep_queue(ep, req, GFP_ATOMIC);
 	} else {
 		bot_enqueue_sense_code(fu, cmd);
 	}
@@ -165,7 +165,7 @@ static int bot_send_status(struct usbg_cmd *cmd, bool moved_data)
 		csw->Status = US_BULK_STAT_OK;
 		fu->bot_status.req->context = cmd;
 
-		ret = usb_ep_queue(fu->ep_in, fu->bot_status.req, GFP_KERNEL);
+		ret = usb_ep_queue(fu->ep_in, fu->bot_status.req, GFP_ATOMIC);
 		if (ret)
 			pr_err("%s(%d) ERR: %d\n", __func__, __LINE__, ret);
 	} else {
-- 
2.53.0



