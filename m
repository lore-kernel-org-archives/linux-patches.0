Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869330;
	b=UpXjlJXI2lA+Ey41tSNBMqZ6/FIODv7rIZx4TqGDFCZR6PncM8R5F5jeZ6Drn2xVoUgj
	 2URZCzmHTRsl7XTNeT5vsueyuWXJGhEWC2HMI9xXlY8Yb5M6TlV07g3V0+tyN0MgmrElo
	 OnNf3J5bRAUlSWYPbqLhAIZGEZ+ezQxGuau7ZYN97rt1wqb3YwLLhhRF5ss3cfNGzw4MY
	 FrhkWr88kTiZIONoJDDWeGcRGTkHKl80euw2oGaZqLqMXMJCokX3QiAatVvxi/sFPd+w2
	 bwCMyqs4+569eQwrIrfpWhl16HqZfMJkbNpDxFrhtCOCG01jDl6zG6EzWtKycunf4QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869330;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qJw+btqZVuwhLtERC42rXM7IZE0AmCxoEm+ln24DxX0=;
	b=yoPjtlFohcSjMBGPXzbB4qYX8VY5eqXlWy+/4JY95C8DgQsmczH+CO9gb2A1JfEdH+Kp
	 oGbnQpG8kDArsnhNP+KyWrU9CVR91xrVhDpyfNYKTXEnKbLmUHnqvfUB9JYEZZDLr4ccM
	 TVlkMk4D4zBExCLhdzwxO9JtbOfM7jorZ+SLFR6RaTPT6+pGo3aORIN+LRK3hkllzPx/O
	 VSwG0C7t5xoMlfxcD6/bXKO1Xl82iEwLTsqZVzm8MBr2TE5T8U691fsVwd2mZEg//6Cxx
	 0rU6w2E6zd1+dAT4ChLO03fVN21RuwD9aa5+RmnF4DyDMlRMsg9Z4nMjL5GCGBUUURA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Cy/TZjAn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D7B606A333;
	Mon, 21 Dec 2026 16:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cy/TZjAn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D75DA1F000D9;
	Mon, 21 Dec 2026 16:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869330;
	bh=qJw+btqZVuwhLtERC42rXM7IZE0AmCxoEm+ln24DxX0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cy/TZjAnQgj5lbPawZkMTzAoUpeqRACQ9jK4moULOut2wxGwMf1Nb+vk03bmNV3Gj
	 kMuGGZg2d5+zc1CEoyJw4cOkryBkBSx5fRlnT5c++E1oPbFfw7Mt5ScHXP1ChBP60G
	 vlrdspBCsKVswn1ZNCO+5QY6mjC8NsGrASE3pYEY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 352/359] s390/probes: Add missing fixup for bctgr and bic
Date: Mon, 21 Dec 2026 16:54:12 +0100
Message-ID: <20261221155114.196502396@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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


