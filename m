Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441379;
	b=NaMtQWeEZ7yGvIY7O6E34pK9qJkP2LVh2gzU6CGIsQPhHtuvW4ydanjCv4cq1x3XQvD7
	 /5PNwUl8Ets47or3vl5OhI5L3BnYskloch5jEzKVm2CUl8V4JZ6Ih1eqINM6Mlr37P0gQ
	 EqnJIwQQLlDIhok83+pNIcFyMjdHth9H1bp2PIP8NgdShk4H5Hxkzqih3a1oP3Ro/UuWX
	 dZxa/fHbss4bbB+BV/tlFLFF9bMGVThPU1ZY6aVt8bjWcIgq6Tc3lfgW4eXY/qJCVbz9N
	 yWzdSRGwHkvNMa/iuR818+1uHp3AfFRPnLQ1/xJUy1C9fwc1M3QXWUx20wS/oKfVqEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441379;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pu1j4yzlxkyMhax0aZOdGb0xddT7NJn9+dugUeV58VE=;
	b=VWVHVWduhPyYGdGT2Q9soRyBQUeB/8iadkG2wRfK6/s6UYzD0y/Cj3Es3vIFhTRZ/6Ge
	 do1l3ZU1NChZhLCnUEt9k9dMTp2UCYeNN5bU8/AcKe5193qit386wBGEFZlFkIRchXR4u
	 Zwt//OqraoKbNgwjPV+zOfZTAb+sZK2RbL4v/u1irtLz62y5+qLklp/q25LvwRMePkzO8
	 meQMj57GZM8oa4L9/sRDsc757Bz2FLJuiCxpnWXOXZXEaHCzbevEclKEERFNYPcPXpSB+
	 cshAjDPTCKNt8g3A4U5Pf+M+gYY1ORL/wUjbyp2Puq76OMCwNfQQeag+zT3zBaZHLuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iPtDBbnx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1B3606A333;
	Wed, 16 Dec 2026 17:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iPtDBbnx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9771F00936;
	Wed, 16 Dec 2026 17:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441379;
	bh=Pu1j4yzlxkyMhax0aZOdGb0xddT7NJn9+dugUeV58VE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iPtDBbnxj0Ac4W06V4dQPSwtLDw+n+uq2kXcY4lkkLmkP9X8ZjauSMTSjkM0Sfm38
	 29rnTKaZYHxV3cPLeHh3+CUO/7g8GlXY7aeLpb1u0t6LMyIEoZ6f2BTDEa1efpF9QN
	 E+Q9OD/Hos69Z58G0jwMB+eXD+H6bVd+XGodGPt8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Walter Weber <walter.weber@rwth-aachen.de>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.12 386/747] ALSA: usb-audio: Fix Scarlett 8i6 Gen 1 router source numbering
Date: Wed, 16 Dec 2026 15:47:36 +0100
Message-ID: <20261216145316.446311961@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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


