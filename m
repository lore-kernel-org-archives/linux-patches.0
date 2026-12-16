Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443228;
	b=Oy83CXRiN8pvSH2GdywXvJDW24BNAJ4WESOu3a+bueVAu0rj3LofH6NivK5pER+K+rw2
	 RgAt1TLf3RRM6qu2VKCUsrCoGSRoE+ILMjKHy/8FkLqB/GPXTKkdx7yksZLxH+O36Shdf
	 8TB60mTsm3VjqbWdcJmpYZy8aoHaFIcbgPzigAIF0dOsgNZBA9yhz7gudQ4TEqRYmesR+
	 Ogi4NkABv0nbXuF+E2Nb8PuiirRtZdlhrY8fIg8ubbPXIV5HoMlTJ8YRFeCReP4A8hIAY
	 SGgMOUbtjcxFYCf1r7rz6bFlrSV/T3CCCV3EsVRsjqVkWFZYUYRZSmFDqL53Rjr5cPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443228;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vOEOGYEDgUeXhM7KSUAzfc5OoS6kWBxPlvFR7l3TsFI=;
	b=1yc3vfkh00K8h/Qm9KdDvE2N46pyuJLm73Wp4xmA5hGgLomTy2OVg+9G5Ie2AYq4RgAI
	 S036XfrgJje/lqZghM7IVYiTMq/mP+CwIBk379Kbe2fyfLqmq97dboAliVj5IW0/3rFJi
	 Y8tBoKBcY73jk98BxZK4+gNcI5BBN1+vFJgO+1MdO0Gud5UsYD35SKSEtcps8VL9OhMNf
	 6cw81jYttEpjxD1KCiC1eUYw46qQ6LYVU+XBJBVu7tzH3qrXMTnjzpxLc9rjagA2nZc3n
	 mz4+C+Ce9KkHzIzPDnAi1PHs6Vxrb5JSEU9uUhXtM7SiSrq2Oi7m+DZCMlOh3MwslJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yVSDrfPu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E93606A31D;
	Wed, 16 Dec 2026 17:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yVSDrfPu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A37581F00936;
	Wed, 16 Dec 2026 17:47:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443228;
	bh=vOEOGYEDgUeXhM7KSUAzfc5OoS6kWBxPlvFR7l3TsFI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yVSDrfPudD030Gh2Yw0v7x4JXAAdpgCy5MEqUHbhn2yREKBmOWPe2mOexJ/mgJf5R
	 ge7aO2/NhGx2O8PzlqvNXIEJ1VThGHj4QthYII7oY/omhZgXN5LNczuDh850QzGYVZ
	 K08NhuZp/nyNs/8MwiKliuTD0bwg3UuCNYbU3qV4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.6 310/631] ALSA: pcm: Avoid forcibly changing to OPEN state at hw_params errors
Date: Wed, 16 Dec 2026 15:48:06 +0100
Message-ID: <20261216145302.296774380@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Takashi Iwai <tiwai@suse.de>

commit 66adf342798fd3048eb89fabb141032c6fca2e66 upstream.

When an error happens at snd_pcm_hw_params() call, it tried to degrade
to SNDRV_PCM_STATE_OPEN, forcibly call hw_free and release memories.
This, however, shouldn't be done when the buffer is mmapped (happening
only in OSS); otherwise it may point to stray pages.

Add a check of the mmap at the error path and skips the state change
and the buffer release when mmap is used.  It'll be released at a
later point (at latest at releasing the file) in anyway.

Since there is a small window in snd_pcm_make_ready() between
snd_pcm_oss_change_param() and snd_pcm_oss_prepare(), an additional
check is put in snd_pcm_oss_prepare() to catch the failing hw_params
in the case above, too.

Link: https://lore.kernel.org/20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com
Reported-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Cc: stable@vger.kernel.org
Reviewed-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261203113424.1222171-2-tiwai@suse.de
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/core/oss/pcm_oss.c |    4 ++++
 sound/core/pcm_native.c  |    2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1154,6 +1154,10 @@ static int snd_pcm_oss_prepare(struct sn
 	int err;
 	struct snd_pcm_runtime *runtime = substream->runtime;
 
+	/* previous hw_params failed? */
+	if (runtime->oss.params)
+		return -EBADFD;
+
 	err = snd_pcm_kernel_ioctl(substream, SNDRV_PCM_IOCTL_PREPARE, NULL);
 	if (err < 0) {
 		pcm_dbg(substream->pcm,
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -882,7 +882,7 @@ static int snd_pcm_hw_params(struct snd_
 
 	err = 0;
  _error:
-	if (err) {
+	if (err && !atomic_read(&substream->mmap_count)) {
 		/* hardware might be unusable from this time,
 		 * so we force application to retry to set
 		 * the correct hardware parameter settings


