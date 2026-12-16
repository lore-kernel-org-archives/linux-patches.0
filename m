Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438078;
	b=UG7zpFwXj7oyuAvdZvTgR2A+RbXohg8AIAm80gbfTnSV8JZOOdisf+PGW39dlG2gmP1V
	 k330a8vtLOY6c+J2EoinnvkLF0Eae+vcHGSjq4Saz9psUpKEgUrMFwULD2Mz/10WW+0Vo
	 ooxTVj8JkvNo4FVomzM0qwIZ9I7/VHagOEML0Tue6Kbt+gK89MPLzZdmJOUedkn69xwVZ
	 RiXLFjL6zT6eYvLBUzyMccWuNDEeERoLQajW3QVmL22NM5B3EXLLNgwaIBOHBCY+KCp10
	 GcrL1ITm+/Z1Lzp0wFeEtDIg3fDqE8Ug5p1/836yAQ7nrvelXWJfIb6WagBpLDui5JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438078;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r+LzD0+mz4UsZ73GPb93N+4R6OfWb0bOxGUuGGjxoRo=;
	b=URylh0ow15qKsj4TDqhUMV4+hL57q2qQwkVkF32UlME/lrWNDRnR02tvtZxidlZ13s62
	 EoZU1XYjaeUb7us4u6dztnQToGnr80WIScG9eY2ivZLVeXkNSZCjm4q2HyBkZSEBj+dul
	 uN9GELRa5UQ/vtMUAEx517TsZCVdt49KHtqFXOvluPmdByT2IOB7i6OJeVqYTmkeap7zA
	 jIIiAtseHd0xxuR7ipzZ3DKuxV47vP9+cG833Ys0eKYpnZz1H1BhfmnaDLOeMEKqrYjD0
	 wELV2ZKU760e4vMR6iScNzPkUpuyWU76lbKjAX1JbeC4UJboekaBFTkR4ecmrxQOr3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=prkGQEhp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D84CE606A33F;
	Wed, 16 Dec 2026 16:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=prkGQEhp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36CDC1F0156F;
	Wed, 16 Dec 2026 16:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438078;
	bh=r+LzD0+mz4UsZ73GPb93N+4R6OfWb0bOxGUuGGjxoRo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=prkGQEhpthadZ/GN1oFC8ycCTYmG89kufz3ne6ATOpH3Et02EsuweknZL4mDqXS6G
	 OEW0zNcDiJmiN9onf9ie04L1FN1GnlwXwPS3tzWRq7tlwqEOOj6xC0yQzgIo8C9MTc
	 qgzn3lzJ9HK9BJeYVq7pUzBnJVMCvjAv29r8GEs0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Hannes Reinecke <hare@kernel.org>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 213/986] nvme-tcp: wait for in-flight TLS handshake callback
Date: Wed, 16 Dec 2026 15:41:12 +0100
Message-ID: <20261216145334.571174037@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index 144e378e072d7..d45add0a9e956 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -2077,7 +2077,8 @@ static int nvme_tcp_start_tls(struct nvme_ctrl *nctrl,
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



