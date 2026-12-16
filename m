Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439180;
	b=W9sxlVWTyXjvCvXEIlafVb2Noys5TpF2Ts7dRFUa0Fw41ILgJRRgUsgr9xIbR1R8GA0o
	 aqH6Jn+K0E/1lKehtHYD7gZWUoToKoB39vCyfpbtmlaqcls1Jp8SG9No1ZvT7MTRmgTOh
	 mF41I1jiWJJ8f3vyJwUKb2eYz+6fvCtW5Rdrw1GD1f/LrcaqBfbj2vMucFU4jfA9OxSO3
	 ls48j836f+wc7wWbdbNo7V815BDkL7EdkOwF/0ScAGsD4GGdrTinQHKUQhbBXmjPfLszz
	 RG8pPxepT5Qo15/MzIt9MB1ZfAcUi5LCC0BZy4P/PXNA2ABdkD4dfMcMBlL5CuILfsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439180;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+ynmJAy/IIYiaGtQKlM6iLKeQFEraH5dXlWYxAwhFK0=;
	b=Cde81fCJqz/gonkh/QX7XP1Mjxsmg+PxJ/IML0PloKYy1EHt3L2fAx1+RGvZvwYk3C1E
	 IrzdcqQlxekbfHgxm82NT2M6slWzEmZTflDP5Ota2fHgh+vVwxd/gWKlrX7XH+rreSg8A
	 oOaoS2oeXLJiMdjJQedJZPGdpo/7c+++LEcrBG4JeWIOe06cx/me12bfHNbbcLfij2Gje
	 RaK2jgma7FJti0ebeBMIet5p8kC4WRiedCgS76vOipWRoC0+6CcrsESYXV6xMDOw0Na8N
	 GkUkWUFDT5KwHqckTLWFQS9D4CLiafCGgQcwS8z3i3nymEE6mcA/c0jwZVgsUFgvfpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MKrVpvwT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8947606A321;
	Wed, 16 Dec 2026 16:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MKrVpvwT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41F521F01562;
	Wed, 16 Dec 2026 16:39:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439179;
	bh=+ynmJAy/IIYiaGtQKlM6iLKeQFEraH5dXlWYxAwhFK0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MKrVpvwT/WpGXYn6ItgpTWgOyhUkkFvufwYTjzdTa21KhLyiFSPQeBr/4KPWRdS8T
	 ucPiCikxVXtqRDN2KIvYqWu18UYCex24qax7MAXpc/6OYc5Iw02ijIrUp2PAg+pIgt
	 UVhOYM9ckat/6Xvc6pi5Sx1GauFenOpZQEMHd+NY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Neill Kapron <nkapron@google.com>,
	Xu Yang <xu.yang_2@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.18 606/986] usb: gadget: uvc: fix oops on a premature STREAMON
Date: Wed, 16 Dec 2026 15:47:45 +0100
Message-ID: <20261216145343.431291173@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit e97963853647730d1bfa170afd95c30a683b6f02 upstream.

VIDIOC_STREAMON ends in uvc_video_prep_requests(), which looks at the
descriptor of the streaming endpoint. video->ep->desc is NULL after
usb_ep_autoconfig(). It is set by config_ep_by_speed() when the host
selects alternate setting 1 of the streaming interface, and UDC drivers
such as dwc3 clear it again when the endpoint is disabled. An
application which allocates buffers and calls STREAMON without waiting
for the UVC_EVENT_STREAMON event dereferences a NULL pointer.

Return -ENODEV, as for a function which is not bound.

Fixes: 48dbe731171e ("usb: gadget: uvc: set req_size and n_requests based on the frame interval")
Cc: stable <stable@kernel.org>
Cc: Neill Kapron <nkapron@google.com>
Cc: Xu Yang <xu.yang_2@nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Link: https://patch.msgid.link/20261027-llm-usb-v1-8-b9751ddb9c7c@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/uvc_video.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/drivers/usb/gadget/function/uvc_video.c
+++ b/drivers/usb/gadget/function/uvc_video.c
@@ -770,6 +770,10 @@ int uvcg_video_enable(struct uvc_video *
 		return -ENODEV;
 	}
 
+	/* Set while the host has selected the streaming alternate setting. */
+	if (!video->ep->desc)
+		return -ENODEV;
+
 	/*
 	 * Safe to access request related fields without req_lock because
 	 * this is the only thread currently active, and no other


