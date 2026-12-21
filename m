Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868658;
	b=mzG5kExreOXwegpos60GOQ4qy7iUQhxlcPdPkAKy8M+g+eytqNQ0n7fGcp81fzVTRa54
	 DxkMsZgiT5XBC8VPqvkOc8IP2nK7P5gnT25oohVIoxCr6uLhUau+jJOdbhx1ppl9hMYUj
	 F8tPUFnkKJ5pdgG9X5anD/GCZpgIAxWvYH6rZnhvyBPkIJet+h2Ua98g0jFCIh8sCULax
	 LNCSxgC5SUOIeVB1niziIV1aiMetmyxKPe3+9X/3ELmwNNyLK2xOV7jUpxswpIJq0Q+kW
	 YKdGy3i5zmZ4/UA3S/QRRac30+Fyy0hhRq6ABJMi60FDAmhqJbbzEOpy3GwdE8mWPzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NbT0fWIGskPWcaSyKqAKrc3WZ16Nn8/jvf3ZztTL4+M=;
	b=1SfeP+UNpZg5Sd/HsM284GrhNnhC3LMD+W8LpmYjQS27lNNPckDpRGLNOUtDrSc5RUqX
	 mZPA2HhJOv4EBPS3X7NDsF69AiajPEx7VUjjSxyaPxcZ6nNO+fbL/wV1Crc4IJ8ToCBlT
	 phCAZH4BIL5h6w+SQz+BMDFPwXiYsfYbGTMwfU4YsgSR/10Ps8bDEm4eXIhe7oAJKHtwU
	 /emoW7LKLwz6olkdpQqNkKleBUmk/V+bARm/OHS4lQ5lpXbIEum9h3wjiyrNvOJY45Doo
	 bJdKmLNl8X3m5+mVbMW44Bo900rhkRtBup1I3OhB34gM6a6Sqgy+yBHhyb1hBcc/rWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vQgM+QCc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C20D0606A333;
	Mon, 21 Dec 2026 15:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vQgM+QCc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E2901F000D9;
	Mon, 21 Dec 2026 15:57:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868658;
	bh=NbT0fWIGskPWcaSyKqAKrc3WZ16Nn8/jvf3ZztTL4+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vQgM+QCc6f0tcAinqCnW1tcmi2IcSaAOtjtEjk9LEYEDd1TP74dVj+amHDiCvMi58
	 28oxUtnF1sXkVyID4FyuklKQxFR5N0Jvnd+9LHQvLTyTWXaBKZ1cNid4KS/WoVsZKC
	 yuU2C3QE2E0eA8VlaJaxu+06r4eLV2RbGbZI/sow=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 086/359] io_uring/waitid: return -EAGAIN for a non-blocking pidfd
Date: Mon, 21 Dec 2026 16:49:46 +0100
Message-ID: <20261221155108.043514171@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Nickolai Zeldovich <nickolai@csail.mit.edu>

Commit c82621eb2c9a00b514a459951609e04843d467bb upstream.

IORING_OP_WAITID on a pidfd opened with PIDFD_NONBLOCK completes at
once with res 0 and an all-zero siginfo when the child has not changed
state, although WNOHANG was not requested. waitid(2) with the same
arguments fails with -EAGAIN. An application that submits the same
request it would pass to waitid(2) and treats res 0 as "the child
changed state" sees si_signo 0 and si_pid 0 instead.

kernel_waitid_prepare() turns an O_NONBLOCK pidfd into WNOHANG in
wo->wo_flags. kernel_waitid() then maps the resulting 0 return to
-EAGAIN when the caller did not ask for WNOHANG itself, as added in
commit ba7d25f3dff6 ("exit: support non-blocking pidfds").
io_waitid() uses kernel_waitid_prepare() and __do_wait() directly and
does not do that mapping.

Do the same check in io_waitid() before completing the request. Only
the inline path needs it: with WNOHANG set, __do_wait() never returns
-ERESTARTSYS, so such a request is never armed on the wait queue.

Reproduced on x86_64 under QEMU: with a PIDFD_NONBLOCK pidfd of a
running child and options = WEXITED, waitid(2) fails with -EAGAIN and
IORING_OP_WAITID completed with res 0 before the change; it completes
with res -EAGAIN after it.

Fixes: f31ecf671ddc ("io_uring: add IORING_OP_WAITID support")
Assisted-by: LLM
Signed-off-by: Nickolai Zeldovich <nickolai@csail.mit.edu>
Link: https://patch.msgid.link/20261018025824.799245-1-nickolai@csail.mit.edu
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/waitid.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/io_uring/waitid.c b/io_uring/waitid.c
index 172cf770b29b2..986fb46639e8e 100644
--- a/io_uring/waitid.c
+++ b/io_uring/waitid.c
@@ -10,6 +10,7 @@
 #include <linux/io_uring.h>
 
 #include <uapi/linux/io_uring.h>
+#include <uapi/linux/wait.h>
 
 #include "io_uring.h"
 #include "cancel.h"
@@ -368,6 +369,9 @@ int io_waitid(struct io_kiocb *req, unsigned int issue_flags)
 
 	hlist_del_init(&req->hash_node);
 	io_waitid_remove_wq(req);
+	/* a non-blocking pidfd implies WNOHANG, report it as waitid(2) does */
+	if (!ret && !(iw->options & WNOHANG) && (iwa->wo.wo_flags & WNOHANG))
+		ret = -EAGAIN;
 	ret = io_waitid_finish(req, ret);
 
 	io_ring_submit_unlock(ctx, issue_flags);
-- 
2.53.0



