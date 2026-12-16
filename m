Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436616;
	b=br7RTLcAVpWJ/DuxeY7AH1bhj+XLMbhgHYoJBFXsuz22Kw9acqRLrq1sWfOhd/UwaXn5
	 6wqce7P9dj6foe26TnYjlt3uU6M9V1gX7StA3kshQZz3/k+u7ZRtnlP5OPsTkECN1Jx3x
	 AEapoxxuUnx6mi3czV9KL7B6I5n2KRW5RP73OW8SSQVcRFJ7Q1dPlppssb1QaZJmY0j00
	 GPnway71vK2AveA6y0hralKDF70sSvalleFru7XWb8wRXbandy1rm+cPCyJiss6firVc/
	 cT0NNwWPn4WIEYPwii2kMXfh1BgMYlYbfLZFbksmtz6GfLfow7ucgo91VJScQEdR4BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436616;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=op1TscDTl8adTW2/hc2QgafGJHWwNFrlSn/yksONTSQ=;
	b=c9QoBcmmlViwQw05eSdA/f4zHUfrb4drFdoFG5GLe69CPMPUt6Lw051pDi9fgjQouEDr
	 r2Q5sjNA8Pq4zW5brW54ASBmsTOlg/rvTIC+UCwvuUGIBDEPZNrHqOSoLEcm44qX4Ysis
	 fHu/5jOnjitdydRQdriaFqhGfNVTMoqn/JFaOwopdJI0yOpynMVXhtDlm3wBQynquwSF/
	 zKkosEb9nf8xVhZ+hoLRTs1drF3hEsJb6Ah83YgU7KkBCDUR796iqZpMODY6XJYaaIroF
	 2fpLZkdzYlt/nsqChnjtjdX3JNFkMwicN3kx3kLwc0K3WG9pbJzELgYs1MwutT1YGdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OhqXoYha;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F578606A31D;
	Wed, 16 Dec 2026 15:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OhqXoYha
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB4951F00936;
	Wed, 16 Dec 2026 15:56:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436615;
	bh=op1TscDTl8adTW2/hc2QgafGJHWwNFrlSn/yksONTSQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OhqXoYhanKDjdGZcy0LzRG+6LEYHADFOQ9g6WNf8GfzNlt5n8VLOWcAP327O8pdph
	 NAgYITR5hQsQu6HEI+QCfIztZnppKf/kiewFh5/4rqtyevxjQkCIWcygyRaVn/8nhm
	 G7154COzi3zKxZTCKILCV+tlx6jgM6R0oyTjNgi8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vincent Larkin <vincent@vincentlarkin.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 1120/1124] ALSA: usb-audio: Add quirk flags for NexiGo HelloCam Lite webcam
Date: Wed, 16 Dec 2026 15:54:21 +0100
Message-ID: <20261216145410.932757995@linuxfoundation.org>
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
[ Context adjusted: the MOONDROP DAWN PRO2 (35d8:011d) entry that
  follows in mainline is not present in 7.3.y ]
Signed-off-by: Vincent Larkin <vincent@vincentlarkin.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/usb/quirks.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2573,6 +2573,8 @@ static const struct usb_audio_quirk_flag
 		   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
 	DEVICE_FLG(0x3443, 0x930d, /* NexiGo N930W 60fps Webcam */
 		   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_MIC_RES_16),
+	DEVICE_FLG(0x3443, 0xe972, /* NexiGo HelloCam Lite */
+		   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_MIC_RES_16),
 	DEVICE_FLG(0x36f9, 0xc009, /* XIBERIA K03S */
 		   QUIRK_FLAG_FORCE_IFACE_RESET | QUIRK_FLAG_IFACE_DELAY),
 	DEVICE_FLG(0x3c20, 0x3d21, /* AB13X USB Audio */


