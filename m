Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381766;
	b=IkFO2VTCxVUzicEgo+OgmXpRRJ2EGuJwP9iJ/ntzyUCBKa5ezBXlN+Z5R2nyJIPXRodc
	 g1+INeHIzyZ3WY+SGWJz0SF23N+9QdAW/8vtBAkgIGoj3WPuCFlAIU1BTT0umU26ijbJn
	 HR6PANf7oTzRNXPMIADZadYziMv4T9adXGyb/yr1P3O01/gxww1FDsEG5ihC5Y74OLKL7
	 SBwScoJZxs5fFT3fm6nir0NXdEtHJ2sQa3rc+cyMmH7ReZ5m982w3kaOCTZfWFkrvQRoP
	 IiI3uIzasJiCJBdoDAEt+j5/4BINRKOeb6sCrJiv2IBkIklhM8pJDyFB41HNb0Bc5Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381766;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=93BJoax3/4CqzpMPKgUl3j3mfslreyB0TO121XOvAi4=;
	b=04IQxJtsJWIaIMqvBJZBCJW20fjLGjTlEnAezNzSvPAOXwGFjTFGAJ1BQ3Ikzmztl5iX
	 qOLjZB8D2MISBmaT2tt+F3ylQIuThTTxsov1Oem97LbMq2GxwPlQGpIHL9Z6PG0oncxre
	 HRLCyGBvL8G5ydjKlzKFqWsOBX0J/augC4VIsRcrqg51iOV4sgz/0e0FhfVofgv2JZHp2
	 uYsIIpVNIaAT9AC2KqOQQCCDpeRPbv8WBC00w0kE831Jir8/iawzBq/zaKz8Y9wRUwKQQ
	 5xM7av0pgI2U7rNnJEJA3wZz+uAusrmd0pdJS7+vWrE2pjbu5VijTZjwAQ7UVN1yD1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="da/3vcQI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D5B606A698;
	Fri,  4 Dec 2026 10:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=da/3vcQI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F3F11F00A0B;
	Fri,  4 Dec 2026 10:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381766;
	bh=93BJoax3/4CqzpMPKgUl3j3mfslreyB0TO121XOvAi4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=da/3vcQI1LJ+zc9XMlmIO3wdzb52xbfrfAUev8oxkNI2oSmE1iiZAjFb6ob9QFhQG
	 m0PwuOv81uYOWVqTC6IauZdQMGEDtkMIMkVrOBRK76HTCJj84aCUpECLuEPQH02wMa
	 te/BsLquXaJ+23/otHYE+JafELLCzrt44nlnCtKM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 164/703] s390/cert_store: Fix max_vcxe_length output in pr_dbf_vcssb()
Date: Fri,  4 Dec 2026 19:01:03 +0900
Message-ID: <20261204100632.248910517@linuxfoundation.org>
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

From: Heiko Carstens <hca@linux.ibm.com>

[ Upstream commit 9d263bd8ddc31c9c3ebe3612df575d70848f5772 ]

Print the correct value for max_vcxe_length.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Acked-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 56b21b4689c4d..ff8b3dd0fc633 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -224,7 +224,7 @@ static void pr_dbf_vcssb(const struct vcssb *s)
 	pr_dbf_msg("total_vc_index_count: %u", s->total_vc_index_count);
 	pr_dbf_msg("max_vc_index_count: %u", s->max_vc_index_count);
 	pr_dbf_msg("max_vce_length: %u", s->max_vce_length);
-	pr_dbf_msg("max_vcxe_length: %u", s->max_vce_length);
+	pr_dbf_msg("max_vcxe_length: %u", s->max_vcxe_length);
 	pr_dbf_msg("max_single_vcb_length: %u", s->max_single_vcb_length);
 	pr_dbf_msg("total_vcb_length: %u", s->total_vcb_length);
 	pr_dbf_msg("max_single_vcxb_length: %u", s->max_single_vcxb_length);
-- 
2.53.0



