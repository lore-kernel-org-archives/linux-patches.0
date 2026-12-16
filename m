Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442528;
	b=VGt7SQVrZsW9vYbIC/t8ZRH4QfdiMa1drf/la37NdZk6bpv0IjOCJrxZGZaqu+5GPEih
	 LPPYeQ4/vZdTOjaRUpFEdazHElK1NUpx1UF9NJ3hJOH9y0neLaQaTR0NAifp/OxFacpaw
	 LQmzpIqsdLaDRtM6oenHTfF5XDahxrTmK8quavVTlSwcybry2N2o3KhQzIKetF0gv9bJy
	 i0rzuVJlzjuwpOoFaRFgGkHwnlCwDxxaslMapfVzj7zqrVQWzH9lDs4wVPHF+J2DHybb3
	 l+L1nHLQhVfeEjonGG+fHlnOJ8aS9i+RF2AKUnwnYStfIyda9Xeqac2J5rqoWFGMebA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442528;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ILM8BhEt9MtakivVY0Rhi2NrDKX5C81dvXzwlxPHJUU=;
	b=kSwE9c1bPewKGC9BjaecYcntsIMdd0MN0Ye/oyZrl6LknsyxbOlLMXP46yr8Ub5Gsn8S
	 OgzRm5XPZ+ptrFw3C0dJAFHnzUsrOtwFGUUC1VVsIzMKoy6Mm3zFtR1PXu07dXlloHTHK
	 SM+vk759yS0EXuEuXSAR1z6MLwYsHOZeAqXhQEUYSJV9d8l2TxCbQjSIAgDqHwd/xz3CY
	 x3KDFaiy1niakh6gcrHNW6RwaXUUHrne6dV0WP425K95ruPk/qvJY2mAs3aLRgPUZSg3E
	 f+NtrmrZgFUIu/E787sGgWJ04yKTIXECRBfYhoNESGo1fkcIzI86T1MlpEAMmObzWHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EE4C6N+T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C408606A31D;
	Wed, 16 Dec 2026 17:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EE4C6N+T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B404B1F00936;
	Wed, 16 Dec 2026 17:35:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442528;
	bh=ILM8BhEt9MtakivVY0Rhi2NrDKX5C81dvXzwlxPHJUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EE4C6N+Tt43Y+8UqH/9opPafwnplX3XH9YbLsPzoEr9KayMz7PSgOFrGlBi0wQ+1Z
	 ghJIFhebXiqve7QII0I733XK9lDetrCkWkgxwQ/1PRwyZpsP00a1gFIOhd1KYxXJHQ
	 KIKIwfaIh9EksqJhZ1qr3rCg08YXUpsPhwh+5PRw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Yehyeong Lee <yhlee@isslab.korea.ac.kr>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 067/631] usb: gadget: f_tcm: queue the BOT status requests with GFP_ATOMIC
Date: Wed, 16 Dec 2026 15:44:03 +0100
Message-ID: <20261216145255.840622776@linuxfoundation.org>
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
index 190d0699a00b3..dec82ef1af06b 100644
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



