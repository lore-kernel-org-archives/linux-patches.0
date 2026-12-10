Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915844;
	b=bHNt3KZh+4Kc5OpwnojKfsb+LboawKPUhm8j4NFWIDLFqTol0qsit+VQ7eGC2Lu9Yx5q
	 etZPIcfluYHytW/FWqFCDwuLYIL/J/oS0evcI93/ejNk7ZqmIpdohf/D/gJV/Ji+0NHO4
	 vir9965igMlZ5Vu/i1hjQpzMTm2r5HHCc6bqzTSkcJUf2ZY8ul3xZRr+KBp/q0XQ3f2EG
	 FAj5LOdz+P0nJWwhsNOZgC4hv2UqgaTO2Q6zTwRVTJiuIEc91frzFLbRShAzMLB5H/Sts
	 kb1U/IXCuzENtuKRElfhDVNyvHLJtSYxEnLjytvGoKT+Tb/6nuKhl1E3BOgx0+kD0+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915844;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=96GUKaAciR/bbRMj9PCvXf05jHowVxzQiXgAw6RevKw=;
	b=XrFVune4/Ho0XzFBcQIlrk5mCg1zP97cM0pUfDASqaAEthVQyd4sjC04cRjeysTm1juJ
	 Mt7jeIUJaqJ+AoE5ivm286eNYnuZAoJBxwWXjZbx0loiYxSqX5ExMpl55NIzOVJDxjO2d
	 hQkoGWeW+ZVbnVIIfxQrGw1nqt0Jnfrs0DtDJq6jrcOAy9UFwZ4evZCk0fbKL5bhTV15l
	 c06qTx4F+U6N4UUuiwBs3CqOC48D1EvE8vwa8opqtRgCEwVJL5I6PXB7Yp1qkLGU10myD
	 g24n+DBFfuGtQYg3RiIm6OHLA2RNBnujyPkE2u6NOpAq3VZHEhRdAmlY47HqVUY2/rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EeCLXwn+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C2A4606A33A;
	Thu, 10 Dec 2026 15:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EeCLXwn+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA7F61F00A11;
	Thu, 10 Dec 2026 15:17:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915844;
	bh=96GUKaAciR/bbRMj9PCvXf05jHowVxzQiXgAw6RevKw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EeCLXwn+Lqb/0MXw87jrdoV3R32sMu405Pl6bRQwunPZWVdt8/bLtrzGKRX9g+Jkk
	 Qr8Q07fmWCDd7DKSlkj6sQ1MkyJgveR9XTUyuWBhrlEXAGDBdIeqJZhjibV+dsJEQX
	 Fmd4t0oLFz+ZJEk1156PXbmAUqDdqRgSPDwul8cE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 173/502] Bluetooth: SMP: Check the key size against le_min_key_size
Date: Thu, 10 Dec 2026 14:35:21 +0100
Message-ID: <20261210134027.790453632@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Simon Mikuda <simon.mikuda@streamunlimited.com>

[ Upstream commit 770318402e35b44bd9271cdcad76529c793d7db8 ]

The minimum LE encryption key size can be raised through the
le_min_key_size debugfs entry, but pairing still checks the peer's
maximum key size against SMP_MIN_ENC_KEY_SIZE, so the setting has no
effect and a shorter key is accepted.

Check against le_min_key_size. PTS test GAP/SEC/SEM/BI-10-C needs the
minimum raised this way.

Fixes: b1f663c91c9d ("Bluetooth: Add debugfs support for min LE encryption key size")
Signed-off-by: Simon Mikuda <simon.mikuda@streamunlimited.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/smp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/bluetooth/smp.c b/net/bluetooth/smp.c
index ccd6650c5210d..f05b5a7661cdb 100644
--- a/net/bluetooth/smp.c
+++ b/net/bluetooth/smp.c
@@ -734,7 +734,7 @@ static u8 check_enc_key_size(struct l2cap_conn *conn, __u8 max_key_size)
 		return SMP_ENC_KEY_SIZE;
 
 	if (max_key_size > hdev->le_max_key_size ||
-	    max_key_size < SMP_MIN_ENC_KEY_SIZE)
+	    max_key_size < hdev->le_min_key_size)
 		return SMP_ENC_KEY_SIZE;
 
 	smp->enc_key_size = max_key_size;
-- 
2.53.0



