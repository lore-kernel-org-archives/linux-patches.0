Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383637;
	b=X3O8ged2TAeWehsqymIJsuL5nkFVijnSE1lI5z/IZQiy+QXL3PPCQz8lUd74RfPqt0vF
	 yfC0dc1ZQ5q49O0/bHbDdi5uU59ce/IaIWNoOUdNkjJ9JrXn/16XSRPMdgQjPFsowjtE7
	 Ulgfy39pYZP2lCkqKQI2MfXAD3oLKFVskdzZHJcjC3eDa+Bx9P8K2cCEqMlFBvqj4zpRX
	 ABqxWOG6vmCykWxxO0lgz3RO+YV5s7aed7Yd7k+kiyJjwgjuF5VxZaXRxqbQ2a/xaOMKJ
	 EVY8aAHRFGfqNvHEoV36g1U5K3YTKIKIIVinyClIcAAl8bAH63Gpr/ndyMEfZ8eUjRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383637;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p4V1QMIptnHkmjshHjxA/WyW40MATDY06eXFBi8p4A8=;
	b=X2PIdQrYAynduCQxSgQcEg5rGTRLrOvddEfnHcXhhKR9p+zxlCgeJOPOtI3yBlM/60Vy
	 C4L/WHnOBNrpmnagX8IZJ4FvKAEo/nk0X4iSuxWA64QD847k8CWxu6Wsg4WhIfBl/BE2e
	 N2vHdySoYDfAK7VdsAu1MNqLXA/e/vH00QZR4gdZihrxXlxVf5IXATe6zD79fd1GKzjfZ
	 FRP3aCItQZWEQ2B0bf30yKcQ2D2fEbZ4tE/Zz3NJ0AgFEHvCENQIuxQQcFivjsQ3aj/3y
	 N6gl37ZvVAFmMzi9fcVvuParmZEUXg8x9nUkx9Od4Ug/XDTJHzrLVgsg5yPHrpVKZyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vnHL77IP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAEE8606A322;
	Fri,  4 Dec 2026 11:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vnHL77IP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A6A01F000C2;
	Fri,  4 Dec 2026 11:27:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383637;
	bh=p4V1QMIptnHkmjshHjxA/WyW40MATDY06eXFBi8p4A8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vnHL77IPSFm8EpQjRGl/FtKA4IYW0awOmKqRUuxjSgBxdzLih7jQux0lqYl36XzsL
	 VGaagqxTFZlD0p9BieW8bCaQzgF/f6QpXBYKXZlE84Lc+bvGPlyuKdMSwgc1t8Fpeh
	 ZYu4dB/Ac0rt60gC+jboOQ9d50B2Y0l6MsS2ov/s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 307/555] bpf: Keep the MAC header in bpf_skb_change_tail()
Date: Fri,  4 Dec 2026 19:05:50 +0900
Message-ID: <20261204100621.113955054@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index c2e26724a7548..377cbf801d7e3 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3911,7 +3911,7 @@ static u32 __bpf_skb_min_len(const struct sk_buff *skb)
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



