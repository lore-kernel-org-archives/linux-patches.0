Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384186;
	b=nLUdHNBgDFkjI7/nvBSOrJiXkuJlg4CjTVPrmhYyISd2tp2eGbrh9FR8v16AZEZKNF7A
	 5AFHqbo521KqBNCJva1wyLTokY0yRvid5qK+dxprTgWbkgUPzzI7FgZdaLg1Ar/MlDBYg
	 G4F39S5HMGTfyCe6Msn5MgmeND2x5DVMUOND7m8uxKDlK2LaojwkFqfVXQv8jPxTg4qwZ
	 bFoAUMAv1t+Zyldwc1nUdglqfB6o9heHBZWN7FRCTTYM39e8SHXRVlYtymujPNMFOBJL7
	 AaTbvVw9YtABqd62XuPlB7Tbm+yGiOHMGcj9GdnWDXoidnMEVValdOQUi3yycXJWeeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384186;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nY2A+LyUIfAkG1NuiWworccSGFlMQOcs2tDfudOo92I=;
	b=rqIH9liFZPW9ZT3bxiekmlEuqYmjFmhzjIxDsRdI236zAKNeYqcOW8oA0UTeTSui6lVl
	 TFEvTWAuzeAlvVQ+4qsngEXZ+BYZlQSUSjV6oex6eNPt0k4LUstFrsqtPWpJwWsReSEqD
	 BOxqoXxXE0WBxUEevvOFJIxv+tjBhpAm0hfGNBKpEXhNt1o0agFT08JCh4AVX5hU9HmO6
	 BMnpBvRPxmjcf/T7ngIGS5s9FFAm2GyXY0DuAcS+3QGYMIvP2UMc5N5AzvPvU0nl5MkXW
	 uen3hyRKLG7rZdr2HxqhfakBzUf/e/IeGh6yu9qSdmIRbIr9iUbL1U1hfQdkuDBE2qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=idx3VIJO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB636606A322;
	Fri,  4 Dec 2026 11:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=idx3VIJO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E28BB1F000C2;
	Fri,  4 Dec 2026 11:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384186;
	bh=nY2A+LyUIfAkG1NuiWworccSGFlMQOcs2tDfudOo92I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=idx3VIJOTKraAJKyp73IEBgEuo/EzMh17snsHs81QPHfhsUn3Jzz09N3rsKA2uCbf
	 v0WAmMhGxIoUQWBCqzgrVXz1lyTd6YSH3Ropujz2qcpINbF7QdOJeAiM7stIiRkoA2
	 RqKFTIxcagYB4rVcsl1BYWSH9T/431sI/2P6qlQk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.12 532/555] ALSA: oss: Fix deadlock at unregistering (again)
Date: Fri,  4 Dec 2026 19:09:35 +0900
Message-ID: <20261204100628.955688650@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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


