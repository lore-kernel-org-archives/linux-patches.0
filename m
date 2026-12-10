Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913710;
	b=0Q0F1hkjV03Jn3+AnNAqnOPLCTuUqqggmf15kpRCuO1vu8SpCKnZzcSFrY48Idqbbbp8
	 uO37deql4qLXUOCxILgLJo1mUNM7maJ5mDp6ZZ76i17SpWx26k2m3tKrQQXsu3Ao28hgw
	 1AK6PlJ6LAVLIlaXU0nhr70KpRdDSQLYJeSo8ZA9AIl3mwWJ09pRE1of1XjBjW1j1WCbA
	 L4Fzleq1LcsjSDhYn2xT36MhzGF9XKaLamQp2d9EnZhLKb199LDFjjA14Diqg+MYT3KmE
	 eCIjdJr4zJL2VCIxJiI2Kes5EdXxAWGUBMhGVOryl/TRUVkkaBqYvck8rS1QTaer9OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913710;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h1qI5Jj5J0Lm6EUgk69jSrqHfGnQeK6hh84ya8sLRzI=;
	b=GnOX2KQDpdY88F+C7bw2q3ElS0dci9Edb3Z+duwoCSMwLqRj1i91FDsTDPv5AwaP5JBU
	 aec9zKhHE7cxqPswRZZ707bd7VBaN89hNDSJ813gcXoR+p1EEO5YFYvJsakiJdU1P2k2P
	 w4RrAZw7xHVqiINoD7/q94Y5EegDnhske8pQDN6T7PauIv3AgekDoA9qO/Ra3RGpQgpyJ
	 Ucn3s9r9JeZKXRUkMuu75V+DBpM/1CeyGCSxpEyx69i/EWImOvDkvYtBMXxkKjaWMHDkI
	 hVVdr0LB7yMXzQVXdgg040v4DWkUdSBd/aZyUJv8MeBiBw/w5pVNXRH2ZvESMgaWqNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FpIkkALg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA7B606A31A;
	Thu, 10 Dec 2026 14:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FpIkkALg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0091F0092B;
	Thu, 10 Dec 2026 14:41:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913710;
	bh=h1qI5Jj5J0Lm6EUgk69jSrqHfGnQeK6hh84ya8sLRzI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FpIkkALgiBDT9QqGSAhtkpMJ9KBOcBGJvwdHkmVV69FXtJ/ItZtB9mAmBiiMIuN55
	 6ulWWoJkHd4qNTvZvMKVsU60mjy1rtHSJZQL4EvGeVsnlJ5TaxXUO53Gn964husmBS
	 Ws1Vu4jQ5wH9pqVPHY/f+3BE84vaIhJlourPXnF4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Subject: [PATCH 6.18 566/588] usb: gadget: f_tcm: queue the BOT status requests with GFP_ATOMIC
Date: Thu, 10 Dec 2026 14:40:38 +0100
Message-ID: <20261210134046.239323756@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

commit 69b3b657087f9e85ac6c50c36561bf6165f15f1c upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_tcm.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -139,7 +139,7 @@ static void bot_send_bad_status(struct u
 		req->complete = bot_err_compl;
 		req->context = cmd;
 		req->buf = fu->cmd[0].buf;
-		usb_ep_queue(ep, req, GFP_KERNEL);
+		usb_ep_queue(ep, req, GFP_ATOMIC);
 	} else {
 		bot_enqueue_sense_code(fu, cmd);
 	}
@@ -167,7 +167,7 @@ static int bot_send_status(struct usbg_c
 		csw->Status = US_BULK_STAT_OK;
 		fu->bot_status.req->context = cmd;
 
-		ret = usb_ep_queue(fu->ep_in, fu->bot_status.req, GFP_KERNEL);
+		ret = usb_ep_queue(fu->ep_in, fu->bot_status.req, GFP_ATOMIC);
 		if (ret)
 			pr_err("%s(%d) ERR: %d\n", __func__, __LINE__, ret);
 	} else {


