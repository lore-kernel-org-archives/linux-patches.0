Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911919;
	b=sBO5JWkMSCiZ41qsQGixXpMvHF2OZ9taerUWuTRH9774w4eVqqYe3b/OMfYJiHhSeZEF
	 FTtG0LSL0loJrsQoMHT+gJDWvdJt5CWC8HV6YhtBgYUr/kgR5hV2bQEOhOoJU/EwljWHl
	 fmvlf/BwAscCIEHSF/dC6BZ7mUdUfCRox2P1ncaqWTdFmxUIi6nOW+NJh47TY1b2oRWL/
	 HekDkgsKYMYZJpCNjTbyyJ/xLiIpwPZ4YK91W41H+ovr+BBxiRCiBNV7tjjRB+wpUi8dH
	 CCO9KTIcls2kOGfP9X/tx4bMkpH6XV2q+efcfz8Sk/Mz01h552aiyEIkmtaqYhLS3ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911919;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PR1eYKXcumjHYlyDfNUJV4jCsiP2YCknSXnmNPFcZu0=;
	b=usZKjD00H5i3dHvhwPmjnbh6tAbCEd8ehQR783o8jC1Ek84in0WGGOKNl0pIFtnnFWW5
	 g8BFNP0fw5eHTVxHDB/F1+WZLM2bw9Du3wrCL3zhs8s3vk0c1CuaFsqeK+VLu0iwcM+Ph
	 qh1pPMNs69hegcix2XNsl5nV2jeq5w4qhMz4wTjQjx8dSnHYq307iQ/urPwy1VZi59/mf
	 2Zn7Vg7YuZMORmQ3lK7Sr3MfTrw9oQss8BRpXTHiiIKCYwqG/+fjbgF6zmCXtksjXG0FK
	 rG6lp14o6HNPQ8Zwdf+oX+N7inLYqgOIXtRpE2cAs0jTBVEXWHqCA/Rw0CKPSydDCiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UTT5cPbh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9630606A336;
	Thu, 10 Dec 2026 14:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UTT5cPbh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B77C1F00A04;
	Thu, 10 Dec 2026 14:11:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911919;
	bh=PR1eYKXcumjHYlyDfNUJV4jCsiP2YCknSXnmNPFcZu0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UTT5cPbh49bte5jEK4LvwSozXDUJf1G6UQuPLLSUA5+sgdgE7csFPGd4XbMgegKkb
	 jSF1x7XNULGRLT17ibTAxkPFRSyT9aPOc8nsPKGPgO3Nr7jzGRT10pA8kIHdp5OMjZ
	 APdyHz081dvLnY+VHs7IIk7J1ZKZtN80mXzo4a+I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mohammad Harsij Sani <mohammadsaniac@gmail.com>,
	Niklas Cassel <cassel@kernel.org>
Subject: [PATCH 6.18 129/588] ata: libata-core: Disable LPM on ADATA SU650 with firmware XD0R3C0F
Date: Thu, 10 Dec 2026 14:33:21 +0100
Message-ID: <20261210134035.386523014@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
@@ -4232,6 +4232,7 @@ static const struct ata_dev_quirks_entry
 						ATA_QUIRK_FIRMWARE_WARN },
 
 	/* ADATA devices with LPM issues. */
+	{ "ADATA SU650",	"XD0R3C0F",	ATA_QUIRK_NOLPM },
 	{ "ADATA SU680",	NULL,		ATA_QUIRK_NOLPM },
 
 	/* Seagate disks with LPM issues */


