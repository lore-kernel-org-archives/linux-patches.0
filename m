Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379316;
	b=5REwCsYMz5aQFe++XU16l1Y2138sugbC9o1u9LU6osJ7zIsgmuHIOtZbUiAzpM8lE7Qh
	 cGTqXIoL/HGkbFQskPp7P71vGBhha0V0kZpDkBk535O1XtOPjDp2JUNEmcS2WRp/fhA0N
	 B4dowAQYIw+VcbRhiEq/n2GM8KevVc7AABD68JgmWFckQ5f6Hv77PhWaVZVWUuLAcDaHH
	 DnzbLPiSG1HswVCS7r0rA/jQUSNfy8lESDtNb8+DfdmM+ETCW1vubo18NiYYZ0Dh0cUfW
	 ubvrBU3DbXHSigkP72fGJmuSBr79arSo7lOKkoh7yrDdgQO5KDK9F7QRYlZQd29ZiSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379316;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yCjfSjgmMx2Ic/AxfPFUcITW6kp1mfdUeZGrooaadbA=;
	b=WIcVKYqmvAt3wfU5REjiDatK/Yk8tXckyFosHjs9JuJfy5jKUU3CzpYFaIImejkJtCKN
	 7aj4wqu/4kAaRZftAu7hvwwVT5bAsKjCwmv6qi4AV54ZL0kMJpIBro/06BJ7E2QYIKcdH
	 1eM9eE90S/FRSmZOMyOLZqRGbRmHxJAhzbFZuHSvZyDNgW39/zmXb5857XzMMiDjdw2dr
	 gJ7ylxlFnpBRVxP4NoY3mx8IaxfVkn/snLdTVZRDBawzCO2GTGa9UAoi7F8V/ff4aYBXz
	 hQda613KIsamkr7oDJnC2DQDf4VQ8EU9oX5SYizYyZrw2PWihYi5UFGsIoDQP4bC2tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ANby2M1K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C56606A32C;
	Fri,  4 Dec 2026 10:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ANby2M1K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8F921F000C2;
	Fri,  4 Dec 2026 10:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379316;
	bh=yCjfSjgmMx2Ic/AxfPFUcITW6kp1mfdUeZGrooaadbA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ANby2M1KYabLElZPP2YG0fmaP3CdpvnoJAIGO57UcWxYpaTwzOslhyRLFPEgEM5Z3
	 Ph8lNGgbjigTBJNRh4XtZpbSirfM9VM6Up8bouQHONr1qB3Eipc3D1rZ/rWiiQUzrY
	 DM56OXlA43Pnlm26z7jpd2zZiANg4/V7uQP+x5iw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kang Chen <k.chen@smail.nju.edu.cn>,
	Tejun Heo <tj@kernel.org>,
	Cheng-Yang Chou <yphbchou0911@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 014/742] sched_ext: make DSQ iterator stay drained after NULL
Date: Fri,  4 Dec 2026 18:57:58 +0900
Message-ID: <20261204100635.420948885@linuxfoundation.org>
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

From: Kang Chen <k.chen@smail.nju.edu.cn>

commit fcbff7b56a881bbe041b6c5ba12831a3c1ac1bb4 upstream.

nldsq_cursor_next_task() unlinks the iteration cursor when it reaches the
end of the DSQ.  A later call sees list_empty(&cursor->node), starts
from the DSQ head again, and returns the first task of the same
iteration.

The verifier relies on the iterator contract that once next() returns
NULL it keeps returning NULL: process_iter_next_call() marks the
iterator DRAINED and treats the result of later next() calls as the
constant zero.  A restarted DSQ iteration therefore hands the BPF
program a task pointer while the verifier believes R0 == 0.

Remember the drained state in the cursor flags and return NULL on every
later next() call.  The cursor has spare flag bits and the BPF-visible
iterator layout is unchanged.

Fixes: 650ba21b131e ("sched_ext: Implement DSQ iterator")
Signed-off-by: Kang Chen <k.chen@smail.nju.edu.cn>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ chengyang: drop __SCX_DSQ_ITER_HAS_REENQ, which 7.3 lacks ]
Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/ext/ext.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 1049a0914d600..6db6ca912bb37 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -492,11 +492,13 @@ enum scx_dsq_iter_flags {
 	/* iterate in the reverse dispatch order */
 	SCX_DSQ_ITER_REV		= 1U << 16,
 
+	__SCX_DSQ_ITER_DRAINED		= 1U << 28,
 	__SCX_DSQ_ITER_HAS_SLICE	= 1U << 30,
 	__SCX_DSQ_ITER_HAS_VTIME	= 1U << 31,
 
 	__SCX_DSQ_ITER_USER_FLAGS	= SCX_DSQ_ITER_REV,
 	__SCX_DSQ_ITER_ALL_FLAGS	= __SCX_DSQ_ITER_USER_FLAGS |
+					  __SCX_DSQ_ITER_DRAINED |
 					  __SCX_DSQ_ITER_HAS_SLICE |
 					  __SCX_DSQ_ITER_HAS_VTIME,
 };
@@ -10255,13 +10257,24 @@ __bpf_kfunc int bpf_iter_scx_dsq_new(struct bpf_iter_scx_dsq *it, u64 dsq_id,
 __bpf_kfunc struct task_struct *bpf_iter_scx_dsq_next(struct bpf_iter_scx_dsq *it)
 {
 	struct bpf_iter_scx_dsq_kern *kit = (void *)it;
+	struct task_struct *p;
 
-	if (!kit->dsq)
+	if (!kit->dsq || (kit->cursor.flags & __SCX_DSQ_ITER_DRAINED))
 		return NULL;
 
 	guard(raw_spinlock_irqsave)(&kit->dsq->lock);
 
-	return nldsq_cursor_next_task(&kit->cursor, kit->dsq);
+	p = nldsq_cursor_next_task(&kit->cursor, kit->dsq);
+	/*
+	 * nldsq_cursor_next_task() unlinks the cursor and starts from the DSQ
+	 * head when it is called again.  The verifier relies on an iterator
+	 * which returned NULL to keep returning NULL (see
+	 * process_iter_next_call()), so remember the drained state.
+	 */
+	if (!p)
+		kit->cursor.flags |= __SCX_DSQ_ITER_DRAINED;
+
+	return p;
 }
 
 /**
-- 
2.53.0



