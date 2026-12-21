Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869254;
	b=pps4XZDAvpdd9r/ZLZKpUot0rJVCQ5uvoM8RcJ+OEcX9cUiDpZevvRtAqzk0P/BaAEHQ
	 wwJFfEzuFNq5/TXKpSXPy5TIXdEpLCT6Ex+Nf4aIUJRJcBdPrtXu3GDPXNnmQm19wQtRh
	 5EOFBseN379F8SxR5p5Ea/8AHZkzgfMjbGA2c2XslLZX/gllfcfPIXXafOT7bNvgufPQq
	 U5YUAC7cfCf5Ml+fEVWFUaeSKGOFYOp1pappgNxBFy2QRsmIkRzbZiVn/4icbpzafn8C8
	 qp8NaLOddmwMxU7FvwdxKVMIK0GkdbbEw1kAkH+7NsgEsiTeFdVXXpc/XrEurTo43pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869254;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jgSqoh35qocz008OhQzOjv3Q7CqdWv8ggOwYfmT0VPo=;
	b=PHNVoRdJX9z/sTVMQqxyofTDeECjdLTfz/22wQPnIs68VSyHwqeD4R/RWsO00Ql2Dvsl
	 tuvqaX4ksxut+4coxMgxDx1V/BrCyuiv+KeP6qYy814uzH73CoAPstxux2pmIwkfl0ifP
	 rqQ9TFR2jsLVYQYXPNbQtt4vfL7DVky/I3FHwNjt5ysFwfegHVLashNW9TWWXAQlSENaK
	 unf9Jxu00ogQ+vE/hwyQ+uAPbRUm3TKo4AgFZ0xxVGHJ6UI0p3qMSvryRFJALc1wwHjT0
	 n9gxGKa6y6fgkHOPv0OR06NaIJegf31xOmHgfw7bl6pAv5lTB1AD9+XvW33ryU9TyxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EIQY2i+V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D15606A31A;
	Mon, 21 Dec 2026 16:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EIQY2i+V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 327371F000D9;
	Mon, 21 Dec 2026 16:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869254;
	bh=jgSqoh35qocz008OhQzOjv3Q7CqdWv8ggOwYfmT0VPo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EIQY2i+Vrnq6Qo5N4Yt4CJRIlGhLk1BvjLNsBj67DQHnxgP4p1S8n4k1ziPe3QbAj
	 N4GcQRcw3UVAz/xkSW1CxJ4287OjefggYxMENl/mFKJ/8GMjvjGAOTbKSWoMu9RQqf
	 zu8DnGoSYavS7KmB1yFmoEfwu5DoCu0RfDm9pmzw=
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
Subject: [PATCH 7.3 324/359] tun: clamp zero-copy copylen to remaining payload length
Date: Mon, 21 Dec 2026 16:53:44 +0100
Message-ID: <20261221155113.555176818@linuxfoundation.org>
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
index 908740340ab60..b31cc27875608 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -1878,6 +1878,7 @@ static ssize_t tun_get_user(struct tun_struct *tun, struct tun_file *tfile,
 		 * The rest of the buffer is mapped from userspace.
 		 */
 		copylen = min(hdr_len ? hdr_len : GOODCOPY_LEN, good_linear);
+		copylen = min_t(size_t, copylen, len);
 		linear = copylen;
 		iov_iter_advance(&i, copylen);
 		if (iov_iter_npages(&i, INT_MAX) <= MAX_SKB_FRAGS)
-- 
2.53.0



