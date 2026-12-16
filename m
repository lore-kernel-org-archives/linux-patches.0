Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435493;
	b=XqDSV5dhtbtWcUOlmqxnT7A23y6GRk7eULv3eO4p40d3jvrVkMmJ/jSZRnYXF5w8ZxxU
	 tc0xqZ7sUmyIvfO4b8/faV1DPMRNWdvYuG3nhBTTAcRvncTfXWrZYO7nI8kh/OUp7eWKs
	 xm7+Dpoed4lSUgFMZJtqH+MK50sI88stms4/r/7n2ypMjEBi0FKFTXBIxAork0Go98U27
	 SuSEMQGdEH4yaQ6jGS7TQk38+QUtKmfxvWAPQ1VDd8PzMM1ot9dCzRYD68s8s4yR05d7z
	 NNtd85jR+Hwd3/yQhgaSLpKkhbMco8QuAiq4QgEERZLcBFO+TBrXbfxt0R+BnBzYjrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435493;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UnbrZpQsJ+jx+/6DcwIi9juag4hQDRJBikxkCkugBb0=;
	b=1j56tg4G1gUUfUnq7nEZj0NE9/PhO+VHta5m810sg+2nS9JgrDc5a8/trLT7fuzet2o2
	 zngRX0ajoBNwtIoQhgbD9RYz9X8IiFE4H/9dy+M6V64MvoRXU3j9rrNjNHAq3Cwq0rE0O
	 1k+MnER//LijkRZU+cmLFdKEkVGhvoGa8av1O1v8Yqg1wVO6NKQc/vl5HgDhz4CMpQzmP
	 t2vl7LgLzVkP65vcxMtVcffg2syVnl5Ov2ydj3v4DsT5iXAwYwN+LPy7uJSkUpDHh2n9Z
	 +h68No4jnMQ9MXyw3lOkXWOnGOh9CDRbEIJd3PBBzCTh8ZW2kiOx3lJQXq2+qctUyIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zqGEF4vl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C38606A320;
	Wed, 16 Dec 2026 15:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zqGEF4vl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A6541F00936;
	Wed, 16 Dec 2026 15:38:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435492;
	bh=UnbrZpQsJ+jx+/6DcwIi9juag4hQDRJBikxkCkugBb0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zqGEF4vloQbfDq574ipFcAyTn/bhx1u2prOu1uaKYNVhg467ASL9xMYy569PGR5Ua
	 V47boSyTx55NAtH2TQP0fUcvH6dBThN48/fSFjlzOJkLJEpiCIrG2lDqGY7RQ6kdwb
	 iNp/yIzKkgehQnGnWcvI2EsHE2FEFbuMTuIq3jCg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Neill Kapron <nkapron@google.com>,
	Xu Yang <xu.yang_2@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 7.3 0719/1124] usb: gadget: uvc: fix oops on a premature STREAMON
Date: Wed, 16 Dec 2026 15:47:40 +0100
Message-ID: <20261216145400.788077241@linuxfoundation.org>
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


