Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388411;
	b=rBmKMlijM26Dy80MOZLAgSDhIiQnCODolZXOor9JIn5cIC5qVgzAUF6q9QYpQ536LX/2
	 dL8iQKynl35fc5uWHR9vxBLSzDXsPvJVnl5Bbh46WcAaZRXR2jdE8yw+a0IThfhrtYuuQ
	 +hLcoBvQAShLVbAGNieO0PCsfZOhoKMRInIR2e+htsN1POx91hLy5SJFThfI38J/MMwtK
	 +ClbR/4qICtBaVzmay7/NCCs4ZQluTK1TonW6e1aFlbuZmw8/5z1pTdlNWQH6OMh7FyiX
	 Dp9T0maDGLed+7NNPNlrMJyzAe6gmDqU3PD4iaeUAbvkqab4xTxl81V9KyZXJDAskNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388411;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J+Y28g2T68O6ULFUEyDPvksdY1OUkVurGgqoUDtI2ho=;
	b=VZrTTtsIqmWM+Re56GgE49HpQGRoLepm76Trpvexbslaw4Tn80snRSrVp6FIZuCnpJNs
	 6p4rBbW9n/W1SJUGqJW9QlIaix8k/rRypE3sZ5yWZY62FZtmDdkkpy/HsOQymu8WwEu4p
	 WDwHtlPDtYWYDHEHneJjF1suHc43bDRyGCxt6QSaJpQPFPfCf8DNFpHtvmmBUVNJ8ZbTo
	 77jh5yc2BMxjIGdNhwbs/PYrVBjPuX5c8c6M2L3fhwVf7F0kOuvEy3F6cu9HtUxIfs9Eh
	 zcShghyHODLoGtDI5WXXN0ENFZBZfknnI+U7OW38/0pLuEDZ7LQWhyMngGmiYpf4KiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LtTObBsX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 388E1606A32F;
	Fri,  4 Dec 2026 12:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LtTObBsX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A32921F000C2;
	Fri,  4 Dec 2026 12:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388411;
	bh=J+Y28g2T68O6ULFUEyDPvksdY1OUkVurGgqoUDtI2ho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LtTObBsXB8/1SKX7bhA8AqJLTDHKv5+H/6TWK+NbOKE6hRJdmuR6ZFIDgNSOWevOt
	 RjBcrLkUZ8wF/CZDgieSdR/1bOmMtk+UtHqEjG1w2QyJjAcrPGcxftUYvIXLQwI3tX
	 3WS4eEdeLo5ZjS5qqmAO/g8z+J31m/3MKSb6dVvY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 6.1 0602/1059] usb: dwc3: gadget: Clear delayed stop on End Transfer completion
Date: Fri,  4 Dec 2026 19:02:13 +0900
Message-ID: <20261204100659.719563711@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

commit f2bd20f92a7dc68980a6098397503067192ce63a upstream.

When an End Transfer command times out outside of the SETUP phase, the
driver sets DWC3_EP_DELAY_STOP to retry it on the next SETUP phase. If
the command completes in the meantime, the flag is left set. Requests
queued to the endpoint are then deferred, and the retry may end a
transfer that is started later.

Clear DWC3_EP_DELAY_STOP when the End Transfer command completes.

Fixes: 4db0fbb60136 ("usb: dwc3: gadget: Don't delay End Transfer on delayed_status")
Cc: stable <stable@kernel.org>
Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://patch.msgid.link/c28a9660f7b6bfa626077ddcfbadd50e6b503f86.1792542945.git.Thinh.Nguyen@synopsys.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/dwc3/gadget.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -3663,6 +3663,7 @@ static void dwc3_gadget_endpoint_command
 	if (dep->stream_capable)
 		dep->flags |= DWC3_EP_IGNORE_NEXT_NOSTREAM;
 
+	dep->flags &= ~DWC3_EP_DELAY_STOP;
 	dep->flags &= ~DWC3_EP_END_TRANSFER_PENDING;
 	dep->flags &= ~DWC3_EP_TRANSFER_STARTED;
 	dwc3_gadget_ep_cleanup_cancelled_requests(dep);


