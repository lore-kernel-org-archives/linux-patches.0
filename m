Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383617;
	b=oT7rU8X5/Ops0o/LpH2b11a9+kzy74baNxhFAHw02Nm+cipkqDAvfTPGI236vhbyU69q
	 s0w34oN9UYZSGgTXQ0C32OopnwtqXs7UGwHUTrjFvnQWWh+W2e1Heqs4lvas/O/qsT5A4
	 W1vbr9gun2QToT/2Mey89I6NAE6cctdOMStO7LOQ5uKhQ/VY56Lr4ZgMZXXzefEPCPQiK
	 tNgND6MnrgZi7xZbZxXKpcCFBvvFSvQjuWvMyut34VPb9i3PinvO5HwJ8aNAhyakOWM8P
	 RdJrBC9aZPYoOrYu+ape+yvCOfOalPEjtM3Nhhz5y+f3Xh2cSCgcWTVqk39ZutVYHGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383617;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tz89jUrfmvkW4bcjuzz4eXC3LNSkzGpr0g4eoyaoXPc=;
	b=F/6MUhYBIhrc80y6QXXjyqiWOLqfKtCTgF0ndhs3HLmsTMQ6zI/gGq+DuQ14mjKj/J3P
	 aKkx3wG+BieWrc7O97QEADWXJTFvg6KsDF4dgiln2N13HM/fUVkpj9Je1LsZsQYilTiSf
	 SlKHwdcYN+4Y8IfO8wwHpSW9Z8L19M4XeWSFf1wrQzM8KvSNM4ZjmqJVVAxPyowzQp+6A
	 2Blm6imxkdy0F+8n7lU4Y8KOkU100b/FyFcAIoP3tqM/pu5VJ/RdOg0MgfZCqKuGlyc9m
	 RWRYTgRzSYvCrygMKpNXaoGk7zyododYD7nlois8vKkIAAdYf2vwWbUlvjGAUeD9iCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MHQ3WqEy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED45606A322;
	Fri,  4 Dec 2026 11:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MHQ3WqEy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 792C11F0092C;
	Fri,  4 Dec 2026 11:26:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383616;
	bh=tz89jUrfmvkW4bcjuzz4eXC3LNSkzGpr0g4eoyaoXPc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MHQ3WqEy7FAV3b8IL3lWJCPQHLsjaCF2JjFu014Q8vyfBuhNntQ0H1XDz/qQ4bfhK
	 i3MNXV3RLtEI2wcoGdtAkCanEIvyGjWSdEpFOZDuPNxy3cThOPMWlMftDySCfSa/im
	 pl2dZMHx6g+0pDw4u5vQWngaqqQ2dlCIR8r2425M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 299/555] bpf: Give syscall programs without CAP_PERFMON the base helpers only
Date: Fri,  4 Dec 2026 19:05:42 +0900
Message-ID: <20261204100620.687527552@linuxfoundation.org>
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

[ Upstream commit 2ff55b023f637d61a56a893b0a3eb534acfb2ffd ]

A syscall program needs CAP_BPF only, and it gets all helpers of tracing
programs. These don't ask for CAP_PERFMON, the load of a tracing program
does.

The helpers for loader programs take current for the loader. It's
another task in a callback. bpf_kallsyms_lookup_name() answers in a
callback of bpf_wq, as a kworker has all capabilities. bpf_sys_close()
in a task work closes a file of any process.

Give the program the base helpers. It loses bpf_perf_event_output() too.
Loader programs are not affected, bpf_sys_bpf() needs CAP_PERFMON
already.

Fixes: 79a7f8bdb159 ("bpf: Introduce bpf_sys_bpf() helper and program type.")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-26-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/syscall.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 6657e4fbd8bb3..f7a06b3179c57 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -6098,10 +6098,12 @@ static const struct bpf_func_proto bpf_kallsyms_lookup_name_proto = {
 static const struct bpf_func_proto *
 syscall_prog_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
 {
+	if (!bpf_token_capable(prog->aux->token, CAP_PERFMON))
+		return bpf_base_func_proto(func_id, prog);
+
 	switch (func_id) {
 	case BPF_FUNC_sys_bpf:
-		return !bpf_token_capable(prog->aux->token, CAP_PERFMON)
-		       ? NULL : &bpf_sys_bpf_proto;
+		return &bpf_sys_bpf_proto;
 	case BPF_FUNC_btf_find_by_name_kind:
 		return &bpf_btf_find_by_name_kind_proto;
 	case BPF_FUNC_sys_close:
-- 
2.53.0



