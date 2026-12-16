Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438675;
	b=MJj7iFEwM9BSmgFAE7WlGLZ6FnuZgzVSzD19sjnaz8GMS0xwFHQMOuiMUP9PJIdGZpbm
	 1Tl06ry9u6Hfeqaq/3lWGgYBC9DSDi266vDTsqHGMNU8sT4RvbJmdjBo+n/J/PCW79J7v
	 ocn2+69m1cFvnZ8VLhnGUgOWAAZnur4Sv0Nh6hkPbq7FUK4Bz3MKQNWISZzAIlgFJm1uD
	 CRgJGyEZ3xlHYECbmpF0/ad5vzw/YKJr2hOirAqF0Bu3UBS3SXlXRNnU2ydPCRx9L1fd1
	 cS9Ae/KvFU7hAZIcmt8KWLJ/G3iOj/Lg1VvhIUmzxIWponseJCKKsIml3EhQxLRUogg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438675;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8KGN0gRSx2hI2qTzqeTVeTUiO+b2Jx7kYrwOGfKqjAk=;
	b=E34eoS+8e5Qtl2ujtpJWYlbMvCI/A/cm+t7ZopZWW0TFLxpI7erwUZCXW7bbkfQnkOSG
	 n6n7gEa3kaEvlsQgaK+koJ2DkmGTg57PcntDh5NwG39MAz2HE6lLwgdwOr/yGSSIjfmb8
	 xVDeZlogSAdIK2FhP+U55yUPXfWZU0yjjaKhruE7hwXcPAIWtJ95Ux4kKmTBTQsC5YSmt
	 Ox2Rwd30hiTYofVUFprO7+HFYtpuNe7SpYKgHVPnl2h9kx3YiwKPzEQtAbySz40ogEUyB
	 XlrygMLNAZse8yP1Fzv7njSByvfJ6Co1v2HZSssa1gM9JRz/7f1q+1KR/ThEizrRFyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YUDns3wM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC12606A320;
	Wed, 16 Dec 2026 16:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YUDns3wM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DFB21F00936;
	Wed, 16 Dec 2026 16:31:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438675;
	bh=8KGN0gRSx2hI2qTzqeTVeTUiO+b2Jx7kYrwOGfKqjAk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YUDns3wMiFqpFjfLi0HJGLHeEZpUd8zkVv0CboPNP2tlMFyPBKMHR47nlnsl6rSPN
	 c9gh6mGT8+Ma3iTDykMpyDTdCjUL3puAUzCG4X7BW2x3QUfnoenG3+AgOxKbH6YY9W
	 /fWFL/COVIjqapgJgs2UXwNwPUNvR9Uhz5FuGebI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Walter Weber <walter.weber@rwth-aachen.de>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.18 426/986] ALSA: usb-audio: Fix Scarlett 8i6 Gen 1 router source numbering
Date: Wed, 16 Dec 2026 15:44:45 +0100
Message-ID: <20261216145339.337947312@linuxfoundation.org>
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
@@ -677,7 +677,11 @@ static const struct scarlett_device_info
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
@@ -686,15 +690,15 @@ static const struct scarlett_device_info
 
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
 
@@ -711,7 +715,7 @@ static const struct scarlett_device_info
 
 	.matrix_mux_init = {
 		12, 13, 14, 15,                 /* Analog -> 1..4 */
-		16, 17,                          /* SPDIF -> 5,6 */
+		18, 19,                          /* SPDIF -> 5,6 */
 		0, 1, 2, 3, 4, 5, 6, 7,     /* PCM[1..12] -> 7..18 */
 		8, 9, 10, 11
 	}


