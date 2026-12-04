Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380203;
	b=m3MZ+tbH5YxwShZ6XSdEvUS4RXna6JIfsTZTmq86iKru2HNJjP1CRQu+BNjvaTLbmvNQ
	 vu5O7jHAdc0nCctye2adCTW0vOcVMNTg1FWjXt5fBPdkXD5rUAhD9edf6GDiCEfY0XZmu
	 TuHu776u2tMuk0+ssX10sjRFSEhmQA7NP31DXIT7wyj7TO+cUcZH+V3dPxE9i2vYMxLYI
	 syGL9THOOySvwVN9/tZKr+9uOPu9qp6UA+lBOjGK+k9hsvWm2neHphrv0ZvQXxMRzSeHW
	 v8lDDDyjb6h2Dnyg2SI+x8uU4Odx0/3ask8F7ICzOamfTLdDPeJpTNjJVDSotwrbYiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380203;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ilrLXD5a31XmSmjy/JsJKQOTdO8hHiH1CYn/oGZ/gh8=;
	b=25TzjoE8zglZ6Fp5pynO7JWldK5Sc8JAfJ7xKKwGNuob62w0XGDYY//icehYoVTsh5eq
	 nk4kPjJQm5zmf9hSKB65o6ctqafaYgLy9nMMG7E+x9NW6nFFXD4mWTCkQLK3aofDkERye
	 m0+G3irOFJhDDjE5TAezu/FId+LKozSKbeTnG8M0v53N5MgJaKFgP/UhgDkOc/Qvpg4NT
	 65ySX7i83MqU9F2y8PCGnps5+jrFI9weWlc8Pq57q2rwwEh/OWxgkqFlmTQQUZMRjb4EC
	 58/p1P5r7Oc8qdmZdDTsAZKWmenX9Uwo2iCDlsEer9McOfO1LMMjSKuei5sgrbDoyBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=enXkMtoW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F401A606A322;
	Fri,  4 Dec 2026 10:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=enXkMtoW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DD811F000CE;
	Fri,  4 Dec 2026 10:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380202;
	bh=ilrLXD5a31XmSmjy/JsJKQOTdO8hHiH1CYn/oGZ/gh8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=enXkMtoW7ecYKZQqdSh6z6c40pA+ksUzu3OKRFyYLS6TOSzwOtzlha8VCWYHrIH9m
	 oBsQWuB6jTKDCeK5nWgkgz7LCdDLbpWiZWDySsp0c4facH/UDkXA8fSpNtbVQpg1NA
	 EbRA/Te5VPrOoe7DkgUVLAw8HB2AvDm4GaMAYimY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christopher Snowhill <chris@kode54.net>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 170/742] ALSA: usb-audio: Ignore trailing whitespace in quirk_flags
Date: Fri,  4 Dec 2026 19:00:34 +0900
Message-ID: <20261204100639.614439695@linuxfoundation.org>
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
index fbda7fa543ab0..263ae8c9851a1 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2776,7 +2776,7 @@ void snd_usb_init_quirk_flags_parse_string(struct snd_usb_audio *chip,
 	if (!val)
 		return;
 
-	for (p = val; p && *p;) {
+	for (p = strim(val); p && *p;) {
 		/* Each entry consists of VID:PID:flags */
 		field = strsep(&p, ":");
 		if (!field)
-- 
2.53.0



