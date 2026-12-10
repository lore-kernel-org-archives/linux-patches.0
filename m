Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914962;
	b=zxTqurkKaQ+8wJTqI2MmVOF9h0XXpzT+uHiwWzTh4iFS9hzzvDJWbMrgwshOLATa/HmH
	 skRLfcVWka9oDo1L17qa0bnv28/7LdtDDJb5aDRrGGKmKM9gP/D5dXIDGiBBTTCmzy1Nc
	 6+IxeqOTsDQZvttLNOykhfVmZaHNNDsZfkDUt2dg5W8yNJ6qIO58TOdte0qbH0TYJ9aKr
	 yHPpemEdpVKQqOvlBk8UbekTmj7tN978xA22D9RqWiWSW4ay7BJtmaTZ49/nkj30YZJGY
	 DrOxFu77zPBW8A38nPH8qM2crnGze2mYqjOFVFOF00093g4qH24ehAvuObb41c7rHbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914962;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g1/WNRl+gTFviXL9MiUOT51G8Za/0ytm1HVI5QxWyzQ=;
	b=TpDrvUBcq7JW5LaZdNQgeZVMT0o4PAFBH30W8+EXyKB2cGwf1DH+rc5NfImxPHEGuBiy
	 15hqNNTloV7mPYtwBYwSJUHSmsm9aSQqHKzTvXlXPM4v3dVxYOzImaXs4IK1yjXpAI61g
	 aagC2wh/OUEhtMMnC0SxSqcaSv6UpZjkcPi+b4xU8NCAPZagI1X1N1HOCACr4pr2mz46x
	 MwbVq4uV/a9v47tOWSaxZbCltJGC8EED+X6AzP42KPUP6aRFyStuMQP2qT7L8PDzAmMMg
	 Xwxje5S/Ca0LSRlNmErWij9lNpjl6aGGUANSbUfEcWzvRnp8S99ZyL8m9l86BJ7EHww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VVYupS6s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51223606A31A;
	Thu, 10 Dec 2026 15:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VVYupS6s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5ADA1F0092B;
	Thu, 10 Dec 2026 15:02:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914962;
	bh=g1/WNRl+gTFviXL9MiUOT51G8Za/0ytm1HVI5QxWyzQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VVYupS6shBel1G7SazQ4cTZ4Bryji8EB0oGDj0+n3Qt+x/jXnkXXgykGRlotF9Vm1
	 WmbaC5P8qGzWEDa1ijf/cC8uIi/F2pZ5gBtDhWm3tPSGTsKobhyBLcgLUaOOjAXN17
	 1ZrAxoh6qlzBipUVy3yD19vKP+cLr3V1Oqx5N0lk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrii Nakryiko <andrii@kernel.org>,
	Marco Elver <elver@google.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 454/592] bpf: Refactor bpf_tracing_func_proto() and remove bpf_get_probe_write_proto()
Date: Thu, 10 Dec 2026 14:38:45 +0100
Message-ID: <20261210134043.770789625@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Marco Elver <elver@google.com>

[ Upstream commit 3bfb49d73fc281f06c0d976db898debebc8223e3 ]

With bpf_get_probe_write_proto() no longer printing a message, we can
avoid it being a special case with its own permission check.

Refactor bpf_tracing_func_proto() similar to bpf_base_func_proto() to
have a section conditional on bpf_token_capable(CAP_SYS_ADMIN), where
the proto for bpf_probe_write_user() is returned. Finally, remove the
unnecessary bpf_get_probe_write_proto().

This simplifies the code, and adding additional CAP_SYS_ADMIN-only
helpers in future avoids duplicating the same CAP_SYS_ADMIN check.

Suggested-by: Andrii Nakryiko <andrii@kernel.org>
Signed-off-by: Marco Elver <elver@google.com>
Acked-by: Jiri Olsa <jolsa@kernel.org>
Acked-by: Daniel Borkmann <daniel@iogearbox.net>
Link: https://lore.kernel.org/r/20241129090040.2690691-2-elver@google.com
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Stable-dep-of: 419c69483a62 ("bpf: Limit reads of variables of the kernel")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/bpf_trace.c | 30 ++++++++++++++++++------------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index c2796419086d2..779e8a622de15 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -359,14 +359,6 @@ static const struct bpf_func_proto bpf_probe_write_user_proto = {
 	.arg3_type	= ARG_CONST_SIZE,
 };
 
-static const struct bpf_func_proto *bpf_get_probe_write_proto(void)
-{
-	if (!capable(CAP_SYS_ADMIN))
-		return NULL;
-
-	return &bpf_probe_write_user_proto;
-}
-
 #define MAX_TRACE_PRINTK_VARARGS	3
 #define BPF_TRACE_PRINTK_SIZE		1024
 
@@ -1454,6 +1446,8 @@ late_initcall(bpf_key_sig_kfuncs_init);
 static const struct bpf_func_proto *
 bpf_tracing_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
 {
+	const struct bpf_func_proto *func_proto;
+
 	switch (func_id) {
 	case BPF_FUNC_map_lookup_elem:
 		return &bpf_map_lookup_elem_proto;
@@ -1495,9 +1489,6 @@ bpf_tracing_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
 		return &bpf_perf_event_read_proto;
 	case BPF_FUNC_get_prandom_u32:
 		return &bpf_get_prandom_u32_proto;
-	case BPF_FUNC_probe_write_user:
-		return security_locked_down(LOCKDOWN_BPF_WRITE_USER) < 0 ?
-		       NULL : bpf_get_probe_write_proto();
 	case BPF_FUNC_probe_read_user:
 		return &bpf_probe_read_user_proto;
 	case BPF_FUNC_probe_read_kernel:
@@ -1576,7 +1567,22 @@ bpf_tracing_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
 	case BPF_FUNC_trace_vprintk:
 		return bpf_get_trace_vprintk_proto();
 	default:
-		return bpf_base_func_proto(func_id, prog);
+		break;
+	}
+
+	func_proto = bpf_base_func_proto(func_id, prog);
+	if (func_proto)
+		return func_proto;
+
+	if (!bpf_token_capable(prog->aux->token, CAP_SYS_ADMIN))
+		return NULL;
+
+	switch (func_id) {
+	case BPF_FUNC_probe_write_user:
+		return security_locked_down(LOCKDOWN_BPF_WRITE_USER) < 0 ?
+		       NULL : &bpf_probe_write_user_proto;
+	default:
+		return NULL;
 	}
 }
 
-- 
2.53.0



