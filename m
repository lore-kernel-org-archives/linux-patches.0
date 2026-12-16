Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439927;
	b=lIx7oGTxvwwwU6Sq19vOmVVThdnPRKoTjMX1GMMCNfZwQ2ytx4VzYh26Xi7kucyC+sBK
	 CNQCuRZcVDVbayeTwt5alB13m+iImn9yP8/uuG7SykgXCCAOI58/Ms+/uy/1zAr5wskwG
	 xbkMvMHyPeFOFk689YXj7pQKNuGmUPY00d3CyVvVrLmzZxu66rEGPuvOQaHTgUNLjPqkS
	 xPXhK0l0fFNXBGxwZcz1jteWQa/mtIKaj/Hf+/29fXwObYqhiZFizkr36FFBWrL/H4kmD
	 pnPLWIvLii48NmPQYuDMQk5dDD7k+I1Ai95sekydpwez9zqJtMj6sgTsrwW/vycqhpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439927;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AuTgFwZHyTJyVB3BqI5c6xdlH1ZHsAnfVrDj9HMcdww=;
	b=Ng7P3psFQ+Tb0bl03On8fFXn3ThiBdGU+OTOqovSBENTEmzvQlHWKehHp1Yud7WU41Bi
	 udJvLFOO8j3N1KqfirIVK+L905ZdxMVNdSI+wzZC+710ontWFaWjgvcZGfbDzsCzqds9R
	 AijYU96gzZ7K4qwY37APVG9hBRuVdmeDSyZxTszC8Wm+CYGLvgkecq5+bI/Y+l3CiyuAI
	 y67BWqjLwZ5LonIFHbJAy8I67n0wiLP/m65BXvsOvcaU3CXLqOWqTM3YHvzWBm9iBCIY4
	 11iRS7EQCLxnx/6QkvyLSbOI+IpcY2si1b92LpTLLFykxeCZvKub5VbWLS2jfV3mDXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fvAdCbiI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F832606A320;
	Wed, 16 Dec 2026 16:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fvAdCbiI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 021D61F00936;
	Wed, 16 Dec 2026 16:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439927;
	bh=AuTgFwZHyTJyVB3BqI5c6xdlH1ZHsAnfVrDj9HMcdww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fvAdCbiI+0DCMfElTIQpmeVH7aPuHONXxTtLEWP22sU7uDkezCIvo2vnSGNlymfed
	 RCzk7JHx281LxzLFPcqvS5xOFk4xBpu/pwwhKzDZah98JOpJ1/IZ62pw2xZg+ttq/f
	 77WZPPpZvZtywhQWBjIjGdmy9mRPxapertoq6m9U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vincent Larkin <vincent@vincentlarkin.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.18 870/986] ALSA: usb-audio: Add quirk flags for NexiGo HelloCam Lite webcam
Date: Wed, 16 Dec 2026 15:52:09 +0100
Message-ID: <20261216145349.781059308@linuxfoundation.org>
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

From: Vincent Larkin <vincent@vincentlarkin.com>

commit 052a737e3ac2ec487f8e85b08f973779354b34fe upstream.

The NexiGo HelloCam Lite (USB ID 3443:e972) exposes its microphone as
a UAC1 capture device, but every captured sample is zero. The stream
runs at the expected rate and the mixer controls respond, yet the data
is pure digital silence at every supported sample rate and volume
setting, with or without video streaming.

Applying the same flags as the sibling NexiGo N930AF (1bcf:2283) and
N930W (3443:930d) entries fixes it. Tested on 7.3.4 via the
quirk_flags module parameter, each case after a physical replug:

  no flags                                         -> all-zero samples
  QUIRK_FLAG_GET_SAMPLE_RATE                       -> all-zero samples
  QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_MIC_RES_16 -> real audio

The resolution flag is the one that matters here: GET_SAMPLE_RATE
alone does not help, and unlike the N930W this device never logs
"cannot get freq". MIC_RES_16 alone was not tested; both flags are
kept to match the sibling entries. Re-enumerating the device in
software after changing the flags was not enough; a physical replug
was needed.

Cc: stable@vger.kernel.org
Signed-off-by: Vincent Larkin <vincent@vincentlarkin.com>
Link: https://patch.msgid.link/20261129025538.1177602-1-vincent@vincentlarkin.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
[ Context adjusted: the neighboring N930W (3443:930d) and MOONDROP
  DAWN PRO2 (35d8:011d) entries are not present in 6.18.y; the new
  entry is placed in vendor ID order ]
Signed-off-by: Vincent Larkin <vincent@vincentlarkin.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/usb/quirks.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2415,6 +2415,8 @@ static const struct usb_audio_quirk_flag
 		   QUIRK_FLAG_ITF_USB_DSD_DAC | QUIRK_FLAG_CTL_MSG_DELAY),
 	DEVICE_FLG(0x339b, 0x3a07, /* Synaptics HONOR USB-C HEADSET */
 		   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
+	DEVICE_FLG(0x3443, 0xe972, /* NexiGo HelloCam Lite */
+		   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_MIC_RES_16),
 	DEVICE_FLG(0x413c, 0xa506, /* Dell AE515 sound bar */
 		   QUIRK_FLAG_GET_SAMPLE_RATE),
 	DEVICE_FLG(0x534d, 0x0021, /* MacroSilicon MS2100/MS2106 */


