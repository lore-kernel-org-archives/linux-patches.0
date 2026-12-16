Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438672;
	b=OD6u0Uu32cVFYHqbep1Yh8HrrYANUNOLmt7TQlK9Khpv74YwwbMNKvLcGcIWqBEroV6E
	 qNDSGMzzlyiYAPAgYc6PoKR12uBf60+NgDqAnZJEO4cOUTR+DG7vJq5Kngy40tHsd0L4G
	 frP27aAjcJjg2OzJctYFH7qWjdxvHpOzCscawH40ygzT6LTtAQ0KeJjN1KAy1s17Kqudo
	 UNYQP7L6wYLqBXGgNbtENuH7IIXCm9YFpFh4MW/Ha0tQlfwSNfC+CVTHF5X8wDp5YDSkW
	 gVRxqYywhoGdLra7uW6oiQhlTb6LNgVVen0ZqXMu2jPX6PrzSSZVA+d1J6HAsS8KUeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438672;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bOaVsdp8wJWg2pelHoD4GrKZNdjfp5XiAnNS1EID1Fs=;
	b=aMvHsEusQZL6JOSXp8yIx60Tn8zjpccLSuAFUtBOAHjEwr9Rz+VoRxPM6w02Hpgu2IUn
	 3sjzOalU7iTqy3Fa72CFMachvNfq+XMcAgpxvl4n9Ap1xLNepwJjcvVmz1NoS8RT22ymH
	 T27a9vOvCDLr1ZrvY/NlKFr7Gj60MFHMRPxz5GCSNJQpUnAAdbRiGESYd34vOSU1OfdAK
	 RSAzmhZ6htI84FMEe1Kld7dpC8pdEmw7UkHrxjxv9cPhJNtlGld4aVwO23ybmSVcXSRy/
	 te9mfSzv/SFpZXExs9TePULHbiLwJO7RB3gxL85G4RFbh6BtLOMLPF0C2xsAnzNEzGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GK4xQVW1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62544606A32D;
	Wed, 16 Dec 2026 16:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GK4xQVW1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF6BB1F01568;
	Wed, 16 Dec 2026 16:31:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438672;
	bh=bOaVsdp8wJWg2pelHoD4GrKZNdjfp5XiAnNS1EID1Fs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GK4xQVW1eokSQWXP1acgCWRrR3a5rWURsecacvKgI6QWpTW57ZMPlFLhYw5s1UByw
	 aALGt0Ly2917kZV3zgR9cgoDOivE5rnYXrckOxIj5pV17js/KankCOHdILqIETwNz4
	 +0n1hDqKYC5nrwcUCgbc+3WV8f3lg71+hjGrTjcw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.18 425/986] ALSA: pcm: Avoid forcibly changing to OPEN state at hw_params errors
Date: Wed, 16 Dec 2026 15:44:44 +0100
Message-ID: <20261216145339.316535143@linuxfoundation.org>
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
@@ -1144,6 +1144,10 @@ static int snd_pcm_oss_prepare(struct sn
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
@@ -897,7 +897,7 @@ static int snd_pcm_hw_params(struct snd_
 
 	err = 0;
  _error:
-	if (err) {
+	if (err && !atomic_read(&substream->mmap_count)) {
 		/* hardware might be unusable from this time,
 		 * so we force application to retry to set
 		 * the correct hardware parameter settings


