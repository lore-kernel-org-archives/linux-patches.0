Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444353;
	b=yAkLJRaUFYej9CCrYfV9OFa1OMJzcQAhkjgOX9uNSEVvDHnB7GFMazlYlVXPntSaj4ho
	 FsNVSdcV6CFaMBqXFizkqimmQDv8+H46pR9CxLudc0F1iNBMpvMV9935zkMcCLG2q9Iu7
	 ZovpO4x8zquv+OqETGpFNxPFgbxKaRyGCjXLq8Kic07MeWj/w8qwTdDKrTI9pBe3bJl1i
	 4rWbET/bKfV19qI+AOTUllusxbu1zP6aOLb48yHwtkt+dpLi8XRJf6hhE93kR9clgiODs
	 +kH4iqGV2q2vO5MUnJCq+3B9/+pN6b48mFDN1nWh7TCYtyfe9WIR2WI27vIT4JkQRDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444353;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hZzsVX6oceGn0t++NtcKfCB507gb0BVdKJT1Ic1EAtY=;
	b=O3cFGbZZNSzBFFSGXFL/WecWh9UAZK+AqXN7UqfUgxWnm4Fk5PZGapnorM5B8iKzBXRs
	 QjAzE1XKH3ucOxZW4VND3SXI+ejIHzG0GqSn3oIYzeaKncKxIQJCtnAWb/Cl7g/4k/5k1
	 cY8aBwk9bIbzRPSS46tLFeVsgs8p+EXAF5wBTN0Pr9PsgU2rre/msesQatJq+Qv2henzW
	 Vj9bQ+GVWupU3bHU/epPh6bg9oM2gMGi8d2HuSwa7KEr8dcneS6+TxvD8KQmunVPBRS3O
	 DRttBkAQLVqcJPQCbwkewacj2DxF/8kecLeTdUpovob42Axt6cJoFje1rYQUAJ6Wbkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tJX0kJ2S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF74606A33E;
	Wed, 16 Dec 2026 18:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tJX0kJ2S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BAA51F00936;
	Wed, 16 Dec 2026 18:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444352;
	bh=hZzsVX6oceGn0t++NtcKfCB507gb0BVdKJT1Ic1EAtY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tJX0kJ2SnFqq4vfINLgMnZESI67hDEtY7AGyQUe5riwcisn4cmVD2ALfO24I35tdV
	 lvQaweQNLEQwY1omygxTigBPp2sv90HWlnzMLSBFYW+VG6MnKIaqy6Sl8W9Ssv1tJb
	 +Lc9541r9M9mJdzJ0bPb3mg+VE/CDc1J2tD1KFPQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+a25ee9d20d31e483ba7b@syzkaller.appspotmail.com,
	Sabrina Dubroca <sd@queasysnail.net>,
	Simon Horman <horms@kernel.org>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 043/540] xfrm: xfrm_alloc_spi shouldnt use 0 as SPI
Date: Wed, 16 Dec 2026 15:45:00 +0100
Message-ID: <20261216145247.376743705@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Sabrina Dubroca <sd@queasysnail.net>

commit cd8ae32e4e4652db55bce6b9c79267d8946765a9 upstream.

x->id.spi == 0 means "no SPI assigned", but since commit
94f39804d891 ("xfrm: Duplicate SPI Handling"), we now create states
and add them to the byspi list with this value.

__xfrm_state_delete doesn't remove those states from the byspi list,
since they shouldn't be there, and this shows up as a UAF the next
time we go through the byspi list.

Reported-by: syzbot+a25ee9d20d31e483ba7b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a25ee9d20d31e483ba7b
Fixes: 94f39804d891 ("xfrm: Duplicate SPI Handling")
Signed-off-by: Sabrina Dubroca <sd@queasysnail.net>
Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
[ adapted to 6.1.y: retain the existing SPI random selection ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/xfrm_state.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
index 6653823c30da2..7e0dfd0214bb5 100644
--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -2126,6 +2126,8 @@ int xfrm_alloc_spi(struct xfrm_state *x, u32 low, u32 high)
 
 	for (h = 0; h < range; h++) {
 		u32 spi = (low == high) ? low : low + prandom_u32_max(high - low + 1);
+		if (spi == 0)
+			goto next;
 		newspi = htonl(spi);
 
 		spin_lock_bh(&net->xfrm.xfrm_state_lock);
@@ -2141,6 +2143,7 @@ int xfrm_alloc_spi(struct xfrm_state *x, u32 low, u32 high)
 		xfrm_state_put(x0);
 		spin_unlock_bh(&net->xfrm.xfrm_state_lock);
 
+next:
 		if (signal_pending(current)) {
 			err = -ERESTARTSYS;
 			goto unlock;
-- 
2.53.0



