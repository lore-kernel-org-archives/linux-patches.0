Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914973;
	b=c4ouAsYWOzjhbfX5qGvSW91gciZINJsUgFKrwik+v01QyVXt/GLZw4lThtZoc/AKwZgU
	 ZrzCcx11QpQc/hRFQG2NF5GGTOThZC70YRa3KGjDK/yvBYtUMvquiBoljYmADQh/Y7ptV
	 attIkZ+DrHk+zrBodkTtuSnOpnLIfKq3KcIT/UpAWbpbhPAuSXQQp1h4UOxbK1gsH24Mp
	 /Xf1ZJuHAgqmMj9luj6T9SXPiiyjz2F1w8mq/uPaQoHQHXZRUT2AvrzDhmBK00pk1V0eW
	 uF0d+j80F4kly6e0AqYuA10lK8ne/6QxY9GzAJtEAsXhy/xu2Zjry8Ez35rl9kw2k/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914973;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MH/jEHNTNj781Hi7FQOUoRJh0L8rRg7a9NDz1VvBtzU=;
	b=0UrFZrh8r07Lj9SPnghfgf6SNPq82jO1WbJ/JvHNxkJp4rskUt5dvNQV6FEJjqVOe0zu
	 vEGp8wyqqodbOJJkbllNKqN9Md9W9cH8wsPTh6lw77Q4vk8EdqpboX+tcpmuHy79nFZ1F
	 dk9zyUMusT64VqnKkzQtnVZDplFXKP2N88nzlCtqA6XJ616w1bzSLOahstAGQa5CCi6Tz
	 WPmexAttbMeRI4m6E25lQ8S3Io7WiHarzYeS+kAvlucvGGuDjPQ3cXyzLNkmcX1ozrpZv
	 htqqbqxG1T+8HMK77hRvz8PqVlkpnWUCGV0PH53GNRSrcvMYLHQ8h7QLPkTYJHXabqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gG4Nzjs7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE99606A31A;
	Thu, 10 Dec 2026 15:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gG4Nzjs7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C74DB1F0092B;
	Thu, 10 Dec 2026 15:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914973;
	bh=MH/jEHNTNj781Hi7FQOUoRJh0L8rRg7a9NDz1VvBtzU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gG4Nzjs7dXbutuxz+hD+rpvNSe8XtiBPmFz5IsMMQLo5HMY8DBhYoVfI8s2qPGoMX
	 ufGAWDxqia0Dshd/EXuoHnZWFnotVX2nT7uWUV0YTJoSJAMC6yxn7YhYrBEbyPD9Gw
	 d2IBI/IOYncVeGcgHEGLC/1RvJbcqt2EJ6HhB3O8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 458/592] bpf: Limit reads of variables of the kernel
Date: Thu, 10 Dec 2026 14:38:49 +0100
Message-ID: <20261210134043.878101169@linuxfoundation.org>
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
[ sashal: Omitted btf_put() on rejection because __btf_get_by_fd() returns a borrowed pointer. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/helpers.c  |  8 ++++----
 kernel/bpf/verifier.c | 10 ++++++++++
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 017139af61cc4..8f680951a39ab 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -1991,10 +1991,6 @@ bpf_base_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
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
@@ -2067,6 +2063,10 @@ bpf_base_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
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
index b8beb8fb2631f..a64f93d6a6d21 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -19492,6 +19492,12 @@ static int __check_pseudo_btf_id(struct bpf_verifier_env *env,
 		}
 	}
 
+	if (!percpu && !env->allow_ptr_leaks) {
+		verbose(env, "access to '%s' is allowed only to CAP_PERFMON and CAP_SYS_ADMIN\n",
+			sym_name);
+		return -EPERM;
+	}
+
 	type = t->type;
 	t = btf_type_skip_modifiers(btf, type, NULL);
 	if (percpu) {
@@ -19539,6 +19545,10 @@ static int check_pseudo_btf_id(struct bpf_verifier_env *env,
 			verbose(env, "invalid module BTF object FD specified.\n");
 			return -EINVAL;
 		}
+		if (!btf_is_kernel(btf)) {
+			verbose(env, "BTF fd for ksym is not a kernel BTF\n");
+			return -EINVAL;
+		}
 	} else {
 		if (!btf_vmlinux) {
 			verbose(env, "kernel is missing BTF, make sure CONFIG_DEBUG_INFO_BTF=y is specified in Kconfig.\n");
-- 
2.53.0



