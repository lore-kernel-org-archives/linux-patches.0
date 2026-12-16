Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443397;
	b=X74H1c83sAxLyk5XAY1wBJJ7OfHIAV4elYsxDHASbKmptQxjkLHMnuYJD1KtiM9+dLwG
	 r/PvU0sgDoEBl4bCeuSaOACFSa6kLgYX5huOvQbd6dwPePvZaMClRnr4wvmipJzsshHLY
	 WieQYlzK1N5pYRtMrX/GLP7hSAtSjk+9r7cXXq9i0TymT2CUheyd0DgsSGh/WRvLo2Mt/
	 I99O6G/LBAq4NHe0i2sB2TclqBbZQgD9h6Y59Coclh7deOsMQkzw+Y0nxdNFkNYbQ7xEO
	 4R+eIyaLUjf6CfzN8L7zn/ApALI52gBH6YTKvPgrsvi/1pqbl2B/7EVOtLUksmh0+UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443397;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H+SXU+91x0x2RBUyPcmlr5m+vdzyH0e4XjXT7TGWYL4=;
	b=P6Mu0h+nr209Ul9yzM4AmX1RXoAgpa8Wl1T7ClT0BtYrIwAKQ3bsPRU2t8iqovx/hn9g
	 06/4y+eY6Lgn95mk9iBtpfWXDjD8lBFW4ntZOWuwlotupKLxM9sURTTJOFPpQAjSWbiQG
	 wxmMUyANuNAhQk480iebhD8glmRTKZBj4zZAv2zQaP2NTKs9KqBqT1EkqXUu1tyvkvHGI
	 ksStxh9mEQgILPtjHDU4paU2EQHAsIyryn0UlBmpOI6ExVzw9pmSVj3sdrBIItz7C5cDI
	 JbeOYKnm8qJ0YpjnzYbHvnYMD+Sc17Fj0aal7lLRGpx52rSL0c2OTLfrlL3eJro7BWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dsTFySpw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83CD9606A31D;
	Wed, 16 Dec 2026 17:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dsTFySpw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7C5A1F00936;
	Wed, 16 Dec 2026 17:49:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443397;
	bh=H+SXU+91x0x2RBUyPcmlr5m+vdzyH0e4XjXT7TGWYL4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dsTFySpwj/5o+1LnPWPtCk0zxop/wGhTia4nRtpiOXQfn6cWVonnQVSjG+JLNkUzL
	 aME8rx/NrXj+V+JIeyKBIPVZeckzxbkXbGZccayTTBHpkzyQLKJrftnDGUmv+IsAjw
	 R0pHuTicwZabZYgF27dnZMYEB+BRFtYE+8QdRF4E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mohammad Harsij Sani <mohammadsaniac@gmail.com>,
	Niklas Cassel <cassel@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 372/631] ata: libata-core: Disable LPM on ADATA SU650 with firmware XD0R3C0F
Date: Wed, 16 Dec 2026 15:49:08 +0100
Message-ID: <20261216145303.949291357@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ata/libata-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/ata/libata-core.c b/drivers/ata/libata-core.c
index ecd2ca117810b..ab0bc25582fdf 100644
--- a/drivers/ata/libata-core.c
+++ b/drivers/ata/libata-core.c
@@ -4170,6 +4170,7 @@ static const struct ata_dev_quirks_entry __ata_dev_quirks[] = {
 						ATA_QUIRK_FIRMWARE_WARN },
 
 	/* ADATA devices with LPM issues. */
+	{ "ADATA SU650",	"XD0R3C0F",	ATA_QUIRK_NOLPM },
 	{ "ADATA SU680",	NULL,		ATA_QUIRK_NOLPM },
 
 	/* Seagate disks with LPM issues */
-- 
2.53.0



