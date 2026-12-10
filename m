Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912058;
	b=Q9JAjSTfHgPX11USlHo1vD4O1oLBeQHLhEBYy89KCNrjUcDVJTVLNBm7Kg+dvwJxMhuq
	 Wnf8odyv/ZgE0FvP9dfSaR+SsHjOW1GhJdyl7jwhUIsCV8+eDtUivyj+nwOzq/ysyrUTh
	 M/AKaxiCbdm/72VVrR+fEqZ3PYuLts7BsEM5k59nnuPELzUcKdS8XMCM8Bpr8aizlxfQ+
	 8L1ckpqJo/fJBIrUy7Q22fpQDR1wRo+9kpDiv3mcVmFSG9n6GkisoNu6VLqNZWF4E/Dpq
	 D7KV9ioyrn0t0vZLingjwbaZRRusYzXbfX8mtkB6T4rfTze93DQbKZK7WNi6SnX7nGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912058;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xycohnwO7zrxarz1X73We2DkyzBSh0naFw+nu2yeJGg=;
	b=3P+H2EPiI2XWiBVfH7btsxgP4mP6Tr9cpwDiF12B1DaDizRBOpCvAr1BkniGloIsjIRe
	 X1oUQEhcXbL3jyb09G1JcISGKGw4rOiMOdXQhy9JeoI2fy4FJTQLKlR2wxPZ6wGjSfOYL
	 rbRBHSYTE6fgVZc/a9WA4Fjntd4yyuLfc/ZkYkzVIpaNZZX+iXziPpvJJYkliGMZhEDDB
	 nRrg+KISLwFGapTI9IuMvX2odarww1reArmQyd2k8FFBTpYKNpysESmaHJGxRlhLMCOfd
	 10VNKbXacMh3qnT5dxq+dDaKnfp45R5GQlA4Iz27QtAy1YSv+h3QajaFgkVarIVUiyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="fwf3/ZQv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F3C606A31A;
	Thu, 10 Dec 2026 14:14:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fwf3/ZQv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F8C11F00A06;
	Thu, 10 Dec 2026 14:14:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912058;
	bh=xycohnwO7zrxarz1X73We2DkyzBSh0naFw+nu2yeJGg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fwf3/ZQvusuPCf7ga1ar89Nk3Ir0TjsLpocHkGXeFbjRpIqxjCoezRFHBEob9xLR6
	 OaQKuDbUF0IvbnKwM+WUkWoh4ndVr5INu7sbYQoDCzBCs7pt430LAyLZl4tsQs73eV
	 LYo+PjonjxTqEhByh9Y7jis7PT/ig5h+VSmZAtPQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 178/588] Bluetooth: SMP: Check the key size against le_min_key_size
Date: Thu, 10 Dec 2026 14:34:10 +0100
Message-ID: <20261210134036.691890635@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 345cff1aa37e1..869a24268dadd 100644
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



