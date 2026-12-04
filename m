Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384856;
	b=GM8hIr4EbwIe8VI64TnKK2jswob4Q9lH5lXdRbHG9wZ+djAOuVh7ldv2nvRglfzVpt1G
	 y1H8jCLPSJzru1RriUrfvlcWycZiBaa1StmmNbM4930kQmlinnsuFFOWjGkRNqSLrk0Up
	 mrECZ7SpwO8tBTcTSjleDL3L58ueEVOVzJge6BxpVjJ2ZoL9ZCxY5c16WFpoofRSK0WFM
	 7d+n4rU7bABrTc+Mvo6l3JjuumNkLPOIRg5P8eUU4I2nCDAAYfdjy4JMffokGK9jcPCVn
	 ux9Y1GY3VdFZtqAJSt2BfGiZ9uT1zMLtokZYL6eikLQQbMzo33Ly1CSW6c5nzduz3Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384856;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kUlKF3h4EVZt3gHTtAG9OQZYdHXj1w+r+IPDavtkInE=;
	b=hUClFkaap9w5ym5R1lLSWQb46mtDO+n4FibPu+WUKXdX/bR1iJKhpxMe+3788ewqtEpY
	 mZaT/Iz7Qw5l1aPq2t+i/tED67BnIG4sZ4/2pX7Pl6HTRufF1sM77CQrEOKyPHfiYVSVK
	 eQPQEK0hgUR42C6vqjhTXW5rFG46Wh2GQNpAjFi6ovZ7Cg5yfiWbJ3424ZAqQp9fhXQ2t
	 0KRLbVee2KVRWyYTUMH6uJxtxDdna/w4qeySNcnBDqSXcudwHDz7Br7iwZ1zJ4a/H1aao
	 b8t43BbHD1OHOkm41kdNuS7Dvccfg7jl8q8wDTp1RRRnOss8EbSgAMXoGc4dLU1y4sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uUh1WEgD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68FF0606A322;
	Fri,  4 Dec 2026 11:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uUh1WEgD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7D681F00931;
	Fri,  4 Dec 2026 11:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384856;
	bh=kUlKF3h4EVZt3gHTtAG9OQZYdHXj1w+r+IPDavtkInE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uUh1WEgDvG9v0bqXhU+aU0sxyRyc23x4G005K9JbF84dKZVxQLPU3FXZC+Mu0BrDF
	 OxfQ+D0Ky6qU7240XrJkOUOUvG8LLJqE8Kc8aZMvInXpOAo4Aoz06g1gg1/683IhS1
	 14koAhKW1VXzC5+RZdowsQA+GqCipIJOuwlhsmRE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Borkmann <daniel@iogearbox.net>,
	Mahe Tardy <mahe.tardy@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0321/1167] libbpf: fix log level propagation for light skeleton loaders
Date: Fri,  4 Dec 2026 18:55:48 +0900
Message-ID: <20261204100710.370901862@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Mahe Tardy <mahe.tardy@gmail.com>

[ Upstream commit e18e82ba9ed53f60acce5f9995ee357a9f7ab91d ]

bpftool's -d option is documented to enable bpf_trace_printk() messages
from the generated syscall loader when used with -L as specified in
commit d510296d331a ("bpftool: Use syscall/loader program in "prog load"
and "gen skeleton" command.")

However commit b59e4ce8bcaa ("bpftool: Switch bpf_object__load_xattr()
to bpf_object__load()") changed bpftool to use bpf_object__load() which
call the internal bpf_object_load with extra_log_level to 0 instead of
bpf_object__load_xattr with the user request log_level.

All the plumbing was still there to generate the bpf_trace_printk()
instructions from the generator but was now unreachable because
bpf_gen__init() was called with extra_log_level to 0, leaving
gen->log_level at 0.

This uses the obj->log_level field introduced in commit e0e3ea888c69
("libbpf: Allow passing user log setting through bpf_object_open_opts")
set from reading verifier_logs in do_skeleton(). This preserves both
object-level and explicit load-time logging settings.

Fixes: b59e4ce8bcaa ("bpftool: Switch bpf_object__load_xattr() to bpf_object__load()")
Acked-by: Daniel Borkmann <daniel@iogearbox.net>
Signed-off-by: Mahe Tardy <mahe.tardy@gmail.com>
Link: https://lore.kernel.org/r/20260907170536.9996-1-mahe.tardy@gmail.com
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
[ sashal: Context-only conflict: applied the log-level change to this branch's bare if (obj->gen_loader) bpf_gen__init(...) call instead of the upstream if/else-if endianness block. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/lib/bpf/libbpf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 41526f228586d..34045a13bc1dc 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -7952,7 +7952,8 @@ static int bpf_object_load(struct bpf_object *obj, int extra_log_level, const ch
 	}
 
 	if (obj->gen_loader)
-		bpf_gen__init(obj->gen_loader, extra_log_level, obj->nr_programs, obj->nr_maps);
+		bpf_gen__init(obj->gen_loader, obj->log_level | extra_log_level,
+			      obj->nr_programs, obj->nr_maps);
 
 	err = bpf_object__probe_loading(obj);
 	err = err ? : bpf_object__load_vmlinux_btf(obj, false);
-- 
2.53.0



