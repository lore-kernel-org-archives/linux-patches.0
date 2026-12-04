Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386563;
	b=B348Zl1Fxu6ZJwH9G9F898AxtvGEqaSbBmdT1/Hb4kwnZPCA5VwERLOpzF3mMZSyJOmW
	 3IqYEnG7SgJRjWWYptH7Co5EO67eSPN8pvbk92gf3pnolHHKwtSYqj9weKJKuzATMTgv1
	 rg0gUrBs30FmFw6b7z8Rsk1i1Z67UJxXlxKLn53jurHaEbpifdyKOt425LIx0SHF72iOb
	 xp1MYZZROnPOEtSv0G7/P4+5IKLkBE10T02pmfwEhDSddWHmOSNWMl2Nensz74bUCfATp
	 mNMoiruc+metuj9kzHffm7DIF9/5kiuz0W4mGYfjxJtGCOvmqGQKdHQzVSXF/vM+yYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386563;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7NhwGklveBGUCy+Bz51Cy0NozQuKivz63mfborX5q54=;
	b=BialstNAMXwHM5eq4ijsQycJP8oKG1qML1s83C88x16zi8KYRuAnS4cZWTPRyTtf0Qb6
	 nmV39+aht93n2471i5/nYRhZizZNiAusjBUVZwwcorfXwElw2hhytLqg3RiB/ki5Ckp0m
	 TMjqPgswMHkRebpR0O0U5QCwxbvcEt/dTUlH6hPMmATIf94vTQGCvL8F/yy2ddpgE9cLl
	 /wCAI3405oCZci2+wf2B59P5xlwg/WrnFKtwwwhsnT24XvaJeA8/m7wtcqr6b/JCk4Ks1
	 qvpxkjOc+U7jl54xMmavmKkH7V8I29iVrCYnegOmEHF9bT6ujNcHsV/xay83QdVZUuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XXrRanEL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CC2606A322;
	Fri,  4 Dec 2026 12:16:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XXrRanEL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A1971F000C2;
	Fri,  4 Dec 2026 12:16:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386563;
	bh=7NhwGklveBGUCy+Bz51Cy0NozQuKivz63mfborX5q54=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XXrRanELBqeIGzXROHdiLdk7deo9Quk1RmkiAx3GTn7BIopge+u+ycdI08lmN/GXM
	 QCU7TX9d8JLBlEbwRQTZ5E5nnlQ0kuT9XNtfpZy9Unu6WmYmv6SbExnUnES+ctDaPD
	 2IqFLDHFMN59BKQUKgJn8TKfAM6w8U9SQzi3G8C8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Subject: [PATCH 6.6 1015/1167] ata: libata-scsi: fix the INC_512 bit test for SECURITY PROTOCOL IN/OUT
Date: Fri,  4 Dec 2026 19:07:22 +0900
Message-ID: <20261204100728.644655758@linuxfoundation.org>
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
@@ -4150,7 +4150,7 @@ static unsigned int ata_scsi_security_in
 		return 1;
 	}
 
-	if (cdb[4] & 7) { /* INC_512 */
+	if (cdb[4] & 0x80) { /* INC_512 */
 		if (len > 0xffff) {
 			ata_scsi_set_invalid_field(qc->dev, scmd, 6, 0);
 			return 1;


