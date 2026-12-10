Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910516;
	b=i4eD+4+1dpmGFisW8Rwphopk4MW0MaISwHWMyszcv16+wGUqTXOFR8Iz3vruu/kLYo3N
	 TqsnGOxyb+jFxz9PoWceBOyOWKI4QesLBhyXgZN2njDC7G1XpEhTkf0jgwQECaSiX5w09
	 0b9wqKKMJZWTy7YT5pth22fQuPFjgxE4bpEICsnI9dMHhESuBwVy6daBBDfDYmWTX9ICV
	 gWsxF+5U68V9gsnEEZtgzdXBLEYzcXGiPVdPmzf+3gR6Ao3rdUhq6lXVpPTXn8u/NK3cB
	 2ysiDq/ZvjADkpGOCGQMuy+V04L1TVUPAW4wyGd5Ca+lEenaI+B+JcYeDWieVIylkaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910516;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/iF0mhyGIC5CFqhCGRLw+T+qfEixIItWsP2O2kyPi9I=;
	b=5nkgk/mEOQaYpwIMJEolsgH6DTHgDufmEZGy4bG0SNd7wu6xy5sjyrmCS1UdpRKI2O/7
	 5tnrqWZAfUBHRZ18ZVu3Ho6ho2j2dgmUEpl4RJm7ucR1y9No/1kLGwkJ0WZ20UN1XZ6Wx
	 olnONIIsBIah/lUYqZyzUeIlJLgT0bhrUYSDgS8CZ92forvUj4qxLBhNw5goPwfJqq/jB
	 1Pdagm6FwA2pUVTO0B76Nr6VXKSKRbJIoIkWv96ps9g+/1/ox91qd1p9abyoW81yau9cI
	 AEqbkzfPTG+F92nkHVps0VuoAzHK3ck66Keuq9f86i15pFgT2y/16eyYpB8r3c9DvGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZWqCbKy2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D3E606A31D;
	Thu, 10 Dec 2026 13:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZWqCbKy2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5F961F00936;
	Thu, 10 Dec 2026 13:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910516;
	bh=/iF0mhyGIC5CFqhCGRLw+T+qfEixIItWsP2O2kyPi9I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZWqCbKy2bDgmm3R0VK/rXrfG61beL8z31zIsB/9HQWVjL+rhW0TRBMRgnRyUjGd9Z
	 voIncg1YkAege3Qn3FuFxZycxNnw5ZwoXg/IQj9Y7ijy6+ilUEkvzD1uye0PyOK/UK
	 UsMeGK8JIbTj/rS/YXhpZo786E+4YmErHNp0aOv4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mohammad Harsij Sani <mohammadsaniac@gmail.com>,
	Niklas Cassel <cassel@kernel.org>
Subject: [PATCH 7.3 140/509] ata: libata-core: Disable LPM on ADATA SU650 with firmware XD0R3C0F
Date: Thu, 10 Dec 2026 14:34:47 +0100
Message-ID: <20261210134027.082002286@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -4305,6 +4305,7 @@ static const struct ata_dev_quirks_entry
 						ATA_QUIRK_FIRMWARE_WARN },
 
 	/* ADATA devices with LPM issues. */
+	{ "ADATA SU650",	"XD0R3C0F",	ATA_QUIRK_NOLPM },
 	{ "ADATA SU680",	NULL,		ATA_QUIRK_NOLPM },
 
 	/* Seagate disks with LPM issues */


