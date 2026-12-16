Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443699;
	b=kxgLpGWbJw8SsfhuuSpCh7jsXyud7KLm2JwmCAH7tvqbM17LyXQCcG05/9gaVdc2Xbjh
	 hpIJVFYqa/Sm+2FnZitMHSQj1moSjvW3aTjvNUtiHCAdMsZbaO5SM8nBA1lVvDy3yNlO8
	 QnvVx0UTmUT+qhmSaA3qcCVAO85rltHrkKv+fKMwy+aFvnNaD61ImT+ctpHxzZARgM54A
	 aIPJu/qWHQ3gqKvEJEsZGGgacGoMTs7d8z8P+l2BcDtBJboBeDSRGvNlcE0+3P5VVWNOK
	 89733o34bMR1igSkiQ9C7clfbBX3uC5AJ7Pk6JKJCS5qfz6CXfcZf8KDqR/p27cNMdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443699;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2bOcFpfhsw8R3HzHrZMS00vdcesvnsWBu+Qjz8V6W+8=;
	b=GlC5OjcpCQRAVcocWZoTdxBsp8i6UGxI9erGsmuFd3Pv1Of2Dd8VULmj3FQ3qLhl7k+R
	 96xKvdipGKJxXDwKF8TgHaxxJXs+cFtLdNrNvu55K3qCSjMec1lOP4DWtQ/vM8/UdR7Lt
	 9MtnfOL9714uwJ5qgdsL9VZBafANW97eShsk7I2xVeV0d732deqQDCMM0jVi+QWhpVnMn
	 CDA+Qig+1aLmx6mpk6yaZc/cNeT/UQ32dTUD19aWvRpBig4GGVMk/sN+sabis6p24MvDQ
	 KHhbxRWFc/NsEGF3NTz6OeFJOhz16J/MMsCjuamHvejaMx96odlXM5Qmzc9CLKBo+Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oKCC6hPM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493DE606A322;
	Wed, 16 Dec 2026 17:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oKCC6hPM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E53A1F00936;
	Wed, 16 Dec 2026 17:54:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443699;
	bh=2bOcFpfhsw8R3HzHrZMS00vdcesvnsWBu+Qjz8V6W+8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oKCC6hPMNEgxgcCuZiNc1fnKRc7K2yT2fXHCcYOM83kkJSfS9C4HJ7mPJmgG7POSc
	 ITa4jwqNWZR+qSen9pEcjKAShLYk+IxoVcVIjRg51DORwCWtSxQ0VeVFQHWU/0HOj7
	 EVWLcF9pzL3xhVFRY6bA1rBFNBzrQoVt/HFTee3A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	Fang Xieyan <fangxy@xiaopeng.com>
Subject: [PATCH 6.6 478/631] usb: gadget: r8a66597: fix NULL dereference for unmapped endpoints
Date: Wed, 16 Dec 2026 15:50:54 +0100
Message-ID: <20261216145306.777224615@linuxfoundation.org>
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


