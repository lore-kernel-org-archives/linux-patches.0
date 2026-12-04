Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382860;
	b=J8XhsFW6HwTkM9Mrf1oosnM26ZlyaMXACAiDXhEoa7y7+bcFGR3cRDt/8VMXQxxbZx8N
	 9oRCnvZWmEP9Pa/pQY/V1UuW99O7kimrGlY3CSgXm/f98yFIpkPRc4PXlFsbMe5d46tUR
	 8MKGc+cmh6lK3hJksi0fFv12CdmsFkkGrISsd9VzTuenhKNZ4XybIYDIhKPwUpNxMBMf7
	 aXZOTX5NhfGZ4JSTa25YDUIGbvvlB8zAxkctoFYcJwvkBMqNyxo9idmNhxUaFRGapCPKZ
	 RqzZEVqs4VwweA+KzxFOPzpjrwWwiaIfz5Ubhxl8uICQ7qvOMyBTFb6BeyWgk2fphpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382860;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qEYTjA36cHY8A7mLuF4daUsG4EpWjrP0t3/SiixNkj4=;
	b=D9jkGdbugwG/6IZ/bWBbxBIxaCr9vH6TA/kQ+3n8U+K28vmpUpU7MtFHFlEj46UFYAtJ
	 Z2VvNMHw/ClLs1z6FrRz9egq4eTw34awuFrKUJX9k65Qmk8UxyT5I9FoZzHIyMaIEMiwc
	 S5zcWxkDtrx0s79W2PxCzAunkMgEsZZXK+7Y1fsIH0uGLcMJSywK/8f846cxTnqsXvxfu
	 oxndUZl1lelXElEc/MDLOlO6Fjs3E4MMf52qH8gNEzq2EyufIeRrlqPsJ7MAnWglY6i42
	 WHGpHYD2sQAfsvrR8CayZg6SW3Ua1zEn1lpkGZBWIjPweCDkjdDZ1GQyDOhaij6WTzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M+L0wqSw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E2B606A330;
	Fri,  4 Dec 2026 11:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M+L0wqSw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A54581F000CE;
	Fri,  4 Dec 2026 11:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382860;
	bh=qEYTjA36cHY8A7mLuF4daUsG4EpWjrP0t3/SiixNkj4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M+L0wqSwaiHio+HctGmnZI0TNR7t70iP1pJjFFNz4eErU6drfSCoMTNW368FS64yk
	 V4vdnbMLA+x7rXQnGLyu8TcwKkWOInPZy+03ndv49XcijLOpWX4SVRz5lJIq5NOyDs
	 AmPiNi3LxvYtZtkI/eXqvV/x/r4orMLcluUGxkF4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.18 624/703] ALSA: oss: Fix deadlock at unregistering (again)
Date: Fri,  4 Dec 2026 19:08:43 +0900
Message-ID: <20261204100644.388310911@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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


