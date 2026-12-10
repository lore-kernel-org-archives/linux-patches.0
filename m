Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917182;
	b=1FkNBzgdQhuUsrz0yf7ObKayscaNGXI1Rh9ivPErXF2XRBcA2rSO4+e13Gwza87hC2sH
	 /Kekj5s4xM+cqrUtb1X5L0YxDEiky27fagMszsrJ8tCfd1e7LjXq5p7Q1LnZ4rux5PbWG
	 zRM+1bojOMmdywBLZSKb/XwIu8dAyyYXoap8VzpGomT4nCZ/Y3KwiPBlRWgKT1bGDoKtW
	 Dm3lynzF01kzcv7QsXO1u4EvomfyYi/ILHOlWiJtg+yHZztQBZWK4KX1Ci75vbSJ9EOdb
	 LYCcRd0SI0ivxwaRweOS86A3udc1Jgsc4WKcZLnbWKZZCnH+BPBBOtERZaH1S0gJAPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917182;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sarR4tZhkGGy+aV1rAijfaceW2xifWbWstfQ8ZzBtwE=;
	b=2d+JYk30zPiCyZ3mY/P0j2isw5BFyRl8KEgoZzodAqnUbotzqpOCh6Qz/jIdVQKIjZhl
	 w4UuIBxvlSIeG9f0LeS3uVKe22tJJYyQUyIw1dETKFxLoTw1braxpAKnxkNPqHSsQ+R55
	 rhQ2osyEoNh4LRjX/6VU45KlkWQJfxs4PwF60/wqrkWbQ1/PYJE3/icI4LNNF0eFejgZE
	 YpeYw0WDbQLINg/zfWinN9M7EC6RR2Eiazhso5uAwSzFRKvW2Ts/k7VMt77cdj+AZld/p
	 VtGMMFkJbv6u62MXUogDUxu+6c6XLJE3oBH0t0rL5Vp+SLm1JJCvM7/xMS9lARpDqLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t69z7NGX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE273606A6A3;
	Thu, 10 Dec 2026 15:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t69z7NGX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F0441F00A06;
	Thu, 10 Dec 2026 15:39:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917181;
	bh=sarR4tZhkGGy+aV1rAijfaceW2xifWbWstfQ8ZzBtwE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=t69z7NGXNJ33V6x+6P5feMsNxXviWLdN2AMdRPw3JqZKx9gwg8x77wAykkM7zcy0W
	 cftPDKyrDGXbsESnfmD8K/S3nLY5ohogP6lZh+KFrHU9GNn8dsG7Szpk/bAdHAU5yq
	 NY08oB2pf9KAIcusRtjDvQNGG2SDHcuhulk5IGLg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 138/443] Bluetooth: SMP: Check the key size against le_min_key_size
Date: Thu, 10 Dec 2026 14:35:41 +0100
Message-ID: <20261210134023.717570149@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
index 4650be11c4e47..adef1324a9405 100644
--- a/net/bluetooth/smp.c
+++ b/net/bluetooth/smp.c
@@ -732,7 +732,7 @@ static u8 check_enc_key_size(struct l2cap_conn *conn, __u8 max_key_size)
 		return SMP_ENC_KEY_SIZE;
 
 	if (max_key_size > hdev->le_max_key_size ||
-	    max_key_size < SMP_MIN_ENC_KEY_SIZE)
+	    max_key_size < hdev->le_min_key_size)
 		return SMP_ENC_KEY_SIZE;
 
 	smp->enc_key_size = max_key_size;
-- 
2.53.0



