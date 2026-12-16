Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444913;
	b=qCo0p4dE5OhvuZQOehwZGqUbCW+HkScI5YS33uU7Yu2Bo0G/HVHGnGB+oaFjj0aKQqmS
	 BUj6IkE2k2OI1xOmM52VHdnOJqz/cjTPokeKC1soYzBO8O6Mwtda77/66OnP1AvGOCm5M
	 1MnC86dlrpWj0N+7BrCuBtRN31N2RsS3mt6Z3yV9RpCdWrSSqx8B/olT63yv1JivUK4F4
	 4x9K97rTEnacEfZGVocBsBsdYuyRczju+fk/RdFNdjvcDUATkzKM18zresuJweRHE0cYG
	 ZX5w04Cc7ycd7DhvL33AUrIh6AgpEwNLNFgm6HmTK4Z0PnKo/aUq3SiPF+2kXR5uIyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444913;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2WMqoebPu4EUmuxflslHUuZ/a4NBdSkcfDjH5FmC+PQ=;
	b=Us4TbjRWyWhT+NtXIdaOrfGXfJM++dYyqkKfh8SaAbfSdeIeSstOenHh9sCrjywAM0oB
	 Gmw1pD+jyr2Kr6UtJGFVsETIC/JGoQ9GY+W3R3ESYf/hzmbiOtccDOsiiUDMnv1QHa/hy
	 XDvm0j9+2eWs9TZjITni8EeT1E9AVsczN6O5J00r+nGS2BCsnnvfJCLSSrQ4depOXeL4A
	 luJNe3WgGNg4wgnuXb6PxkvCsgaaGaeOecYAekMQzQcmMLuj3nxZmzd3/gUgwshWmCd83
	 +5Xwi6Vczz85uBO9aK6PJia+TeAQXlQeR8wMD6bKB+S0oBlXAdpoDHgYDSWNOAg5nng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wvRMguyN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A789606A33A;
	Wed, 16 Dec 2026 18:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wvRMguyN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBA011F00936;
	Wed, 16 Dec 2026 18:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444913;
	bh=2WMqoebPu4EUmuxflslHUuZ/a4NBdSkcfDjH5FmC+PQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wvRMguyNnJFhHq9wK3xEQtQ6bAn/bedNUuIpT6IFtU+KOSrvcl7XAgv/NLDBgIfKA
	 0pRgFQXk9oMl0NgeYbEsPnfdAbMxtQ2tMNzczWPgJYiolTlTrRfyGQH0mS82R25ka8
	 rHdVNTRUKhJm40GE1fnKz9S95FOcDU6cteeFSu/w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hao Ge <hao.ge@linux.dev>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.1 275/540] ALSA: pcm: derive the audio timestamp for the DEFAULT type
Date: Wed, 16 Dec 2026 15:48:52 +0100
Message-ID: <20261216145253.784825041@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -217,6 +217,8 @@ static void update_audio_tstamp(struct s
 		return;
 
 	if (!(substream->ops->get_time_info) ||
+		(runtime->audio_tstamp_config.type_requested ==
+			SNDRV_PCM_AUDIO_TSTAMP_TYPE_DEFAULT) ||
 		(runtime->audio_tstamp_report.actual_type ==
 			SNDRV_PCM_AUDIO_TSTAMP_TYPE_DEFAULT)) {
 


