Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439256;
	b=I9kvuUVFwXxXmmBDRcX58NRKvMfyCyDEDucMBcdSVjd+eEcNW7AUa/cdEf+qzJ4KRPSs
	 RHsWs2eFJkZu/hi7l2NbiAVAvAY0OzPHR9R5HsMK2T0Stc9wu8ReJ8pM3+b+NJ4nWyZVt
	 wROx6I0U2SMBmP9PtlGD0bBHKpUEi3KVCUPgO7IE8jb5BWapCEOmi3+iGX/YU5TzxAAsU
	 PjLRDljKTXyjbRXwE+PuNIWUdLye0X7NZXYp9g+fEMpsGR+EsK3k1yiS00kS5R3u320vq
	 Q5YIbDtM7HUwVhae31pKnC7fPIoMOGivr/cyjGdTW8vK23nxM9zPDc/Qf1eXR1dz/cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439256;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LGDYSHPyEmzjc8FLd8H77UVOmTMeXr9VyLFWbAttGyE=;
	b=JhNXFLnl+5NDb3R9ClH9gqVHSSRNNvNJeAbqzrj5I4dc8U+k5lNTORVXY/s/CZGZo85P
	 49O4nPFGh/J2V3NhhqZPVbH14gUQmJndVL17pTTBruRnL8Bz5Coh3gIs0DA56avWpWvsE
	 FYlyRePVzT7inOl0zI1ZYdJPk6WeIQSuZsY4YG8oLNGRxQs0y3e780bKcKkCcfes5lxlb
	 BJvA+bAR7Wk0bRX/5wzRKw11iGUUqxT3ujKmf2/aBgBLD1jf8UfKLmLrgnYLoUyk6cmA4
	 g9IopTOwQBY08Q2sHJQwsqUyslBggYjet5veGDrfRrBx4JPxRSd9lWzoSyBF8uSmKlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DHLLsgix;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0D8606A321;
	Wed, 16 Dec 2026 16:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DHLLsgix
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 674281F00936;
	Wed, 16 Dec 2026 16:40:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439256;
	bh=LGDYSHPyEmzjc8FLd8H77UVOmTMeXr9VyLFWbAttGyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DHLLsgix3FIsVagdWojXgQ62jgcHTOrM86lgQhBNqAvuWkhBULFp1mG0kn76z9rXU
	 sJ4zd9GBLuqGqBo5lSllq5m8JJccTSSoOJnpYpyo+UVH7eGo7vHK+vPCCMeWL0spOp
	 Ay3PUGQPLNfG20OmofBF3pP6UbayTx96/Xh1hH9c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	Fang Xieyan <fangxy@xiaopeng.com>
Subject: [PATCH 6.18 631/986] usb: gadget: r8a66597: fix NULL dereference for unmapped endpoints
Date: Wed, 16 Dec 2026 15:48:10 +0100
Message-ID: <20261216145344.028012265@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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


