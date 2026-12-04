Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382084;
	b=CbObWiKfsWwR2y4b5NV0YH3PRZmqsrsaK4eAy98N5OcaxNKRVUgOOdRxk+WrQZqZwtlx
	 o0HSinpjwXcENZnF9rLj3e8bFJ5fLesFBu34CEJ6Ub83aHxxLUdi3RqBaVCk84H5L5fTU
	 /NgvFPIE9moNzE3bcERPnAtTdBr0xqNSTfl830RSdSOveY7MC2N31SqHym60JjrbTkbWa
	 ps+vOlx1W8DPAoUXqDuY1JEEllPxxEBGJjmhdo3ew7NtaKOEA3Os7YFrQtc2IpbNhtc6R
	 HGxAxAsHTmXNa8eTeD+Upabma2weJt4LjZIJI5cPFZReAxc7PF0XP7IkWzKeuERQWPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382084;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=37XsgwdBZJLRjO5M/iF3kgzyaZDYMz8T2rZddqPj2QE=;
	b=VgrRnWlghXye66xD2kw6c4yXHT+ANO4l11i9PJ9xJvZSduFST58L4XOmU9UAvN1t4XH4
	 6nwHmC3LMTYFTOkkQy7RJ9ZqGQGMGUU06pnx/KtZbBtx2vKMHzbrYAPnoiwlTv2txROmY
	 GV8HSePToxxlvqD7AFg64W5a+DVFoeN0aoGKJ5ypDlPp0asXyRxrT5QdvozqXQUX9TsJr
	 bOMS2beUXrQ2SihmGB9DpvkBLq9MtQ/ZhX4Rd1FRUk1wPXZiypTzgKEe7W8z4W1RWmxWj
	 1lBRDDYPMobYDbVSpW/8lZMX5c6S90mFWN2+Ky7tXeIx9memx/iGPkkg66jxqypEEaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M97+u8PQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9EC5606A322;
	Fri,  4 Dec 2026 11:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M97+u8PQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F4CD1F00933;
	Fri,  4 Dec 2026 11:01:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382083;
	bh=37XsgwdBZJLRjO5M/iF3kgzyaZDYMz8T2rZddqPj2QE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M97+u8PQ/+MBQvwJ0F5S2BdOXvL1FwjAxqxaG3cxwd2yZH4n0FAAf9BPzopNtjDM3
	 tFaYz5I1L2yk2Os49WPF4aTNmW8lnlwZ4YrKJGIoAz1ZU1HroyGKSotO4oWbsPrMMG
	 JPFAUg9M/tyGP3fLoUqpuUbG/PD6fAUrvQ0Qim7A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 301/703] bpf: Do not allow bpf_d_path() by an id of another BTF
Date: Fri,  4 Dec 2026 19:03:20 +0900
Message-ID: <20261204100635.785465009@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 1139c7d8ffcd941d4860a75ef37eb1ffd15b4f87 ]

For a program that is attached to a program attach_btf_id is an id in
the BTF of the target. bpf_d_path_allowed() looks for it in a list of
kernel functions, it can match by chance. Do not look at the list when
there is a target program.

Fixes: 6e22ab9da793 ("bpf: Add d_path helper")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-5-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/bpf_trace.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 01a8b85c21857..dba382f34171b 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -946,6 +946,10 @@ BTF_SET_END(btf_allowlist_d_path)
 
 static bool bpf_d_path_allowed(const struct bpf_prog *prog)
 {
+	/* attach_btf_id is a function of the target program */
+	if (prog->aux->dst_prog)
+		return false;
+
 	if (prog->type == BPF_PROG_TYPE_TRACING &&
 	    prog->expected_attach_type == BPF_TRACE_ITER)
 		return true;
-- 
2.53.0



