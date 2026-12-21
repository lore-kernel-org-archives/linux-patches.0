Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869360;
	b=gPgRh7knDekmaUcKxsePXC3Rrj0vmz/ROLaCQYE4UbAh4sv6jKGVMqcOvRFl7zXEH96e
	 dafrSs3YnIKbCkrB0k6A4IgnLZAighIu/18M3gyHvIrClTL9rwjc4SsFxguOt89eQuQdX
	 gezY5XCcEiHnPJkgkPRTcGZPJ5HfAYAvuP6gA6R8s8liF2IVBrK7DcBShe1pXdpL4rHPT
	 pODyotvUAs53u6NiyKOxJuwhOaSskDzSJp0HoO41Zj7VsDhiXUdY9W47EI/gpe00xPTyO
	 AXrUQIxU+gUzQrtV2m9wBqyUrcdOLhIRJfdoS9tFiwAy+eC46hEw+VPHo/DsX3hH+FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869360;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dHas6EEQaiuFrSq6y5YERNWvzKiRmzk+RT58GWF4xfQ=;
	b=H1E7sqmFVZMVtckMXeXHeN/L5obpQbo7Q2icPaHsNzj8ydceqq98bh45kxcm0DrI0kWP
	 SK49SrbvymzR0MkvkYWlignUyJn8sOXIqImVpEJLXZy98fJT+2G/uSRTREKcll92PnhZO
	 qu6fZ9T6KfZPNmc0Ny0dGApHtO3CSCn1A2gbKlSwEFEdnDzICYOaR9Do8eXTBYsx69SMa
	 EFYxL/IiG9REGMNI4zG+SZnxucvAaxy/VRm6LozCxGZpn/fpOT3V8HJMWbfg000L4hati
	 EFfJid1JiYpDdfEPzad+I8BsfLG/XSzu3NIosHGAWF92sXcXLGXEIaOSiZVDj2bPS6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BAJd81rR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BF9606A31A;
	Mon, 21 Dec 2026 16:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BAJd81rR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD0911F000D9;
	Mon, 21 Dec 2026 16:09:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869360;
	bh=dHas6EEQaiuFrSq6y5YERNWvzKiRmzk+RT58GWF4xfQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BAJd81rRjZkO2j4CFpoFNcJ7wR13+995ALrkIituGP+Veun9d6Cn5NEv49128r0FZ
	 O4qZ14TlYjesRmJBjCijMgTmfFzMy3tCZ9IvZyrvrSls72Zfszh4yyN8cyhAC71n1D
	 ijlHC+5L589sgia9ExAKTUnld6ohGOoQ+fCLioMc=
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
Subject: [PATCH 7.3 322/359] net: tun_vnet: validate hdr_len after skipping header padding
Date: Mon, 21 Dec 2026 16:53:42 +0100
Message-ID: <20261221155113.510171726@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
index 3364e08dd6e08..129be07b47f0c 100644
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



