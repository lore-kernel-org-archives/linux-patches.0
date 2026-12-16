Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443394;
	b=ySHbAv1eI1vmQgyvuaNsSk+6h56K/8QNe8bQaTOX8YW18LVdwu90cvGBjCsF9EOfA/jC
	 /PHBVh2iVwVRGS+su2Ra6NmLnVlzIwSD2BcSbi9UjLcWdbT0lV0uyH/XJgN1FQYnlG7G3
	 gOTK9WFPwWUKKzb6lwPbm1dkQdyPTUy0Hlk8vIJFw+aYi1MvLsq9b60+7W+wwnGtl3B2J
	 rLzbepg1zVSuqkFcAl7JeYguJpekjQpj7i5uB3ptqLOMGLfd2yNvbF+YRtnkBATZ21k7f
	 A/jVYs8c0QmPK3YKj7yj0WoK4LfOXWvKea1CTgkkckMdExi2KSZwKXxnJ7j9a+f97Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443394;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ug4lrkU3p1i9X1wZ9JuUgdru2S664ef7hEWSAwokSf4=;
	b=DEsb64Xk22LEF81JzunA4f0Yrq1MX8XxDChrBTB/ht50LZSX5vFGVen/SooLtAZhPWM0
	 YsyDEjLSo+iW+Fmzmlbmt9iBWLxOfSqC9WTpLrnUoJcHVYriZkyGYRhqVv/d6Yj0UVdZu
	 BCAt1bNTFojAz7TcwaadJLMj8Z8MBDnPxHwio70gxekOKkPmKjZlV914irbqahjutE58B
	 b0FMVy+eGyIPXFOZJ/LN3P5ktTua/OlXOiPuF7IMx8nQrY/shLgvC5qGp1doGAyuabAd/
	 MKi+dsOTKTXl8i0VtmhHuDcAICCihz3TxgHZCEsbaNwOSZRwDHSulZ5kn2IMiJRi2Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0lgytw7U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9D7606A31D;
	Wed, 16 Dec 2026 17:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0lgytw7U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 153841F00936;
	Wed, 16 Dec 2026 17:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443394;
	bh=Ug4lrkU3p1i9X1wZ9JuUgdru2S664ef7hEWSAwokSf4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0lgytw7UmLk5331ml7UggA16OFwI9C/Pd+zhVvCjWHxXl6oMqtdOGqfPqLe/qiqV3
	 /k5hRdQvuoE4AIKNhmcEYU3WuCEcbtM0ToAegEWoDQseASRdUakqkYVvkCJX+69gkE
	 656pk0LIbR0AyfwPzk/eUPoJsSx+OFz+ueD+jpbY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mohammad Khaled Bayan <mhd.khaled.bayan@gmail.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	"Martin K. Petersen" <martin.petersen@oracle.com>,
	Niklas Cassel <cassel@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 371/631] ata: libata-core: disable LPM on ADATA SU680 SSD
Date: Wed, 16 Dec 2026 15:49:07 +0100
Message-ID: <20261216145303.924220042@linuxfoundation.org>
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

From: Damien Le Moal <dlemoal@kernel.org>

[ Upstream commit ce5ae93d1a216680460040c7c0465a6e3b629dec ]

ADATA SU680 SSDs suffer from NCQ read and write commands timeouts or bus
errors when link power management (LPM) is enabled. Flag these devices
with the ATA_QUIRK_NOLPM quirk to prevent the use of LPM and avoid these
command failures.

Reported-by: Mohammad Khaled Bayan <mhd.khaled.bayan@gmail.com>
Closes: https://bugs.launchpad.net/ubuntu/+source/linux-hwe-6.17/+bug/2144060
Cc: stable@vger.kernel.org
Tested-by: Mohammad-Khaled Bayan <mhd.khaled.bayan@gmail.com>
Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
Reviewed-by: Martin K. Petersen <martin.petersen@oracle.com>
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Stable-dep-of: eca06bf59235 ("ata: libata-core: Disable LPM on ADATA SU650 with firmware XD0R3C0F")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ata/libata-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/ata/libata-core.c b/drivers/ata/libata-core.c
index 2a3fad3d8cdd9..ecd2ca117810b 100644
--- a/drivers/ata/libata-core.c
+++ b/drivers/ata/libata-core.c
@@ -4169,6 +4169,9 @@ static const struct ata_dev_quirks_entry __ata_dev_quirks[] = {
 	{ "ST3320[68]13AS",	"SD1[5-9]",	ATA_QUIRK_NONCQ |
 						ATA_QUIRK_FIRMWARE_WARN },
 
+	/* ADATA devices with LPM issues. */
+	{ "ADATA SU680",	NULL,		ATA_QUIRK_NOLPM },
+
 	/* Seagate disks with LPM issues */
 	{ "ST2000DM008-2FR102",	NULL,		ATA_QUIRK_NOLPM },
 
-- 
2.53.0



