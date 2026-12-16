Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434964;
	b=d6KA4Qg46IBnFYQVTcfBW8+cFrRjI1tpM7mAGjp/W3yl2qUwpTgGI43hI2O2YrBCWc/4
	 SsWGfQQ9nYdPazqQ9IgQs7Ga4mVFtaVDPSAFJnSLlOBzZxLEd9Fq599icg/CoSbAopi+r
	 0n/vOrG/I8XSdxbfGbZUByknlote+h7wu3ff64Vpql2+v38TSbAGhgBJ03XahK9+wr8En
	 QMvRWfwsScq8vbp5noCV02XdZ85GdkTmsiF4zgc2MYrQj3Q7RS7duAMTQjpJOF2EN18mk
	 YSFBz1WAQ+HEhWXQySZxqJLdByK20uqL0F5AxUfTQFcY19PIQaZ+y7aKOWw0ZJr00rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434964;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oMm3zf19NTLa/RCRwUBvRQCfBcxDNsnulyozxp/TOgI=;
	b=ngkURJuXT9lU4/1WkxWQg2gpqHafh1IbJlX+xolCHreaGJmy92cZalo9D9vjalGdBIsW
	 aTj31BAQQcwXcjK+WMo1lYxS15obnmb6HfyMvF2DbHMKtgU5tDy51nlRMkvBaHcl2dOoF
	 UPqKxHhCThakWfVPGIU7O1Gyq84dhsezhkn7+1ztt9F4JCwndffRboxUTMas7mEXQJMJ6
	 MqqSSgUiXHhqt6nJPleIezl2jBtZv4CGwfAvatvA+CJcJXAfr7LTH0Rz6ZRmaxk1RK1mq
	 0bhOnfF+yDEpBe0PXymVj1PbaaJbArnQ3nBTO631nhf3DITNQkGqDKstCB5f1L0Wnzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ete3xKHj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C517606A31D;
	Wed, 16 Dec 2026 15:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ete3xKHj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 544441F00936;
	Wed, 16 Dec 2026 15:29:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434963;
	bh=oMm3zf19NTLa/RCRwUBvRQCfBcxDNsnulyozxp/TOgI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ete3xKHjuBXOHx9oj5UaDZ4/2yHSgXeYR51QRh9ihCg/51Qk5ktfWlnjWX3YFnGkj
	 K7dEorTbVkHqWU2myf8QIpBmaDptt8JxTkMkMdbEwPb+X0EwO7362H1HecE//F+Sjt
	 5xhMc7PAAt3HxfX0+ZKsMjOQ9WYfj0sDq0WRQvDM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Seyediman Seyedarab <imandevel@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 0494/1124] ALSA: usb-audio: Add QUIRK_FLAG_GET_SAMPLE_RATE for Razer Kiyo X
Date: Wed, 16 Dec 2026 15:43:55 +0100
Message-ID: <20261216145354.847804637@linuxfoundation.org>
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

From: Seyediman Seyedarab <imandevel@gmail.com>

commit baaa4f9067f4281d3c54ddd9fe960cab411a9343 upstream.

The microphone of the Razer Kiyo X webcam (1532:0e06) is a UAC1 device.
Its capture endpoint (0x86) advertises the Sampling Frequency control,
but the firmware stalls every GET_CUR request on it, so each probe logs:

  usb 1-3.3: 3:1: cannot get freq at ep 0x86
  usb 1-3.3: 3:2: cannot get freq at ep 0x86
  usb 1-3.3: 3:3: cannot get freq at ep 0x86

usbmon shows that the request is well formed (bmRequestType 0xa2,
GET_CUR, wValue 0x0100, wIndex 0x0086) and is sent after the alternate
setting is selected and a SET_CUR has succeeded. The device answers
with a STALL (-EPIPE) at every one of its eight fixed rates, both at
probe time and when the PCM is opened. SET_CUR itself is accepted:
capturing at 8000, 16000 and 48000 Hz returns the expected number of
frames, so the requested rate is in effect and only the readback is
unsupported.

Add the device to the quirk table with QUIRK_FLAG_GET_SAMPLE_RATE so
the readback is skipped.

Cc: stable@vger.kernel.org
Signed-off-by: Seyediman Seyedarab <imandevel@gmail.com>
Link: https://patch.msgid.link/20261210054628.23447-1-imandevel@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/usb/quirks.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2443,6 +2443,8 @@ static const struct usb_audio_quirk_flag
 		   0), /* Doesn't have the vendor quirk which would otherwise apply */
 	DEVICE_FLG(0x1532, 0x055e, /* Razer Nommo V2 X */
 		   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
+	DEVICE_FLG(0x1532, 0x0e06, /* Razer Kiyo X */
+		   QUIRK_FLAG_GET_SAMPLE_RATE),
 	DEVICE_FLG(0x154e, 0x1002, /* Denon DCD-1500RE */
 		   QUIRK_FLAG_ITF_USB_DSD_DAC | QUIRK_FLAG_CTL_MSG_DELAY),
 	DEVICE_FLG(0x154e, 0x1003, /* Denon DA-300USB */


