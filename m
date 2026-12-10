Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910661;
	b=DmSdZPP8MOYTOIGUDUHyQ0nutcrGhZ/v86R4ShYNPUL9PSAN551vCnOSB4F7LAafi4YR
	 ZkuWCZenCTVQc7fWr6mYr5nBNOykbQT9APUXLtzV+GsHljoKM/GBt8LfowPmkgNir0/Vy
	 XwmfsP6f+kBflPsxYJ0JqY1Zd5xK0Wi0YfRwY4Re+2It8gw/bMiP4hzhmZfVYeiAKx1ki
	 nPbFPxuEvwf6XA2A1kpefbYC34V8DusXMNZq2x4pClpgltWd5+SU8pgijNmeVZ69+WLG+
	 4b2KJZNuScTRJR6geWee+1Qx7e1RvHwOkbjhjQ+zB8hnbg93H17BMa6/fBqBOQyV4pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910661;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hxT3W7/tgtkq5ARaFC+twKey8eSDth9KVvB8J1Odi54=;
	b=r+IhQDJ8+Vj7SBhYir7KNFdrkU33BkW2SJxI6YUYSyAibSht4TZ/MH5fZ31R4r/90LJn
	 kdh/6iZffvl5VyLTI0ke1+up/3zPBwUXub0BwWBgD4R3WFcCoWtwzNciSTjcYhVrrs8Eu
	 HPQutAf0Z/NCW9edKrlcLEbC3EzkR1pZdBhgT4lji/5bgDjTbe1BfqX0huG2JKhQ+Cmt1
	 ZXoCHKHAEcQ4dzrqrspBNrZlXlqf7H7657dPx1XWZuRO9WgYdvX8xD23vdLCRuMVug0DX
	 /5XnWNNV8VIn9mMFEPlAB079KGcoD2bZTNPXUyuCkLm/G8T94hSO827n4mka2nwwfPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d5IFDYYz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7234D606A31A;
	Thu, 10 Dec 2026 13:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d5IFDYYz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6E051F0092B;
	Thu, 10 Dec 2026 13:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910661;
	bh=hxT3W7/tgtkq5ARaFC+twKey8eSDth9KVvB8J1Odi54=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d5IFDYYzQJ4iYukgbzjV/VKR0rUI7uGRQm/R95hsVJkA273ySB2OZr7oJQ17/vAlR
	 XmmbAEJYvu8BaCCVUuVZibv83Ptw+Ed32kSX/pXqJ8UY6rL7I9IazZGKffJds/S1YK
	 moi+Z/ncpCLgGRaOnvyH1HlCd0v7if60xU4RLTVM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 191/509] Bluetooth: SMP: Check the key size against le_min_key_size
Date: Thu, 10 Dec 2026 14:35:38 +0100
Message-ID: <20261210134028.434022734@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 33445d1988a26..3731abbacab8f 100644
--- a/net/bluetooth/smp.c
+++ b/net/bluetooth/smp.c
@@ -712,7 +712,7 @@ static u8 check_enc_key_size(struct l2cap_conn *conn, __u8 max_key_size)
 		return SMP_ENC_KEY_SIZE;
 
 	if (max_key_size > hdev->le_max_key_size ||
-	    max_key_size < SMP_MIN_ENC_KEY_SIZE)
+	    max_key_size < hdev->le_min_key_size)
 		return SMP_ENC_KEY_SIZE;
 
 	smp->enc_key_size = max_key_size;
-- 
2.53.0



