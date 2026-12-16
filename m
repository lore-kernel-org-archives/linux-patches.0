Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445118;
	b=jGL6eslt5HyAHtUDe/Mw8UB6UNkB6MJXbRj5w6rh5VfocLskzE7xltmN3xQo/bibR0cF
	 dBgksEdwB9rhYRfHi2x/ByKa3Y2kquMO+n940I/PghZZlecVSGM+NnogrzvfLwEqeLzx6
	 iXuZNd2qAgAOnVfw8peNZlw9FD3ib1ipfAE9a43cgTKcC1JJJpoefwQH/+M02TYby6IXZ
	 ANg+mlCDJNlzPv1kSvsR8K5outG85NGg2bN/tKoLjoUQirfjc/LYDuWrO/e4hYstRTrOG
	 rdXWScV8oEow8fsm4R3XKIKyyfZpPtGPLWzhq+6tBq6tc7X/JYLl+98DJu1FD63iZLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445118;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6Uigmcof83Rp59SISa5ZIfr0ffH+AFU/x4uGFwMMq/Q=;
	b=pa40WFXZ77DG46u6p9lpbSN+BMGf3/otZycXTcnUt2Jos7dlO1KuiBi0oXTvXe1h4DWL
	 Go8j0aQ2wiwPVD9TLO47gTbBu3Zq+zn0wX9vNqS8lhv6RjMYhN34O5vFYHPjwaTS1ApOo
	 QSiSywHx+rfJ3wFNICunJXG9i9PachfqgElqvVNV8tbUB/h+EdDSLQc/C7ZCYUsg3xlxH
	 sYE/s8/HQzQkbQi1Eo8ETx2SYvQCpxcT0XlyTP+7jlPE0Ub5PJtJkFlb+ZdcXp3/OfWzt
	 n5L5T4YFClTwIMbVqwb7Q27emeufvmfwsJNkkh4rUR6dh+PuTiuudROuBC2k16IxPsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IMFiVeN5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F98D606A31D;
	Wed, 16 Dec 2026 18:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IMFiVeN5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AADDC1F00936;
	Wed, 16 Dec 2026 18:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445118;
	bh=6Uigmcof83Rp59SISa5ZIfr0ffH+AFU/x4uGFwMMq/Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IMFiVeN5lcfrzyXny8wgu1z6UWsDoLR4T3VSXFj9RM1M2u93kmjts+xdA8KZu4nu3
	 rSNld6/095+CEgxlK5rpLcx5/cdo9K+SUC2DRhgdzKaOZr1m0tcV9u8VeMo//dLn2v
	 b8p+44FMsUK6sHnpF5AJgiwEpg7TwqrbYJpZXWXY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mohammad Harsij Sani <mohammadsaniac@gmail.com>,
	Niklas Cassel <cassel@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 345/540] ata: libata-core: Disable LPM on ADATA SU650 with firmware XD0R3C0F
Date: Wed, 16 Dec 2026 15:50:02 +0100
Message-ID: <20261216145255.862212498@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Niklas Cassel <cassel@kernel.org>

[ Upstream commit eca06bf5923526338291ef62501b359596d2ac9d ]

ADATA SU650 SSDs with firmware XD0R3C0F drop off the bus with NCQ command
timeouts when LPM is enabled. Disable LPM for this firmware only, as the
SU650 has shipped with several different controllers.

Reported-by: Mohammad Harsij Sani <mohammadsaniac@gmail.com>
Closes: https://lore.kernel.org/linux-ide/CACeOiPg=3_wY40upkFVkWQvJouomoTF6Ro+eL_DimkunYVSUFQ@mail.gmail.com/
Cc: stable@vger.kernel.org
Tested-by: Mohammad Harsij Sani <mohammadsaniac@gmail.com>
Link: https://lore.kernel.org/r/20261126142406.2753290-2-cassel@kernel.org
Signed-off-by: Niklas Cassel <cassel@kernel.org>
[ sashal: Used ATA_HORKAGE_NOLPM instead of ATA_QUIRK_NOLPM. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ata/libata-core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/ata/libata-core.c b/drivers/ata/libata-core.c
index e9dc65fad1c2c..4f6be94cc80fa 100644
--- a/drivers/ata/libata-core.c
+++ b/drivers/ata/libata-core.c
@@ -4112,6 +4112,8 @@ static const struct ata_blacklist_entry ata_device_blacklist [] = {
 	{ "ST3320[68]13AS",	"SD1[5-9]",	ATA_HORKAGE_NONCQ |
 						ATA_HORKAGE_FIRMWARE_WARN },
 
+	{ "ADATA SU650",	"XD0R3C0F",	ATA_HORKAGE_NOLPM },
+
 	/* drives which fail FPDMA_AA activation (some may freeze afterwards)
 	   the ST disks also have LPM issues */
 	{ "ST1000LM024 HN-M101MBB", NULL,	ATA_HORKAGE_BROKEN_FPDMA_AA |
-- 
2.53.0



