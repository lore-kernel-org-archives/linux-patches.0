Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438355;
	b=l8nhsOhu1icj/JtttGRa9Zsh6Y/djltrMauHcMwS7TgyQjSaXc8kGdFOLl/ME6ZB/fe9
	 agXP6tS6PrScsqqklB2gc29K6fir86D+zOiQjJnKZi2uq8enesu2nstVIJ/YsaJzqR6/S
	 zCyOb7iZoSj2CVRd7HWjgDiith1i7tGTzCsiFMRtisYFYLVi/4jgmgzfVexls9LsZeQxi
	 eTg69AyUGhtByj6a6+wI//NLeY0+pXlO8H/GMIujqx9nFfL2i0MyWyReOyYcyDNloofnk
	 s4tPDPWAHpJAostkaxarxyk146ZQgpZrar0HtijCBSgHBEYc+k4NY6H3/ZeS1Wh7W/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438355;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EL98BOG8szegX9ZDxfAd6kQYfHWLTwChhteeXLXIi3o=;
	b=GerYswqxnC9kCUW1CFlojHLusTKABOtA6vepRxvR/O5r+vwJiReM514nZdMveGM7OlkW
	 iGH87txCBh79uVq91dLAKvo+ZcVCL0qtBnRyYqJpLl3OJFCbe2LS9AeGzfx4mhTWJ/BXn
	 nzNVLm1ADhcfgbSFtFKbANoiiUt54OksmwWN8sCUhJwYzhIpWVYbL27kIAdp6sSq3CDo5
	 ulMrvBBQb9YzbrTAFA3i5kpg6CIzSBKUEOCSLM1Vsb8uG2C0sDdGcv3IG0IbZsyVblei2
	 q1f680VhfzVQVGaqoOA94pMQDl0Qjk06OtR1FMfSLI3+svu7xv3OloYBflt37ZrPSZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SDl1iQtG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7032F606A327;
	Wed, 16 Dec 2026 16:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SDl1iQtG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F5AB1F01567;
	Wed, 16 Dec 2026 16:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438355;
	bh=EL98BOG8szegX9ZDxfAd6kQYfHWLTwChhteeXLXIi3o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SDl1iQtGsi3l8rgql1xgOaFOTtptaZ5TYXR/cDkWhQ56mBo6V+sD8u5ZzpIr05mF/
	 jyTvKvQ/56Pq+LnT0Mc9/gyIw3R1JQYCATNxnuGkTnwdqSmW3XMkl/fWFAGI66Jx6V
	 91bpe2hXwaTU09AU39xQTCbzwgm+bNivjtbZvkPY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 265/986] ALSA: doc: cs35l56: Point to kernel.org firmware repository
Date: Wed, 16 Dec 2026 15:42:04 +0100
Message-ID: <20261216145335.730447678@linuxfoundation.org>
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

From: Marek Vasut <marek.vasut+renesas@mailbox.org>

[ Upstream commit 156282337a4bc9083d821fa229e85fcaefae38bb ]

Use the primary mirror of linux-firmware at kernel.org.
No functional change.

Fixes: 088fb4ee17fc ("ALSA: doc: cs35l56: Add information about Cirrus Logic CS35L54/56/57")
Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20260914031252.98932-1-marek.vasut+renesas@mailbox.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Documentation/sound/codecs/cs35l56.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/sound/codecs/cs35l56.rst b/Documentation/sound/codecs/cs35l56.rst
index d5363b08f5152..9c90ec4c3c5b9 100644
--- a/Documentation/sound/codecs/cs35l56.rst
+++ b/Documentation/sound/codecs/cs35l56.rst
@@ -50,7 +50,7 @@ DSP. Firmware files are essential to enable the full capabilities of the
 amplifier.
 
 Firmware is distributed in the linux-firmware repository:
-https://gitlab.com/kernel-firmware/linux-firmware.git
+https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/
 
 On most SoundWire systems the amplifier has a default minimum capability to
 produce audio. However this will be
-- 
2.53.0



