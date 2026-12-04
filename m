Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380797;
	b=YPN3ndlqIWdUMzZy1bXeq4k1fIQnAiX5dvzrBdl+i9Y9Yrq2xqQWYvbK1/qNlAyxZQKT
	 fVQeTfi5YnycCWh9AeqEZEy3aHkd39qYULE9dUlR4lj/T2QKr16wFYUIvkPYW8ju7E867
	 Ohg+Mp0rt1ToZ69fHywQGqPt1a2MNYiW//RnSUxvNnyPk9coO/skp0w6krAlRvz7ZMrxg
	 l26lo2DxrMfujXcE5A9odQU6SDM7xR6DrNW66iZbzSwBXnAudYLDtWJb0jVf+ANJo0Owz
	 x4e0a17Hh2rzUEOuXQIdkR6kqIP3wJiE9lgFD0svwntpn5ZGRkhThg0QI9Ua+Qwnu/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380797;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YpyM6/5aJfwbO0Ppg3reJc5OZWadRC6aTgWb2gTqe8o=;
	b=CaR5Rs1DgONtg2leTTyC2R4ZxY39iJhrb3ULnfxOxPi0N+v7ccY40rr4dztXVK87XOYY
	 sg3NiCMixW0VzjZbb8/ktS9lY6Rte6tN2GhS40eA1Og7EwTiTM10uO6wSWqiwywvPavNV
	 Qrs893t515qzO+SFuU3nF5PQvErQWm0tumvVNKTEN/6QXwiIHT0S06qF7Dxi9iN8xiGRR
	 CoiAlz+jmfWCT8YlhpCgJILN8ydQWA7SYqEYt0P8IZfaeksiTjyhd5FgBSoodtnWZvOGV
	 G5SWUQGglCSMYp1ogLctbdMpiZyZRFzKi8vt+/c/urgq3Uln+OAXuEmOsImsyoBoPZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="PBtj/EDX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465CB606A322;
	Fri,  4 Dec 2026 10:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PBtj/EDX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1C621F000C2;
	Fri,  4 Dec 2026 10:39:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380797;
	bh=YpyM6/5aJfwbO0Ppg3reJc5OZWadRC6aTgWb2gTqe8o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PBtj/EDXAFiTGCg+Wa4/hsU64/Inzwt73o5L8Wwmv99QDtkjJEzShcOZ8Lymy8m+h
	 +l5KHKcwbR2tjavu6o1SWMBQHDTql99mIT+joXUHmkusnw0eRdqjSjfpdqStNJA06W
	 zXUH9W4tPRCXbxtkeI7hUvEs17ilVaZt+u8WG3kQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Frank Slotta <frank.slotta@posteo.de>,
	"Geoffrey D. Bennett" <g@b4.vu>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 427/742] ALSA: usb-audio: Add always_set_rate quirk for Yamaha MODX M
Date: Fri,  4 Dec 2026 19:04:51 +0900
Message-ID: <20261204100646.448958918@linuxfoundation.org>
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

From: Geoffrey D. Bennett <g@b4.vu>

commit dd763c9a7d8ccd6b281e565187017fe619491d49 upstream.

The Yamaha MODX M uses a different USB ID for each combination of its
audio mode and MIDI version settings:

  0499:1772  2 stereo, 44.1-96 kHz, MIDI 1.0
  0499:1763  2 stereo, 44.1-96 kHz, MIDI 2.0
  0499:1773  5 stereo, 44.1 kHz, MIDI 1.0
  0499:1764  5 stereo, 44.1 kHz, MIDI 2.0

With 0499:1773 and 0499:1764 playback is silent. With the
always_set_rate quirk flag set for them it plays. 0499:1772 and
0499:1763 play without it.

Tested on a MODX M6 with the quirk_flags module parameter set to
0499:1773:always_set_rate and to 0499:1764:always_set_rate.

Reported-by: Frank Slotta <frank.slotta@posteo.de>
Closes: https://linuxmusicians.com/viewtopic.php?p=186121
Cc: <stable@vger.kernel.org> # 7.3.x
Tested-by: Frank Slotta <frank.slotta@posteo.de>
Signed-off-by: Geoffrey D. Bennett <g@b4.vu>
Link: https://patch.msgid.link/avnJGI3L/sf7KQCi@m.b4.vu
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/usb/quirks.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2297,6 +2297,10 @@ static const struct usb_audio_quirk_flag
 		   QUIRK_FLAG_GENERIC_IMPLICIT_FB),
 	DEVICE_FLG(0x0499, 0x1509, /* Steinberg UR22 */
 		   QUIRK_FLAG_GENERIC_IMPLICIT_FB),
+	DEVICE_FLG(0x0499, 0x1764, /* Yamaha MODX M, 5 stereo, MIDI 2.0 */
+		   QUIRK_FLAG_ALWAYS_SET_RATE),
+	DEVICE_FLG(0x0499, 0x1773, /* Yamaha MODX M, 5 stereo, MIDI 1.0 */
+		   QUIRK_FLAG_ALWAYS_SET_RATE),
 	DEVICE_FLG(0x0499, 0x3108, /* Yamaha YIT-W12TX */
 		   QUIRK_FLAG_GET_SAMPLE_RATE),
 	DEVICE_FLG(0x04d8, 0xfeea, /* Benchmark DAC1 Pre */


