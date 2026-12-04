Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382325;
	b=w0FOvDrjgTlabx4qbc/4QCNNOp5fbCFiw2L37TUqhHQGQ3yCBcFkW+uqUiS1aYVXM2e+
	 8ZwfB/1fwS8UaDG7RFvgczw+Qby5TeP9aGS9q93GRQllP2+NyZAVJXY7kMAkwQh/BbCv/
	 zDj5/5VShy2OmQf9Dv1fW36/tMYMoBQzOo6Xzi/yDoBTmkRniD8tz6wVXjQENOTiv7uV/
	 okBLQuo3SujhSlL+qOVUSV/8egp3kK1uzDL0MW7IcQBcYOGuCecBBBjb7i2fxStPjcgRR
	 D0d25ThIWqiPqnbjhSFl32lNa4vlh0QW9vQ/kkyaYJFM2dznlb5RUpjx/r/WeqUBL7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382325;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h7vdWB5Ms7QAIXiFS5Y5zf7RYwQz/vJTOLlevXJ25bI=;
	b=nHOOrejiB3V3ald4gjsAAD5CKnN1ruXayglkhSHGiwG+qsZQ62zuwedfG+5INW5kLuOY
	 GcsIQ5KAei+JeZJFKe3sJ0DggaBTaTgmq1rrfqqigQKss9ae9OL02Xi96GvAfPgiNgZ/a
	 twarJfdJjBkuL0OYPF3ot1VeXBprn9p+nm/oMZt7RMPH+7Mqa195ikucFl0Bs6tG1Espe
	 lhyeYibmw5DI6l//Lgvn/b8MSyIsUQx543evdvKk/KuqWKE6yI2BzhY9qEHhF+ra08Ymr
	 V5LlKkxw4p3q9EYLDq73i9TRdQPCudQSnfjQiPJzo9TqBy5GEWWGc6SgdUTTkbJNqNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nPMglp4X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1301E606A322;
	Fri,  4 Dec 2026 11:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nPMglp4X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F2DC1F000CE;
	Fri,  4 Dec 2026 11:05:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382324;
	bh=h7vdWB5Ms7QAIXiFS5Y5zf7RYwQz/vJTOLlevXJ25bI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nPMglp4XFL8XxC69FSPKg5GtvtzwSRPYfZ1UIlTuFnlJy/vM9CMgFlttza5vO63XX
	 DglXuq/Qtt4VDg2Rie2ZeWx90WEjBcTZj1tXTcSc2yAaiv1IEOqkLI06IlL1v24fJi
	 EadlsTHN2DB3KEzn1Af8Mt/o7WjSbFFtPFRnajmQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Subject: [PATCH 6.18 403/703] ata: libata-scsi: fix the INC_512 bit test for SECURITY PROTOCOL IN/OUT
Date: Fri,  4 Dec 2026 19:05:02 +0900
Message-ID: <20261204100638.547387581@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
@@ -4473,7 +4473,7 @@ static unsigned int ata_scsi_security_in
 		return 1;
 	}
 
-	if (cdb[4] & 7) { /* INC_512 */
+	if (cdb[4] & 0x80) { /* INC_512 */
 		if (len > 0xffff) {
 			ata_scsi_set_invalid_field(qc->dev, scmd, 6, 0);
 			return 1;


