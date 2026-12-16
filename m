Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433491;
	b=Vi3QxodNduw0l2BA81x1cRuL9oL1pPBQxSu0lQlhxNz1/kbKGsJma4sDYXDYa4oEC0RU
	 5LAwmG8kSAsSQMukL8IA3pk3q6xs2nQ7bfQRlQ7a6/T0fiHS/uIai5vw5SmMGXh0hdFc/
	 lCPQD93Z8Qrff73eHfKaJql8Wq/g3Je8VzYxCq2yWtwVGJSifUJSMbUjCKdOOFlb13Zaz
	 4q2hPwf4B83rKgLcSqqnXF+x/ftiQZa/envXTAUoAbmtW2VmLCgGHAMGk3nlGKBvRLh4L
	 k1CFo0JT7FWczyyiaxJq8V2Rn3k/cxHDrAKOv0JLXxRZOayk13pI0X+NTO1yLkZyOzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433491;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H9nkdmh4/mrUfZiYo6QhIdxUWGs+wZ66gbLRdTKCvBU=;
	b=2o3vdJVOSYYaJSMsJNdN8NX6OYj5X6FcAT+MSZJeVgAjECYNsXdqvOBYrQM8RAQycrgl
	 SnLYqa0C2lkI0VMkRWK86F9vetkAozaiIXsbZBbuMPq6myTixHRgEXxJnGi+Tjr6bBxhK
	 EHZ5+LfJ8Gw6tsHASWKYsOlQ5HsEdzOgD8p6/8kQnvd6hQgZF8fG8B20eDV6M7mg7wESS
	 3vkuhIx8f1Pfxlv1seyGNEfol3wlhn+gxAvN7gpcglr+MYR3fw6Nz7n0Hv6IOuIx9gz/u
	 vsLz9HHZQhECSxnFzEk+1UDDZKk78QCgPJkwKLL2cLJdcReD9/lx4YQ6pHCW5fv9MYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e1zjBXNU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB6B606A31D;
	Wed, 16 Dec 2026 15:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e1zjBXNU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45F371F00936;
	Wed, 16 Dec 2026 15:04:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433490;
	bh=H9nkdmh4/mrUfZiYo6QhIdxUWGs+wZ66gbLRdTKCvBU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e1zjBXNUvWS3GOacQNCK1Etts+kBWPKDKUF6NaY9KkYhefnsgEY1WNQEYNSG0VxIH
	 0ids2g+3ohNz1L9xwgxlng/NUsS4HVimyfdKkDdQjyGynSDWUKNsOpcNteEr6yVyzM
	 f5w7gXtHovMfzy5odAvGPGpYqzl4TV9ISrhcmIoc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Hannes Reinecke <hare@kernel.org>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0223/1124] nvme-tcp: wait for in-flight TLS handshake callback
Date: Wed, 16 Dec 2026 15:39:24 +0100
Message-ID: <20261216145348.092805796@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Avi Weiss <thnkslprpt@gmail.com>

[ Upstream commit 284894b212b5895047c4159525467510d707de5a ]

When nvme_tcp_start_tls() times out or is interrupted,
tls_handshake_cancel() can return false after handshake_complete()
marks the request completed, but before nvme_tcp_tls_done()
finishes. Error cleanup can then release the queue while the
callback still accesses it.

Wait for queue->tls_complete when cancellation loses, before
continuing cleanup. Preserve the original timeout or signal error.

This follows the cancellation/completion synchronization used
in SunRPC for:
- commit d00e32f84ca1 ("sunrpc: wait for in-flight TLS handshake
  callback when cancel loses race")
- commit a89dd5974588 ("SUNRPC: wait for in-flight client TLS
  handshake callback")

Fixes: be8e82caa685 ("nvme-tcp: enable TLS handshake upcall")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/tcp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 8d38e2248ada5..ca77d202f7276 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -2085,7 +2085,8 @@ static int nvme_tcp_start_tls(struct nvme_ctrl *nctrl,
 		dev_err(nctrl->device,
 			"queue %d: TLS handshake failed, error %d\n",
 			qid, ret);
-		tls_handshake_cancel(queue->sock->sk);
+		if (!tls_handshake_cancel(queue->sock->sk))
+			wait_for_completion(&queue->tls_complete);
 	} else {
 		if (queue->tls_err) {
 			dev_err(nctrl->device,
-- 
2.53.0



