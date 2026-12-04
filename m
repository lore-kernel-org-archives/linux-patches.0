Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380893;
	b=RzIVaH9AsvlK3kiaNH/Wz4+LTmrYh/SamDL+lzxGoE2HW0L3iEnnHCA1xwhrOesSSkN0
	 Pol/HeKp1vlJnP4gNvZIWgcXAbklYWGa25FAAmTZV5va9JO4MzaKatJ9geO5M6wdfVoKe
	 Kq01OxUA9T7VOSMwlfxCSQuzyFgXiSPyAMfbEMtBCIibKbhGeJ8tJd4pwNSvB1I96vYRi
	 8yHfgzx0n2HogITGo25lAjdUwKpunRO70t8janYVdaii1mBZsaReg7e39cK4c/VQE5EXS
	 eo+6COyP4O2RmyCR5MFOQQvWYnri9XTctgy8HmLoCPGu9VuMvP5MrLfDBXt/1FDkDdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380893;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=trq1YdltHAU1uyvddGsSY2LlGIZvIHN1VeGpEFFlbi8=;
	b=1MhWZYfWqIXxH1xkXxVPMhu/2xbzDOuhsT3yW9+dPAsyKKjd8b9tV7WsAbQwhKUx8jJ5
	 NhSqu34Y4xV5BKnk4B/V4e+lotZaog574eNBF068aAzqg+WyKjQeN+0XUYpFY8OKqSmRe
	 ckxgKQdENGXQmkq++leFxa3LfkbRCzsJzrf0MBKLN0RWh1mFVuMVc6IH0DCq+jz2AN+ph
	 B+Ve6vzZP8NslTLbfFZQ5TLfQWyFr/jjEXLYkN7feXE6kdIJHBWEv+TSaNc8eyXA1GE3l
	 zuf4Tdk3o9xRsml38dzdpYVIr01FX1ALCrGzT0EyeLZjFh/QzO0RBgEo2VrJDS7jN7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Grg3Ubcf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E651606A322;
	Fri,  4 Dec 2026 10:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Grg3Ubcf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8F641F000C2;
	Fri,  4 Dec 2026 10:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380893;
	bh=trq1YdltHAU1uyvddGsSY2LlGIZvIHN1VeGpEFFlbi8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Grg3Ubcf/8aQnm+vLXCM7QD+KzUmNEKuDyLRp8OEL+ZGnq+MQBHwVVFDomWI3HVPQ
	 S4LCZz4lnTEffkkgXACQIpXlIwfJn488BRglfDa2QorRnJUKs6xSJ3EYjmqHXDp9Ob
	 +Mlhvikb+f2myRg49wTlZoAzAVhvbtvYFvluKCLk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Justinien Bouron <jbouron@amazon.com>,
	Gunnar Kudrjavets <gunnarku@amazon.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Subject: [PATCH 7.3 442/742] ata: libata-core: Add max sector quirk to INTEL SSDSCKKB240G8
Date: Fri,  4 Dec 2026 19:05:06 +0900
Message-ID: <20261204100646.896397960@linuxfoundation.org>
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

From: Justinien Bouron <jbouron@amazon.com>

commit a12cc63129380a5364e787d92b30a3257f66c250 upstream.

INTEL SSDSCKKB240G8 with firmware version XC311102 runs into FPDMA
timeout errors when queue/max_sectors_kb is set to
BLK_DEF_MAX_SECTORS_CAP = 4096KiB / 8192 sectors. Similar to model
SSDSC2KG480G8, the issue disappears when setting this max size to 8191
sectors, thus apply the same quirk.

Firmware version X5A1ME59 for SSDSCKKB240G8 is un-affected by this bug
thus keep the quirk specific to firmware XC311102.

Fixes: 9b8b84879d4a ("block: Increase BLK_DEF_MAX_SECTORS_CAP")
Signed-off-by: Justinien Bouron <jbouron@amazon.com>
Reviewed-by: Gunnar Kudrjavets <gunnarku@amazon.com>
Cc: stable@vger.kernel.org
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Link: https://lore.kernel.org/r/20261116205430.44305-1-jbouron@amazon.com
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/ata/libata-core.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/ata/libata-core.c
+++ b/drivers/ata/libata-core.c
@@ -4204,6 +4204,7 @@ static const struct ata_dev_quirk_value
 	{ "LITEON EP1-*",		NULL,		1024 },
 	{ "DELLBOSS VD",		"MV.R00-0",	8191 },
 	{ "INTEL SSDSC2KG480G8",	"XCV10120",	8191 },
+	{ "INTEL SSDSCKKB240G8",	"XC311102",	8191 },
 	{ },
 };
 
@@ -4474,6 +4475,8 @@ static const struct ata_dev_quirks_entry
 						ATA_QUIRK_MAX_SEC },
 	{ "INTEL*SSDSC2CT*",		NULL,	ATA_QUIRK_ZERO_AFTER_TRIM |
 						ATA_QUIRK_NO_FUA },
+	{ "INTEL SSDSCKKB240G8", "XC311102",	ATA_QUIRK_ZERO_AFTER_TRIM |
+						ATA_QUIRK_MAX_SEC },
 	{ "INTEL*SSD*",			NULL,	ATA_QUIRK_ZERO_AFTER_TRIM },
 	{ "SSD*INTEL*",			NULL,	ATA_QUIRK_ZERO_AFTER_TRIM },
 	{ "Samsung*SSD*",		NULL,	ATA_QUIRK_ZERO_AFTER_TRIM },


