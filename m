Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386873;
	b=uWWsLh/s1xzRxphVCGZ1LASv7QeU0j4itG3rS5Xls17+2Yne5L06gReofsYOXKnnrcbO
	 YzfE3UCU0HkvMMnUYG1QgVR/BaepLo/+n8MvtVu0i3t/7hXuGsjtfZcdGtSFG9N53m0ZA
	 3jTimG+gDgkJ6Z52FBxycOXg5+qtVYMa16xcESKaz5u1KVp6qoSo/p5USiFEpRUizoLs5
	 HoCICCvE8oSvam59AqAZTQ8PW0icDnhhW3rfiQbVVKe/mW19AbDmmUSA7yJPzJGGEpnUb
	 OMx+QBocLctQnG/qawhcyPgmOgi9WRz1iL3ay0krbTLawxO26vzwvJf9JZ1OGU3Em8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386873;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rnxLciVM0WbwdZVW/D5eNTDwdxynHPKahBPYkS1Uf6o=;
	b=nVgfMn/yx6Fsaby8aHHy5VnqdGIAJtTk+i1cYjJ9VE79tHQaqF5BZvKJTdiUQD+wllNd
	 tdFX82NSuAM/eMGb0LLx4e0okdVZio7si+lALUZ0Lef5eZZfStwgvQ9xqTS/hmo2M/MSV
	 UW1WUDnFgepiIX2bOQa9kOS3ITMbrN84VJPawuOfUTSby7ol2Gb9Yfe00DbYgrCWVCjk/
	 jZKA5QLC0uSZK4uu5gIPemgSiyk5r0eoMgdqIqUozhwLfSepkGQmM/fznnpw3W7Jeh0TX
	 D8+Jz32Zk9X61NPG7MniijPzm3WnDrtZlC6mjqJ6R692DjZJD8B0UU/zVhhh4UihRcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UNwvUH2S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE51F606A32C;
	Fri,  4 Dec 2026 12:21:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UNwvUH2S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F6911F000C2;
	Fri,  4 Dec 2026 12:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386872;
	bh=rnxLciVM0WbwdZVW/D5eNTDwdxynHPKahBPYkS1Uf6o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UNwvUH2S8qgf95jkk11aokBUo4qVllkg5POpNd0VoQWYB4jjc3v41sAMGvAHSVZO1
	 bKAOeVtmP4QH5f0VGge4K2eg02c2tcoOt2cKjsfYB16KIJ9g07CqNUie5iwustmggr
	 +4aBr8k+EyWpS9twJEOEwKdf4WSsUnXkwyUTv++E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.6 1149/1167] ALSA: oss: Fix deadlock at unregistering (again)
Date: Fri,  4 Dec 2026 19:09:36 +0900
Message-ID: <20261204100732.114451110@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

commit dda2d9cd1fcd9ea1e4a93657e7386fde37d7e2ba upstream.

The recent code refactoring using guard() re-introduced a potential
deadlock at unregistering OSS device that had been fixed onceby the
commit 97d917879d7f ("ALSA: oss: Fix potential deadlock at
unregistration").  The unregister_sound_special() call must be done
outside the sound_oss_mutex.

Fix the regression by changing guard() with scoped_guard() to limit
the range.

Fixes: 742ecf3ce1ac ("ALSA: core: Use guard() for locking")
Cc: <stable@vger.kernel.org>
Link: https://patch.msgid.link/20261125135453.2088984-1-tiwai@suse.de
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/core/sound_oss.c |   35 ++++++++++++++++++-----------------
 1 file changed, 18 insertions(+), 17 deletions(-)

--- a/sound/core/sound_oss.c
+++ b/sound/core/sound_oss.c
@@ -153,24 +153,25 @@ int snd_unregister_oss_device(int type,
 		return 0;
 	if (minor < 0)
 		return minor;
-	guard(mutex)(&sound_oss_mutex);
-	mptr = snd_oss_minors[minor];
-	if (mptr == NULL)
-		return -ENOENT;
-	switch (SNDRV_MINOR_OSS_DEVICE(minor)) {
-	case SNDRV_MINOR_OSS_PCM:
-		track2 = SNDRV_MINOR_OSS(cidx, SNDRV_MINOR_OSS_AUDIO);
-		break;
-	case SNDRV_MINOR_OSS_MIDI:
-		track2 = SNDRV_MINOR_OSS(cidx, SNDRV_MINOR_OSS_DMMIDI);
-		break;
-	case SNDRV_MINOR_OSS_MIDI1:
-		track2 = SNDRV_MINOR_OSS(cidx, SNDRV_MINOR_OSS_DMMIDI1);
-		break;
+	scoped_guard(mutex, &sound_oss_mutex) {
+		mptr = snd_oss_minors[minor];
+		if (mptr == NULL)
+			return -ENOENT;
+		switch (SNDRV_MINOR_OSS_DEVICE(minor)) {
+		case SNDRV_MINOR_OSS_PCM:
+			track2 = SNDRV_MINOR_OSS(cidx, SNDRV_MINOR_OSS_AUDIO);
+			break;
+		case SNDRV_MINOR_OSS_MIDI:
+			track2 = SNDRV_MINOR_OSS(cidx, SNDRV_MINOR_OSS_DMMIDI);
+			break;
+		case SNDRV_MINOR_OSS_MIDI1:
+			track2 = SNDRV_MINOR_OSS(cidx, SNDRV_MINOR_OSS_DMMIDI1);
+			break;
+		}
+		if (track2 >= 0)
+			snd_oss_minors[track2] = NULL;
+		snd_oss_minors[minor] = NULL;
 	}
-	if (track2 >= 0)
-		snd_oss_minors[track2] = NULL;
-	snd_oss_minors[minor] = NULL;
 
 	/* call unregister_sound_special() outside sound_oss_mutex;
 	 * otherwise may deadlock, as it can trigger the release of a card


