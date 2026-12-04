Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389557;
	b=DfgutGNfxfp4MI7ioPRyBKvr55+ZPJb7supep+QBZv98f9C35eBAH1m6LATD1GS8CtQe
	 u+ltqMt2sUH67cuVIGpEMaMQe3GY7ytuvrVqSncGTZJQ0nber1+7QceJTyJIHuq816H7w
	 X0g4HqFquke2Nn82BV2uLNlnCiCwh6bfgx3L/v3exa37B6MXpvHpJYDFFMmFRBbegRvZY
	 UI/XEDgZKXzYHiBdSRONXNYbv9DoJ4fV/oCXq4ZyfG+ublQ3qT940a7Sss0oSERpyjkZs
	 fPY1z9pEk0hcOUmKDVz32756oGP2i2f+w6iFJfWH00V1VoMpUbyftZbJYOm2cSycI2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389557;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iqZSa6OcsTYPCME+ajxqzKyc9WAqh44jWpisL78VcwU=;
	b=2LVsBPDH2UXhzfAofv3LpIvUQ6hdlsRul79uzgfD+F1UzbOQVfBPmQ4fxYOQjeIcRL/o
	 MeNoi+FF0L/HbBUluQqXLPFVz8EF2IUsCN/PliofUFaLeWFSxabEOH7F5AsJHWo7Y73k6
	 P3PWQdwo+A66wCK842yjGg1gAypdUvMDD5xzi8TsNbSisHFOBQbU1Nl7To3tJQ4r/G84b
	 uXeM5i+E3n05oe753A73y5T7v160biEcy7FbN753d06yFnWJOUNV2Hnvrf8d76Ma2ThT0
	 G0v6jONTxAW9IGPGNis+z964pHlbtW3yAeuxFw3J8N8KQVmJROOasG3PO0gAAKwlrNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EPKPE1u5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4887606A322;
	Fri,  4 Dec 2026 13:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EPKPE1u5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31B101F000C2;
	Fri,  4 Dec 2026 13:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389557;
	bh=iqZSa6OcsTYPCME+ajxqzKyc9WAqh44jWpisL78VcwU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EPKPE1u5puAuTOP/fsY5O7u4lUSOmJjs46tG8v1KzwQlzmHOqmRuVJjFhdde45R6E
	 hk1iLJCf2GqUW2+wxtkfk4LCNWzWxFIjLXwA0VxqfkLCSYwDadnzJev7aaYfNPBbz1
	 C7PKt0JhkqdBJinOcbrBWTzLvBCWmsEmYSpAQNfk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.1 1039/1059] KEYS: Fix asym key overflow in keyctl_pkey_verify()
Date: Fri,  4 Dec 2026 19:09:30 +0900
Message-ID: <20261204100710.876130591@linuxfoundation.org>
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

From: Jarkko Sakkinen <jarkko@kernel.org>

commit 94cd215923495a0e1031b86dc7d246ef3c33cc73 upstream.

While verifying a variable-length signature shorter than info.max_sig_size,
memdup_user() reads past the end of the caller's _in2 and passes trailing
bytes to ->asym_verify_signature().

Set params->in2_len to uparams.in2_len in the KEYCTL_PKEY_VERIFY case.

Cc: stable@vger.kernel.org # v7.2+
Closes: https://sashiko.dev/#/bug/linux-dd9ad2ca-a846-4d0d-89d6-aa262ffd40f1
Fixes: cb481e59ea6c ("KEYS: fix overflow in keyctl_pkey_params_get_2()")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/keys/keyctl_pkey.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/security/keys/keyctl_pkey.c
+++ b/security/keys/keyctl_pkey.c
@@ -175,7 +175,7 @@ static int keyctl_pkey_params_get_2(cons
 			goto out_up_key_sem;
 		}
 
-		params->out_len = info.max_sig_size;
+		params->in2_len = uparams.in2_len;
 		break;
 	default:
 		ret = -EOPNOTSUPP;


