Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914193;
	b=Nq0jiXyavJ/ZutkrzrJS7rudAB3imHUjTrCimTU+9TsvQQC+7buiVTvt2G/hgoiaIg+D
	 eVF77SmTNRqepusooqJ86eRQlA2H1sVHKB3WBdRF251wjb81wbG+TtRNhF9xMm9zldEBE
	 Dnrz5Sk1h8D9zjEZS6oy1i9fErNuk4LQMkj3Urd8N7xb8BzXdWGTiWYWa6kYlDUg1RMi/
	 IJQLak17k1DOntzIaVsoPLlwxOoaxEo7HIm3zevDDBMAnUIK1uygezPIKgyqdEGMGEFcq
	 mYTO9AmwoQlMOeR1uALc4iWgUeWq7VbZ8Xfd0u8404YdzUHtB+i0ea6kx0i3/sHwolQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914193;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8gdFFAMmbfBPnA5t7iU5WsYWa97WiO5kP5tfwx0W934=;
	b=uodVtL67yavHTGuFX0EI6p58JY74OULO3oXRbSHAA9cmnFE+eXQg1MPf5iwCY9UFkCZB
	 f3RnB4rdDFJvfiB7sxneI6MBQDANJYXW6ZFHejUimX1l4SbWuGLFSpAGoFO4502ZMCyxv
	 CH2qnUs6jZFOXKA2pdXvvb1rsflsDLAbmvzHMFveGE/0d1HO9UagYyg/M/9HmeK8gjy/k
	 kJvfa3Xc1bYU5wCfQqP9EL1p3jrMh5Bjt3efzcdO1HTGJtLyBeIG6u2AFYw/JoNrWdZ+k
	 IJ0RX4SvGqMW1vGLRXZvZlGWnfawnlegLFF12rebl6ry/dbPpKvyzCqb43JynnwQECQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mtctorof;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327FC606A327;
	Thu, 10 Dec 2026 14:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mtctorof
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8579F1F0092B;
	Thu, 10 Dec 2026 14:49:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914193;
	bh=8gdFFAMmbfBPnA5t7iU5WsYWa97WiO5kP5tfwx0W934=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mtctorofjRCeVRUNMEM1spsKkZOn9PlHMci0aIS9MpJP/a+rN3mhKJboZd7o/4YgZ
	 +26LyXmJLszQOSueMbHAYa1bXsFRTEJWAwGREqXzRzoGTpcjT6jZGlJhIB8HjcEblB
	 sxlRS6zehV5h0EQdK63blLbRmRH6+w5r/2ke3jwQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 6.12 178/592] ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX D8WGKG
Date: Thu, 10 Dec 2026 14:34:09 +0100
Message-ID: <20261210134037.006351942@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>

commit 6112677a4669683646ec0a73d8e4919573490e86 upstream.

Add DMI quirk entry for MSI Crosshair A16 HX D8WGKG (MS-15PL) to enable
the internal digital microphone (DMIC) on the AMD Audio Coprocessor.

Cc: stable@vger.kernel.org
Signed-off-by: Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>
Link: https://patch.msgid.link/20261128205832.18165-1-jrodriiguezgmaker@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/soc/amd/yc/acp6x-mach.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -587,6 +587,13 @@ static const struct dmi_system_id yc_acp
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Micro-Star International Co., Ltd."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Crosshair A16 HX D8WGKG"),
+		}
+	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
 			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
 			DMI_MATCH(DMI_PRODUCT_NAME, "OMEN by HP Gaming Laptop 16z-n000"),
 		}


