Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444931;
	b=Cykx9B2zZeEdSJgVVe9nuVMZtpUbnuiXP5PasTSwxvQlleZTXEJ/kHH4SclffT9Cf9WM
	 uSoZRfF2wibzFAG8joEDu+9wFjn7u5Y8xNbu+L99ev+r5eoweAxr/x4LewqTsuzp+vpHT
	 LpAD4ZFmYhZfe22bOcR/wvAqm/KqC5SlmEtDm7kwHgmIMlgFV/CiC/kDDYplNyJY2qIoe
	 46CH6KHhlRRKkZnIvIjXwDOISt2chMSWPqyacQANjwbyeZk6LN6nGuXd2PhBfzhBSprcm
	 +EHdOwyDo7V+zI3be/Hm9g1YYKRPKtfLAlCX1uhAfq7lcvEk7j5ArA8L3IRuRImMC1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444931;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wy73K0CxJv1ca6SV43JKAjCcUt+GWuWaiAgViGrmXxo=;
	b=zcrGOb5zYKiG1z5b+lbFC+4SDh5X07y3NQGDK9+NAkXOOYMqBDowgAXYUlE7nETm8JCD
	 oA9Uf3JSmFn1ghABQORFAPMosbYtRerRSMaGYVZfWENSm1XZGD8S34pHDTifqwEXTvYYl
	 Gnb7ADjZzM8wMtcMRm0AdGjqsyxpX0QCxHzazaqJYW0b1cehS1DXcJsZfC/XbL5SsigKn
	 Shp2UqPMf2R/lxTVgD7JOMovf7+a4FLl+B2RFrjDdW/1iYqbA8LXqKS5jyXRR3c144dzA
	 IdgLSXh3kh28K267YVVnTKPW5OxkuVWhogDJ8UFtyHh4Y8yCuEE0G5mJ47yajymWLhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ACm2QuG2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20073606A33B;
	Wed, 16 Dec 2026 18:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ACm2QuG2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7405C1F00936;
	Wed, 16 Dec 2026 18:15:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444931;
	bh=Wy73K0CxJv1ca6SV43JKAjCcUt+GWuWaiAgViGrmXxo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ACm2QuG2N1Yr2P593PREStSxj3cXqUVgLrwNZ7Bh5c42tJZqW6cL+g+xFQ92WX1bY
	 QgcrYGVFVx9KVP2bwWv5ltrmeFhCIjmfjlH1EWq0oe1oRcFlM0W/DkDABSCWa0CjAv
	 oZN+aD6BWdyoeO7wpHftRkPSUkT7s7fMs+thT0hY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Walter Weber <walter.weber@rwth-aachen.de>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.1 280/540] ALSA: usb-audio: Fix Scarlett 8i6 Gen 1 router source numbering
Date: Wed, 16 Dec 2026 15:48:57 +0100
Message-ID: <20261216145253.932415622@linuxfoundation.org>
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

From: Walter Weber <walter.weber@rwth-aachen.de>

commit 88b81036cdd3f0920fcc9e4317b854abfe2fc6a2 upstream.

The router source numbering in s8i6_info is identical to the 6i6 entry
and was never verified on hardware (it is marked "untested..."). On a
Scarlett 8i6 1st Gen everything after the analog inputs is off by two:

  - "SPDIF 1/2" select values 16/17, which carry no signal;
  - "Mix A/B" select values 18/19, which are the actual S/PDIF inputs;
  - "Mix C-F" select the actual Mix A-D, and Mix E/F cannot be
    selected at all;
  - the matrix inputs cannot be fed from S/PDIF.

The real numbering was measured on the device by routing known signals
(PCM test tones, mixes with distinct gains, an S/PDIF out-to-in
loopback) and checking which source value arrives in the capture
stream:

  PCM 1-12      0-11
  Analog 1-4   12-15
  (no signal)  16-17
  S/PDIF 1-2   18-19
  Mix A-F      20-25

Correct the offsets and enum lengths accordingly, and update the
(currently unused) matrix_mux_init table to match. Values 16/17
remain as placeholders (shown as "Analog 5/6") since the enum maps
items to source values linearly.

The 6i6 entry uses the same layout and is also marked untested. It is
left unchanged since I have no 6i6 to verify it.

Tested on a Scarlett 8i6 1st Gen (bcdDevice 2.60) with v7.2.11.

Fixes: 76b188c4b370 ("ALSA: usb-audio: Scarlett mixer interface for 6i6, 18i6, 18i8 and 18i20")
Cc: stable@vger.kernel.org
Signed-off-by: Walter Weber <walter.weber@rwth-aachen.de>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261018112012.41807-1-walter.weber@rwth-aachen.de
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/usb/mixer_scarlett.c |   16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

--- a/sound/usb/mixer_scarlett.c
+++ b/sound/usb/mixer_scarlett.c
@@ -676,7 +676,11 @@ static const struct scarlett_device_info
 	}
 };
 
-/*  untested...  */
+/*
+ * Router source numbering, measured on hardware: PCM 1-12 = 0-11,
+ * Analog 1-4 = 12-15, 16-17 carry no signal (shown as "Analog 5/6"),
+ * S/PDIF 1-2 = 18-19, Mix A-F = 20-25.
+ */
 static const struct scarlett_device_info s8i6_info = {
 	.matrix_in = 18,
 	.matrix_out = 6,
@@ -685,15 +689,15 @@ static const struct scarlett_device_info
 
 	.opt_master = {
 		.start = -1,
-		.len = 25,
-		.offsets = {0, 12, 16, 18, 18},
+		.len = 27,
+		.offsets = {0, 12, 18, 20, 20},
 		.names = NULL
 	},
 
 	.opt_matrix = {
 		.start = -1,
-		.len = 19,
-		.offsets = {0, 12, 16, 18, 18},
+		.len = 21,
+		.offsets = {0, 12, 18, 20, 20},
 		.names = NULL
 	},
 
@@ -710,7 +714,7 @@ static const struct scarlett_device_info
 
 	.matrix_mux_init = {
 		12, 13, 14, 15,                 /* Analog -> 1..4 */
-		16, 17,                          /* SPDIF -> 5,6 */
+		18, 19,                          /* SPDIF -> 5,6 */
 		0, 1, 2, 3, 4, 5, 6, 7,     /* PCM[1..12] -> 7..18 */
 		8, 9, 10, 11
 	}


