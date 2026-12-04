Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381422;
	b=I2/JSEiieVva9Ab35T/EtJyA08SwhCPjEfwWVRjuq1tOpWS+AsrgIMI/XHpfJXY9NqH8
	 1ypjngTK8gqnB2H9RmT2hcmMNx0BnKTvUKWfKHZ6LVd8pC6AuKojESpzJOkcqgf0pRwwi
	 dfRhAlWcVyi12y9oJhkMQqVLEjkkfzjL+gqxgqcRC4C0L+06QSeOsFiOnOWU9ycmFcrVb
	 gZ6cEI+Wki6/l+N1ut/Qnj+CLCQ+XCVc4ErHClZIL3+cSeh6Fx+Y8Qgn39MjX4GniLBeZ
	 EINlm+qHwmWgUOIPXWs3+znGWtEly8+wid0+u80GnqzjY93ACX5WFN2ZLKtx4EnwZgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381422;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w1ARB0M7c1kJ9bOHhfOTfHphwJjYsRFpR+f0FlVDO+s=;
	b=OIvo32SC+ZZd1F4T7Ubw+u+dyVKP6Wzt33cMWnw4Jhh1BSeYFWMo3VZYc/LjyaPCCvwD
	 pk9MOGHw+5DyoZG7AaDrMftfBbBsPap4eUFhxA3QBwaaW0QEwwOctyoi18+sedcRdF/8Q
	 ytnTGfwQ8iiu6YkA9FoGPx9Qz4D5SG/nDidZGztteps1+qQHUm9LfYMvAatTD7vlqg0yS
	 OJGN1pCLIySCxRF3520kOuJN32LFISh8qn1XtMihvqt2VxlvSlv4a5qNyS6u6lJn9uPj4
	 4Nxct6fLsgfWBkMEgk6evnP+Z9MivHfOCpar04AXa7Zw5MKfgHxM3hh36t/2WTvJbRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BlLKK4RF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB1A606A32C;
	Fri,  4 Dec 2026 10:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BlLKK4RF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E50B81F000C2;
	Fri,  4 Dec 2026 10:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381422;
	bh=w1ARB0M7c1kJ9bOHhfOTfHphwJjYsRFpR+f0FlVDO+s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BlLKK4RFYsOLmzu4RY3jSf04Q7cCQ3rcI2pHxwC271Aqe+dpyK1VkEkWFWDCJfpfn
	 dRw2SZzkZfn/SIKRfGYQDDGx0cQDjxlWNaxMsP5AB7DFFf1N6PyKBti5ICVRk48uoi
	 zOnalNGBcAMaaxnKHI5buKU4tgbmGfDSS0E8vzRA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 696/742] ALSA: oss: Fix deadlock at unregistering (again)
Date: Fri,  4 Dec 2026 19:09:20 +0900
Message-ID: <20261204100653.541547886@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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


