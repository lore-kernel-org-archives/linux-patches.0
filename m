Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382251;
	b=asVbLUzQ/WzTpTGv4aaiALZA513NtR0bMZpgnJtLs8L7wE3OB2jnFR2HNWyWUZP4BNqO
	 g+mSJBwOYYaEFVmH/KhximNFglVgw8R51Daln931Wz/Yo7S2pdjS2YF5RB+ubk6dNkIGg
	 IgBkwoBp/BUsjT37rFHC6T2lzja/2NBm28mFOGDY3tNZAD92ZK3ttk7pnL6r8tTu47NRu
	 uCrMv6Kd3phrSHxaxOigizdUBecCUQjaf4BsGDGCfolFRkQPsKekHTW1Cbeu/D/MmHTQG
	 g7wSv1GSJoc5w6F96HtQhtXvaQijoPDC18k64C10zTjSyzPK66dIYmsALsmFMKFcouA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382251;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=al380O+F6Rym8ScnC3IWV6yYsDBi9yhFL6wMlgUGXkE=;
	b=o1yssfvMjdVoj+VqZEdHwFabBNPTeFyh6rXPCndJ0/AUI2hC2UgbmL0HcFUmC8iSLE3F
	 Gm5DV0LCLRLfFnoSsdyFjrz7vJXJ/Nlz2uIRTWIykRlutq57ae9zv+PaXW+jKs1U+osDP
	 HTVXJzRPZMOK1D1v9yIR4krin5J2QidOsuBtZxR5wbJx03IHmAz2lYwD3pdk1T9G/ZCi7
	 XU2ECBdbi6qWz4MP6V8BQNgW/1gQSi5AQhlh6bJYCxo5ELGhhThqauRUTC0JiGICpRCOW
	 0FfkhedK9SC75Uebg1+WJVeoWlHL5wneC0D9cqbTXCO95pwnh/1PTmZAgiKMre1VXQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=px4eCk6L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F5D606A32D;
	Fri,  4 Dec 2026 11:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=px4eCk6L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D167E1F000CE;
	Fri,  4 Dec 2026 11:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382251;
	bh=al380O+F6Rym8ScnC3IWV6yYsDBi9yhFL6wMlgUGXkE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=px4eCk6L3c2dvUXLl8IEGgm/JA+av2ep9OZE2snCMVf8OQIqMzWdetSZKNLAnwKkc
	 8sq4LXY/OoQt4SQCyaceclIrM225mfKUzoq8PziJiqgl9Q4y5dz41y+ACrTrIjlS/M
	 O8DKoTMcmzic1M75Aj5Vkqw/avH22BnwfweVWEk8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zack Rusin <zack.rusin@broadcom.com>,
	Maaz Mombasawala <maaz.mombasawala@broadcom.com>
Subject: [PATCH 6.18 374/703] drm/vmwgfx: avoid underflow when stripping short GuestInfo replies
Date: Fri,  4 Dec 2026 19:04:33 +0900
Message-ID: <20261204100637.795983814@linuxfoundation.org>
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

From: Zack Rusin <zack.rusin@broadcom.com>

commit 05ee42f3dd5484415fac587d0efb8fe846b74c2c upstream.

vmw_host_get_guestinfo subtracts the two-byte reply prefix using
max(reply_len - 2, (size_t)0). Since reply_len is unsigned, a one-byte
reply wraps to SIZE_MAX instead of being clamped to zero. The subsequent
copy can read past the host reply allocation.

Theoretically malformed host reply can reach this path when the driver
queries the GuestInfo parameter used to enable VKMS.

Check the reply length before subtracting the prefix so short replies
produce an empty payload and cannot cause an out-of-bounds read.

Sashiko reported this while reviewing the i386 hypercall changes.

Fixes: 89da76fde68d ("drm/vmwgfx: Add VMWare host messaging capability")
Cc: stable@vger.kernel.org
Closes: https://sashiko.dev/#/patchset/4ab10678a8f50053934b62b56af81f881c1d3798.1788414669.git.zack.rusin%40broadcom.com
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
Reviewed-by: Maaz Mombasawala <maaz.mombasawala@broadcom.com>
Link: https://patch.msgid.link/20261029215738.3010276-1-zack.rusin@broadcom.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_msg.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/vmwgfx/vmwgfx_msg.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_msg.c
@@ -431,7 +431,7 @@ int vmw_host_get_guestinfo(const char *g
 		/* Remove reply code, which are the first 2 characters of
 		 * the reply
 		 */
-		reply_len = max(reply_len - 2, (size_t) 0);
+		reply_len = reply_len > 2 ? reply_len - 2 : 0;
 		reply_len = min(reply_len, *length);
 
 		if (reply_len > 0)


