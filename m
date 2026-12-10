Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916446;
	b=SAJM6bCe9kpQWwmUmRIQbWKAzVY1w4l3sjTkWK8dOsG5x5gLwPoBAWtEKZKVnP1r3DwX
	 enrhl1THTC6NitJG66PDsaH/kDRknNN5b2JBg/bGnLZo0HJmdmDa+eJJQxeeBckrj1u2V
	 cq6f4yV6PU7eWTR+FNnhAdNWPu2xXx6HQ5Olwr1pqfYvR9QVRddp8R02g3LF6TiZSyIC7
	 2eAMjulCw0Ng6jEFYEvT6PH5G9Zv8reF1JtzIPQj+ksQSBWYgVwfxJ38saE1rrLJsypVQ
	 1QhzM4Gb9M1yV2Mo9dGtMEsjOC0VqFKCD/numeuMjWKsBQ9FOUEwM3Xrl3K0DWkhLdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916446;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=koXwSj+d2E4AQTxRQFlj9bk63r7YL7VLw7Sh7rw46do=;
	b=OP1YL3Ycg9MVkSZgVGhXBzPXqiQgKaXWZ6IuvBEKT6ZdWmD9nBd3j55g3Q/YJD9l3wts
	 g3QxFFzJCQwimNDfV0usOylunn/NL3tjDWahIMi7hRjeji0z0NNf4CGVHzJPkLxxJTaJ2
	 wrF5xvbQbluvsV+1R6EC1xMImV5hOVwE4ROOPzXO0ChZdu5M4Q4l2ytYGb89aYkHRUVU5
	 YKcUqxM626RFLGGI1+CaYUbMB9Dqh2+S5hRLhSFIn2QGCSVMHKBD1AmzUFKbYukRFvRJh
	 eJ5O/x2D7YjJzl9wGFvt3SiqRGy+yNPHJQn1gC2my2DlcEA963Lkj9yTKGoastlb5qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IWfWeXVe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3349B606A31A;
	Thu, 10 Dec 2026 15:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IWfWeXVe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 572D51F0092B;
	Thu, 10 Dec 2026 15:27:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916445;
	bh=koXwSj+d2E4AQTxRQFlj9bk63r7YL7VLw7Sh7rw46do=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IWfWeXVesyTnt3MlQDFS4RXO2zrVH/Y5xgdSREPa3xYiB6SWa7mNuPIgwaZFiC5Zc
	 NLAlP/ey7UpSsODazGyjlHStWLqe81O97UHzH+n5FauScnRJqmBeWSQRazTCYGqPo7
	 s2soQo0Y/4bLdlvF12MgMsulUjsdqmG5/nTHZMvU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 378/502] bpf: Give syscall programs without CAP_PERFMON the base helpers only
Date: Thu, 10 Dec 2026 14:38:46 +0100
Message-ID: <20261210134033.187644116@linuxfoundation.org>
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
[ sashal: Adapted the token-based CAP_PERFMON check to use perfmon_capable() with the single-argument bpf_base_func_proto(func_id) fallback. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/syscall.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index f315d4c044ee2..f5108d4ff3563 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -5905,9 +5905,12 @@ static const struct bpf_func_proto bpf_kallsyms_lookup_name_proto = {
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



