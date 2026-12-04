Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379522;
	b=02KQgCr4bqERxcKj1cCbkMJilQDR+WJ7cYs98HXX1UXEpiwzxtzigwcVv5LyODEuTkRv
	 q0coiXFGG3raWXdFePlpOolzyE/VpBfhY8xaws1dY96Cj32j8YLUGhA532f0BIyGsnZgC
	 lA+pfs9OvBlAcOjciR0wAe09mSdONLn1oLClJj73QiN/9mXAr4wiaz8cNMuXJQUAxy2Hr
	 aetpQjmXshfqxTimJpcOCJtqSUPAwy5gDCtZyMlPxEZMSjq9T6/cLnrP15x4eTRmtM62D
	 lbTjX/7ZetiAqIjpjsxEhlFNqLZcy/YSz4wLwD4r500ENogD4uEvnKYAW8z1xN+KIlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379522;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dyq96o18PUhm3Czn4AQnmH19aBe6HR7jxW3/T9Qy5WQ=;
	b=JTPMydQ2uShtPcdajjQriPf9S3vzLwqUnq03hZnSfooNbBR6RiHRaZvy9n9m6f3V1MH+
	 dfxFpULteWjluK3+THX+CWm52uK4gXBT+P3Y0DCPpndA//nNkg9tgrFpJdSyLk46WeOIw
	 KbZBx+3X/bJtz5BrD/6/iOKcwk48nRZ53G4I2g2yYf/QGLsSO57GhRgXZlzAfSixFfCPh
	 1fQfAZACbMMSILrvZDWYUbJKPxQjndPVYwQSxxmDazJ7MY9x0le3lqda9+z4JxFlq0zel
	 SgY0/GxyhTbD1c4imJV+nIm8p1CSUqpa4Z5Ml3jM/xTgZteh+6CTQn3wGkNga9MzjPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YLtaqYN3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74700606A322;
	Fri,  4 Dec 2026 10:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YLtaqYN3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1BFC1F000C2;
	Fri,  4 Dec 2026 10:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379522;
	bh=Dyq96o18PUhm3Czn4AQnmH19aBe6HR7jxW3/T9Qy5WQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YLtaqYN3cBJRf8v7mKMNj3KagVMywjwiVRNYSTJ4HN3Nz24mrOrqIwAKKDmYEQ6w9
	 xl5QxuhvcDRS6vgAKiyVc95okPXpNs+kCYZaTE0K+t84MuEmpKX5zrSKEgp72qO3o/
	 dhrzxoYoh8jTSZe4bbkMCGIB+CjwA6xhckZcKFAs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0028/1167] io_uring: signal SQPOLL task_work with TWA_SIGNAL_NO_IPI
Date: Fri,  4 Dec 2026 18:50:55 +0900
Message-ID: <20261204100702.776956209@linuxfoundation.org>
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

From: Jens Axboe <axboe@kernel.dk>

Commit dbcabac138fdfc730ba458ed2199ff1f29a271fc upstream.

Before SQPOLL was transitioned to managing its own task_work, the core
used TWA_SIGNAL_NO_IPI to ensure that task_work was processed. If not,
we can't be sure that all task_work is processed at SQPOLL thread exit
time.

Fixes: af5d68f8892f ("io_uring/sqpoll: manage task_work privately")
Cc: stable@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/io_uring.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 895011a3d8ce3..4c88bd805b8cb 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1412,8 +1412,8 @@ static void io_req_normal_work_add(struct io_kiocb *req)
 	if (ctx->flags & IORING_SETUP_SQPOLL) {
 		struct io_sq_data *sqd = ctx->sq_data;
 
-		if (wq_has_sleeper(&sqd->wait))
-			wake_up(&sqd->wait);
+		if (sqd->thread)
+			__set_notify_signal(sqd->thread);
 		return;
 	}
 
-- 
2.53.0



