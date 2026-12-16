Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442012;
	b=eAjwPcSKELfDYiYmJxFaCKr/JECM1WakRWOIBhahKtj7fcsV976kkGr03nfYm9TOfFMt
	 JIN1/v3+DZ6wy3K1cM61DdaZJh+CRS47Gzd1aI0/+nrfUd/YdRcX4QJWzr3YtNCa63R50
	 smuRzTNnNglCXH4Zil6TqHmDDegYStdZzC1dqdp+CRFkRw0IMiBHeVepMcmKcnQ6oWMKW
	 9YZHnJeUWUaQVrXLqaxpedlo8FFHfe1EjUmFAK7Ybz0eo5wBvG0VhqjLERor4Hzcbk56Q
	 u1tK1LOGja12N9JmfGw0C0xMvfVhi8i6MQ2Se1X3Ei+PuaDDqBdLOvDpiXsbv+slNOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442012;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0zA8MVsQdH1x6rELrBGvM4mdCGVp4XVuJd7PISgi+a4=;
	b=ZxfV5pQZfgIcKnEvj7h1bSeJj0NnETbyydJ+yNbWXOyxVyT4VF2S7Em9h/1fidbXZLiv
	 m0fj/LeJp94WpUYnURO0mGxl5lXwthwjBpZJ4N2F5tkWbEMscgpUEpLy2gLEccLWmC4ZN
	 eOtmqdkkjANjV0Bcqk+rGO9AJErdLjKoLw4yjzKhgKZbiHJdjbut7OVo0kxTT+5TR+WEZ
	 pTz8CAo3053Ucj1q8Kg610R76XyjuPnCidhbAOAftJUyWOVtfSr/hSDfG8tIsF9CywrrD
	 84faCvh6UUxoE0tfLmOyxpZLIAOpNCYnxAfO+XDLTsnbLQyFmXruvp01G/f7n1S2F8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="B/RLbxuX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4DF9606A31D;
	Wed, 16 Dec 2026 17:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B/RLbxuX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13D111F01562;
	Wed, 16 Dec 2026 17:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442012;
	bh=0zA8MVsQdH1x6rELrBGvM4mdCGVp4XVuJd7PISgi+a4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B/RLbxuXBYLMI+otUSRzaEW9+9TVqPUEOqfz5b0hQB9g2B3ND83I3tAC/Lp8gaywb
	 SXgn21V5wOQuIzW2lasObGkfArQ9MZ6a17RKCjgKUreo8HZCYTeNWI89L42WJSbV18
	 ENZ/m65q6SanIo/tPcrZCVhKKdPHZpeMCvyLEQUs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Emil Tsalapatis (Meta)" <emil@etsalapatis.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 627/747] bpf: Make perf_event_read_output accessible in all program types.
Date: Wed, 16 Dec 2026 15:51:37 +0100
Message-ID: <20261216145322.440749168@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Emil Tsalapatis <emil@etsalapatis.com>

[ Upstream commit ae0a457f5d33c336f3c4259a258f8b537531a04b ]

The perf_event_read_event_output helper is currently only available to
tracing protrams, but is useful for other BPF programs like sched_ext
schedulers. When the helper is available, provide its bpf_func_proto
directly from the bpf base_proto.

Signed-off-by: Emil Tsalapatis (Meta) <emil@etsalapatis.com>
Acked-by: Jiri Olsa <jolsa@kernel.org>
Link: https://lore.kernel.org/r/20250318030753.10949-1-emil@etsalapatis.com
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
[ sashal: Adjusted context in bpf_base_func_proto() so the new perf_event_read_value case is placed after the existing per_cpu_ptr and this_cpu_ptr cases. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/bpf.h      | 2 ++
 kernel/bpf/core.c        | 5 +++++
 kernel/bpf/helpers.c     | 2 ++
 kernel/trace/bpf_trace.c | 5 +++++
 4 files changed, 14 insertions(+)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index cac489b97dad8..e37c812793d8b 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2049,6 +2049,8 @@ int bpf_prog_calc_tag(struct bpf_prog *fp);
 const struct bpf_func_proto *bpf_get_trace_printk_proto(void);
 const struct bpf_func_proto *bpf_get_trace_vprintk_proto(void);
 
+const struct bpf_func_proto *bpf_get_perf_event_read_value_proto(void);
+
 typedef unsigned long (*bpf_ctx_copy_t)(void *dst, const void *src,
 					unsigned long off, unsigned long len);
 typedef u32 (*bpf_convert_ctx_access_t)(enum bpf_access_type type,
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 3224db53add7b..9c51997f18329 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -3091,6 +3091,11 @@ const struct bpf_func_proto * __weak bpf_get_trace_vprintk_proto(void)
 	return NULL;
 }
 
+const struct bpf_func_proto * __weak bpf_get_perf_event_read_value_proto(void)
+{
+	return NULL;
+}
+
 u64 __weak
 bpf_event_output(struct bpf_map *map, u64 flags, void *meta, u64 meta_size,
 		 void *ctx, u64 ctx_size, bpf_ctx_copy_t ctx_copy)
diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index f6b6974ca7755..52a8d83b655af 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -2068,6 +2068,8 @@ bpf_base_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
 		return &bpf_per_cpu_ptr_proto;
 	case BPF_FUNC_this_cpu_ptr:
 		return &bpf_this_cpu_ptr_proto;
+	case BPF_FUNC_perf_event_read_value:
+		return bpf_get_perf_event_read_value_proto();
 	default:
 		return NULL;
 	}
diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 6e17466e783d5..b0a9e2e178cce 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -609,6 +609,11 @@ static const struct bpf_func_proto bpf_perf_event_read_value_proto = {
 	.arg4_type	= ARG_CONST_SIZE,
 };
 
+const struct bpf_func_proto *bpf_get_perf_event_read_value_proto(void)
+{
+	return &bpf_perf_event_read_value_proto;
+}
+
 static __always_inline u64
 __bpf_perf_event_output(struct pt_regs *regs, struct bpf_map *map,
 			u64 flags, struct perf_raw_record *raw,
-- 
2.53.0



