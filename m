Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386467;
	b=tEFNnyj3I63z5td3K0Fd76eDx+TLPyfSOv8RNQZ4DvvGO4m+inD7iMYBjG6CZ24CwvlM
	 8T+q0cY/gS9T5jUc+IsqhhBvDV80i4d3Lh/N+2x+AFuECHDfAjo0OOVn+58Wk6m3EizU9
	 X5sfomfmikGugc9yylMdgQMsKddrX7tFMNEg/Z9LEe2tIOtp0Jl3/0dbVshBTTIwuQvUp
	 7F2qS83yDDwu4xmkmNFN16CgS1fuS9Jwi5fh6LmtuCiXt8SFHGOkP39aAhY7wtXXguUyp
	 mjliQvurZ9imXbU1/rLBiukJW+PsdLX7v/Tg3q7pm28J4HS78hyT3zGNAotP7WstgXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386467;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tKNnNmnISpACLRTTISsIpegwFGoCt7RhYU0IjFrH/6U=;
	b=UalMQM+evgbediliOSbYeOmH+XIiGJsa1g8EcQgN3hF24ssbCzfkd6i2YXhBbu9y35De
	 gqnY889vcxMNDMdWQEZumqjPbiWWe3ys+QY13QLzGHy3MISThYg148fXWkDSkXWaEE7lB
	 jiEVuDMPwFFK7MMX+S+jGdQdzqBJLrNh6c8WSpyfmd9l/TkkIPuFOlypcx+eJbR0582Bl
	 m2zpxUMXrHM/YZpkPBab8Wdt2teiD5+2EwnPO4FuOc0UwsWXqTYO83Bh8kr38ldrRK6S/
	 b6+yF6pv6OBGf23Wlteha3ZHT8GJVEM5NRYwdOCYsecIbKbguytrYNevn4MZaZFyjSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q7KxwB95;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42AF5606A322;
	Fri,  4 Dec 2026 12:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q7KxwB95
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B26DD1F00933;
	Fri,  4 Dec 2026 12:14:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386467;
	bh=tKNnNmnISpACLRTTISsIpegwFGoCt7RhYU0IjFrH/6U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q7KxwB95szbdXu7zP3NaQ9bsFClToPoMygxrUEi70bydE7rwLZdpd+b63Wkqqu0Zu
	 86FeWnqQ6NsfknpOLyAbS/ONRIU2moi2+NwPQXdxBBOEHQpOs9C8S/myPGBtE7r6Y1
	 8v8stJOVOuUdrQiaZXgfIYwXCdkyidYsJZSlicwc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0974/1167] bpf: Keep the MAC header in bpf_skb_change_tail()
Date: Fri,  4 Dec 2026 19:06:41 +0900
Message-ID: <20261204100727.560139377@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 28ffeb9cb9722f39854f11e5f0511a4a8c12d9fb ]

The least length of the skb is the offset of the transport header when
it's set, also when that is below the offset of the network header.
Callers of tc programs count on a skb that is not shorter than mac_len.

Take the bigger one of the two offsets.

Fixes: 5293efe62df8 ("bpf: add bpf_skb_change_tail helper")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-44-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/filter.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index c6e60b7a01458..60a2137e5653a 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3882,7 +3882,7 @@ static u32 __bpf_skb_min_len(const struct sk_buff *skb)
 	if (skb_transport_header_was_set(skb)) {
 		offset = skb_transport_offset(skb);
 		if (offset > 0)
-			min_len = offset;
+			min_len = max_t(u32, min_len, offset);
 	}
 	return min_len;
 }
-- 
2.53.0



