Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389246;
	b=IfjFFD+gNKlWCcyleD6pzUzmD2+c7UM5u9UW5Om/+YAXOej6wzIL8LXZq5EcfHnwQcUr
	 PfegBOmTsCQmNgYq3kazfBYS3FTDsVyokcgtaU5tFiTjUsPgRBL0M4AZjoIaPT1GVCs50
	 wmHCoSj1D/+aw4LDx+uCbWZpKEYjdvGNYZwjw8YMYWe1pHrB8SDTaKGg88S+CVsJdB5I8
	 DO1bm21N7TDAcmErFRhGqWdT3RGRTbABQooAxHMxLESaceo6e/2RpsbO9Q0EG18IODZcf
	 R5ee5TsbCJ3j+I0rz8lVL++Y/xpYlte4XizwYR3TI/lyExeBr7LowvKl1imXWif0o4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389246;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4QZfPHlu9lCbYVhfrj2SuQQXvELKBCvCmKLNmh4a7BY=;
	b=fJM0rPEeNdr8hkT3kPbESxV8NZ8D3ttcYRPXpldmnaxajVotRSO8AZ3ZoctyDS/AlW4U
	 U7HSk0vSLDqWn05eQKsk7MJT3+B0y24dIGGiNpf7NgE35VNSaq+39z6ysp1nqd4hvrPgU
	 VLA9svt5/oi5gxjjH+WGwpLi0G8urRWOWh00DQSTEMwuwUlYiLaow7sgtQxjM2Q0PVdZP
	 RV2PI7N6e4LX4oYltPM/7ZWhmQw3Tz0jRhOujrVI59AzzLlB99zt+jsyqs1hXKZ7/9sxf
	 h1iOvcC4p/sBB51dKnOU44EX/g4LkWwuHIP66vFvWP18DdWKxwLjkfsKidRwctT/2Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BPZ+a2ur;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4229606A32C;
	Fri,  4 Dec 2026 13:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BPZ+a2ur
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DB001F000C2;
	Fri,  4 Dec 2026 13:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389246;
	bh=4QZfPHlu9lCbYVhfrj2SuQQXvELKBCvCmKLNmh4a7BY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BPZ+a2ur4paZW3ut0KpqHoIYupUQTfHpeGBJMsf5Qlhdgk1IBvQjC9deQtT+UCycI
	 rzPQylsXg3aDG7DA0sk3rE5dcUZp7BSupvVQ0ksQxat2LSS9xBAmK+hgOgj0M97/6f
	 Uo7Kc7cUtr99TdZzOgMKmq20nHEPnl0zjYGTf6+U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Subject: [PATCH 6.1 0919/1059] ata: libata-scsi: fix the INC_512 bit test for SECURITY PROTOCOL IN/OUT
Date: Fri,  4 Dec 2026 19:07:30 +0900
Message-ID: <20261204100707.825856131@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
@@ -4035,7 +4035,7 @@ static unsigned int ata_scsi_security_in
 		return 1;
 	}
 
-	if (cdb[4] & 7) { /* INC_512 */
+	if (cdb[4] & 0x80) { /* INC_512 */
 		if (len > 0xffff) {
 			ata_scsi_set_invalid_field(qc->dev, scmd, 6, 0);
 			return 1;


