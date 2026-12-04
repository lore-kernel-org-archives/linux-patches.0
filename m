Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382214;
	b=bghlw0vmuCrbmzKWOHS2q30eCr1c2GYSr7/ewf2EmUWbXd36jsCDCbI1wbMLU5Q9q9xj
	 9OCv/ACc+QCeIIAoygLIxbM/PKB+QE7MOFOQBm0ldHm6ghx11llRRaJPS+OVt/uo/r6Bx
	 B1rDb5XpbOarIPrwrKDX+neiVsW0NTLN9o1N8I+xI15R6DxZ4I8577vr9WKgy6C8Ww9W8
	 S1SSSisSvSDohV8b47pV/y7iR3eoNj3qK+E7q98Ssu8k3bQzg2UVEngE4S7PkSBV5Kncn
	 5C5o5ZQJG/OupgKOLQtzAdiM5wgk9+aXFk7P+FlqfJpHSvHUI6a0SW9aR70IQwcQu2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382214;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UPvlTOpxR7nmYr3tzTnN7GovkunLaQvY96Uzfhyf1lU=;
	b=nnPAva1qdIHg67rzb9k9RmPIT4mZmETJk2iMs6awdZc0hT2gyaroFbEdvV7ClROkENMM
	 RLwPfAXeLWOnTEf0nLEC6QSCJoABOpCddVMQNQ/cQ2iU8QV5CwiEkCxREBWk5avEpgIDa
	 W7zRrSyxw05YpM4p2+IOTbAZ9rpqfmbNYEHBep/9TlGmYt9YjnJaUduOzRLdaYMf2bE3M
	 wJiBEZ7NYQfm8R2YWEeHKV8PoRABBDX/4l/vVsv3Fz1SeM84eevYhJbUwisW7oysMxmqC
	 gkOQKJ6RECQT4C1q4MvdYlQybog8JBYRdTTwD7xzuttS6h150TcExEFF5nPD4XyG//Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BuwLRxIS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B60B606A32C;
	Fri,  4 Dec 2026 11:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BuwLRxIS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53A11F000CE;
	Fri,  4 Dec 2026 11:03:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382214;
	bh=UPvlTOpxR7nmYr3tzTnN7GovkunLaQvY96Uzfhyf1lU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BuwLRxISoDrYf3YVK0huMcs6Xix3FPFJoVy2nNvzunMwv3nXQDaJYveT1uZmAkHRm
	 NWy7FC2aoyKhmIEK/okg3Ygi0z9LEfnZFdXc9LoQSJ7xF4GdMwid9aST3JyTsVKSXD
	 v3ys4BqCML+2Y6r+GNfAWahqAF/ni6z13nmJ8x4c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 320/703] bpf: Keep the MAC header in bpf_skb_change_tail()
Date: Fri,  4 Dec 2026 19:03:39 +0900
Message-ID: <20261204100636.291958123@linuxfoundation.org>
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
index f34315dff06ca..1d8cedd4c4f24 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3903,7 +3903,7 @@ static u32 __bpf_skb_min_len(const struct sk_buff *skb)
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



