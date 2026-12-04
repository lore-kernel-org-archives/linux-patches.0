Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387021;
	b=mcAK+w/8ugzlHPMvZCVs723ItAHr7FU00+rHQDP7hWS/RJqywjurZpWlnZhu1o/2qTgF
	 GDgmCQbVvs1FYhEKvaufcgmFKLRP0uck/QCJovZtUkVmYzz2ebfZ8ZW9ohPzDhqp5UQR8
	 JnomGio3CA/2i2WgAQXuBA31NH2ayE+i9wqhSjjisB5ltphn10JZjrUdicewE3tYFnFDf
	 a7fQjl5QUQUENbHTqkhmtdeaOA5hI0cafPUlVPu0Y9gUiqLp7bVa2OaPmQ99bhi9pKjLn
	 yWO7Kb6EB9qewnM63vY4wxPlBYrO2isc2F+bTWpxOCHYMQ2U9PxlyNKAvCF+lXLJuyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387021;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U/CVV11+N4e/DYjK3MHK0zofthGF0gQweqaVx+GkCcI=;
	b=elbsIkhcLyxrahmXDKSBU+A1d2NJaoEf+B6KhiYDqxY6UFglOphezunAG3Gn7JBh2c3M
	 xYTPxTzaHkMc3t5P9oFccy8WpbjZ5MK92LPBDhcOKboCq6t7B7S6AgMIh4gpp3xB+1wZw
	 WdZ8NO585ya/2oSzNIkFN3rk0I99iy8KT3MgC0JyVVvhROlFwCfCPQJwckx9ZpQo8eW+N
	 y6jW9zgR9eqgq11+OtrVzI0+00Is2mmr5m9kM9Y30J+fgNtOGml58OdwIbE3wlm09aDVp
	 iqKEs37pQK1R7JJi5JakjMv3lU55rawDSsHzkHFe5AgDGz4d9nzTtMQ3UNElSUeJTVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i0IYPrqo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D80606A332;
	Fri,  4 Dec 2026 12:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i0IYPrqo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D01CC1F000CE;
	Fri,  4 Dec 2026 12:23:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387021;
	bh=U/CVV11+N4e/DYjK3MHK0zofthGF0gQweqaVx+GkCcI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i0IYPrqo0UDQ5k+/dumU8EZHiDonvb7fnnm40hk7cN1dVv4JYRLnfJsEdEawQ6PS/
	 ioAxml3hakOfh//s0GrEBUEVezHlvknbwEiVX7kVk8Hr3qua+f4iKmV9l71Xi1f4lZ
	 DLqXrgTlPk4u/dVpyUnRv1KQo8QjICZrGqaiYn0k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nguyen Dinh Phi <phind.uet@gmail.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0099/1059] vsock: reject negative tv_usec in SO_VM_SOCKETS_CONNECT_TIMEOUT
Date: Fri,  4 Dec 2026 18:53:50 +0900
Message-ID: <20261204100646.683650420@linuxfoundation.org>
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

From: Nguyen Dinh Phi <phind.uet@gmail.com>

[ Upstream commit c0ef6144b4d60afb90bc6d8db3ffdac043cd6ffc ]

The timeval validation checks tv_usec < USEC_PER_SEC but not
tv_usec >= 0, so a negative tv_usec makes the timeout computation
wrap into a bogus value, later tripping "schedule_timeout: wrong
timeout value" instead of being rejected.

Fixes: d021c344051a ("VSOCK: Introduce VM Sockets")
Signed-off-by: Nguyen Dinh Phi <phind.uet@gmail.com>
Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
Link: https://patch.msgid.link/20261030064428.73930-1-phind.uet@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/vmw_vsock/af_vsock.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 5675f224ea7d8..9d8d4174beda6 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -1779,7 +1779,8 @@ static int vsock_connectible_setsockopt(struct socket *sock,
 					     optname == SO_VM_SOCKETS_CONNECT_TIMEOUT_OLD);
 		if (err)
 			break;
-		if (tv.tv_sec >= 0 && tv.tv_usec < USEC_PER_SEC &&
+		if (tv.tv_sec >= 0 && tv.tv_usec >= 0 &&
+		    tv.tv_usec < USEC_PER_SEC &&
 		    tv.tv_sec < (MAX_SCHEDULE_TIMEOUT / HZ - 1)) {
 			vsk->connect_timeout = tv.tv_sec * HZ +
 				DIV_ROUND_UP((unsigned long)tv.tv_usec, (USEC_PER_SEC / HZ));
-- 
2.53.0



