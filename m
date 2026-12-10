Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917710;
	b=mnU8a2NYq5gFB1y9eQke8oxoceYKXL3XoXc283LQSLlTPjFt6O99gAGqVlDZG+Q7Q8RE
	 DrQO5ZY0Ec6BW4CZu7tmJNQrmiOmQRq/VWC0Fbtp/wphIZ1gUGDcEKw0Ikzdt0aX+1ZMu
	 QE771dmUED1m0Rf/dhJgG3Dl2GfLWEoWmTaCArdSkx+7NnX+m3sLtH0RINI5yRl0tYYzo
	 kQhlsQ3B7vsK8acP3553eI9Y3gCF+tXeF2Y/d8fPs0pnrNT16ciEZ1FN3tKu7XzHj7cc4
	 lNKfllSV+HLQco1HbxrKfCd4iNj71CdcEKfrOBYbqSCk41kV/QaxOPPA1ViQxxA7KaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917710;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sO1kMXD8RqFBg8z/biBQ5TExmxZhIQgcJtSQvQM/0Vg=;
	b=nqEB3thFlKJDbhJWqOI1EBrvFiRePZZtEcO09uJYnYgp9E76Q0ta4MJne1Yc0syLdbYi
	 p0fd3uFvmr7jnsm2IopC/N6fLF12/0fHIip/MX+SHa57MX3GhYmbVCcHnF5Zpb+KH7PDr
	 /TX3wBjbJv7dkvnGHeHXa9oGmvQa2wUF0/5TA3+vIXurxDUCUApLu+R2BO0AnlCIH6ujC
	 knHYiioOSoDx1tk3aXjgcSF+hk79/X1OVg71kSDnXzVfZP3WWtw8p2LONkQZVxmD9ro4Y
	 YNu8RL4NAu3SwfWWs+liaEVa+nyU5ZAoiRUozIblhUMkQgn5mBrkq72EeHNFieTL5Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y+R8JNt4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D195606A329;
	Thu, 10 Dec 2026 15:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y+R8JNt4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1F0D1F0092B;
	Thu, 10 Dec 2026 15:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917710;
	bh=sO1kMXD8RqFBg8z/biBQ5TExmxZhIQgcJtSQvQM/0Vg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y+R8JNt4ZQ8hqIkKDEDPQ5HZgN6BT38/Ju5uQXLl1w8Q3DnjD63/BVb3AJ6nWoulo
	 m6aKdl2txJWRmUeqog35D3dDLILliTwkQaAcbbpP+sZMojiIEAFjJvXsdsY0G8vAaH
	 dqeHkIl/DX787/ftY3Fb9G/BNh8c98zJDfDEyt3o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 327/443] bpf: Give syscall programs without CAP_PERFMON the base helpers only
Date: Thu, 10 Dec 2026 14:38:50 +0100
Message-ID: <20261210134028.803077656@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
[ sashal: Replaced the token-based CAP_PERFMON check with perfmon_capable() and called bpf_base_func_proto() with only func_id, since this tree lacks BPF tokens and the prog argument. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/syscall.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 11e43fdd81b8a..a5122a907d318 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -5388,9 +5388,12 @@ static const struct bpf_func_proto bpf_kallsyms_lookup_name_proto = {
 static const struct bpf_func_proto *
 syscall_prog_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
 {
+	if (!perfmon_capable())
+		return bpf_base_func_proto(func_id);
+
 	switch (func_id) {
 	case BPF_FUNC_sys_bpf:
-		return !perfmon_capable() ? NULL : &bpf_sys_bpf_proto;
+		return &bpf_sys_bpf_proto;
 	case BPF_FUNC_btf_find_by_name_kind:
 		return &bpf_btf_find_by_name_kind_proto;
 	case BPF_FUNC_sys_close:
-- 
2.53.0



