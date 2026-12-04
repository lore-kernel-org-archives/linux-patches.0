Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380481;
	b=iP/e4kNEnoorYuQsvwV7nHeiHnJp5pVinyfBIapHQh8bNOjy5IgUGGmS4hFEVUmUHqkQ
	 8yflRSI7v9rv0b/S28jv22s+XIrmbJnA+SpbTp1oh1h35zojMoJaO5soH2X/YLhtEET1a
	 Pc9Ku/QvejJNpBuzgv6mQAEIG+9nagBSQA3xaFTLwVHP23aScvdacfUorvOXYiEKiEVmj
	 cIrAHEhhhgrzFtGWBDZGaHnvyirf2wdx62THznNh+AMNKhAGCugssWyFjfAbZmNV5pQFe
	 yJ2dSPSSIa61+N1VHdIcQYTBqG7UsirI03xb3NZGS4cXtZM4sRuiuYQmSt6XklKpw2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380481;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CWpeA91H3dB37Bz5nQZ/LNAbRSgM9Z4UUIxfspIMRRI=;
	b=VXyCqBsneXvo84Zi5Znw3LqFFiFeif2naLh2H3Tjl1pxP8cOGEI/xjqhCMFimewntAWr
	 UAgdGUjwp2hgtXMv0wKt5L1IKTD/J+8jrxNN323NoJ/u2MAiWSlIKwU41nVC2SiG0p0v6
	 NCEHe2gXai64c91o7+FTxn1icYYrYNBZ48XjUS5Ge/E++RBA8j4ElBQsQ7tDRKE66NmX3
	 vl7RfZWuvoTsaCHxb8DMbvjpyxmYQjduDRPS2wMjjE9GCjLRJQP78T42lTRNTdPo0gGPM
	 2un50K6nrMZ1Xu0gu9RKHzqGgfJhHkdHrgpLgYLhsAUHUYjNcTakH/y5hFT9SgrwqvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xW8UwOcV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B13D5606A685;
	Fri,  4 Dec 2026 10:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xW8UwOcV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDA4B1F000CE;
	Fri,  4 Dec 2026 10:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380481;
	bh=CWpeA91H3dB37Bz5nQZ/LNAbRSgM9Z4UUIxfspIMRRI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xW8UwOcVTBEBRZabn73CKarTOVPfjVrcyJD++xraHlB7YvDL07q+uOykw6SKYS8Fb
	 Tq2zO2GJNgyXucdPq//oc47bUIxJxwOgNTo/jS+NJY96jQNUXs+K38RPtqWv6rJ3l2
	 sM1M/3EYuABAybKa5zSS8oo7BYIC9VBqfN01FA9s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 292/742] bpf: Require CAP_PERFMON to pass values of insn_array as memory
Date: Fri,  4 Dec 2026 19:02:36 +0900
Message-ID: <20261204100642.800166453@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 5fec973f49daeb6f21993d9ea94f1231c975191b ]

The value of an insn_array has addresses in the JIT image. Helpers take
it for plain memory. Refuse to pass it without CAP_PERFMON. gotox works
as before.

Fixes: 493d9e0d6083 ("bpf, x86: add support for indirect jumps")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-33-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/verifier.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index d7de38f8e9203..2b9ce78fc9e29 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -7134,6 +7134,10 @@ static int check_helper_mem_access(struct bpf_verifier_env *env, struct bpf_reg_
 		return check_mem_region_access(env, reg, argno, 0, access_size,
 					       reg->map_ptr->key_size, false);
 	case PTR_TO_MAP_VALUE:
+		if (reg->map_ptr->map_type == BPF_MAP_TYPE_INSN_ARRAY && !env->allow_ptr_leaks) {
+			verbose(env, "%s leaks addr from insn_array\n", reg_arg_name(env, argno));
+			return -EACCES;
+		}
 		if (check_map_access_type(env, reg, 0, access_size, access_type))
 			return -EACCES;
 		return check_map_access(env, reg, argno, 0, access_size,
-- 
2.53.0



