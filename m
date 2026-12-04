Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382323;
	b=Vbd4bXcD+Bd2M4uTSkn9djoztFJ7J5fAU5U55eztS5zRZ+kw7OuQMKCBJe/Ne6Jqvmca
	 Vtl2qq/OIPgdL9CDGOxioKWyeX6xhOfa+QxactWXg+B3KFh3njaJbtKlLKmdvJJ0wh8+f
	 kt+3rImnpCubPIKAFmol57Xyf1BKRPtinUbqYIY1dNKCRMB0hZJFDoqdZ/0YRvrkMDrEH
	 Q3n6Ay4c5dkz5AfkTKpNsmSl/h7GtmKMObtMg2U0dRVswFzsL8uKdxQBK0TJSbmOO+scs
	 AF2qldjZA4elErTUOIDyYGpCQqdoj5j1UU4xUqSgqAaUY4iE50g2dtES9yNUt6b9TPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382323;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nnRCjBzsi0SrCQblag7SF7zHZXwf7PhjMDm3JoQB5Yo=;
	b=c1/IMEzOG+0pSiz8lRSj4p5h0AsUcgEgg/FD2hnzTWzpb5Bor8ku3PAR6o3fvg96Hy7g
	 yPhiZ2OyDAWMboszZA0uJ72uydv3gdAEwxrZC2GxPvteY7FISxa6uSxGJ7d0oO6X7zd95
	 J17eXMJ+jyT9heFP+3Z6S80BlyWMFt/TJf/dT9yT2nHvsZAyqHJdv+HHJkZ58TJUpgaaE
	 EjCwhEVtM4zTV7EhL2PEH1p6LtNJn3aw5343dwxjbjkATQQ68cSnjWT9ld6l1WwWBODng
	 jlpEi47vC0bfGb85TwPN/KB5DJ/xdw7i+ZH94xlmiLC5OWixTCGhO1mdasgE840qp3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IW788A0w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E23606A322;
	Fri,  4 Dec 2026 11:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IW788A0w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4215B1F000C2;
	Fri,  4 Dec 2026 11:05:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382322;
	bh=nnRCjBzsi0SrCQblag7SF7zHZXwf7PhjMDm3JoQB5Yo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IW788A0wL/C0vdwoZMeEYpHJ9DAfKyw80qCNkvpuaHT+3iCSfpQxd1vX/P2uxbgJA
	 I3Uci+RDZxY0y7yzzb6Kbnh8OmpsonIxzZj70tRoYEEoSdQpWh9r2keaYNWglfNZnh
	 1S6oH+49PIBu2AbUeg/LZ7RPcPRGu5bNQctBmVXc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Justinien Bouron <jbouron@amazon.com>,
	Gunnar Kudrjavets <gunnarku@amazon.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Subject: [PATCH 6.18 402/703] ata: libata-core: Add max sector quirk to INTEL SSDSCKKB240G8
Date: Fri,  4 Dec 2026 19:05:01 +0900
Message-ID: <20261204100638.521937667@linuxfoundation.org>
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
@@ -4131,6 +4131,7 @@ static const struct ata_dev_quirk_value
 	{ "LITEON EP1-*",		NULL,		1024 },
 	{ "DELLBOSS VD",		"MV.R00-0",	8191 },
 	{ "INTEL SSDSC2KG480G8",	"XCV10120",	8191 },
+	{ "INTEL SSDSCKKB240G8",	"XC311102",	8191 },
 	{ },
 };
 
@@ -4401,6 +4402,8 @@ static const struct ata_dev_quirks_entry
 						ATA_QUIRK_MAX_SEC },
 	{ "INTEL*SSDSC2CT*",		NULL,	ATA_QUIRK_ZERO_AFTER_TRIM |
 						ATA_QUIRK_NO_FUA },
+	{ "INTEL SSDSCKKB240G8", "XC311102",	ATA_QUIRK_ZERO_AFTER_TRIM |
+						ATA_QUIRK_MAX_SEC },
 	{ "INTEL*SSD*",			NULL,	ATA_QUIRK_ZERO_AFTER_TRIM },
 	{ "SSD*INTEL*",			NULL,	ATA_QUIRK_ZERO_AFTER_TRIM },
 	{ "Samsung*SSD*",		NULL,	ATA_QUIRK_ZERO_AFTER_TRIM },


