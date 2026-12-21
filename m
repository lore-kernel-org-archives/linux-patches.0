Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870042;
	b=TSKVd7RFI689r4WoqHkuthF4a9t5lb718BpPdH4cxRL3WO9tXKfKKY8i46//tb3aEMD6
	 kvHu3HAT+Z6miptIZbACPcMnoHIhKJS+ULzWsRJJabWfFZxdmcB99L3E+h+NKOJfWrA5d
	 NoRAG+2l0m2rxuo9sakNRgfuYWJvSeCoHSWzEVcnkjtcCQkNvhT6j/uDmOV4u0hMkb+8e
	 /woj2i8i0aLtrY9Ob6+wM7hOQ7zQGNsZDCWoRb8TCu5KYwGnqAV46NvOUdgXzMPd0Ggbn
	 soParjR9hnTnVkhoakuGGTytmcmW7LZAbJTliiYe/Yx0dwGyXiMU5Dcawt3f//H23jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870042;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fAN1K3NOAVMdCeybXsmP485iETTKvmSsm6795oKGyNI=;
	b=CI0znpDeiqZJ1bEudrFKOkj9/cifKH5pV3RsCn5YqnqoQ5HoHSw0Apv1/fQLZt74FzUy
	 Jwjuu1ZTVTwBe2P4CKQBLdf/paV7xgXAb0wU+pxAnKtyGNKYHJnlDXafM/IZwFnP/mDpq
	 cL9NhMgxQIGxkej0A6t+nw/fJ+eTjiBQKeUGEGTtJ+LdD8nc4A/mTYWSJ/Y4IaYFUoZUy
	 yl07D7qc3NWVBDlAB3HJ5tocV9L9w3hEhIAM4uiFbGo7pcndsGZwl6NyxSYtD8m7PKdrq
	 r//V/p4vSSISJtJg4e4bOLTOqs30fRYNlgeBySz8YbgHkdLfWmNYTxCL1yt7Vt3FTqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qjIfUf0D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780B7606A334;
	Mon, 21 Dec 2026 16:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qjIfUf0D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7F421F000D9;
	Mon, 21 Dec 2026 16:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870042;
	bh=fAN1K3NOAVMdCeybXsmP485iETTKvmSsm6795oKGyNI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qjIfUf0DWDgzJdGjNqM1wRxNZTtPMGisSLIlMbFhDQ/0wfpjov3BQDuQM1CS9iOJE
	 9qbaNivRWjzf5zDzt/ZMIVh1wJO15mjxbJ2ow9/kUb3eDSSSBSYv7pPzsmodiY+QwV
	 ZgGslsMLFgh6kCGacCfS2/sWvuJL7CnUT449afEY=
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
Subject: [PATCH 6.18 279/336] tun: clamp zero-copy copylen to remaining payload length
Date: Mon, 21 Dec 2026 16:53:40 +0100
Message-ID: <20261221155109.865744549@linuxfoundation.org>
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

[ Upstream commit 7c7f57e5376f3dd412582a16bd5354a57092b54c ]

tun_get_user() also derives copylen from hdr_len or GOODCOPY_LEN
without bounding it to len after removing the virtio header. A
padded header can make a short frame cross vhost-net's zero-copy
threshold. tun_alloc_skb() then reserves more linear packet data than
zerocopy_sg_from_iter() copies, and the uncopied tail can be delivered
to the network stack.

Limit copylen to len before the NAPI fragments and skb allocation
branches. The requested copy length then cannot exceed the supplied
payload. The normal skb-building path is unchanged.

This matching tun issue was noted during review of the tap zero-copy
fix. An AI coding assistant helped prepare the /dev/net/tun
reproducer. In x86-64 QEMU/vhost-net, a 14-byte input produced a
128-byte frame with a nonzero uncopied tail. The patched kernel
delivered 14 bytes, completed 300 repeated short sends, and still
selected zero-copy for a later 400-byte frame.

Suggested-by: Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Fixes: 0690899b4d45 ("tun: experimental zero copy tx support")
Co-developed-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Junyoung Jang <graypanda.inzag@gmail.com>
Reviewed-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/20261119144241.360238-4-graypanda.inzag@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/tun.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index 15ea9f991a5fd..8a100328c1b04 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -1794,6 +1794,7 @@ static ssize_t tun_get_user(struct tun_struct *tun, struct tun_file *tfile,
 		 * The rest of the buffer is mapped from userspace.
 		 */
 		copylen = min(hdr_len ? hdr_len : GOODCOPY_LEN, good_linear);
+		copylen = min_t(size_t, copylen, len);
 		linear = copylen;
 		iov_iter_advance(&i, copylen);
 		if (iov_iter_npages(&i, INT_MAX) <= MAX_SKB_FRAGS)
-- 
2.53.0



