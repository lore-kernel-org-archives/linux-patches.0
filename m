Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444332;
	b=dwnefSXaFHozGvfWXt6//3bQ27eZ7w0SZdAU57nl7Ixkl4BhVtzGqOIRIDnU5KcZcgF1
	 rHZ3j3U5tPvwq0dSF3EPnahV+3oGZyJB7moqmZKKi3R8yQq97HU0XcRJeglbrr6n0eAhX
	 UsXxDLVem3hIx19P/siT+ooquok7V9U37W+Vm64/oHRQyMamfYZMWH736zwzeTFssCDPA
	 PQ8MTDU6l/tMaUS+dGY4irk9Hl9t89VOBPYGulus0Agk/2H3UizA7MjJKzmeP4IfG8+5h
	 XLt3JB7f/NHNhId7jFOckkYEg1jgFEceCBbhlY2zuBAngPrxMJcWLQaFLUze5oDv6wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444332;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BdT6W/AwKSnA6pvmHSTkk0j/pMVLEwKVPkfZtkisHpM=;
	b=hrxk0mE9mN1d5EdhPVm0SEm/UVyXO11sPDNJa0XD5EsqYFDRa23RM2LXyU4m+wXS3AVu
	 Zx3AN2h4Q2wpOzvM0dmFzxUmFDfyy/AFSBglyTBVOifgpjXsWe15ctwLTwdUgHEnZNFZs
	 kB3pHg2wubW+mHqwikCbrC73WYQsjDvJw2FtgRInaJD295C9JSj6ti5iO6m2FmEARArFb
	 cehGoHTd4fMGK35IMwFanM/Wd+/sTMz3HvgTIY/SH56SS0SDNi/Vp8CBV6BJgjh+Sl8KI
	 mmSvm2TCOdMyAE4zOyWvupGexByokaDrBcAkjrjHoyf3tm93eAhpl4EwsZ50DCLU6/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z+b7tada;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F00CD606A338;
	Wed, 16 Dec 2026 18:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z+b7tada
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 510FF1F00936;
	Wed, 16 Dec 2026 18:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444331;
	bh=BdT6W/AwKSnA6pvmHSTkk0j/pMVLEwKVPkfZtkisHpM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z+b7tadaoUabaUF87eeN0/gdak5aZ13DMGlC1Si6U04ogcCVgvVhg3bN0KSQE9gNT
	 LoCErPdU/5H+shAIzf4CoUg+CwbUzMBMFaC1+li9PVPR8cpNrxboAjU5MasBZuD9ny
	 8CP8SA3QIdXTz37RSMy80ol22Wl7HXrvaJJx2UWI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Yehyeong Lee <yhlee@isslab.korea.ac.kr>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 074/540] usb: gadget: f_tcm: queue the BOT status requests with GFP_ATOMIC
Date: Wed, 16 Dec 2026 15:45:31 +0100
Message-ID: <20261216145248.157695447@linuxfoundation.org>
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
index c4520064877be..1e70582bed5a7 100644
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



