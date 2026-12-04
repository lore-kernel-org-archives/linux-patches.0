Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383551;
	b=tBO4Mj5tF3Zm04km496EjqhMH1CSdGG28lRg912PLP0TSjKq1DcjXRibp3dI/a+FbsPs
	 0xuERxwmMVvcdnB3lcw3XopvAm5HszRzoJytdW4znupUIGSzjdrvHks0z2KJXhb6PHXwW
	 aYsHcHkmqHPFFQucoJj3BBmsz61Kwka4+uY4SxmkIpkKccfEty7fKuszDU1pc6D2lQ0RH
	 BOOsOyVisUMEpLNWAhkUjQoUpzXkibpe00g0Lhb7ZrB7mTWjhxa+uSL+MBu/flPx/it/I
	 mbdLQUh2Wflhw0GHxE+sUUlr8/o3R+9arDbU5RAyeIlif789jKyFynpKF8BtKj/8qWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383551;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q0J8YyMse+8j1Q021b69k+hKYZMq8VRvczRFty/VJMc=;
	b=ZUZ+6G+zzXhmb1Bm8P7EBH0+HSnPio4+JB2ncW+fOOrBwvbExyhDK1tfbE+QPh9BlMIj
	 GmG4qMuu1qGzsCeArrLi9P4c1lp5CNCTAcWUpHZnb9hrUqfo6NOfi+sFYis5hHQysLgbQ
	 EvoyYI/CC79+fbYAuDiOKymz8B/gkIbMEMX9FQI+4a+bfx2iUx6NaQn3RJSTe0MfScGwa
	 0aPZw6jxDBB507FHm+2cyf56FjrQiOoSin306ssieYbs9hfwFlG38YpV+E4FWxXCosUjJ
	 erZKSNx+A0x3wFEywalYoJWJnnvXlRh1FLnddG9ROP09jgkHvHjT9fw6YRA6d9SGSYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FuNzkZPd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03701606A330;
	Fri,  4 Dec 2026 11:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FuNzkZPd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 700571F000CE;
	Fri,  4 Dec 2026 11:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383550;
	bh=Q0J8YyMse+8j1Q021b69k+hKYZMq8VRvczRFty/VJMc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FuNzkZPdDGLCffOQr8B8ruslZLel8VzEFtCoqEg0tkxuAW9B2/w5VLHddX41l82lj
	 c+PcA9P81dLWjqmsFn5W85OzDd2lIdnvwe0WO3xu7nBaGtaHYMdzGcpjQ8XYbC/uG5
	 zxR742PZL0rnioypW/ct5C0sKza1MIkJZmtJOqEQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 267/555] bpf: Let the bpf_fastcall boundary cover the longest pattern
Date: Fri,  4 Dec 2026 19:05:10 +0900
Message-ID: <20261204100619.263413119@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 95d366cb57752fb8821488676f607ebd0050fa9e ]

A subprog can have bpf_fastcall patterns of different length:

  *(u64 *)(r10 - 8) = r2
  *(u64 *)(r10 - 16) = r1
  call bpf_get_smp_processor_id
  r1 = *(u64 *)(r10 - 16)
  r2 = *(u64 *)(r10 - 8)
  *(u64 *)(r10 - 16) = r1
  call bpf_get_smp_processor_id
  r1 = *(u64 *)(r10 - 16)
  r0 = *(u64 *)(r10 - 8)

For each pattern, take the offset just above its highest spill slot: 0 for
the first pattern here, -8 for the second. Currently
mark_fastcall_pattern_for_call() keeps the lowest of these offsets in
fastcall_stack_off, the bpf_fastcall boundary of the subprog, which is -8
here. check_fastcall_stack_contract() looks only at accesses below the
boundary, so the last load, at -8, does not switch the rewrite off.
bpf_remove_fastcall_spills_fills() then removes all three pairs of a spill
and a fill, and the load reads a slot that nothing wrote, while the
verifier took it for a slot with the type of R2.

Keep the highest of these offsets instead: every slot of every pattern is
below it. Start from S16_MIN, the value that says that nothing is
rewritten. Stop at 0, as min() did, because a pattern in code that never
runs may end above the frame pointer.

Fixes: 5b5f51bff1b6 ("bpf: no_caller_saved_registers attribute for helper calls")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Link: https://patch.msgid.link/adbe7671c30f744adf6682d6431b9d818039cefb.1795462417.git.memxor@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/verifier.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 7ffd073c08423..91f3caf4fecfd 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -17008,7 +17008,11 @@ static void mark_fastcall_pattern_for_call(struct bpf_verifier_env *env,
 		env->insn_aux_data[insn_idx].fastcall_spills_num = i - 1;
 	else
 		subprog->keep_fastcall_stack = 1;
-	subprog->fastcall_stack_off = min(subprog->fastcall_stack_off, off);
+	/*
+	 * The upper end of the longest pattern: no slot of a pattern is above it. Code that never
+	 * runs may have a pattern that ends above the frame pointer.
+	 */
+	subprog->fastcall_stack_off = max(subprog->fastcall_stack_off, min_t(s16, off, 0));
 }
 
 static int mark_fastcall_patterns(struct bpf_verifier_env *env)
@@ -17019,6 +17023,7 @@ static int mark_fastcall_patterns(struct bpf_verifier_env *env)
 	int s, i;
 
 	for (s = 0; s < env->subprog_cnt; ++s, ++subprog) {
+		subprog->fastcall_stack_off = S16_MIN;
 		/* find lowest stack spill offset used in this subprog */
 		lowest_off = 0;
 		for (i = subprog->start; i < (subprog + 1)->start; ++i) {
-- 
2.53.0



