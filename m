Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381883;
	b=eJ5TctJFg48dxQRXroV+91o69mtJz/u7VCybf7gG0E0paJuLfflUdsZBF4emrRjkB0YO
	 AGmO5n3vVPCaMcf6QVdwuAFdyWsmbSXE9H2hnQE4fyqot9YGOBIa8rfy80IsfR9SHEEca
	 q8fJFdtqk8nj/rTWVo+J4xbBZ8aQCeGWhBiwXrU79JtaYBAQH6xQxSoK2dVZ844886tH/
	 eMPqBrz6DxsvMBNLYJg/YG6f54RhhnX4eysa/1WdtZAUTNZjewRwCr4yEUb5g0U9bRc9L
	 ZAVOCD4G1FVRj11sxEUW8ZrcnPs3uA2sIAIaAXZrIHLvccNhMSElHBt2Fpf7wMQ/d5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381883;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7qykmub33v+iZumfXVkxYdhP6z+qlqm9jmVH8KJ/K90=;
	b=aYynlGc7T6J2/MAf4kaiiG5zD5vr3cowPVBT5HsVVYiM4nWBkPmrxFMemwCyCtHS970E
	 Fh1prODkYH7yBtPxoVd7Gs3NVSpBUDMXBZgHfGysXJiY7fMxqWEfwZCHUv4Csx1e/SV+t
	 0ztHzjt/Ic0bhGkauZ0s+MdwAclag8NQd9qBZlDm5P+T2a0Q57yTFWqcCiCzPI7W2FiaO
	 52k8kuRVWDQKEG4etkMPjpGelnkZ7pQNvn5XBN9xJXosU4gpiaAU4YHfSrBXdDTeRhwdp
	 gYiVDhwRMQEvtwdk1Bps0LgmG0ISMV/HZ2/tJIQrHfaQ1LEWY0UMUS7N3RdsrjpBw3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IXKuphp6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB3E606A32D;
	Fri,  4 Dec 2026 10:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IXKuphp6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 080AA1F000C2;
	Fri,  4 Dec 2026 10:58:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381883;
	bh=7qykmub33v+iZumfXVkxYdhP6z+qlqm9jmVH8KJ/K90=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IXKuphp6Q+pNuP0Rm3zkLHHQJeYQRGWpXfqmukwddZAMdCJXKd4aTR1cKtD6NSftw
	 YkYRizq8PmNjDqjKc/jUejjWTKcqA9+4gZL13dqSVhuLz/57BCb/mMtD0eZHVq5wDH
	 qdw8JjmpFK8DVkYOh1aJBlOIsgvlGo1YLrdOGllw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christopher Snowhill <chris@kode54.net>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 214/703] ALSA: usb-audio: Ignore trailing whitespace in quirk_flags
Date: Fri,  4 Dec 2026 19:01:53 +0900
Message-ID: <20261204100633.532895089@linuxfoundation.org>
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

From: chris@kode54.net <chris@kode54.net>

[ Upstream commit 9d30450b6ac8cfc827be3d38f4f5ee86f68687ad ]

Writing a flag name to the quirk_flags module parameter through sysfs
with echo leaves a trailing newline on the string. The parser keeps it
as part of the last flag name, so a valid flag is rejected:

  snd_usb_audio: unknown flag SKIP_IFACE_SETUP
   while parsing param quirk_flags

Numeric flags are not affected because kstrtou64() accepts a trailing
newline. Strip leading and trailing whitespace before parsing.

Fixes: ffd586126a82 ("ALSA: usb-audio: improve module param quirk_flags")
Assisted-by: AI
Signed-off-by: Christopher Snowhill <chris@kode54.net>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261120120356.10909-2-chris@kode54.net
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/usb/quirks.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 01a5564eda7af..139efeb95d47b 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2602,7 +2602,7 @@ void snd_usb_init_quirk_flags_parse_string(struct snd_usb_audio *chip,
 	if (!val)
 		return;
 
-	for (p = val; p && *p;) {
+	for (p = strim(val); p && *p;) {
 		/* Each entry consists of VID:PID:flags */
 		field = strsep(&p, ":");
 		if (!field)
-- 
2.53.0



