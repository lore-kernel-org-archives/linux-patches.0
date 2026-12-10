Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914187;
	b=MqySj7+jKkQ3hervkLC7YlPHlDLOfapwCUu4CDZ0AGIxBO/gV29OX6QeA+IECxkCtNcT
	 TEJPr72Vo98grV/LkzFxVqSjfRs37HE4ECBlSuCqw6Mjr6ZMcsRLlvBxXKF2M8BOipefo
	 tlPvWwtA3upYEaG/5rX/uNr+0fXxgcUw9H12eMPbOHAO8FguO9uYue3rTIOqT+hFc6h+n
	 PP7Gc3J9JPGezOkSwOzBPaUlpx+wDN9CQc6xDQjIRRYCuSRvpktTpxXIQ2hJINV/HhDSI
	 0aGRG3KXrcn9FHB+HFvzbJMPaS5vUiZMT4tJLuDDnKqf5Zo4RU3yN/F81Bw1++aIzzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914187;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cQLq5mz0OgwtmzMPV91qPexzXbpG/pe2X7BbtTN0kyY=;
	b=vNgD1ryGW7yjCpOd/aEvUw/xLSGYAAblTrJPR/4eqNayfwMRq1iAgTyrhB0eXoN7JCEf
	 Z+Yr8BB8WYXebHGG497fuljR3aBpW9Ni/BCK2hFsaCIx7tXSy8jm9e1ObQ/Hmit53wwW1
	 f9l318T6UdMuxjFoOsS8n3UWhnxnT1wWqKyReSPRlZmYORrcy4oJF5TjjfueoI4E3Q55y
	 pK68YQm1ctDBm+K6FLpeQbhQNrQVPnxI2U1lr+2Ubpwev1mr5Kk2sZDv/AcUa3+vREiPP
	 EjvfX3QlRqdMK4TWc7z1vmUVY6PeyW9JHxbwo25m/Dum3NGNq+I83aUaQMhSe87DLAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gFjL85ZP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8FE606A31A;
	Thu, 10 Dec 2026 14:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gFjL85ZP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE7AD1F00A11;
	Thu, 10 Dec 2026 14:49:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914187;
	bh=cQLq5mz0OgwtmzMPV91qPexzXbpG/pe2X7BbtTN0kyY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gFjL85ZPF2mNMHEBuTanSGxvlpuX+RPthOIEr2EkfsAMOUpYlQqpdKO6aSBzFoJ3/
	 cpS4dHP7AC/GtXMyPasNEluqNz5w9hOGWGEAqMaptI6RfnV4c8DwCrJT86DRiI2jdP
	 Rk0dWH/LsfwPeKgGL3qSbGSWrVwiGJl9hXmjg5zY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mohammad Harsij Sani <mohammadsaniac@gmail.com>,
	Niklas Cassel <cassel@kernel.org>
Subject: [PATCH 6.12 177/592] ata: libata-core: Disable LPM on ADATA SU650 with firmware XD0R3C0F
Date: Thu, 10 Dec 2026 14:34:08 +0100
Message-ID: <20261210134036.981910922@linuxfoundation.org>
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

From: Niklas Cassel <cassel@kernel.org>

commit eca06bf5923526338291ef62501b359596d2ac9d upstream.

ADATA SU650 SSDs with firmware XD0R3C0F drop off the bus with NCQ command
timeouts when LPM is enabled. Disable LPM for this firmware only, as the
SU650 has shipped with several different controllers.

Reported-by: Mohammad Harsij Sani <mohammadsaniac@gmail.com>
Closes: https://lore.kernel.org/linux-ide/CACeOiPg=3_wY40upkFVkWQvJouomoTF6Ro+eL_DimkunYVSUFQ@mail.gmail.com/
Cc: stable@vger.kernel.org
Tested-by: Mohammad Harsij Sani <mohammadsaniac@gmail.com>
Link: https://lore.kernel.org/r/20261126142406.2753290-2-cassel@kernel.org
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/ata/libata-core.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/ata/libata-core.c
+++ b/drivers/ata/libata-core.c
@@ -4147,6 +4147,7 @@ static const struct ata_dev_quirks_entry
 						ATA_QUIRK_FIRMWARE_WARN },
 
 	/* ADATA devices with LPM issues. */
+	{ "ADATA SU650",	"XD0R3C0F",	ATA_QUIRK_NOLPM },
 	{ "ADATA SU680",	NULL,		ATA_QUIRK_NOLPM },
 
 	/* Seagate disks with LPM issues */


