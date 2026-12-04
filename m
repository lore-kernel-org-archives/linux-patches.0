Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380074;
	b=v3X2E3MAh+3GpyiWR2fA3z8Dg3El/ZTk/dNnO0XvrO/ipmBmIfd6SGAN8AL2X0DGHEFP
	 UbifFwWjT6t+SWyXNC/y0mpSnxJvJYKeIz9dQKJERxtJzaas1FuyvjCj4Hg6YijbJCMYM
	 AvqEvOzCnHy3Ik110BDIw+rEWllWu6YvZQKBzeTX9myanxrm6xNtQV1qQchpIwGqMVJaE
	 lsIkX8vK8zihQz2LiQr1Os8vs89mR70Kvk23L4QT6LGnmsoLHKvrtoJrF/V6gsPRSRMOq
	 rM4MMCQGV5raSaO9FKqpfO3LQkbae2flzy5CzbSw9UcbaBzmZHf2yGnMiot/JNFZr8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380074;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yvxgyriLXmsK2SlDtIbflw++ipy12xmfDKKBI5/D50w=;
	b=KOEJMl6tJghOO02POpALOMDYkn/C+7TDPdPpJ+W3T1tUuaG0du+6Y41nl1l5a5yMlam4
	 KKj/YsaH3tL4gDaMCn6jUkJNqayYtd8Rpruq1kFGrHlnLevDJOhDUh4E6WtUPXo01I7RY
	 GYCDgXQrJGIhvaDJ0nC3DR3aWaP9rXhV+cvEGfmd3qH3J8KlmHYtlgm/KALSuB1XThAtL
	 6hGJ1IRot+Ya4+BKa7tgZVS1VhOafZRDgPKPDfclhGXNkOIsnQoNWgXVuOVSvVxCTTeEj
	 6+ufQ0AD4GcCLjVmGFzjZ3RX8gU731gn9mHKeP0x3dqfEx345qR+2ZwjRfASdeRHipw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1Woenn1P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F260E606A322;
	Fri,  4 Dec 2026 10:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1Woenn1P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A52D1F000C2;
	Fri,  4 Dec 2026 10:27:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380073;
	bh=yvxgyriLXmsK2SlDtIbflw++ipy12xmfDKKBI5/D50w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1Woenn1PBxJ+HSGtrhBe/eM68OcvEMbn/l3CzbMYQOuIN87jCR4gfZTYeFb5KmJl6
	 /4RwiOkVkoaF2cy9kNaHjJGfJYUZkm2X0dUuUqOw20J5fSIA9RFGNKPdjlMxfKsqrf
	 14gJmN1wORrjgJW52NOA4IvOHbzAbeSbgaeSzj1c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 115/742] s390/cert_store: Fix max_vcxe_length output in pr_dbf_vcssb()
Date: Fri,  4 Dec 2026 18:59:39 +0900
Message-ID: <20261204100638.187573279@linuxfoundation.org>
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
index 56a16b71a8d7d..8b7216710e187 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -225,7 +225,7 @@ static void pr_dbf_vcssb(const struct vcssb *s)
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



