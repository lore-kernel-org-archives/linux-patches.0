Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381203;
	b=jV16cofT4a13fVW2MaM4pw8IIhR92isBKHiQI6JxVabcj8uoQyLZMHBJKGWolUl1HvOv
	 Qyh8HllhLx/rGuXRKvApRfEQQUCiGNCyIm4ZFhdrU0S0Mzgxti1D8ZclE2qRBJ/YRPZUA
	 2JIlkSh41EsLnbTwRHkazIdKquCoPhWGrvlpOBng42M+sLtvmL9fVm+v+c7hND7V3naUT
	 eWqSJG125VjoI4faSB6yZkDjlvLzgLh5/LtYoXyhgFwvuz1Di+vzxihUl+awLI1liDQ1w
	 leO8qaW4debMWL4ucImljIrgP+cPmdy/JZKu1M98S3ZbuJtcD5CW6vOSVwPdI1lgwHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381203;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=80/2FLXS4bUwarji8BjVzbDmoC2H5Ygpw1gFSAIa3co=;
	b=QRSyfsyb1rvllejRydAFiiaFVU+GOOnngMTKjMPNkeEQRSHlQbytbSWwbiCmT3pv1WDi
	 0LEjn9daJRlwn0sYr82G0bzc77qv0kUHic0Lv3t4Uam6UgfrBJvf8FlNr4SWxF7le5YtO
	 Ik9ZbzYEUXrZ5HZ3qM68jlB/Tf3R5rf8V1PoonAQs2wIn0KlT1bN6fZuqEyxGRoMbLU0r
	 LnPILCbJbH+nIlaJql4DaPoVwq+JP4FKFasSmu6kuzLi6Igvz2sPN2UU1ux4hyxVmaWxw
	 ZatVrna9k0PuFKvpSUCEbH3jhBDxU5wk7Xjs1YIjT2aiUMvcgqXv/CjwFweSuRp7Tkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2HV0qSru;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315E2606A322;
	Fri,  4 Dec 2026 10:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2HV0qSru
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94FA21F000C2;
	Fri,  4 Dec 2026 10:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381203;
	bh=80/2FLXS4bUwarji8BjVzbDmoC2H5Ygpw1gFSAIa3co=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2HV0qSruoJthVZPDWrr8+wdsx0PyX12jngJ2Lv4Pvd4xHXKjbqwMAqZbDHoBZ7NkH
	 DM0ixUroX72+rsoGHm0PWLBbA+zI5DbvbDYy+5MswearF4lYux9LyOKuF2TK/Vv1ug
	 sHLnL/K0TSWi2KDUEgtSuuW+3BULddFkSXtQwSQo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Ming Lei <tom.leiming@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 7.3 602/742] ublk: dispatch the next fetch after a batch failure
Date: Fri,  4 Dec 2026 19:07:46 +0900
Message-ID: <20261204100651.109745093@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit a6f37fb3f5747bb7cca5cd6630dfeea4435022a1 upstream.

When a batch fetch fails, for example because its provided-buffer group
is empty, ublk_batch_dispatch() removes the failed fetch and returns.
Pending I/O tags stay in evts_fifo even if another fetch with usable
buffers is already queued. With no new I/O or fetch submission to select
it, that fetch and the outstanding block requests cannot make progress.

Claim the next queued fetch under evts_lock before completing and freeing
the failed one, then schedule its dispatch in the proper task context.
Marking it active before dropping the lock also prevents cancellation
from taking it before its task work is queued.

Fixes: a4d883755399 ("ublk: add UBLK_U_IO_FETCH_IO_CMDS for batch I/O processing")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Reviewed-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/20261115003352168cE_tyVxSyZV124AM31htL@zte.com.cn
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/block/ublk_drv.c |   25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -835,23 +835,27 @@ static void __ublk_release_fcmd(struct u
 	WRITE_ONCE(ubq->active_fcmd, NULL);
 }
 
-/*
- * Nothing can move on, so clear ->active_fcmd, and the caller should stop
- * dispatching
- */
-static void ublk_batch_deinit_fetch_buf(struct ublk_queue *ubq,
-					const struct ublk_batch_io_data *data,
-					struct ublk_batch_fetch_cmd *fcmd,
-					int res)
+static struct ublk_batch_fetch_cmd *__ublk_acquire_fcmd(struct ublk_queue *ubq);
+
+/* Remove the failed fetch and claim the next one before dropping its reference. */
+static struct ublk_batch_fetch_cmd *
+ublk_batch_deinit_fetch_buf(struct ublk_queue *ubq,
+			    const struct ublk_batch_io_data *data,
+			    struct ublk_batch_fetch_cmd *fcmd,
+			    int res)
 {
+	struct ublk_batch_fetch_cmd *next_fcmd;
+
 	spin_lock(&ubq->evts_lock);
 	list_del_init(&fcmd->node);
 	WARN_ON_ONCE(fcmd != ubq->active_fcmd);
 	__ublk_release_fcmd(ubq);
+	next_fcmd = __ublk_acquire_fcmd(ubq);
 	spin_unlock(&ubq->evts_lock);
 
 	io_uring_cmd_done(fcmd->cmd, res, data->issue_flags);
 	ublk_batch_free_fcmd(fcmd);
+	return next_fcmd;
 }
 
 static int ublk_batch_fetch_post_cqe(struct ublk_batch_fetch_cmd *fcmd,
@@ -2040,7 +2044,10 @@ again:
 	}
 
 	if (ret < 0) {
-		ublk_batch_deinit_fetch_buf(ubq, data, fcmd, ret);
+		new_fcmd = ublk_batch_deinit_fetch_buf(ubq, data, fcmd, ret);
+		if (new_fcmd)
+			io_uring_cmd_complete_in_task(new_fcmd->cmd,
+						      ublk_batch_tw_cb);
 		return;
 	}
 


