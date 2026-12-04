Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382106;
	b=tdz1g0Iwmrd5IW8nlPIDiANXdsf+tkfUVNA/PpxfUiWrTZTRDh7cElXG7kDkK8JyTaMj
	 6fWMwql/1MNNEvgBPUT/9zx03qkLQQlzBaYu0g5K30yZvLFpyMoI8z9B5dHbtAYJ/xOS6
	 jazPyyt3efp2KP4Ra8iNgB1QwX9K9VJRsiKcrEvciabuvrfEvJhPlyC0AUUp2fnpKQtqq
	 3YQP7DuKNrtsrAFA2Zs+2EcDyCtiMOHKZPGhcWw/uuQOIL8yfnjezp3r40/OtTift6f6t
	 n6xTJXOdjeqyq5IpchfRFduzJzvim6jwCVce29mwle0ReVQ6JOZgXaOJZVSb+RyG4Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382106;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ypPcql/yKk/hQld/3sB3bjBDSpeABjAEweNz6AEG2X0=;
	b=ryJ8awqXwAroc74CGCLgKYc8wBof7Yew45SV5LtFbNJBpuOgOXMHiTSCVfxsNFluivSV
	 P4Qa7UexwjtVv6ePSzh/f6a2wAmKAntRISTaappPDwOnK5Juea5Mve7bConUpbfrFsezN
	 eK8C2EjA/5XmDKEpapT5oQ9uD0Mv+cmmgvGfzyIEh5gxtphMNYycgz0FBbJMbzkxbNnFK
	 rZ5HOjlTSH8oipg+m+Nxytlsne32Y8d7lqPsiRbesoiJ3hu4/nEBILrqlubyEJkvOIvp2
	 wACrltyFuY+cx71PvIUa79/NDDT93uRKsMbXX3AXQrm2vfRer6sg76EOSEAYyoC7Kdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ablbribv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A9C606A32D;
	Fri,  4 Dec 2026 11:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ablbribv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2079B1F000C2;
	Fri,  4 Dec 2026 11:01:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382106;
	bh=ypPcql/yKk/hQld/3sB3bjBDSpeABjAEweNz6AEG2X0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ablbribvv3Pa/CqBqkdaduGljSzEXx8xlIbtIdDDt3AIpOgrLAg1IUe4Isl2uLfS5
	 4hIC0TRzEL6a/9YaoULdkqphYCv+TGn7e6l3JH1KRmXeXxftWm6Adjokbh01yUthAn
	 OalA6MHv6PjXoC6xmxRyPJbzpCmx0cUF/CrnEcbo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 310/703] bpf: Give syscall programs without CAP_PERFMON the base helpers only
Date: Fri,  4 Dec 2026 19:03:29 +0900
Message-ID: <20261204100636.031666735@linuxfoundation.org>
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
index c4059cd3027ce..24a853c777cef 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -6480,10 +6480,12 @@ static const struct bpf_func_proto bpf_kallsyms_lookup_name_proto = {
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



