Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383779;
	b=EIyJNJPn58WnHn7Zz149uC3/xcOtl4NY247Z39X54FQHyODW8AuhLdimTT3EIQ66TR4h
	 NXUNEj9TFtP8y+FRIDAtD4o1dwBdpM5OtFuqe2LGAkzCBnJLtVtiUKSHCv4jTYc7btXf4
	 ITQS1KzSdxL2lJ1DbscF3AGy4vduwTh/7VXyf39bod0esLQu9aBISoQc9E8VX67qwJg/k
	 YiNd1Fr5CJ+dm/sAwJGGYLU8W5VYZwGUACBRK7t7gA0aGuH+B1NurPU9/5dTmnvhYPgJe
	 J62EP7a3CchJJrNrk0qKcq5Gma6y8t7FC4FskQIBgS3AEclkWceN6WNY4XsYPCyudwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383779;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7YlP9oN1ryrjCbXVGTThPdM0pXXJ+8mTFBB/+TwmIQU=;
	b=qDyFXJGC9oyS5OcViTR/q6Ct5eH9FhVRBD7vRa5Plv7/RmsGipZzTpUGeWAxY3nWZ6x2
	 H9ujtRvXCirSIBmxZUVuCOdwhxEQffRwOv8RF1MBG1ntxXM1L1QUSzdcBo67fsRTkFbYg
	 NEPqnzUTZf6h/jodiEBye26QjZPFbRilzeuooXjPykPzhXcmsDbxn4fdVHjO09OPK6e6+
	 9zA9hTvGTIgJw2/P13AsBdP1+X/VhPoge2i5IEzKrbwoxJKa9cMDYn8oYdkKORkNdvGCi
	 VZoxhghDNTA6tC9J0r6W5lF6UiEtk/u1rX3MTZmURkxOUxOutut32nZ5oVYVergvRoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bDFDbWDW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88082606A322;
	Fri,  4 Dec 2026 11:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bDFDbWDW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29D721F00931;
	Fri,  4 Dec 2026 11:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383778;
	bh=7YlP9oN1ryrjCbXVGTThPdM0pXXJ+8mTFBB/+TwmIQU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bDFDbWDWqTghtwynvwpRcGCVbUCmkFTtiqXoRyV81HFIyvo7Crq7PbRNphzEc1tvT
	 eTLoAIbude8ERDLSdMTlXm5QPOoByCj3RqJkWxDLR7QUUBrFmTs1R2MWMF2DK7XeEo
	 xSyS+GMCUq6+G03D/uV7aO+boT+a3ExA6th3359c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Subject: [PATCH 6.12 363/555] ata: libata-scsi: fix the INC_512 bit test for SECURITY PROTOCOL IN/OUT
Date: Fri,  4 Dec 2026 19:06:46 +0900
Message-ID: <20261204100623.801024491@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
@@ -4485,7 +4485,7 @@ static unsigned int ata_scsi_security_in
 		return 1;
 	}
 
-	if (cdb[4] & 7) { /* INC_512 */
+	if (cdb[4] & 0x80) { /* INC_512 */
 		if (len > 0xffff) {
 			ata_scsi_set_invalid_field(qc->dev, scmd, 6, 0);
 			return 1;


