Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870142;
	b=lXYM9OGvlukFZobGNFXcSo/Yoe14sgeRVa3+10gOu0Bd44IvUclFnCSmkXZ6EkWigrp9
	 mQj7X4N6kexhdQWbj2ZGyxuNQ0deK86qfWex1I4ymRIIGpmesxUlyTV8opYLVwU8R4Uhm
	 D+LmFnnhMVY2iwSF/YtdscAHnUtE2fwsGmq6AdJJ12BDSK5ZhiT9hP5HHkY4JpL7kmiY7
	 UQ9lnE6/fi2v1pWS3Z7k29l7XXHhY5VbO3N2Bv8fJ7qWesxL1c7tXvGNrt3f36dY7hNym
	 BEyAwukIl1IbeEQ2zT7ssRYATeMKgRaGeq7ZvPfjZjMamuaIe43RKMOZljEhr8RvjVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870142;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Uc4X8KC1yEH+7mJSaz0XZ0hLwwW8mbSvmMH/otilAsM=;
	b=gMWkX9+t4EMD7eC0aNFupDUuvHSZ57a8EQalPGlFCvLcCOqZPxir2lswHU/eFnpmDahh
	 D9u63Ll2LKIIph210fw0Sq1pmKHDa22f4bgkWStZKmgsDyupQ/xFolDs8LU2cTZ3ypVm/
	 cxw/cYFJZHawC64UVmiJQA4ZDMArWQl2ulI85IdS5pDgmZpRR9Q6ZRJi8t2P/Rflvo8IQ
	 kmrFADos3znbqpWiQ8SOOWKx/YYYKdCehYvz9HkUQVKeX1m1f6UYaKhxpIMMGcKz9ntHz
	 Z1p91O7FNGBgqHVAYcfXFA1wIH01Duk7nO5m/5PNzmK8X3RoXs8nyI02BC1/7g0tLPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O+llq5rS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A13A6606A31A;
	Mon, 21 Dec 2026 16:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O+llq5rS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DDCC1F000D9;
	Mon, 21 Dec 2026 16:22:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870142;
	bh=Uc4X8KC1yEH+7mJSaz0XZ0hLwwW8mbSvmMH/otilAsM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O+llq5rS9d7d8Ap9+udA5t9S5WRvcA7O43XmWMBD9/9AYJFiGSOWP97eVG3KbS6sO
	 ln/BFdeUUYGlG8J9RcUB6z/RgQOITtF0O2CygMAJuK84IfyThHRtrvjMOrBc3u8PTq
	 jUQRoaj9zQfHa3MkVRmmr3m/ADoz8tuA0g/UtAJM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 316/336] s390/probes: Add missing fixup for bctgr and bic
Date: Mon, 21 Dec 2026 16:54:17 +0100
Message-ID: <20261221155110.728074074@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Heiko Carstens <hca@linux.ibm.com>

[ Upstream commit ebac476520afb06028c5e539f47badb2415cd85f ]

For the bctgr and bic instructions the probes fixup is missing.
For both instructions the instruction address must only be fixed up
if the branch is not taken. If the branch is taken the instruction
address is already correct.

Return FIXUP_BRANCH_NOT_TAKEN instead of the default FIXUP_PSW_NORMAL
to reflect that.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Stable-dep-of: 5489d503c893 ("s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/lib/probes.c |   16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

--- a/arch/s390/lib/probes.c
+++ b/arch/s390/lib/probes.c
@@ -77,6 +77,10 @@ int probe_get_fixup_type(u16 *insn)
 		if ((insn[0] & 0xff) == 0xb2)
 			fixup = FIXUP_NOT_REQUIRED;
 		break;
+	case 0xb9:	/* bctgr */
+		if ((insn[0] & 0xff) == 0x46)
+			fixup = FIXUP_BRANCH_NOT_TAKEN;
+		break;
 	case 0xa7:	/* bras	*/
 		if ((insn[0] & 0x0f) == 0x05)
 			fixup |= FIXUP_RETURN_REGISTER;
@@ -85,6 +89,14 @@ int probe_get_fixup_type(u16 *insn)
 		if ((insn[0] & 0x0f) == 0x05)	/* brasl */
 			fixup |= FIXUP_RETURN_REGISTER;
 		break;
+	case 0xe3:
+		switch (insn[2] & 0xff) {
+		case 0x46: /* bctg */
+		case 0x47: /* bic  */
+			fixup = FIXUP_BRANCH_NOT_TAKEN;
+			break;
+		}
+		break;
 	case 0xeb:
 		switch (insn[2] & 0xff) {
 		case 0x44: /* bxhg  */
@@ -93,10 +105,6 @@ int probe_get_fixup_type(u16 *insn)
 			break;
 		}
 		break;
-	case 0xe3:	/* bctg	*/
-		if ((insn[2] & 0xff) == 0x46)
-			fixup = FIXUP_BRANCH_NOT_TAKEN;
-		break;
 	case 0xec:
 		switch (insn[2] & 0xff) {
 		case 0xe4: /* cgrb  */


