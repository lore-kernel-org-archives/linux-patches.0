Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911493;
	b=wsKIP7RWOJ2nVdIpuVSQr/T6Hf5Wfbi2SfoIs70YndaGyUGEa/icO5zvfpzKNgv1CADA
	 wdhaqQB6BrkRybsVMav0IemHTOF2fH8r0UTi4qikXIzFZILGWUEJHs33bXST/x36T6nfE
	 0zvRaBdjFRi7q+asPJ4xUoHM/4XBzol+xgoVFpO3A4ABWLZXHHjN3qmXD3Rhxnh6hQqX1
	 cHFSr3DoZPW8qks92JlyAvNGP0hM8wZ5Axbo7NZ8jPCIxKXqcmC9+EVxr6RXdMJmLxaO6
	 UqLMV7OeLQAwsUpiIiDQuj7E+i5uQ2BjyCxt1VWlPOl8da4vyy9bxHdM6YQsxcMb2xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911493;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CEuUMYDrSL3hQBViQT/wXq5APkBj1Sqgbi9UZiyq8d0=;
	b=Qp/ZOmVC7pKTJZWyrXrkFcF7FqzfoFIMsYyDEO67A7EUkhYxUvAzOisxnFdDXPqGoMio
	 cU44SiAcmj3Dj7116W6F/Y54jXxP4HGNg0dIOSuxjyX9CCUwzjOsTgRYkutHfmoRA9XCM
	 ADsCGIYBVy9dDJqQVJQWfrWaG/sHl/X/mkK7qh4EiHDgHlabWF0PEa8Tr0qmxhVHtI9pn
	 XUOI3ue9PHY/vNj6FpVgxsktKivE2ZNslf0JuE7tR07EwVuJYxq6PHoUf4f7u+17xvY1/
	 VCRtDc0grVmjtx0n0mkmg6vZJorlIoZhZclroQIb3ag63GFktl+VJT/6NgFNwvlBGRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="X8tm8s/W";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5F160A3815;
	Thu, 10 Dec 2026 14:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X8tm8s/W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 991021F01578;
	Thu, 10 Dec 2026 14:04:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911493;
	bh=CEuUMYDrSL3hQBViQT/wXq5APkBj1Sqgbi9UZiyq8d0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X8tm8s/WlE/GB78rm7RuebJzJ0cF+mECiUJyXDviHLIJx3LYgykqrrt9bE4rVLgmA
	 oOLA5NwseiI3NDx3RMBN3JLsw1ULJPdE/zod4riKUCbz0eOiuecwmrRn9sbsZ9a0UN
	 OxikqMZOsWam8fhbSpruohcxUPx1/1nZkxZIBRMw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Subject: [PATCH 7.3 484/509] usb: gadget: f_tcm: queue the BOT status requests with GFP_ATOMIC
Date: Thu, 10 Dec 2026 14:40:31 +0100
Message-ID: <20261210134036.195724763@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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


