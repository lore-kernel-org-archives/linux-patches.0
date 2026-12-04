Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383458;
	b=0/PghY4g36gmtkQBdBg3huBm/HQbqlqk1SwLMlBQudYvxuntMvQmSyCkTnt/PsgEZcv5
	 8Zy+USr3n4v275HU5/KuvE4QnARUIFXLe48NHNIWxWN1jNHbUjUHiCaBMsBshLHkNrlSy
	 TsFwVhCxCHh+BBWItHHkFESSD7FSgLj5hg6j2yyrL85U8DFADvVCGxzocTPsMDjPfqha3
	 wn0eY6Jjms1QlhG8Vds5aSyOyj4GP9Fsf6fKzebjeUQ4yGbMmrn3l62YThXZYdnB1UUOX
	 VFVBvyihz90pf/QShqwVl3XscpvHYftrptGyfOP5DDDjAx8xz/M2SZSQXIH3bAk60cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383458;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vokmf6+uPMkg+7frdLWDBGUceMF2luKeGljM1l6RGIg=;
	b=RaqBiSLXELv/7aMSRwucvPGQImuRe8BLD43It2//259kNc1frripvomSAaOpw5Dd54yN
	 Cab7TlSK83vekFn3k1i4PnKvIFATtMf28OffIUk2CgiuproqKRNimhlGu/DQwDYMVCvlB
	 Jm7F3q39T1sGhwBSF+eLraU3NRlmUzp+mjghBW39pZr/0w5TqAJB3X3XkQCx94kjbsl52
	 DGKJlcViV2Gz2SDkcfkQ071Y2AKPBcm/TF/5t+h8ZjGrX93JPk/fHt2ghFlzD95f1Mm3n
	 Y9kUQLHEAhXZZaB1mwcYfkor+5kMnCUsTuGC/zWm+LakkpmNQ4JM1D8N2HuYIclxsag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ldW+x57p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1655606A32C;
	Fri,  4 Dec 2026 11:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ldW+x57p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB9471F000C2;
	Fri,  4 Dec 2026 11:24:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383458;
	bh=vokmf6+uPMkg+7frdLWDBGUceMF2luKeGljM1l6RGIg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ldW+x57pAwCjBY36C/NcQ64ktb7g8b5dVqZFhJvv+w8Bhk6HzSq80BlXiHi+WxNdK
	 ZCEHh2bz/yRwAkcLee1vtaXpO6AtO1gtNBHaqP4sHrSiEiRvvGBcemyFySP9vleLZE
	 t9BnTCinRDfHydMTue/7LO1tuwYlj8TRhgVxeDfA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 184/555] s390/cert_store: Validate hash length in check_certificate_valid()
Date: Fri,  4 Dec 2026 19:03:47 +0900
Message-ID: <20261204100615.183774929@linuxfoundation.org>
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

[ Upstream commit 8b4e340f7742c8c3b12353e882ad5d4d25c7acc9 ]

Validate that vc_hash_length is SHA256_DIGEST_SIZE before checking the
hash and use sizeof(hash) in memcmp(). This avoids an out-of-bounds
read if vc_hash_length is incorrect.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Acked-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index dd6e0f0e5b72b..870185014cf11 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -260,13 +260,11 @@ static int diag320(unsigned long subcode, void *addr)
 static int check_certificate_hash(const struct vce *vce)
 {
 	u8 hash[SHA256_DIGEST_SIZE];
-	u16 vc_hash_length;
 	u8 *vce_hash;
 
 	vce_hash = (u8 *)vce + vce->vce_hdr.vc_hash_offset;
-	vc_hash_length = vce->vce_hdr.vc_hash_length;
 	sha256((u8 *)vce + vce->vce_hdr.vc_offset, vce->vce_hdr.vc_length, hash);
-	if (memcmp(vce_hash, hash, vc_hash_length) == 0)
+	if (memcmp(vce_hash, hash, sizeof(hash)) == 0)
 		return 0;
 
 	pr_dbf_msg("SHA256 hash of received certificate does not match");
@@ -292,6 +290,10 @@ static int check_certificate_valid(const struct vce *vce)
 		pr_dbf_msg("Hash type is not supported");
 		return -EINVAL;
 	}
+	if (vce->vce_hdr.vc_hash_length != SHA256_DIGEST_SIZE) {
+		pr_dbf_msg("Hash length is not supported");
+		return -EINVAL;
+	}
 
 	return check_certificate_hash(vce);
 }
-- 
2.53.0



