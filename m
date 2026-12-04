Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386648;
	b=ukBHn3cSMPwz3Rx6KOEbC3KF+Trh0UKFpaMMcXheG8nJk9pETi1DhOEdRoBJT3R3S3bI
	 9TUVmwgnc2/2esoYH11RcCadzc24PLVu5+8Q5Salgx/1oIOaivMn41QK2FT83taY+L1BW
	 esGe5pzsxtnX8fhsFLI+6YUhx5byJ3diKWyrTrFzlB7t9D6w2SVpfkCCHoESxYQUOcaV1
	 Z2BSHcqe/s9WByHnSYsvQQKGGsEOKd99D+3AI01qbNAyQAuOMiJDHJDkT5g+Z6FZVs9Lf
	 oF5NnEbk5ZOWaKy5eRREy8VfqjuPbLTstTqezd+jDarxHqW87fufdnnHiCE15esTjfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386648;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fa3BPOeQjA3wIsvOprcVD1cKw4wCXq+aJ+eTyaKH7E4=;
	b=MqIc8ad+OKPC6ED0tS4gABm9RcMVAQhPU066niBIHefpDyUBc4l+BwfUpLTCkmShXV5Q
	 eSQAKXW+HPSjeSA6aTyqBR0tZutottcer3kVEXAYDqiCMYW/rt1uMP35yPbyXTj+6NDCH
	 T4/79yW1b3QKu0QcRCwoFCCIbMXGH6GsS5++siy1pivZEiOZMlzQnneMIez0iFMK0ccad
	 ZwxDJYE4dD3foEnm4xrjddktagXj/WwgKE4wW0zmFKAAD/+GavbqZA/5BZhKtdHqc/FPi
	 EpHxEHoENt8DuSj0dfjkVEcFMbycugOeXgv0iJc9Zp+H5wrBybz7z7z5ByX+/N1w6cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tyFuyONb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4320B606A32D;
	Fri,  4 Dec 2026 12:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tyFuyONb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B37291F00897;
	Fri,  4 Dec 2026 12:17:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386648;
	bh=fa3BPOeQjA3wIsvOprcVD1cKw4wCXq+aJ+eTyaKH7E4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tyFuyONbyL/FM+dtN4nLFbqpSck2RhKjJn6tRf1aHt/f8NxTk7q0IjjRhiJhd7LAE
	 DTkS2/dtZPvf1iLSPsgrm/hD1SumlUJaGzbUYks584uTYQ5Zg8Q1hEJ29V/Ery3I5Z
	 g2hMKYB6DmHURXx4NPVfucFbkvBfolRz/RY5nNf8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tim Douglas <me@timdoug.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.6 1026/1167] fbdev: macmodes: compare the pixel clock of each candidate mode
Date: Fri,  4 Dec 2026 19:07:33 +0900
Message-ID: <20261204100728.927189631@linuxfoundation.org>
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

From: Tim Douglas <me@timdoug.com>

commit 3e973ab62c86d620b2db9e90eb8fc3b065929e6e upstream.

In the second pass through the mode table in mac_var_to_vmode(),
the requested pixel clock period was compared with the first mode's
period at every step. The last mode at that resolution was therefore
returned even when its period was too short. Compare against the
current candidate's period.

Tested on a Performa 6200CD using a kernel with local platform
support. With video=valkyriefb:vmode:10 (800x600 at 60 Hz), the
measured refresh rate was about 72 Hz before the fix and 60 Hz
afterward. At 640x480, 67 Hz was also selected for a 60 Hz request
before the fix.

AI assistance was used to investigate the mode-table walk and draft
the fix.

Signed-off-by: Tim Douglas <me@timdoug.com>
Fixes: d876c11a0fd4 ("fbdev: mac_var_to_mode() fix")
Cc: stable@vger.kernel.org
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/video/fbdev/macmodes.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/video/fbdev/macmodes.c
+++ b/drivers/video/fbdev/macmodes.c
@@ -341,7 +341,7 @@ int mac_var_to_vmode(const struct fb_var
 
 	    if (mode->xres != clk_mode->xres || mode->yres != clk_mode->yres)
 		break;
-	    if (var->pixclock > mode->pixclock)
+	    if (var->pixclock > clk_mode->pixclock)
 	        break;
 	    if (mode->vmode != clk_mode->vmode)
 		continue;


