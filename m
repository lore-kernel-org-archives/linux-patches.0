Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870155;
	b=ee4X4mTvXoDjlVr07O5Ki6hYZXM+RXdpeTnBki123YAIs1WeRBFNybQdDI5xGGXuCEnB
	 dWKCdVrQ/Wo+9gw2KH4a22LLaxslDKdwS00Mnm+9NnhStL5yd4KCj/kmhfztdliHlK2um
	 BHAHBALmVJai4LKfBFHOh9h1N8xXpnqWJMnTEP2WmpA2nwJQNUu28EGj1Zt1J8aR29gZu
	 VBB7LkjhBbjiZi59JzLRhT3KsCGiiiEic9OKtKtvauvOHrvSKsSIn2o9kGIFas8FdeUWf
	 ioefqsG8ay2l3V/uOtKVZxNFY6QQjG1RpdUTOl+rXQLr18Efocm9fpl3OqRyA3U2Yxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870155;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W32sD/0Q7/6VJkpcaFTjrSTo+87ip1sbCdiVy4KtdDw=;
	b=SL/+ZlXQwKBC2odr1pheRnzqSF4FuxY7NtCcy9O2Yhi4D/IdLKeA/LAM6imjrJG9ec3c
	 Bmr1PqjTAoN3+Bo1rW9XdD8LLMFSRf0kT+xAxyf0Apv4VGWWDapm+tfwhfnOxpPWkVou3
	 gw4n8HL+V97nCHoYKVyBf7bbLk7NsvJ+Wc9zdyNq+0+bTeJ3oWWsOerUakPkatMDpV7IC
	 0RxEzcsjufMKm7x154EAT/jrrAYbfSJrtJDWzZVzOplLsRI2bZL+JMqjm9iUhLyoI4a9J
	 sjWkffDOzBDc8c20xwbIUZFCOyLyVVldNqFe3d4Jh2LZ0rY9DL1QukDAes53rfaW9Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=06QUzboh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49087606A31A;
	Mon, 21 Dec 2026 16:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=06QUzboh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8D8E1F000D9;
	Mon, 21 Dec 2026 16:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870155;
	bh=W32sD/0Q7/6VJkpcaFTjrSTo+87ip1sbCdiVy4KtdDw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=06QUzbohYVsFsXhaB/oNCto1k7Bl6lGuMVW8qhWv699XMcJRjK42Yt8BKHmynKoJm
	 oxgLWNSqYem9NLPJDTlkgtA2AxXc1yBm+BZ4d5a24dpvYex0riOmNZZF8hSL9xlvzW
	 fUB16xxQf4yQrVpk0yzkStOzQnbiJwodsI5uApnw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gwanhyun Lee <gwanhyunlee@gmail.com>,
	Junyoung Jang <graypanda.inzag@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 278/336] tap: clamp zero-copy copylen to remaining payload length
Date: Mon, 21 Dec 2026 16:53:39 +0100
Message-ID: <20261221155109.843560231@linuxfoundation.org>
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

[ Upstream commit b8803d4874ac87bc98e5fd14392d472841c4507f ]

tap_get_user() chooses GOODCOPY_LEN when the virtio hdr_len is zero,
without limiting it to the payload remaining after the virtio header.
A 246-byte padded header and a 14-byte Ethernet frame give vhost-net a
260-byte TX descriptor, above its 256-byte zero-copy threshold. The
128-byte skb head then contains only 14 copied bytes; the rest can be
transmitted as stale kernel heap contents.

The original macvtap zero-copy support introduced the copylen choice.
Commit bab632d69ee4 ("vhost: vhost TX zero-copy support") connected
the in-tree vhost-net caller, so this case predates the v6.15 header
validation regression.

Clamp copylen to the remaining payload before allocating the skb. This
also covers cases where the entire frame fits in the skb's linear area.

An AI-assisted code review found this issue. An x86-64 QEMU/vhost-net
reproducer observed a 128-byte frame from 14 input bytes, including a
114-byte uncopied tail. The patched kernel delivered 14 bytes in the
same test and in 400 repeated short-frame sends.

Fixes: 97bc3633bec7 ("macvtap: macvtapTX zero-copy support")
Co-developed-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Junyoung Jang <graypanda.inzag@gmail.com>
Reviewed-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/20261119144241.360238-3-graypanda.inzag@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/tap.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/tap.c b/drivers/net/tap.c
index 26b9c44516c7d..388ce4a6ff4fc 100644
--- a/drivers/net/tap.c
+++ b/drivers/net/tap.c
@@ -615,6 +615,8 @@ static ssize_t tap_get_user(struct tap_queue *q, void *msg_control,
 		struct iov_iter i;
 
 		copylen = clamp(hdr_len ?: GOODCOPY_LEN, ETH_HLEN, good_linear);
+		/* The remaining payload may be shorter than copylen. */
+		copylen = min_t(unsigned long, copylen, len);
 		linear = copylen;
 		i = *from;
 		iov_iter_advance(&i, copylen);
-- 
2.53.0



