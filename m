Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441810;
	b=2/xeFUDivzpVaQcPh1q33EkbB4M26K5ooBEAZNR4AMNp2ar6LyAOt/FH1Mk1ANGNZMxx
	 mq5wxAlSM4RXr28E5X6Mhr9uCZZMTBmpr1GiS4eocxVC4EFR1CvgCgL2C/QuXEQoPuJva
	 39vzUQatPtlEYdfBHj7m+bPvgYA4/4xSPTc7XZMIzCpY/PU6xW9huCerqmd9aRNiiK6NJ
	 AfdvCkFaf7DNGN1kFwmMFGC0mNmkCW0tGBWyVTOBzfHISTIoHn6he/5eAuZ2aVmzj2a3n
	 DtKVAnxCtYX69TD+roIHLn4BLaS/cRiTxH3Xeguwr3uRQnDRkyM/r0GBAyYgJ96/ftQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441810;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pnmHkPSDNE2onai17cw+vjOWWfwiqxD6uQJiYZDKQ5I=;
	b=tGwG5U3Cg8ntvNVHQBKW5R9/Oz1Cu/g7sgMhnOIJ8547poPXpbsPbQbSem9FKH0dM2E5
	 L8AYoFTSo6zAJTL0E0rZpkC2bFgSTK1AUWlAoezeVLQFxwzpNwX3B67iwWrTewgSxDNp7
	 6KE4GcPpdbOXJH/JFLaYJly72LxWZIksXE/hBP4vToC1PAZZyPAEn/Yg4/DalKgCVk8gS
	 HW3Ucgo0ZmV2D+DPlDOs0NcfMB30ozZ0EaBgLz5+9GG/luDYf9RcacfKDtWerDyynuOnw
	 6t8nA+C3QGf9yQ2tfmomn9visTyUKpHccETZMXpf9I4Zj08OjzMiNptH2DJhbBUPXdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JI+i9dqa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1516606A320;
	Wed, 16 Dec 2026 17:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JI+i9dqa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F21B1F01562;
	Wed, 16 Dec 2026 17:23:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441809;
	bh=pnmHkPSDNE2onai17cw+vjOWWfwiqxD6uQJiYZDKQ5I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JI+i9dqahMEc9NBQNebm3htbyE1gJIPe0jHw2y9v0WghO5NFoU5Nq0edEUQpX0xcf
	 bhhlBVO1WlyXSIbSM5itJ/0254dUIGiG0mCKPadYNFky8cz2wSeUo6qdnu6La3lXTc
	 INbOn4M/6gDs0ayA10okERZl/mcsKyci+TS+aKPw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	Fang Xieyan <fangxy@xiaopeng.com>
Subject: [PATCH 6.12 558/747] usb: gadget: r8a66597: fix NULL dereference for unmapped endpoints
Date: Wed, 16 Dec 2026 15:50:28 +0100
Message-ID: <20261216145320.802476043@linuxfoundation.org>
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

From: Fang Xieyan <fangxy@xiaopeng.com>

commit c303c716cac30f9358ac68f754483914778e80de upstream.

The epaddr2ep[] table is initialized with EP0 at probe time and
populated for other endpoints when the gadget driver successfully
enables them.  Entries for endpoint numbers that have never been
enabled remain NULL.  The table is indexed by endpoint number and the
lookup mask is USB_ENDPOINT_NUMBER_MASK, so the access itself stays in
bounds; what is missing is the check for the NULL entry.

get_status(), clear_feature() and set_feature() index this table using
the host-controlled wIndex and immediately dereference the result
without checking it.  A malicious host can send a standard
endpoint-recipient GET_STATUS, CLEAR_FEATURE or SET_FEATURE request for
an unmapped endpoint number, triggering a NULL pointer dereference and
crashing the kernel.

Check the looked-up endpoint before using it.  If the entry is NULL,
stall the control pipe (pipe_stall(r8a66597, 0)) and abort the request,
matching the existing handling of unsupported recipients.

Fixes: c41442474a26 ("usb: gadget: R8A66597 peripheral controller support.")
Cc: stable@kernel.org
Reviewed-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
Link: https://patch.msgid.link/20261111030206.64608-1-fangxy@xiaopeng.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/udc/r8a66597-udc.c |   12 ++++++++++++
 1 file changed, 12 insertions(+)

--- a/drivers/usb/gadget/udc/r8a66597-udc.c
+++ b/drivers/usb/gadget/udc/r8a66597-udc.c
@@ -1174,6 +1174,10 @@ __acquires(r8a66597->lock)
 		break;
 	case USB_RECIP_ENDPOINT:
 		ep = r8a66597->epaddr2ep[w_index & USB_ENDPOINT_NUMBER_MASK];
+		if (!ep) {
+			pipe_stall(r8a66597, 0);
+			return;		/* exit */
+		}
 		pid = control_reg_get_pid(r8a66597, ep->pipenum);
 		if (pid == PID_STALL)
 			status = 1 << USB_ENDPOINT_HALT;
@@ -1210,6 +1214,10 @@ static void clear_feature(struct r8a6659
 		u16 w_index = le16_to_cpu(ctrl->wIndex);
 
 		ep = r8a66597->epaddr2ep[w_index & USB_ENDPOINT_NUMBER_MASK];
+		if (!ep) {
+			pipe_stall(r8a66597, 0);
+			break;
+		}
 		if (!ep->wedge) {
 			pipe_stop(r8a66597, ep->pipenum);
 			control_reg_sqclr(r8a66597, ep->pipenum);
@@ -1270,6 +1278,10 @@ static void set_feature(struct r8a66597
 		u16 w_index = le16_to_cpu(ctrl->wIndex);
 
 		ep = r8a66597->epaddr2ep[w_index & USB_ENDPOINT_NUMBER_MASK];
+		if (!ep) {
+			pipe_stall(r8a66597, 0);
+			break;
+		}
 		pipe_stall(r8a66597, ep->pipenum);
 
 		control_end(r8a66597, 1);


