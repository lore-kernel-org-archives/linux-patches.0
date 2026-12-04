Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389555;
	b=v0NAKiyDttP+GJa9ew3FnNtRjW5p6tcbfiIVOuBG8FCi5Lcm1st4oDou+JnDBlggq4+M
	 fTtDKAlbZJU6TodiPPbmSSlg3VlxaputjV9Z94a3eM2c4lMKjzlsIYt6CcKoPVpJL1B97
	 Li7JxQJnkIZVOsyhWyIeBghVdoguWy27mIIvHL79AMkXd1KIGzKweb5z/eoPFUWXrkwwm
	 c6ix+WijmtAmvUUryYT57C2MJYSEPx16ZsMGQBX9u5kfk/RDeblGcSAp4OO6C3BR+vw9/
	 L00L8pjbVYUgMi29gWg8YY+m6d0MJLHN27IEnV24FfvnHe42vsB87DVYmEkKBoVVZNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389555;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0j6HZE852uW7vsuz7J3vC9/+c215W0APJwVgZcAMjDo=;
	b=DkE9qvPegSJ1EWyf9zKCAL94hrwSqhsgiQsJF3KPvzOPEfTq8AG+KsiRm2HfqxiBl+hV
	 bT57LpFvMKuz2CqshKJgvlIKJuXgP/RcgjIHZqZXOWm63kJ3rC2MU7zXfNiQuX4VkbsMs
	 kvKvbUznIQ7/z280HPKnVsCPW5FuI0nsKFglfnGezopBcCtOSIr9sWyyKZa7q/NoiUqgN
	 woWpx6VHnEYM2hQ4oYCG3SG9deCxmX9h94BwPsXLANRoywtio3nfwS9uklq1FOaTyYjmq
	 W6FJqfXEX+dEWlXdL5aslaEROeqHQ5/uSTlI6ZIL+UVmvVOnCFCWW26ZkvXN2sMGjrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hAFQGsZK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CABD606A322;
	Fri,  4 Dec 2026 13:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hAFQGsZK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E33591F000C2;
	Fri,  4 Dec 2026 13:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389555;
	bh=0j6HZE852uW7vsuz7J3vC9/+c215W0APJwVgZcAMjDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hAFQGsZKaOPUAXwLVy7eG+oqr55AktVwS1BHEJjU7+Qv92C287hgdzerxwKtVq8GQ
	 eFM6mKzwrwerzOG5rN3Y4y9XagrOnDiT6yCVoHzGNWIDKDue6WMNTc56k4o7ebQ60L
	 WooSQDPpu02ptoV9e3fpMBgM16TIZvTmG8KFTN/8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.1 1038/1059] ALSA: oss: Fix deadlock at unregistering (again)
Date: Fri,  4 Dec 2026 19:09:29 +0900
Message-ID: <20261204100710.849772428@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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


