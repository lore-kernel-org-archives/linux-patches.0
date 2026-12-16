Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439171;
	b=kZGGYERlpzD6ZsuBuVqielK0L3jXxb1DUaoMU+h+9uqIASFmS90teTyC5//uDASMS5c3
	 gHUhyVa3wKuR3UMG5flmD+3+2Ms5LWP1w8TDFd6a+z0+jm037y3qxKDCeLAI+f3lOZBDD
	 r/myjXQHP30xBMpChLjDwEEzRAivXmXQ2xkdIO8nWgitVJbTZROo8qstx+JJSM1Do7+nh
	 eejl+gs7RrJ5KGb5zrEs638E2vBDRe/NJuFT2sQPU5VfdqDuNt3IubYUyvnlDysScvc16
	 cJdVFwFAUbDA1rcgDqWCidAG7uZjpOKBIyEAzcOi9JzRMp48+PHufw6wEt8fzM9JA+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439171;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KnxCtYTma2zfUmYHEYtPOFgJcxT71Q55a3KtmkIEaC8=;
	b=pNczClHzcjlAopzGaODk3rVVXZj4Q6XPzrQkHqbEzm/FAh3EzL53Ip9BINGhI0EfVEvi
	 PBoJTgUCPFkvfcOvgq0qcYLmyfz0ISqde4WhNtQ8+B3jwC4699mYvhnk5GJy4cyEP+Scm
	 Q2jv+vdxHNbWtUX5CvZAAII3q7Yq6Ou8MCyhBWblOHQM1KMWwQ5F1DYf9Vyk7tzaI7rw6
	 V8XwKWVE1cEMjiLtyL6Tw6CVcLteVVV+Z3ZXHaklNNuDGC8QfD/laufGy+mgqzQkaHuMo
	 9wOEUsSKPduj18Pug1AkcGQGmehjGDD0hphI2IYiqTuCNNRGnf11xLdtT1mbCKHWWkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HXFeB2jJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3446F606A31D;
	Wed, 16 Dec 2026 16:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HXFeB2jJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D6421F01562;
	Wed, 16 Dec 2026 16:39:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439171;
	bh=KnxCtYTma2zfUmYHEYtPOFgJcxT71Q55a3KtmkIEaC8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HXFeB2jJ0bQluXzGcPFUf9CojV4UnPAXUX12h4FZhTf/sBsl1qN+EjfkuIDSdrUvo
	 9FPOOiL9mm3QBXW3tm9np+ouqNTdwfplRtFVvFfXXfCNdQU6YbWN0ox+xIlIGxYJra
	 F6F1lxxewmuvYKzvD8PA7F+Et6XbdpIFapDt3Af0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Weibin Liu <liuwb@xiaopeng.com>,
	Liu Chao <liuc63@xiaopeng.com>
Subject: [PATCH 6.18 603/986] usb: gadget: uvc: reject zero interval in uvc_v4l2_s_parm()
Date: Wed, 16 Dec 2026 15:47:42 +0100
Message-ID: <20261216145343.358078506@linuxfoundation.org>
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


