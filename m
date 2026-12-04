Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384413;
	b=zvXAmzCvmejr/aO3GeadD0Ushk99BSGrjcZG77F9QqVr3kuJBISASgOjV2W2M3FsuUSU
	 UfxUpn1sp+1TBUSpAPO6xSL00CKmQcP+25by8gJJC14E0yDL3kFlfeYQDY98eT8G3H7u3
	 5ghw8ItfPyNNuoJuYFQfgP2RytFi9gemO9iRtVKK1SdxCJ8QW+rRCv8O0KCSk2kyxFvDA
	 9gQwC9F50JvPJYXHlAqErb0iAi6wRpOc/T15AJxETFzELjTgcIphp7cEqb/GqRorSRiyi
	 QZPelLha+YRxHgTTOL3oI0gvDDIr4wsGY089gvFbvdrbpe5jA0RQms6M/k1Kg5Q05PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vgav5908Rr1F1wANZU1AOPySZ54d1bJ287v4GBFYcc0=;
	b=Cn1mQQrR5HgbdUHkCHGzNxKld8GvJZ67hIQNa2tRLT/JhvAZnSyvLYGWRWWumFoIIr4k
	 JG9AgOtEcrzXNbJk/oMfEfJpU5527x4FK+zDhhg9DcQSbiMvKR5wfTs3N3mljP1gz9AxF
	 PX+V2cb03ai7W8xZOJjhgW5QmH3af0pQB10CJUL8YAUXwMH7Hl2yHhNNalAWee72euUzc
	 X0X5l5SloAK3AuuWkplSh3GQt6f9S6q/vfARDnERl8g47h//mSA3bGGtMhvQSZQfvLTVh
	 06uAys3pXFj90yJO+NPZzjqV+F5ituQXpZd6SgUpBl5ZdS30hnY4uXRQ0u7p6L99c9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DpFNsSjj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7C7606A32C;
	Fri,  4 Dec 2026 11:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DpFNsSjj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E797D1F00897;
	Fri,  4 Dec 2026 11:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384413;
	bh=vgav5908Rr1F1wANZU1AOPySZ54d1bJ287v4GBFYcc0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DpFNsSjjw41vijhgdy26hPWH6nLcg7rXeS93CTkoghXbfAICF1Wcai1somtQoBLdM
	 biszMVzFWRmVIY2mVSIAQqwcedsZccvvwJvggURkgdIdmQ8vmvIBAtTQ9FGWIJ+9VU
	 cxey5+m3pHLEf5wDHfu5rAMAuyf54h2WAksS46DU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nguyen Dinh Phi <phind.uet@gmail.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0138/1167] vsock: reject negative tv_usec in SO_VM_SOCKETS_CONNECT_TIMEOUT
Date: Fri,  4 Dec 2026 18:52:45 +0900
Message-ID: <20261204100705.682534341@linuxfoundation.org>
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
index 9d6dce5311990..3448a838b02f3 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -1842,7 +1842,8 @@ static int vsock_connectible_setsockopt(struct socket *sock,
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



