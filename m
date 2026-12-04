Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387344;
	b=d67uCCGoVhxaZ95SLbpPfhcxDQ9Xc9ftzNCBnnpMjRAytsAGAn4qM1XLGize9USb01tc
	 hdqEljLFk+oixA2Zq8NheeTxz85WB2JBZzHHP0JhV09fWUT/2hl0LuRgk8RZd/18HB2V1
	 BWmYb1Fhc6ISVtOMAY2KlJy2YEjOudC13AY6IPHrahKojOm98LT8n3B0/5/F2Lw9SRPEd
	 auYBC+o8TUr5XRUmpqTvwyxwq3IHg2Omg7jfJDBVwyiVdavZxRJ2QuSomH0cBIFJabVYc
	 nGcKDCraee/2cRpyMqVjQHbYbe/lvRBlsabW4PTHblMwlzPmyB0owj9u7ILrajT8nyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387344;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B4tS6P88C5ShxOfdmaU7wdYxA+9Npda+33rNqm/Px5M=;
	b=EKTOZecbB2WjX9AwNTWZEPa0EPaGUFtUYySBU/QzehbQVrTXo/TivpvgxOTrNu+Wbmz7
	 jMSJCkyqjHrac/5eJrSWDCTH3fY1zGdoJnn2M2I1LjLLOaFvs0XQ4Z89yOe930FmMo8tO
	 u3X90d2ZG9bqLfqLnbtnAsd76vqMRaQR5y4iv7GWK+g4QYfZjJMTnku5w51Xgw60IBZLO
	 GroNDXfYHIXRtRR5iA6KIqu5+CCYP0sR0vJ4CoziMZq7eydRUD3q3P/jBYfYNfvFLhAH7
	 546GUI1XfBEkk2lULbRY4Xxr9ghgwCC0/5dutED6rxUEGawI2wFU2ajQN4vYA99Mc2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ukExwaRE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBD0606A339;
	Fri,  4 Dec 2026 12:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ukExwaRE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D51AC1F00933;
	Fri,  4 Dec 2026 12:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387344;
	bh=B4tS6P88C5ShxOfdmaU7wdYxA+9Npda+33rNqm/Px5M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ukExwaREypnDJNbmqcXByb9e9fcvPSDQDv+HpekGxTPIjXfPe1wYE/ObEFhBvIbH0
	 tXeR5UokPXnn+ecxKuX5NicXV933elcAx7c0KjL2Psj1eRpxPlLRhFspaRExqGQnio
	 Qjc3qICXct3i6fahi1treS8wkACU6hqX7RMNvvmk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0206/1059] ALSA: aw2-alsa: select SND_PCM
Date: Fri,  4 Dec 2026 18:55:37 +0900
Message-ID: <20261204100649.614674994@linuxfoundation.org>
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

From: Jude Gyimah <jude.gyimah87@gmail.com>

[ Upstream commit bca568589ad118a9b0bac086760baee2a41976a5 ]

Several stanzas in sound/pci/Kconfig select SND_PCM.
SND_AW2 selects nothing at all.

aw2-alsa calls snd_pcm_new, which sound/core/pcm.c provides under SND_PCM.

  aw2-alsa.c:(.text+0x554): undefined reference to `snd_pcm_new'

4 symbols are undefined in all.

The driver can be built into vmlinux while SND_PCM is a module, in which
case the symbols are not there at link time.

Select rather than depend on: SND_PCM has no prompt of its own and is only
ever enabled by a select, so a depends on would leave SND_AW2
unselectable.

Reproduced on v7.3, arm64, with CONFIG_SND_AW2=y and CONFIG_SND_PCM=m.

Found with kreach, a static check that compares what Kconfig allows
against the symbols the compiled objects actually reference.

Fixes: 98f2a97f207a ("[ALSA] Emagic Audiowerk 2 ALSA driver.")
Signed-off-by: Jude Gyimah <jude.gyimah87@gmail.com>
Link: https://patch.msgid.link/20261113064614.15045-1-jude.gyimah87@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/pci/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/pci/Kconfig b/sound/pci/Kconfig
index a558362254019..fcd364c11a534 100644
--- a/sound/pci/Kconfig
+++ b/sound/pci/Kconfig
@@ -137,6 +137,7 @@ config SND_AU8830
 
 config SND_AW2
 	tristate "Emagic Audiowerk 2"
+	select SND_PCM
 	help
 	  Say Y here to include support for Emagic Audiowerk 2 soundcards.
 
-- 
2.53.0



