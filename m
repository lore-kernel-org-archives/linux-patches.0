Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435484;
	b=J4toDlFK4lzNatJf/GRlwhvjmZDUgenUKlhfAPklIuJ9jSBFrwWem3+I6XJbYkAzXkxm
	 OYi8aOM09/Q3yieL/eIYXD7LnDE6sxs6l4ziLsDGcH2nv7Y17LK6vRAk7tDSEaAEwv0V5
	 gruIK0VSKbnTZ1qvaaguWwbIomGpJc4ivg7IwlPK9plm74Hldm8NwrXsmUo0uaMoWcYV5
	 gNWoxU8pjZg2TuZlQr2CyvN235qIxqA8g3mY0POdY1nfZaq+pnTRSTT+opeIZicsXbuIJ
	 djgqLuiWAI0CcsKfcbecy9QzqRPWPiSVCXlJsF258OP8iuNwpRsOJyTjtLgjAOCSybQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435484;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ALcV8l7M37AF6n3LF8QgETLCayrrHiCid4M7+yEeBA0=;
	b=G+rsuBWSfo6YaKwiKQz+fnMqqt8BBjYZMcFEsoMxWSBXaBm79ElNqQ9wfNrsgwW0kphW
	 IAivUbt5q9AAGLP1OxMcWtXDQ7kNZXH0A55G9DV4KFCE9rYUboJ2F2+x1+qpSM8BVq67n
	 nT4vigI36PRdiXPYgPpGQRgxWHlBT5Wf7PsvSkQ8hVPgAyt+HEkar3E3iIhAMJZqTCdyh
	 6JfAOpzKhPpILOQs0AIqJLXOr2nX7mpN3oFCY4s1uiLxTyyQQIFbFOUe39taFnObEIVzg
	 sJGYfmmIx/Zjun2jO+cmhiacFFlHq0dpUzeaLp5v01LVVu8rXPCAy60CZ/E3kwru0eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="HHWM6/Oh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38CA606A320;
	Wed, 16 Dec 2026 15:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HHWM6/Oh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B97A11F01566;
	Wed, 16 Dec 2026 15:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435484;
	bh=ALcV8l7M37AF6n3LF8QgETLCayrrHiCid4M7+yEeBA0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HHWM6/OhqX4l5LiFDbTvx0iGU7RJpwqC7ifvyb7JjtTSztUbpUoqjpLzrD/2ZdF6n
	 Wu4Va/BC9YLE72l7PK3ie8zOJONwSyTS//VJDlDHvL426aDNcQFqkOu9Fb4Hpu8/0Z
	 SSSGzkMqPpus2EhB4H7CwaJzrSInsenG6D+2ie8c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Weibin Liu <liuwb@xiaopeng.com>,
	Liu Chao <liuc63@xiaopeng.com>
Subject: [PATCH 7.3 0716/1124] usb: gadget: uvc: reject zero interval in uvc_v4l2_s_parm()
Date: Wed, 16 Dec 2026 15:47:37 +0100
Message-ID: <20261216145400.713732236@linuxfoundation.org>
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

From: Liu Chao <liuc63@xiaopeng.com>

commit 087ed08145e406535a6613aef5607ceef2ade518 upstream.

v4l2_fraction_to_interval() returns 0 when the caller passes
numerator == 0 with a non-zero denominator.  If this zero value is
stored in video->interval, the isoc path in uvc_video_prep_requests()
computes:

    nreq = DIV_ROUND_UP(video->interval, interval_duration);  /* 0 */
    req_size = DIV_ROUND_UP(video->imagesize + header_size, nreq);

The second DIV_ROUND_UP divides by zero, crashing the kernel.

Any local process that can open the UVC gadget's /dev/videoN and issue
VIDIOC_S_PARM with timeperframe.numerator = 0 followed by
VIDIOC_STREAMON triggers this immediately.

Reject a zero interval in uvc_v4l2_s_parm() before it is stored.

Cc: stable <stable@kernel.org>
Reviewed-by: Weibin Liu <liuwb@xiaopeng.com>
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Link: https://patch.msgid.link/20260917103122.3045458-1-liuc63@xiaopeng.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/uvc_v4l2.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/drivers/usb/gadget/function/uvc_v4l2.c
+++ b/drivers/usb/gadget/function/uvc_v4l2.c
@@ -368,6 +368,11 @@ static int uvc_v4l2_s_parm(struct file *
 	video->interval = v4l2_fraction_to_interval(timeperframe.numerator,
 						    timeperframe.denominator);
 
+	if (!video->interval) {
+		uvcg_dbg(&uvc->func, "Invalid zero interval, rejecting\n");
+		return -EINVAL;
+	}
+
 	uvcg_dbg(&uvc->func, "Setting frame interval to %u/%u (%u)\n",
 		 timeperframe.numerator, timeperframe.denominator,
 		 video->interval);


