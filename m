Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434901;
	b=hOwXSptSgIayc5vVuXZSDv8vzC0LLbNyx+CTarnLq+aJfUYFEYtU+2a1G7u8TEWvcYy0
	 7b9iMJ2AwhscsSv4pNQcnoL7aL01b/mRLV71295ymG3up2yNvxUf89eTza4Sat5AEPetT
	 3RJNDbTlMyDY04pOR3YbTqpdYGWCU8hch3MPlYXAlkguYdVcOvyEOYH7+3WWuuuo4XRpj
	 tFlMHMLlYvOH0GPOHuHuYddQ+GSw4bOpiJ5zUm875jhaQteZYGCXtiPKcLs2hNVGg9DUm
	 rUjkWyq8Jc3/Ua42zBpKsMM7LTvkClLuz528udCv4E+aSdsvAflOjaYlaiWktgvDkyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434901;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zddJboygYnKkSmF+LFT/4hqWmVfI9LWtM8zS0ktymhs=;
	b=i+aQJx3lu8aVSstBFktjq/72yvGunZOduYlQCOIExp0Fbx0kpKCRCDmpBWopkon6LfOe
	 E+1AgWk/owli8OasnFDLSVg9h96kPRs8PKR20Mmk8CbQLs4CuAZgJSoJYH2cOBGmHtmZH
	 9Hee8ulNNc1dUcCog62/zhs1LYZnVMY2PmVAyHzlSIQF6oJhNc8sqvN3gfKg3TdHdJN+1
	 Irh7LGfsHgMcXhXWAB1/WMTFZ8gTfefBru2pI6iISwtsxpcykBL+SwlYxr5GQOLjwXKUt
	 QkSufZs5ilct1V3qP35HQLWFgF6Pfw+DkHvNuoZ3+hJqz19nkx4jJagjw1qCEFTkjyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="lqBYPF/+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0AC606A322;
	Wed, 16 Dec 2026 15:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lqBYPF/+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C227A1F00936;
	Wed, 16 Dec 2026 15:28:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434901;
	bh=zddJboygYnKkSmF+LFT/4hqWmVfI9LWtM8zS0ktymhs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lqBYPF/+hiuH7TGsRs4eAGlevsh79DXdO+g+8nGMob5VSkOSuL0PSKWA/J0FghEPx
	 ig369xktZbUga/W0Y9gwuohrLjnfp65C3iUOKQLl7AdoTkWW7gRjRuf2AbhDGYKRRn
	 R4PxWF/DHiqgCD/A+7bPWjKOs1elfuo/9CJPoj3I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 0492/1124] ALSA: pcm: Avoid forcibly changing to OPEN state at hw_params errors
Date: Wed, 16 Dec 2026 15:43:53 +0100
Message-ID: <20261216145354.794892000@linuxfoundation.org>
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
@@ -1146,6 +1146,10 @@ static int snd_pcm_oss_prepare(struct sn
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
@@ -924,7 +924,7 @@ static int snd_pcm_hw_params(struct snd_
 
 	err = 0;
  _error:
-	if (err) {
+	if (err && !atomic_read(&substream->mmap_count)) {
 		/* hardware might be unusable from this time,
 		 * so we force application to retry to set
 		 * the correct hardware parameter settings


