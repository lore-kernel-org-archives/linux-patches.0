Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914268;
	b=tut2Ue4Bfcbidk/ezfaPOJOgazSj9LNiYNgX2MIpQ4ktGqTdjC3Bpqfc0XhfWSWxViIi
	 BiaoFd5BxRuwQsAcZ7Tes9Xe4S9AS40XOMzTuu/4Wy1ohM6R5eXvGGTgv38QxpKams3yL
	 SVwIgghnpmLFs0LihFSmH/bmbZininH/RRxYI1p5bdiMnYmbWiuaB7Zg3oH2ZYvP9SESx
	 QuzSeLIX6i/iMKaasCpVV3JS5kpHCe7Vp9m0uPJXcoOMAR5tnTDkqUr3FUkCOUb7aGVk5
	 RmHCUnv+03R8plw7Uvmk8BN8JqTK+nYHh4xAT/L9ZBMFOvXSuPttBwwLDdO3e833t+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914268;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XscJ18AzC0nAgfUKB6byPU5ajwR/+C2u2Q39IurcI+A=;
	b=S01kHTITY607aaAWYHEsF/kTEg8ZiutPVQPoNsdpurxue+JjprO8RfEQ+5XEK8BKuUxp
	 NN0dILTPHcSoPZTTX7PTgiRHu+h4Ab9Lpo6fkDb+wOdcC7D982KU93LLLb/rxS/+k+iTv
	 naFq5IEh25uGtK4CTYR4dn0VkRlzovNqIejZ1YCmSvCcdz390yIJP2ivZrUuup4SQOyvK
	 soICxSs2cX5il9t/V6LlWmi19N5toqGE7m5IqoZtLAZg3P9Be8qbSu/Nh3Ogx8NWuXNXB
	 8BxqlBn3qUg7mt2V5P7vYfX+v/H3X3OC/vlkd+693hUpm1kHK6rxRmAXob3zwg5pfLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wsqpiqvw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B33A606A339;
	Thu, 10 Dec 2026 14:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wsqpiqvw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70FD01F00A11;
	Thu, 10 Dec 2026 14:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914268;
	bh=XscJ18AzC0nAgfUKB6byPU5ajwR/+C2u2Q39IurcI+A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WsqpiqvwydwYSfdSUhf7Xcd1HJ/8DHgeZDjrm+I5pJEYtbA41RIogmLbmkMOuWiZH
	 N6tcKLftD0oen7ANdnHxnw6iMa2LZ5pfEfBR4ZB8xyS2JGCSx+B7G+0lO9SVxgIRKx
	 mz39aVQVRPtvoo9NVEGQlw0/KVdlbLn7c1P1o1mI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 207/592] Bluetooth: SMP: Check the key size against le_min_key_size
Date: Thu, 10 Dec 2026 14:34:38 +0100
Message-ID: <20261210134037.738338075@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index 1406898272eab..91cb22cbfdc5a 100644
--- a/net/bluetooth/smp.c
+++ b/net/bluetooth/smp.c
@@ -733,7 +733,7 @@ static u8 check_enc_key_size(struct l2cap_conn *conn, __u8 max_key_size)
 		return SMP_ENC_KEY_SIZE;
 
 	if (max_key_size > hdev->le_max_key_size ||
-	    max_key_size < SMP_MIN_ENC_KEY_SIZE)
+	    max_key_size < hdev->le_min_key_size)
 		return SMP_ENC_KEY_SIZE;
 
 	smp->enc_key_size = max_key_size;
-- 
2.53.0



