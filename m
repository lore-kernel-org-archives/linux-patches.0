Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435670;
	b=eZOjI/JTt0Sz9jpRGPhHu2lecp2Fwt5PaMcDJcW1Kbu8PA65r8o//bawMTWsAZLgyEzW
	 +oBvDz+YIxw+tZYlaqw2I/TQnxd8iMG6a6hJT/4hNOM6iw5/GyfKuX/B7yapf20WxkErP
	 xxAG5r+pWE6+aqwBGuwsY5CVeMhL0nPqXLs76mUc40vbBjeWuTGEEZAwmtFdPYec6duY3
	 ndE6Siz5dE5Y2gWbx3/xuBCr/bPCH9UEjLEqQ3SKlPmkmBopm+gbFZbGEjNLRaAMPy2g0
	 XrL3Xh9uQLnAYZgwameuq1Qmkw+TXF0CGc5c1a367fX+Qvz0opvpw7ijPy9Ii+CIVtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435670;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZN9ME0Xd5yDwH6u/4FAnmn9B/xM8lg1qX5gtOwsgPds=;
	b=hDwRKku7pOiTaL81a4HLVxgblZeugsXZxYqgSGoZ8ayxddp2oUFkcY1K0K8jbeJID9wZ
	 BjTcl72JLQiVWPCGkCsPKq+oZ6koEDScN+T6qNCktisWRnsbPPj4OTA6sIsqIvYBPbEId
	 GIKgWBRfzxsWpP++zff3z54siFLyeBDrhCyO4WSUQvGIHHskjAx5/A6rmGqi4qUVlQze7
	 V3HmQ/4fiXpGkC1+kJUizYcqQfBPr7TBIMVpz5/cvBxBkVp+Cy6NSTwpBE786/VB7u7Tv
	 xT7OZd8o+kkeGKsthQGFkOTUPZAV/MVgL47wzLzxvLgPgE5VYttdGU1RRZttYBfSDVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MPPSQjPf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29784606A31D;
	Wed, 16 Dec 2026 15:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MPPSQjPf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80AAD1F00936;
	Wed, 16 Dec 2026 15:41:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435670;
	bh=ZN9ME0Xd5yDwH6u/4FAnmn9B/xM8lg1qX5gtOwsgPds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MPPSQjPfMX2FPX+MHx3taPF4eJjTWiM1orKWJSjEsJQyZ+keID39xFI45AYFFoQPr
	 jo8zp60btqaiE4/rVrMeqStqj1qcon6DNGBSceMDnMU+2mcMdEHsxwWD1MMuwbkPat
	 IMPVk5aMSIjY/eVlUFFJ5e8QO8IkamH8jrIsJbVc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	Fang Xieyan <fangxy@xiaopeng.com>
Subject: [PATCH 7.3 0744/1124] usb: gadget: r8a66597: fix NULL dereference for unmapped endpoints
Date: Wed, 16 Dec 2026 15:48:05 +0100
Message-ID: <20261216145401.423409797@linuxfoundation.org>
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


