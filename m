Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383339;
	b=BpR9Z416SfuDIA8aTAbMxvbB+r2t+UujzFd8rgZcb7kiRv3WhDSHsXCjk67/8u0aw2KD
	 DT9dqynSZ/ynPkDazgt9hjERIZjsv+LgnyWZdRnNWkNlJZLvcyvpdf8RGmua0EKaUOSH4
	 Dlz1Ex/HoV+9ybhROcGPUSQRiSWM/eCepvTDIfP0XPVX5asgQhCKSm8dpJwtccvnfP47c
	 21w/PytpeS6cin9LOobQ+0gVZlU+R5D/dVb5VX+5TMHLgwV0MVycmbN2PCMM9sK6s2Vkf
	 uN8ZX3z2j0TfuaMp+RKYtPdtlsvrf3VxLoaDYtCEcap8FpEvltj2wdRcq4It13UJgBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383339;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HDDah+53RcEqHPu2ztCxi413c8fWtw+dfdQr6u3/pac=;
	b=EfE7aZ1BY+XqeWiNxL9bWF9q60TdihlbM6rsgTh0s22ZiAcjr7sw8n0JkQHbcWX0RSYI
	 sqi0mA5BmORNButjGHJYlbkLIFscADjhiKnYjYnQFFPlUsc2Ic07dLydnVm8zbr5JQSze
	 5a8xYq+drhzAcj9/iqB0uzuKvvRseAyi5b6gKjQz8s6+QQ1BNqj//84vzftjRwvAjpQKF
	 3LElSNSAeMHkTPkhzP/ch3zVgRMZ/31FYsUxsltNESfI3CynwXzFO1aKn1gyT0K1A01K+
	 3SLeeyv7zOrtDSbsECBa0x44tQ5p92wreQ5+TnHzGb3TUnUyLcE7WasJ28ceWT81huA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AHv6rLWu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495C9606A322;
	Fri,  4 Dec 2026 11:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AHv6rLWu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1FE01F000C2;
	Fri,  4 Dec 2026 11:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383339;
	bh=HDDah+53RcEqHPu2ztCxi413c8fWtw+dfdQr6u3/pac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AHv6rLWupzAyFKF0hI8krdd4R31dj9+Owmk1NhlRYyUxUPyjxfWpErspJYHV/8rYO
	 3t3eIUi1VCnWxWy9Kf3iHUymCtdorKOhxrh/bhPrxE7n3fCTT9O9C12L8vvmsjLqmL
	 M8xT/Yq6Rc5BwyD5TNsFEbDmPKkbfsbDojIB5+So=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 185/555] s390/cert_store: Fix max_vcxe_length output in pr_dbf_vcssb()
Date: Fri,  4 Dec 2026 19:03:48 +0900
Message-ID: <20261204100615.222209168@linuxfoundation.org>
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
index 870185014cf11..f4f604e1f67c9 100644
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



