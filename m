Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379533;
	b=VJ/NmT07zrj6hyKS2nAGKN2A3Ck8279GA/IB+tJUpcAMtXO4S5rb/zOrBpe53ZzkDgSI
	 +mnwU4BKwZu3/kMKmOslcggpZeTSX0AWF7A8SJs6iSC2ZWMJlEPSzw8KYD6jfPo3Ncd1l
	 hiWnzI50LKMO6EF9DjTR8RDzpKNY9POc1O+e6XHiZzJ++9oZdqRCVyr8V3eZE4K1XAEGC
	 YOdjPK+TUxEB5twsefXwIFnKhwhaRGTmFQ2fUeunH/KWoUtuODvmaXBky6Mpzp+7U0iWY
	 xFZ/cr/Z8NRf5ulzDbLL0+5mPYuhp0CswAKLLXHhyz3ysGQtCtYqISPi1ZrRRiJdBWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379533;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=23ElD2zFlcwKCOjT5nU2tikWZnaoNvbg7EGB2/eRakc=;
	b=4e9Q6u+W19OjWO96cqStvYbsFppljleGDKipUlMkUD6kNMEk70kqqXAik51LUZ1irmAq
	 hLXLtTa6KBIQSjyQXBXhjaMy5AD/JE+7f1ptu68t2z3Uv3UcbWeFLl8sn65M1yH9DbMq2
	 IL5+XQXdw16jGki77dRaUFNGhRtdmpyZDmFgX1FV/4Wi4aIJiTcHHiR7OIGXLzADhR0rz
	 adWUfkJABEwKbHOBUTlG6am8vnssgeN3yv8jIOgcZPQ7CxJx+CtxXW3tGTzXcZDwYI5BC
	 EH/EAvJRa6+wIlo5VlARNmxERU7MgsNrc2k2zCQ7Kb/5VQlb+tt6mLL6Occ22sw+reQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IFJ+NCac;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBCB606A322;
	Fri,  4 Dec 2026 10:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IFJ+NCac
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F9F61F000CE;
	Fri,  4 Dec 2026 10:18:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379533;
	bh=23ElD2zFlcwKCOjT5nU2tikWZnaoNvbg7EGB2/eRakc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IFJ+NCacwyT2x8rRP7i0CZRh+Y+tvlacJ0PEQh8p9/kfpx0gem1qhR3h5I+ArfUa/
	 M5uIQCtslFHpzsjMbioVZurpXi+OFAfCclfOwtDYkzs1CJAwt63ulK1oNN7dhxmb9g
	 r7ZdDeF+cX8svWolUaYvmjpP+bU4wEucNTcK+VHE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zesen Liu <ftyg@live.com>,
	Peili Gao <gplhust955@gmail.com>,
	Haoran Ni <haoran.ni.cs@gmail.com>,
	Shuran Liu <electronlsr@gmail.com>,
	Matt Bobrowski <mattbobrowski@google.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0009/1167] bpf: Fix verifier assumptions of bpf_d_paths output buffer
Date: Fri,  4 Dec 2026 18:50:36 +0900
Message-ID: <20261204100702.291985241@linuxfoundation.org>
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

From: Shuran Liu <electronlsr@gmail.com>

[ Upstream commit ac44dcc788b950606793e8f9690c30925f59df02 ]

Commit 37cce22dbd51 ("bpf: verifier: Refactor helper access type
tracking") started distinguishing read vs write accesses performed by
helpers.

The second argument of bpf_d_path() is a pointer to a buffer that the
helper fills with the resulting path. However, its prototype currently
uses ARG_PTR_TO_MEM without MEM_WRITE.

Before 37cce22dbd51, helper accesses were conservatively treated as
potential writes, so this mismatch did not cause issues. Since that
commit, the verifier may incorrectly assume that the buffer contents
are unchanged across the helper call and base its optimizations on this
wrong assumption. This can lead to misbehaviour in BPF programs that
read back the buffer, such as prefix comparisons on the returned path.

Fix this by marking the second argument of bpf_d_path() as
ARG_PTR_TO_MEM | MEM_WRITE so that the verifier correctly models the
write to the caller-provided buffer.

Fixes: 37cce22dbd51 ("bpf: verifier: Refactor helper access type tracking")
Co-developed-by: Zesen Liu <ftyg@live.com>
Signed-off-by: Zesen Liu <ftyg@live.com>
Co-developed-by: Peili Gao <gplhust955@gmail.com>
Signed-off-by: Peili Gao <gplhust955@gmail.com>
Co-developed-by: Haoran Ni <haoran.ni.cs@gmail.com>
Signed-off-by: Haoran Ni <haoran.ni.cs@gmail.com>
Signed-off-by: Shuran Liu <electronlsr@gmail.com>
Reviewed-by: Matt Bobrowski <mattbobrowski@google.com>
Link: https://lore.kernel.org/r/20251206141210.3148-2-electronlsr@gmail.com
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/bpf_trace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index d9fc981f9ada9..4b13ab0daa5f9 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -969,7 +969,7 @@ static const struct bpf_func_proto bpf_d_path_proto = {
 	.ret_type	= RET_INTEGER,
 	.arg1_type	= ARG_PTR_TO_BTF_ID,
 	.arg1_btf_id	= &bpf_d_path_btf_ids[0],
-	.arg2_type	= ARG_PTR_TO_MEM,
+	.arg2_type	= ARG_PTR_TO_MEM | MEM_WRITE,
 	.arg3_type	= ARG_CONST_SIZE_OR_ZERO,
 	.allowed	= bpf_d_path_allowed,
 };
-- 
2.53.0



