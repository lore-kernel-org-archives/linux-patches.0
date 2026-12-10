Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916058;
	b=U9SRp8iQJlP8/ykrCvQnR4KzPe31azyp/1l0rCjzDoDneWGpy4chQe214aNcebj5ND3v
	 8D3SgJTBrAJssLXyhKNXOHyY+moYSQcETralFk9SPpJ4yniC+XjWYRtHs/GhqmttEwxHQ
	 PAdfbPoxAnVbCihxaKUyWYFjxfSjjYJNOfNallVQkFq/rSJ12YS+5gs2oL2/JZIY6O4pz
	 GrhCgPneOJ91oRem8iwOxZT0wLzb2pYXSt5Xg30oBBCO1urIYhgDH9OSgLVygTRbYar4z
	 d7tag2Xv4LlnefFk5JeeQJsvy8Ql6C6CzPcootoNd1BD/iYQViK0qr1qGJGaacS8r/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916058;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZFO4aw9EG8pfSI00v/mxjpyxa35Xk7G+qGJqTgN87xQ=;
	b=uuw9Z55lJiKYfFOBsZnvlLgBrsHeTqIOIkCD7BsNexnGAiy+VFwUOO9S4ZXQ+ou07uxq
	 jVDADDvqWQpL3+EBinoJ4zNE2p6UyHszHBKtt/B08TUYH6CAryXw/RHD/81ThkGKYUxcJ
	 DP7g+ba9A+xYAYCIHdr9fM1z4DwoRlOaJE4sDripyGUFFn8s8bEpA9Snt2mKa2MSecNT8
	 bRrnL8a0yYc2gI/uZIqIXDu3DNG1TaSXQ+KBFBPRcn9XAiDMG45T8WEucZ0yRIYbhmrMd
	 wfqDvAl1rcGRw0/sRgK1Go4UYx1U5JfBHR2uUQxFnhH6yyOOI+jHoTHKLqhy85GNrAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R7yKlee2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF8E606A31A;
	Thu, 10 Dec 2026 15:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R7yKlee2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1A8F1F0092B;
	Thu, 10 Dec 2026 15:20:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916058;
	bh=ZFO4aw9EG8pfSI00v/mxjpyxa35Xk7G+qGJqTgN87xQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R7yKlee2+RpNnzLbyg6xDHtOspuHe9asjUvF24O9Zkj4cIZwYAtji9E0qQsgQ+Vlg
	 6oHz5W9IcNmIgjrTTbTV8XQGO0GlqygMcqrYbdMvra587GZXoyLldN7vHVAOndVU2V
	 L57gioWSNTm5Ja4uuFeknghYlldmLzH7KFHS8eYs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 246/502] bpf: Clamp the trace length before the skip test in stackid_init()
Date: Thu, 10 Dec 2026 14:36:34 +0100
Message-ID: <20261210134029.732961460@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit a08ba2ab79dffd92c32d3f2dadfc7eba03625a2b ]

stackid_init() gives a bucket of the stack map
min(trace_nr - skip, max_depth - skip) trace entries. Here max_depth is the
size of a bucket plus skip, but at most perf_event_max_stack. Context
markers can make trace_nr larger than that, so the skip test can pass when
max_depth < skip. Then 'max_depth - skip' wraps, and the kernel can write
after the bucket.

Clamp trace_nr to max_depth before the skip test, as __bpf_get_stack_pe()
does. The result changes only when skip >= max_depth. Then it is -EFAULT.
Until now skip == max_depth could give the id of an empty trace.

get_perf_callchain() releases the trace, so an NMI can change trace->nr.
Use READ_ONCE() in bpf_get_stackid(), so the compiler reads it one time.

Fixes: 23f852daa4ba ("bpf: Fix stackmap overflow check in __bpf_get_stackid()")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261101190535.1454146-3-alexei.starovoitov@gmail.com
[ sashal: Applied the trace-count changes directly in __bpf_get_stackid() because the stackid_init() and stackid_fastpath() helpers are absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/stackmap.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/kernel/bpf/stackmap.c b/kernel/bpf/stackmap.c
index 4db255334617c..ce70e65559791 100644
--- a/kernel/bpf/stackmap.c
+++ b/kernel/bpf/stackmap.c
@@ -226,14 +226,16 @@ static long __bpf_get_stackid(struct bpf_map *map,
 	u64 *ips;
 	bool hash_matches;
 
-	if (trace->nr <= skip)
-		/* skipping more than usable stack trace */
-		return -EFAULT;
-
 	max_depth = map->value_size / stack_map_data_size(map) + skip;
 	if (max_depth > sysctl_perf_event_max_stack)
 		max_depth = sysctl_perf_event_max_stack;
-	trace_nr = min_t(u32, trace->nr - skip, max_depth - skip);
+	/* trace_nr can be above max_depth and max_depth below skip: clamp first */
+	trace_nr = min_t(u32, READ_ONCE(trace->nr), max_depth);
+	if (trace_nr <= skip)
+		/* skipping more than usable stack trace */
+		return -EFAULT;
+
+	trace_nr -= skip;
 	trace_len = trace_nr * sizeof(u64);
 	ips = trace->ip + skip;
 	hash = jhash2((u32 *)ips, trace_len / sizeof(u32), 0);
-- 
2.53.0



