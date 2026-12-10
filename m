Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914948;
	b=njvAaOWJUVjbePB49od/PT3KPyAENzUbPpsVqnt+Z9DA3LirPvoFASW+/MTlefwR43+6
	 AG0gK8d7FgDeWJB57g1XpNwQm78pxk18woEibXzhBfEcVoIbQAI+E760vyQGQ5BlPf+sd
	 93u/G1Q40SJtnYOyQ0nj7lBG63VTc/ye5j7kMhB3IvVd29W+ihlo+a3OqIwI6fFUu00k3
	 NyeHmayRu4cD4wcY1HjM4bbxuhtuuqaQxx2BS32eb9gBGMzErO5J0BRi9QnaElDGdqh2z
	 2ugc4jMqikAJs9fh6BEF922aPr9sw7ciD1AEH5fIop2nDrdn6szaxKQIESnRmeViCAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914948;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xfOZcYGcnk0xAG1kEKKWFjHmiVpNSu1GFSKaVPIC6AM=;
	b=kg/WkR+0XmsRzmuRqtly44grrG+SX69cPFWSCv+uGFHhBY/QCPTUq0w3QaZD6FqH9g4B
	 tUji1VyVI9r3ummB44Vsbubwyx2zIPecZaR5Kkjjnbwi0SizM0Iqcop6eybczPw6GqM8N
	 kPHqFJcZtQtvfmd4Ll0CJDwWYZgaEG4GDPeDvca7du+GNaJlGLUUOQ+v2zTaE7yGCXUp4
	 NchcyQZD3KFkBiGwg6ELy075oj64b+SPoQo1SLSNweRma4XE4HBMRhBvbbe8ApraVTQLe
	 RnpYtiOz1DnZMT9X0Yx3gUp6fZt8DtSPsleuVog9EPO3aVphlABI/q46f9qxLIsBuEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Pe6d5/9y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9918D606A33F;
	Thu, 10 Dec 2026 15:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pe6d5/9y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E82AB1F00A06;
	Thu, 10 Dec 2026 15:02:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914948;
	bh=xfOZcYGcnk0xAG1kEKKWFjHmiVpNSu1GFSKaVPIC6AM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pe6d5/9yVs2YlpXTiG28n9sjqRj5ZRhTdQHfG8N2NOtiahhcExzQm61ZQ+StQ/TIM
	 em5Kjx2uRsFlNRNSzb3kVy/fAjAgbQw2e6Fnm0SIILBE348dboCiiUjs18QOXCkaGV
	 IwZBTJ/Ur1Lrja1+OSmrYmGDcXTO62eKWf+fWa9E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 449/592] bpf: Check that a program and a struct_ops map are for the same struct
Date: Thu, 10 Dec 2026 14:38:40 +0100
Message-ID: <20261210134043.641692722@linuxfoundation.org>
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

[ Upstream commit 80184a7381c11eae0103f0c432e2adf6a5fd476f ]

A map takes a program when the id of the struct and the index of the
member are the same. Ids of types are not unique among modules. Compare
BTF too.

BPF_PROG_ASSOC_STRUCT_OPS takes any struct_ops map, and the callers of
bpf_prog_get_assoc_struct_ops() take the result for their own struct.
Pass the struct_ops that the caller wants, return NULL for another one.
The callers are scx_prog_sched() of sched_ext and bpf_testmod, they
change with the prototype.

Fixes: f6be98d19985 ("bpf, net: switch to dynamic registration")
Fixes: b5709f6d26d6 ("bpf: Support associating BPF program with struct_ops")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-10-alexei.starovoitov@gmail.com
[ sashal: Omitted changes to bpf_prog_get_assoc_struct_ops() and its callers because the association API is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/bpf_struct_ops.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/bpf_struct_ops.c b/kernel/bpf/bpf_struct_ops.c
index 582128fbc1d0c..9dc4a0222bd4c 100644
--- a/kernel/bpf/bpf_struct_ops.c
+++ b/kernel/bpf/bpf_struct_ops.c
@@ -782,6 +782,7 @@ static long bpf_struct_ops_map_update_elem(struct bpf_map *map, void *key,
 		}
 
 		if (prog->type != BPF_PROG_TYPE_STRUCT_OPS ||
+		    prog->aux->attach_btf != st_map->btf ||
 		    prog->aux->attach_btf_id != st_ops_desc->type_id ||
 		    prog->expected_attach_type != i) {
 			bpf_prog_put(prog);
-- 
2.53.0



