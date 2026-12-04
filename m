Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379570;
	b=UVnJjT+9a8HYni4Df6xW4ttLRU1h/tibkZD1i9aOwko/duCgBV1nYg2A57VvVnTcOPIR
	 4QWP1JXr4xiBiCU6oLZ1zZjcDMFkSicMUqWKl/NUe5Ra+quGWKa0Ch6eqxs3ESEpPd07f
	 6XsFbCMmKdCYUdCT/SjOHCNVjZy96+lsvOId3sBCeNE+7GqJmlzzaUG8rAukowNBicBUh
	 cV3dGEOru/hCad11vm1KkbPwjrRpMulwtf01BwOM2esbtut6SKPsRbGLpBE9xPEDWOoUX
	 XAon0xMUcUyKO4rsdoTivo1F7PqavfxzyKPOvHXv/pp2oUKJ4SY1qLpCq6M+OEGx/IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379570;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qdmz2rhvOD0MygU5tVw6fZzZObaEjU0SY+FpKGwO1mM=;
	b=Vhfs5su8jbHh1UGWZOF6eh2nrLn7uVXY/Xl4TBGwNgt4ix9yJ088k9penszOg7vLSoj9
	 h8OdO9EYcYfriImd7ji1fzyYqbGiWhrlge/I7Twa5Cr4VqmJwsDMf1hqwhFdwuQAIf5kB
	 f+RqWjqk8NuxbnxOXtHY6ubH4E2+bAmnvFDjHvupnPYBaXk+77sa+YsRdUATmOA0eoHHl
	 ew9WRA3Lk1OBasVOfs4TH/s9oeHNsqpLbZU44PSw5a3mVqwGzWzJARxPTDvFqJ37QpnZV
	 AgcnQW0QbIFSbW8/ntCmW370e4Rd6s57U0LZI1o/McvcjIckyDrtmN1T/6XHDt959Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2vOPncNZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79149606A32D;
	Fri,  4 Dec 2026 10:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2vOPncNZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBD731F000CE;
	Fri,  4 Dec 2026 10:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379570;
	bh=qdmz2rhvOD0MygU5tVw6fZzZObaEjU0SY+FpKGwO1mM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2vOPncNZWcXlWq1ZSFUFVHCmcfP89ykE30NN0F7BVba5FKl2dwAWniB/N68eMwjjG
	 guS0uPYKUdiOm6pWNyiKgVjS5FyIKgcehwrD949o3POW4TUK/PUhpgf6droU9ILB1b
	 T4g6+7h/xmjhc++6fjg5wmB2ILhj5VCnAa2OoBvk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yang Xiuwei <yangxiuwei@kylinos.cn>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0019/1059] io_uring: fail soft links on negative IOU_COMPLETE results
Date: Fri,  4 Dec 2026 18:52:30 +0900
Message-ID: <20261204100644.533028640@linuxfoundation.org>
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

From: Yang Xiuwei <yangxiuwei@kylinos.cn>

Commit 9ed19503a7b34e1ffb2b81236843204c473b0ae0 upstream.

Handlers such as fsync return IOU_COMPLETE with a negative cqe.res.
The old io_req_complete() path called req_set_fail() for res < 0.
After completions moved into the core, that check was dropped,
so IOSQE_IO_LINK dependents kept running after the head failed.

Fixes: 97b388d70b53 ("io_uring: handle completions in the core")
Signed-off-by: Yang Xiuwei <yangxiuwei@kylinos.cn>
Link: https://patch.msgid.link/20261114041123.109163-1-yangxiuwei@kylinos.cn
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.1 has IOU_OK rather than IOU_COMPLETE]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/io_uring.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index c59fbe6905de9..cedb21c1295ef 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1756,9 +1756,11 @@ static int io_issue_sqe(struct io_kiocb *req, unsigned int issue_flags)
 	}
 
 	if (ret == IOU_OK) {
-		/* not all handlers take care of the internal restart codes */
-		if (unlikely(req->cqe.res <= -ERESTARTSYS))
-			req->cqe.res = io_fixup_restart_res(req->cqe.res);
+		if (unlikely(req->cqe.res < 0)) {
+			if (req->cqe.res <= -ERESTARTSYS)
+				req->cqe.res = io_fixup_restart_res(req->cqe.res);
+			req_set_fail(req);
+		}
 		if (issue_flags & IO_URING_F_COMPLETE_DEFER)
 			io_req_complete_defer(req);
 		else
-- 
2.53.0



