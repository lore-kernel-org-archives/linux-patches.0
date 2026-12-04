Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384578;
	b=KIFMnCu1XuL24Xh/CFZ0nEF9758SUMxVTiWo0zmPEMXmlvgQWSPwFpnmxRx6Jx2AfIcr
	 a1Sft5UndlaIQmHPiZ+DzSFZ0LtI7Icz/c/pWmZWY8zSHvayjJRNx8LzQC/Y7IU4rgBqc
	 basd9XU+MREuLYGgtL2KiskFyu+WAfsaZ0KL6aBOrzRieDq+KkiT5LHe1PYXptcR298AE
	 B4xrD0S1xOkFHpAquzrurmtSMrtUoOeKO8IaXNRI0qeEqgFVy+6b40igqTU3QFd3zHeOV
	 oQR+dTv8ZokH8riz26Y/aqIR8xVwpnuxrLo6ravKOfnXhw3QbM7ZvJ1HP5/gDl0oSjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384578;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gl3Ocl1c1r7WAc9GvebyiTmhooyXAuhR0toJ8WWPZ/A=;
	b=3/o3tZX9ZmZ/TZzh5U6lGeEQ2xerrMEcm773XQsMwrkr9vkyVik3Uqd24R+e2yXIdInz
	 qQPOJAGYThFPLvzm+EDa44kpG5WG96EJVa2dAxFTfvZECNgrZWQ3zZT/abQfg9eR2HbGI
	 F5pLj+5r3EV9tsQcJTIUAwLBdZ/fxrDSP8czVqxX3aAwdtHr6y3D25Bl2q4tGYZvDxA7Z
	 r0xLFak08k8ZlagRzNYIpMPRo1+ac1WDwwv5uVqGHhstYLRbA4mxT2kMOGySXSGyM89L9
	 1hBAjt26agp+frv1OTsbDD1kNHOLVv5s5dh3jGF61cpTBzGFUiubJ3Oy5kdrflM+5Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wGASzkIU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00FC8606A688;
	Fri,  4 Dec 2026 11:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wGASzkIU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43E161F000C2;
	Fri,  4 Dec 2026 11:42:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384577;
	bh=Gl3Ocl1c1r7WAc9GvebyiTmhooyXAuhR0toJ8WWPZ/A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wGASzkIUfPDfXmqraDgEfOL5fPeDD0On6NezfbaQXiuBioc3LSIpMsTS85mdn2Zn9
	 VTLivrX/MwpoWwo8+vAaiSUQcccP0k2q3eXiTVTPA3Xc2C7Ug5KO6bydYYPhPyiDFa
	 dJRuazqY7qj70z5ztgDTca5QHgrwyVzUZw3W9mBY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0210/1167] ata: libata-scsi: fix MODE SELECT field pointer for block descriptor length
Date: Fri,  4 Dec 2026 18:53:57 +0900
Message-ID: <20261204100707.538350135@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

[ Upstream commit a3e52dcf0fbaa1a103accef3e8861cdc250ee5d6 ]

ata_scsi_mode_select_xlat() only accepts MODE SELECT parameter lists
without block descriptors or with a single 8 byte block descriptor. For
any other BLOCK DESCRIPTOR LENGTH, it terminates the command with
INVALID FIELD IN PARAMETER LIST, and the FIELD POINTER should point at
the BLOCK DESCRIPTOR LENGTH field, i.e. at byte 3 of the mode parameter
header(6) or at byte 6 of the mode parameter header(10), as SPC requires
the FIELD POINTER of a multiple-byte field to point at its first byte.

However, the mode parameter header length and the BLOCK DESCRIPTOR
LENGTH are added to the offset of the field, so the FIELD POINTER points
3 or 6 bytes after the end of the block descriptors instead. For
example, a MODE SELECT(10) with a BLOCK DESCRIPTOR LENGTH of 16 reports
byte 30 instead of byte 6.

Do not add the mode parameter header length and the BLOCK DESCRIPTOR
LENGTH to the offset of the BLOCK DESCRIPTOR LENGTH field.

Fixes: 7780081c1f04 ("libata-scsi: Set information sense field for invalid parameter")
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Link: https://lore.kernel.org/r/20261103205448.931471-15-cassel@kernel.org
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ata/libata-scsi.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/ata/libata-scsi.c b/drivers/ata/libata-scsi.c
index b43fb3de1213d..57e7d04b98bb0 100644
--- a/drivers/ata/libata-scsi.c
+++ b/drivers/ata/libata-scsi.c
@@ -3979,7 +3979,6 @@ static unsigned int ata_scsi_mode_select_xlat(struct ata_queued_cmd *qc)
 		goto invalid_param_len;
 	if (bd_len != 0 && bd_len != 8) {
 		fp = (six_byte) ? 3 : 6;
-		fp += bd_len + hdr_len;
 		goto invalid_param;
 	}
 
-- 
2.53.0



