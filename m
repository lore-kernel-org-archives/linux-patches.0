Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870152;
	b=rSulnB5aQoCF55TOX8fVOkkQpU0aYrHwIoh+txSLj3+k76Qt0DKXjy0t5mU6O2dq2+0/
	 zHTtj6MXnfQioqwcFVejiDfR5iU4eVMt6uetjsnDgijcslvWG14yqDM26DyeTkhS6Ohf3
	 MBIeEdbB1Hha2ONzkCLTV45R56ies3MYQQFS8K4m3/Ik0ZYKU2WXA8RpsYIYtka532Qwi
	 VSHiNh3BdbKKi2xgME8JuSR+Xwla1p19VHIr2FE9Ju7iWF15gF3Az3c7PqKjlkZSdjay5
	 6NjP868px7gbgk2HctfHERdKOJi6p+ltvMAkxh3dmFDK13WvBm0F/833X27hNRqMTnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870152;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4sYesici+tt6MDLKLwSL5rW26C0TtlYiwLbEwpUfjGM=;
	b=ypR1ul6IzzbrtyXRADVsP64QU5EfjR/RBI+7ycZIfrW5of7eegaQQp9GxThFDHgMjVRh
	 mdSVX5HCYFv75JfsitWlFMsKjBAgAG3a203cwLMvYS9A02tdqcKGOW7EIwGTWXYSTtTJK
	 JvPr91HAhlzYELkjPglngzv2tFW8WtZl90s4tX2/vlBCGZYPu8pfgN+FVWoKFyuMSRSZa
	 gKUXEaJmMeukXfjy8yE2TaSsh9nJz97N6sWpuk+FYBt6xyG57Cwg+a96w5/qe5wdxqd84
	 TVLidd6VqP2T3bEMis1NzzRRWCqHUuXrUrIlOKwlOjFGG5IhPjyxVjcopsP6Wwy2Yng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sR8rTifE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C04F9606A31A;
	Mon, 21 Dec 2026 16:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sR8rTifE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33C8F1F000D9;
	Mon, 21 Dec 2026 16:22:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870152;
	bh=4sYesici+tt6MDLKLwSL5rW26C0TtlYiwLbEwpUfjGM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sR8rTifE3Y+ZEJ+OyPIIgyzKIbDBmEWN8jwLrU2C8iBo838MqMUPhP7B6i0YAVCaC
	 wg1jx0NzsmFPoD3Ldp28tTatWH0Hma5WK+lEx/i0aVWp61NCMcCq31m3Au2M1X2Axa
	 zKB3ol6T10uzpXVJUm8M4WXtNbNhx7MMENlAuIrg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Gwanhyun Lee <gwanhyunlee@gmail.com>,
	Junyoung Jang <graypanda.inzag@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 277/336] net: tun_vnet: validate hdr_len after skipping header padding
Date: Mon, 21 Dec 2026 16:53:38 +0100
Message-ID: <20261221155109.819803793@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Junyoung Jang <graypanda.inzag@gmail.com>

[ Upstream commit 7ab556c66734f2f6c5cc0b67f214d4729990bb70 ]

__tun_vnet_hdr_get() checks hdr_len against iov_iter_count(from) before
advancing past the configured virtio header padding. With a 512-byte
header and a 14-byte Ethernet frame, hdr_len=256 passes because the
iterator still includes header padding. After the advance, only
14 bytes remain. tun_get_user() and tap_get_user() can then reserve a
linear skb area larger than the frame and transmit uncopied bytes.

Advance past the padding before comparing hdr_len with the remaining
payload. Both callers return immediately on error and discard their
iterator, so the cursor position on -EINVAL is not observable by them.

The problem was identified during review of the tap zero-copy fix and
reproduced with vhost-net in an x86-64 QEMU guest: a 14-byte input
produced a 256-byte frame on both tun and tap. After the change, both
drivers reject that input with -EINVAL. The new tun and tap selftests
pass on the patched kernel.

Suggested-by: Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Fixes: 2506251e81d1 ("tun: Decouple vnet handling")
Fixes: 6a53fc5a8770 ("tap: Use tun's vnet-related code")
Co-developed-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Junyoung Jang <graypanda.inzag@gmail.com>
Reviewed-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/20261119144241.360238-2-graypanda.inzag@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/tun_vnet.h | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/net/tun_vnet.h b/drivers/net/tun_vnet.h
index 7fff1ae89cacb..f60d194f00b19 100644
--- a/drivers/net/tun_vnet.h
+++ b/drivers/net/tun_vnet.h
@@ -138,11 +138,10 @@ static inline int __tun_vnet_hdr_get(int sz, unsigned int flags,
 		hdr->hdr_len = cpu_to_tun_vnet16(flags, hdr_len);
 	}
 
+	iov_iter_advance(from, sz - parsed_size);
 	if (hdr_len > iov_iter_count(from))
 		return -EINVAL;
 
-	iov_iter_advance(from, sz - parsed_size);
-
 	return hdr_len;
 }
 
-- 
2.53.0



