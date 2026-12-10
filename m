Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917713;
	b=SB6gPA87EBN3dYh+76ATY1cFjHH9eGg13PB1lWVzeUUrgkqVm9WxUk72F61cr7ige2Le
	 +NxBgQxAhkY45/HJTptp7wxnPX13xQKHUechRuL3ERaC4+imJHZi3kmWsOsaUJKA77pZk
	 8jkJNhcCbAEYVMdk0Ldxs3HVZfHDoZ54fA6+iuwK/n38d1zVR5/PcsA77p2oS2p86FNIR
	 mzbkQTRmSGFHqfR+GFTXvBKUxdfmoWYqxROa/howVFcF3IsrzY9FqYgp+M3agQOh8V/k4
	 7QbAiYzd+LuciCPFZ++3p2XgOaBl4ghEErGN52v/bPAkWPsvHPpVb+89qHBhUzKE0QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917713;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eOTHi69wRrlaEeeah0k3QH0c9G6AVaocfEwFlgLxXI4=;
	b=mBVVWHtISw1o05WqrMniB1dRb951uS5oGEb3tFqsDwS1yQGtBQnokNJUY9dq130b+56N
	 Q5GMqG/wApLoxAX1Q/kMRSW0jhcg5n2kD9hTWgi94ukfRfAHPWbBZ9ZDIr9OG1GMb4bfa
	 DfYiIuG+OgcZrGomSdlSh8RrumDyzqdzaPlRQHhl0EHmjJiiCMrsvptAkeqtwCKzgM8QG
	 6sm9SH8z/hScnteAMczmFPwpfem25MgvMS8VuS99kLITqku0DSTmXXi3ChJRXBzCIgjIz
	 spQaYXtjijMYe6ht2S6rfSzaA8iyO7qPaHID/4o8wtsAg9XnjA135gT+LYpy79lDe2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tmpp05gY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A892606A329;
	Thu, 10 Dec 2026 15:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tmpp05gY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70EBC1F0092B;
	Thu, 10 Dec 2026 15:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917713;
	bh=eOTHi69wRrlaEeeah0k3QH0c9G6AVaocfEwFlgLxXI4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tmpp05gYG9hWAy/nT6m//EUnZXHDb+v+GkuztGseAx4KpXX6/ZMyxLDQ1EwoZP68N
	 VCW9uVi9WoLi6YHYMQ3/PFkWW62IMyCYFlKFrkrYZF2QYzXnIzT6pbrDxRz03QWYtg
	 DyRc+8+7aI3iMs69hp6o0nn14PXgUGJnwSCNmEpE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 328/443] bpf: Limit reads of variables of the kernel
Date: Thu, 10 Dec 2026 14:38:51 +0100
Message-ID: <20261210134028.828039986@linuxfoundation.org>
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

[ Upstream commit 419c69483a62c9b91654e9fa32e3782efea5dc7c ]

ld_imm64 of a variable that is not a struct gives readable memory, so do
bpf_per_cpu_ptr() and bpf_this_cpu_ptr(). Many variables hold addresses,
and CAP_BPF is enough to read them. The size comes from BTF, and that
can be BTF of the program. Loads from such memory are not probed.

Ask for CAP_PERFMON, as for the access to a struct. Addresses of
functions and of per-cpu variables can be loaded as before. Take BTF of
the kernel and of modules only, libbpf passes no other.

Fixes: eaa6bcb71ef6 ("bpf: Introduce bpf_per_cpu_ptr()")
Fixes: 541c3bad8dc5 ("bpf: Support BPF ksym variables in kernel modules")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-29-alexei.starovoitov@gmail.com
[ sashal: Moved the per-cpu helpers into the perfmon switch and put the -EPERM check in the single check_pseudo_btf_id() (with goto err_put to drop the BTF reference), since the split helper is missing. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/helpers.c  |  8 ++++----
 kernel/bpf/verifier.c | 12 ++++++++++++
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index a89a88b5fb985..b52339e09da75 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -1744,10 +1744,6 @@ bpf_base_func_proto(enum bpf_func_id func_id)
 		return &bpf_spin_unlock_proto;
 	case BPF_FUNC_jiffies64:
 		return &bpf_jiffies64_proto;
-	case BPF_FUNC_per_cpu_ptr:
-		return &bpf_per_cpu_ptr_proto;
-	case BPF_FUNC_this_cpu_ptr:
-		return &bpf_this_cpu_ptr_proto;
 	case BPF_FUNC_timer_init:
 		return &bpf_timer_init_proto;
 	case BPF_FUNC_timer_set_callback:
@@ -1810,6 +1806,10 @@ bpf_base_func_proto(enum bpf_func_id func_id)
 		return &bpf_task_pt_regs_proto;
 	case BPF_FUNC_trace_vprintk:
 		return bpf_get_trace_vprintk_proto();
+	case BPF_FUNC_per_cpu_ptr:
+		return &bpf_per_cpu_ptr_proto;
+	case BPF_FUNC_this_cpu_ptr:
+		return &bpf_this_cpu_ptr_proto;
 	default:
 		return NULL;
 	}
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 9dca1d522a613..d7510b03c7a51 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -12874,6 +12874,11 @@ static int check_pseudo_btf_id(struct bpf_verifier_env *env,
 			verbose(env, "invalid module BTF object FD specified.\n");
 			return -EINVAL;
 		}
+		if (!btf_is_kernel(btf)) {
+			verbose(env, "BTF fd for ksym is not a kernel BTF\n");
+			btf_put(btf);
+			return -EINVAL;
+		}
 	} else {
 		if (!btf_vmlinux) {
 			verbose(env, "kernel is missing BTF, make sure CONFIG_DEBUG_INFO_BTF=y is specified in Kconfig.\n");
@@ -12919,6 +12924,13 @@ static int check_pseudo_btf_id(struct bpf_verifier_env *env,
 	insn[0].imm = (u32)addr;
 	insn[1].imm = addr >> 32;
 
+	if (!percpu && !env->allow_ptr_leaks) {
+		verbose(env, "access to '%s' is allowed only to CAP_PERFMON and CAP_SYS_ADMIN\n",
+			sym_name);
+		err = -EPERM;
+		goto err_put;
+	}
+
 	type = t->type;
 	t = btf_type_skip_modifiers(btf, type, NULL);
 	if (percpu) {
-- 
2.53.0



