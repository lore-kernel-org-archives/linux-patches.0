Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389215;
	b=Dln/SWdnnDElWdyGOuj3RHONWe42hixZlW0qaPykeraqaGFVQDDIR5jc03F71r+7KatE
	 HKdqgWyStJkhT7iXXAyoY9qW0gEKQ1Uayx9zwHySEMuzTJaVZimQoGz1HbaiUP6iWgIjc
	 wqb2deWd/5TgWw0jzoJPqNhBzDg2LQl8UB4+kwIe5s9edPtSsScYg4j7jXajxU2XKr72D
	 OcxQIg9i4Ga7j6FHvqGVFZpHO9eDeJNYTZY7J+6FvDk4HK8f3KYjrvpISoqJaTpcvqmnt
	 K+6IzWWc854zh/VkpI3Fr6eZo38LjBY7TvYe8/OE1aglSBmhbCNQCj1EMCCSl2h5oCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389215;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z5H3baxSQgOZ/52pgvY+FOQ7SvuHwty4gZRc5k28s6o=;
	b=WJIBnGl0we+wEb1pHYZXXGdJBCsm/m4+rSVPPc2T1ct+nZHHtGad8rjKIcGgDjr6RQIK
	 j0Hfva+Jxl9HJszQWJox+aajcSRMssKZj5a54g4hJ36Uid9nxgKrHtopQhtJ8kJSr+/vj
	 mONhlpm3nXTJizJogucuL13gQac9MFAT8sR2bUjKDODuS9KgfQDoD4ymjHkkS1IdRvHDP
	 ziKs9RtE6p0sy6xWeFMvJkUM/n0Qlg7GbRV6F0lXeJTULr58hUrVMzx71j+zVBVB3KlPR
	 DEkjazLIcC4Qa6nqXzNl9jRHVun7QBdYbtwW8nMMa3Bxt/He2P9ezycIHEjIVHtioiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zCRipCk8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E1A606A32D;
	Fri,  4 Dec 2026 13:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zCRipCk8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BE341F000CE;
	Fri,  4 Dec 2026 13:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389215;
	bh=Z5H3baxSQgOZ/52pgvY+FOQ7SvuHwty4gZRc5k28s6o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zCRipCk80OM9vawHAvvCdjeVLo5mg669aGmAG5kXwZtrTEozst9Llc6lS2HVqla43
	 NhE84sTFbAYzKWYMfXkt7DjhHDEk6YN3q/0DBcwtwpKoLBysI0QvoHI0TPjT/b3vKM
	 dHnLVCUBLUDZzeiDXd3nfv21Q18S5cXZAnNUSjVM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zack Rusin <zack.rusin@broadcom.com>,
	Maaz Mombasawala <maaz.mombasawala@broadcom.com>
Subject: [PATCH 6.1 0908/1059] drm/vmwgfx: avoid underflow when stripping short GuestInfo replies
Date: Fri,  4 Dec 2026 19:07:19 +0900
Message-ID: <20261204100707.538392124@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
@@ -457,7 +457,7 @@ int vmw_host_get_guestinfo(const char *g
 		/* Remove reply code, which are the first 2 characters of
 		 * the reply
 		 */
-		reply_len = max(reply_len - 2, (size_t) 0);
+		reply_len = reply_len > 2 ? reply_len - 2 : 0;
 		reply_len = min(reply_len, *length);
 
 		if (reply_len > 0)


