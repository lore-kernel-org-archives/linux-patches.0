Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387527;
	b=QYK2L4r3PpbxSXvTAbU8Ks3t8jHVvTZqJMO6UxX5vRdc2+e03VTlcbqnH8hWydq5vLlc
	 I23jo+XtoF11hrRYyfQOBNZTUj0QwpGCS8L6SUaDPboEDIwAH5bJ3wO+G5EoVFhkYWgTi
	 EzERL1U9PrpdjEgTwaAL2IFBEpd/FQjRZCB9j1uB4atNWEGlNiZFdDnWHnHss6Q4p43Ww
	 rYh3wN7bK3ZqvWm4G7uqzFYSn/JSdBze5wfAPo6L62JWzwVDFwPMmusNe0MBANoImY1rW
	 Ab9TH32Qf0TQ5vsy2h4Sj0gCHhrjANAFVmcD1Nk4mqATpPQS+Y2fgHXVRDch13nhCsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387527;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5UNtOI7wYgfvPFjwuNSm4oucIuHjZodutU2t3CgjN9s=;
	b=Us41dElsxfFqFMxW+fxXqSl7pbB23vzO8ibzVsCB7AKzWZ7IgjKyWggqppT57tyU50Hc
	 L/FZAw5UxZV6iBzZHviFGcnVRVfOF65Ut+CuXggMhpjyUAqcBbghpb4hlkkGwT5b1v69m
	 0U29o2Jb1Y1TQsqWZbTsj0Aie7NSMhkGu/dSTQNR4HRd9gPJOFVkIpsb91Mbc6CHIuQOp
	 xJy1qfIDv9nHcD0y9E23zzCua8BrQwtVJgzyWPOZ6bchSzR65cV0F4d0Cp0zPgr7jMYy7
	 XOJIMnYPYtxIEtj3ac8QGEeg361vYYRym1nCYCbTlk7NqELYGNJwHxPzstyd7AFqLMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=snJEPrgR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C6E606A32C;
	Fri,  4 Dec 2026 12:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=snJEPrgR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CCBC1F000C2;
	Fri,  4 Dec 2026 12:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387527;
	bh=5UNtOI7wYgfvPFjwuNSm4oucIuHjZodutU2t3CgjN9s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=snJEPrgRdnmCs9EB8Wn+gxIkFaXnywMiC+xFhptds82AfGu64tAamfiLpT25yAn+o
	 ssLJ0ZPhAkwqgBquqs0l8qe1VnBAXDcTFKHw2xzJuMAQsMIvLaR7AKrcojieAxCBeE
	 /9d0sy8q+bfk3AyGHmpIQDy829qq8vKT9735GG8s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Borkmann <daniel@iogearbox.net>,
	Mahe Tardy <mahe.tardy@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0275/1059] libbpf: fix log level propagation for light skeleton loaders
Date: Fri,  4 Dec 2026 18:56:46 +0900
Message-ID: <20261204100651.397457571@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
[ sashal: Context lines differ: this tree's bpf_object_load() has a brace-less if (obj->gen_loader) with no else if (!is_native_endianness(obj)) branch, so the same change was applied by hand. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/lib/bpf/libbpf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 39315efbba6d2..5b2621ac0326e 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -7700,7 +7700,8 @@ static int bpf_object_load(struct bpf_object *obj, int extra_log_level, const ch
 	}
 
 	if (obj->gen_loader)
-		bpf_gen__init(obj->gen_loader, extra_log_level, obj->nr_programs, obj->nr_maps);
+		bpf_gen__init(obj->gen_loader, obj->log_level | extra_log_level,
+			      obj->nr_programs, obj->nr_maps);
 
 	err = bpf_object__probe_loading(obj);
 	err = err ? : bpf_object__load_vmlinux_btf(obj, false);
-- 
2.53.0



