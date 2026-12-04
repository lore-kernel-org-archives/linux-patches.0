Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383603;
	b=U8bHQD7aQcP004D5XUUmfzDdcvPdjKaUb7D3dN1shw1XUNoYmE9t6t/B8tgXfxL5I/z4
	 HCGOxhUNCp5bvFepEyqNht88rKgdw+wBcxoqCRA8iLpe4ZN8go2iCeTcfnO5b6sWJDS/j
	 0Is0o2N0IEa+snMbTwBdALeaHlx1mMHQybFiydlG2PLor2HtxouvB5YJtkbXu8/rZ0l88
	 hKRbQJdiwnFAgXEf3Ic5H3rfQGVJNlC0XvMMlEEUaod1W/LfQvx0SyDq0TEvkcG7CDcAT
	 1icKnkU+WuKqUAGxEveys4bUOzG0StfuALFHrGlJi3acEOeznlDx63C9teEA1ko/pUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383603;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5CDj8/xNX/PbQzjBCIZQyRYmcMuka+aC/9LFBSiaphE=;
	b=0asUQZ/EqckvgqlCrikYRb+zinMSdyFKBc1cWeBpR04w4Glm83n0tGHq0BDF4F3VBijv
	 glfWoAiURQ+3uObbmvIZIak5rjNn93RhGk3ju5mKB6Rw9SDesaJC9YaTneHnGt/NSruGh
	 h+FpLIvUM64apRlW4kJoEGch/ODo859/JGf0GJT7mdHjio54VfzvVX1bFuwU2WCJAlLG2
	 Yxyg/NBNiFwIaUbTvttemjX8tfNCX4elPYAb13X/Czr7g8nB3jQDQwO6glrnLGzIkUstr
	 wjCkwLWAzz+ulIfIz4A9f2FxhvS4akkbsSyCzQ8Mp0eNFBz+8Evf4wC0m4uDrBmaUeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wjgXpxJS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BF7606A32D;
	Fri,  4 Dec 2026 11:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wjgXpxJS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93DDD1F000C2;
	Fri,  4 Dec 2026 11:26:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383603;
	bh=5CDj8/xNX/PbQzjBCIZQyRYmcMuka+aC/9LFBSiaphE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wjgXpxJSH5wOQ0lJdw7jtWCq7Xb7Y8D0NmncVAEBoyUPaMrwikEUjSSVT0FxNyfjk
	 Z6gF2lIeUDHx07s6GJfCeZlIaB3yAmpDdkFq/C9E8cfJAvJ9pXZ0TNDCW0jgEPOKfp
	 oVrYz0iSPpN6vX+Why2EyQuC0YobMnjyymxe3Pfs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 293/555] bpf: Do not allow bpf_d_path() by an id of another BTF
Date: Fri,  4 Dec 2026 19:05:36 +0900
Message-ID: <20261204100620.271554691@linuxfoundation.org>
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
index a174d4b27d662..068c2446bed3a 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -954,6 +954,10 @@ BTF_SET_END(btf_allowlist_d_path)
 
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



