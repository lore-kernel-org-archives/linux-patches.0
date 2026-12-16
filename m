Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438661;
	b=gRVKGc4ZvlLEoMJs8RlW/xEM8RwbYXnDBlcxeSJ0HBuOJswkTzJqVLAkIXfv0Y9T9eDl
	 h3+qR1EWqum+5sS2Ql9i4RQoI0jgydq2IMpFLlBBn973pzEVfU+hyFrzt3ejvkRq0GyAb
	 Nnjr2uLWDDyyjHLy5KovnoXrHq4FCZ4F6JMVSdlZqItwxXgBOgcjFd61jB1C2/iBDe2U6
	 vpu4fL3Gfm69IoU/1r+FfNG99CmgrcwhuMh1lWWnMXCp9932xwxvH43F/IVGiLgdTUj8G
	 TXQHAKqP5y44yHcv21VkVGz2rCKRYfMJP6wrIDVvg5H1cPUwt3sHtHJWJVLNFRubaeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438661;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hasgdwMpY5bz+f6J0UeMCY7BwMpm9624uxawMhxdLWw=;
	b=DKT1QDp3Rh3/5xpbhzb30t/EIZvIZT/Jidl1Oz577hTmoC5jPSmQiryQrmxEWVRcs2SJ
	 6LeepHVX5W66qMvoz9UzEhQR5MYYMzoEyG49ILVHZuEIV2NpcmoRxDmk1vbEOZ1+s0ysV
	 iStyauX+6kra0dfcQOpYiy6F/zRB4n+iEZo7ktJh8ru0W2nP9kwTMwgrtbKopuDjLmLO0
	 Vj1352SMpJYOFoFOTJIhY+JBIMLv3z4mniCtyNntUt9fCY4WDgJtbvUFaxBhB8ky4Kc1j
	 SeHtCSm78kCvi6UyhZFy7H29NL4T2teFESQ3Bc+Tku1u/+tKehB9OHggVbYAZ3wne2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QYNPobSx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98F0606A331;
	Wed, 16 Dec 2026 16:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QYNPobSx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2B5C1F0156C;
	Wed, 16 Dec 2026 16:31:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438661;
	bh=hasgdwMpY5bz+f6J0UeMCY7BwMpm9624uxawMhxdLWw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QYNPobSx0zkK8C73FiTlNEvLSuIu3AchLVaPHxAFM9UX6Rjgo9hfhwu+z/yBnhIFQ
	 Fxj4DjoxUFeJ78fuIWKMlYWxDB3g1wtceNJLpaH/OKU+OpqpecuseKkGOsKTmewKkl
	 p1Tnc/OAj55Jh5zNurTAnE+LeHAFlVHWtw9ouId4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hao Ge <hao.ge@linux.dev>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.18 421/986] ALSA: pcm: derive the audio timestamp for the DEFAULT type
Date: Wed, 16 Dec 2026 15:44:40 +0100
Message-ID: <20261216145339.224937506@linuxfoundation.org>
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
 


