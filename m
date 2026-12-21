Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869583;
	b=0Ds5gKMDK9MWYhwBKQb61x4f/RaJxAehuDsBRLVgs9/K9+cETtbcYmXgqItYt5O0pIhk
	 79La/LKQOcK4Jel/fEMQOMKXjHuPu9ByDchm0ggXthW4uEbHjZ4p9MF8zM8V+bDKlOQjL
	 4CqWdLOWf8NISMsWuDMXIbq9PnL+qNz5irlHcaVmpkaIfCq0OZwmIvONnOXaRiXoAQF+H
	 x1XPcyX+7P9xtINETklpwGC95zq3U9aRWPac7R+Po3Uwl4xCnrbAMj8Tj2SRRfQuDWre8
	 FLetK5kj35k1pDue1FC+RtRZtDK1Y4WBPkBw09QJpVbrR5aGu1BH9wi/YgYPOeVEx3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869583;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZzpdtQn3CfDwAEQqw/0OJlBliDhFfcfB+X6947kbhlA=;
	b=WRHOMkBu1tBDE0chSCmddC/mW0f9qOMH0ULcAwLjU8jlSWEW1UalN2VUDPWzw5STgvO7
	 B53XI8Ugqu1BWvm6EndjKtOtqYGZhusqdEbSxFQvMswKm4quXkUDCV44frFq4BD6Ne2aU
	 k1G+H4X9vVvnzZ3VDb+UyKpIRkYbpQlJjmizy7jDNKl7ZPFwisdN+SIzJZM924reUxnmo
	 eEcOdIrcZLIdWIWp4kzXwnhmiVWTEnRxoyTfu1GKjB+RMVNS/mu++DfyZennf/mfO796t
	 Y9mrLltw0AqilbAodA3EH1/AfKR4DXs13LLA/qGv2LlRrfOWuEZxG/wIH24GCHJHR/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dFmeSPCl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5881A606A333;
	Mon, 21 Dec 2026 16:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dFmeSPCl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA1991F000D9;
	Mon, 21 Dec 2026 16:13:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869583;
	bh=ZzpdtQn3CfDwAEQqw/0OJlBliDhFfcfB+X6947kbhlA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dFmeSPClthPnv9yIfBU/gT/O5X9rGdUkAt8umwH3tfwbOvePYcU7eu9IFC2Bvlozp
	 qhingZfd7K89vPGSjhVvPGMDlhNYo10pQpDnC/zQe0TZSBxj1US/pVEqUos0Glhkkx
	 xEjKxa58JNpJkab/F3NhNC/xgAIX3iS52lP28CLY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 095/336] io_uring/waitid: return -EAGAIN for a non-blocking pidfd
Date: Mon, 21 Dec 2026 16:50:36 +0100
Message-ID: <20261221155105.541984553@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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



