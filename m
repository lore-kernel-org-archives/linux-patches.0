Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380918;
	b=MOw5SBGCxHBoe/pISUzt2tg4wowCfP8xkexnIBxupOvTodU0xCRA5ZHJeOgF1+nX5hoz
	 teAs2KrKQaGy33WuQzHdvdWkw3LixqZiG186mqX351X7zVXm5Vv13iVNHBClE2JG1yZmK
	 Tmepf1s3GJ1r+FGV8BE7xxoHAZ/P97RPTg4gfSPX095q/LZ3Jr37lG4PAVF9IK6yZlZZW
	 vJPxCe2ZowQpZnIEF8X6ya0ALvY/MYB/FZ3m/KTIhwSZ/HA6XWBO2b4XOXZkdPxPWyfQ6
	 /JTxQpDVBSPyI0kjrhbqtLSaw5tL5h3yG7QRdsIuhcM8wcXw91RQYoCDlPFu88cUX5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380918;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=up41iSWS3HomLlwNGXXWuqKeLJUBmz1MMR9B4sC29K4=;
	b=ZbJit36e7Yz5Jq2mfl6L8mEUUGNASIWi3c9uH1aYafJoEHv13YYhO/3M6iaqlI8jPe+U
	 Y/NUUty7AM6aLbYiVVOsaNi2EHgH89W628/knCpTblz3V6lUaFboE3/m2ucrA+JD1ODtF
	 12yeVGkPkaWDpPT6u925ACChLKlPzQ4VkVSYxjFnS7JzrziRziZVCbrmD4leUuj5IDfqn
	 cAxFXboZJShU415HjYp7pYVmQQRAE/kiKZHzdWTxOUG7ty0InQZ19KayavB+tkqlZPbUD
	 pHONEj6yzxiufcXyahPNWQFykbNF5N4P9jhwVRK1gP2qeIaf+hQMCkTSnCimYqLs1jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lCD7C3fi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483A8606A322;
	Fri,  4 Dec 2026 10:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lCD7C3fi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53721F000C2;
	Fri,  4 Dec 2026 10:41:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380918;
	bh=up41iSWS3HomLlwNGXXWuqKeLJUBmz1MMR9B4sC29K4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lCD7C3fi7CFSwqGD4thFO4/G51gublNLkow9g/e0/fWdEQf/WYzzhmxssh8ICNhv0
	 HAt+k1K26s8TAb7pxxGYPzJyjWg2UrIF9VlS90JXp9MpOuOA9WHFPbdYIsg9mw8LYc
	 Lm0PJI4MokzH+8C+hHzJEx2oPWGiWVf9/ubPhg8o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Subject: [PATCH 7.3 443/742] ata: libata-scsi: fix the INC_512 bit test for SECURITY PROTOCOL IN/OUT
Date: Fri,  4 Dec 2026 19:05:07 +0900
Message-ID: <20261204100646.921081266@linuxfoundation.org>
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

From: Niklas Cassel <cassel@kernel.org>

commit e2954988bb987c1432806379f602573d2388df93 upstream.

ata_scsi_security_inout_xlat() tests the INC_512 bit with cdb[4] & 7.
INC_512 is bit 7 of byte 4 of the SECURITY PROTOCOL IN and SECURITY
PROTOCOL OUT CDBs (SPC-6, tables 280 and 282), and bits 6:0 of that
byte are reserved.

Test bit 7 instead.

Fixes: 818831c8b22f ("libata: implement SECURITY PROTOCOL IN/OUT")
Cc: stable@vger.kernel.org
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Link: https://lore.kernel.org/r/20261116191008.2954277-2-cassel@kernel.org
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/ata/libata-scsi.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/ata/libata-scsi.c
+++ b/drivers/ata/libata-scsi.c
@@ -4743,7 +4743,7 @@ static unsigned int ata_scsi_security_in
 		return 1;
 	}
 
-	if (cdb[4] & 7) { /* INC_512 */
+	if (cdb[4] & 0x80) { /* INC_512 */
 		if (len > 0xffff) {
 			ata_scsi_set_invalid_field(qc->dev, scmd, 6, 0);
 			return 1;


