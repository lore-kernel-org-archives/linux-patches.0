Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441321;
	b=VQBY1LjgypU1sSnVT66p3SYyd35xDee3iPThr4rFTGwhubq0VXm04SsXKa6vpPnEQShH
	 7SGK7xnNlbqs7TtpWW8DLkOmj47JlsQ8XieI4wbLiWnYTsOmpdnkEArWrkYfiOVXkUbBe
	 QoCdvZqzHCiwyIYBXz0SuoPWK6n9Bp4Z6pxrwW49Fp8ETae1c27jNEaQqcvMMU9UD6Y26
	 lv/uQ5SvPbVGiXupTj0+6Jlc8rIfTynvsjPRcxPc2ptkkn9pinhjsWibiSHE/FG7IVPcz
	 JhA0DlNmHtDbuuf8kBTQD5yaMxI28L8u4th1/0GINUf0cb5EHrbWA7wUx09hgf05peQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441321;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5v97dMx07Pz6JVhgmFQb3Bt/VbW9blKlRhiXzspyPi4=;
	b=emd1S2kfYOgaid1X7lyUSMnZr6/KWxq4gPV9R/G0t1ztc/XUGcxZWW5ceLzJtSTWv84N
	 BWMx0ffczFeUV6owekEiXC9q0IZ/5GCjQpu+6quA9TXz8qkzbjt/3EXKmd4I2jayNfjrW
	 MMQDHuRAjsbQC1zfDzp5lOvQxYptDvSPEu1v13aTJvYAcVggrpgNt8GjgJov224Gm6EhB
	 6RCkx2CY80Vu1DRJtz9inTtXs07MdVbNk7P7kcPWYQHzdxXHVgk250xHRp5RW1V3/hTqp
	 KSXHDgIFTF9GJI8ccQazwBsPtbkMyNw7beWunveHhutPyKnPadQFWbW53h8sS/zj70A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oqc64z1V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39AB3606A31D;
	Wed, 16 Dec 2026 17:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oqc64z1V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ACAC1F01562;
	Wed, 16 Dec 2026 17:15:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441321;
	bh=5v97dMx07Pz6JVhgmFQb3Bt/VbW9blKlRhiXzspyPi4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oqc64z1VgST+XlVCkn0Tje7+LNoT2dop/p/4axkjz/nyFCwwOGFmWgMwapu+r2OV8
	 J4ut2pSaLoA88o+/qkTAnrEBWrL51Co3q96AwoJzsG3QYTWamghqh7BlnspsV6Cc7J
	 UDIGrjXEmCEMlIdfn3XizphnAxpb2Wvjba/ietp0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hao Ge <hao.ge@linux.dev>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.12 381/747] ALSA: pcm: derive the audio timestamp for the DEFAULT type
Date: Wed, 16 Dec 2026 15:47:31 +0100
Message-ID: <20261216145316.290465354@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Hao Ge <hao.ge@linux.dev>

commit d3c629d40d87696adbcf5b7ae46fe86f5d33ffbb upstream.

snd_pcm_update_hw_ptr0() calls ->get_time_info() only when
audio_tstamp_config.type_requested is not DEFAULT, while
update_audio_tstamp() derives the timestamp from the buffer position
only when audio_tstamp_report.actual_type is DEFAULT. The two
conditions do not line up for a stream that requests the DEFAULT
type. The callback is never called for such a stream, so actual_type
stays at SNDRV_PCM_AUDIO_TSTAMP_TYPE_COMPAT, the zero value a
kzalloc'ed runtime starts with, and update_audio_tstamp() reads the
local audio_tstamp that was never written. This path never reaches a
driver, so it cannot be fixed driver-side.

  BUG: KMSAN: uninit-value in update_audio_tstamp+0x728/0x880 [snd_pcm]
   update_audio_tstamp+0x728/0x880 [snd_pcm]
   snd_pcm_update_hw_ptr0+0x189c/0x1c50 [snd_pcm]
   snd_pcm_delay+0x258/0x890 [snd_pcm]
   snd_pcm_common_ioctl+0x2ef/0xbc0 [snd_pcm]
   snd_pcm_ioctl+0x72/0xd0 [snd_pcm]
   __se_sys_ioctl+0x1be/0x340
   do_syscall_64+0x138/0x4b0
   entry_SYSCALL_64_after_hwframe+0x76/0x7e
  Local variable audio_tstamp created at:
   snd_pcm_update_hw_ptr0+0x9f/0x1c50 [snd_pcm]

The reports come from a PipeWire stream querying
SNDRV_PCM_IOCTL_DELAY and SNDRV_PCM_IOCTL_STATUS64, and from the
period elapsed interrupt.

Also take the requested type into account in
update_audio_tstamp(), and derive the timestamp from the buffer
position when the caller asked for DEFAULT, which is what the type
means.

Fixes: 3179f6200188 ("ALSA: core: add .get_time_info")
Cc: stable@vger.kernel.org
Signed-off-by: Hao Ge <hao.ge@linux.dev>
Link: https://patch.msgid.link/20261203100109.170640-1-hao.ge@linux.dev
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/core/pcm_lib.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/sound/core/pcm_lib.c
+++ b/sound/core/pcm_lib.c
@@ -245,6 +245,8 @@ static void update_audio_tstamp(struct s
 		return;
 
 	if (!(substream->ops->get_time_info) ||
+		(runtime->audio_tstamp_config.type_requested ==
+			SNDRV_PCM_AUDIO_TSTAMP_TYPE_DEFAULT) ||
 		(runtime->audio_tstamp_report.actual_type ==
 			SNDRV_PCM_AUDIO_TSTAMP_TYPE_DEFAULT)) {
 


