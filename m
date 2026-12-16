Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439351;
	b=b2ChB6TzcTFKYSGwfJd80eZSKmOAdxJM+EGW4dRXvG/96MW28WLZVKx1PWFrLnw+e4Fv
	 yv7GHVvgkeiXtgoUChNM2m6FXf4/HfgcFDJhtX3mavWeJ88cryXSxDi63JJBbfVbv3SwT
	 cKV9y05D1DaPZGHtlvSU9KwG5Mbn7OVf1lbTKfZv0F5dCfgs0VlsRGVVBKPaz+xRtsyJd
	 otnRZBSkCmgAt/h2r1/5XMONfwTolLVvIdZRJMMHAaL73QgTJYkSVBBYH1vM76hsREvJa
	 xzKVYxiGmRSI5H0ctzgeEfExgI3bGF5hQndG/y0e7Hha1nxfDSG3nPDuMd0bnZhN3kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439351;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BUz8DHKVAJsA16JsDPokTRfrAaF0v04O3hhOBe//+GE=;
	b=cyyKJw5rj5FoWyKOQkvUrn38xBNJpAc+8l+q8p/kRA+s8Y3VEH6g+D04Yy9Rc1hWhJ4k
	 rj0evdypfJ4A3kBSWh27WZT4xn3YybF9bvDmKBfF3unbEO2XEI01ZXAMdcvsQRMBA8y+6
	 S7n4eWmqxuHR12hd1NN+BpR6DSB20Zxfr+7Dx+lTSHctVWYdW1BEK9oPbe1In7eHqMgth
	 m+Nk4k02/UzAbGt6g/zedP2fGoclHxxCeA86qboASdUmrjXBYa0znPoWqWlLwQ2tD+egA
	 RNE2pPvn/jNRdtbCUM6D1ImBDCi/nhomlArImne1/KQPmKBxSrq0Lo9yyz6pvVsCmuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dAJ44I0M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EEF3606A320;
	Wed, 16 Dec 2026 16:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dAJ44I0M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72EBE1F00936;
	Wed, 16 Dec 2026 16:42:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439351;
	bh=BUz8DHKVAJsA16JsDPokTRfrAaF0v04O3hhOBe//+GE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dAJ44I0Mjto6BKzyexLUabV5Qvwaut/IApZ/tGb9F/2hk+4H+kKPO1g2gjsBo5NW5
	 9+TPgvnNVS8T6kPfGyiYc/ZT+ajmDdb3GG+56DnIX0HTV+/PEPGf0mgnWtPZcXDkiW
	 f9C91jPlzAQsTqqeN5trcKBbE/5L9bgBYhQCpBY4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	keyborad hero <xiaoshifeng521@gmail.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Subject: [PATCH 6.18 665/986] ata: libata-core: Quirk INTEL SSDSC2KB480G8 max_sectors
Date: Wed, 16 Dec 2026 15:48:44 +0100
Message-ID: <20261216145344.842611991@linuxfoundation.org>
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

From: Niklas Cassel <cassel@kernel.org>

commit 948b5510768d82e9578ffcc7ecd1817c42c665a4 upstream.

Commit 9b8b84879d4a ("block: Increase BLK_DEF_MAX_SECTORS_CAP") increased
the default max_sectors_kb from 1280 KiB to 4096 KiB.

INTEL SSDSC2KB480G8 with FW rev XCV10120 times out when sending I/Os of
size 4096 KiB:

  ata1.00: exception Emask 0x0 SAct 0x7fdcf806 SErr 0x0 action 0x6 frozen
  ata1.00: failed command: READ FPDMA QUEUED
  ata1.00: cmd 60/00:08:00:70:5c/20:00:01:00:00/40 tag 1 ncq dma 4194304 in
           res ... Emask 0x4 (timeout)
  ata1: hard resetting link

INTEL SSDSC2KG480G8 with the same FW rev has the same problem, and is
already quirked with ATA_QUIRK_MAX_SEC, with value 8191 (sectors).

Instead of adding new entries, extend the existing SSDSC2KG480G8 entries
to also match the SSDSC2KB480G8. The SSDSC2KB480G8 keeps
ATA_QUIRK_ZERO_AFTER_TRIM, which it previously got from the "INTEL*SSD*"
entry.

Reported-by: keyborad hero <xiaoshifeng521@gmail.com>
Closes: https://lore.kernel.org/linux-ide/CA+Yw5V+C-Ok0OHWV-9AfbSf+EejH54Z=0aSQgmmcGKjie5KM6w@mail.gmail.com/
Fixes: 9b8b84879d4a ("block: Increase BLK_DEF_MAX_SECTORS_CAP")
Cc: stable@vger.kernel.org
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Link: https://lore.kernel.org/r/20261203141140.1480089-2-cassel@kernel.org
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/ata/libata-core.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/ata/libata-core.c
+++ b/drivers/ata/libata-core.c
@@ -4130,7 +4130,7 @@ static const struct ata_dev_quirk_value
 	{ "LITEON CX1-JB*-HP",		NULL,		1024 },
 	{ "LITEON EP1-*",		NULL,		1024 },
 	{ "DELLBOSS VD",		"MV.R00-0",	8191 },
-	{ "INTEL SSDSC2KG480G8",	"XCV10120",	8191 },
+	{ "INTEL SSDSC2K[BG]480G8",	"XCV10120",	8191 },
 	{ "INTEL SSDSCKKB240G8",	"XC311102",	8191 },
 	{ },
 };
@@ -4399,7 +4399,7 @@ static const struct ata_dev_quirks_entry
 
 	{ "Micron*",			NULL,	ATA_QUIRK_ZERO_AFTER_TRIM },
 	{ "Crucial*",			NULL,	ATA_QUIRK_ZERO_AFTER_TRIM },
-	{ "INTEL SSDSC2KG480G8", "XCV10120",	ATA_QUIRK_ZERO_AFTER_TRIM |
+	{ "INTEL SSDSC2K[BG]480G8", "XCV10120",	ATA_QUIRK_ZERO_AFTER_TRIM |
 						ATA_QUIRK_MAX_SEC },
 	{ "INTEL*SSDSC2CT*",		NULL,	ATA_QUIRK_ZERO_AFTER_TRIM |
 						ATA_QUIRK_NO_FUA },


