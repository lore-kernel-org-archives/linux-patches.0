Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386454;
	b=HO8BZGrkwuIlqy3XIF4CwuR1jqhczJlxduXrhdmCEBy7BjVfOaoqroZEzp8O0ioHyV4b
	 UltMjNd+C3Lxhh0o+b/U228tCxEgNTUIL2uwTC4ydjlFWXzobuVKthVFuXxFXxILg1s+1
	 0VxiISr7wBnfkk7keBqJcoZVX9MajbK20equlIX4YGXInHf52qE/u8hEGeCxPodXYz/mT
	 Yt3JbGUHHO5MKUStc5W9TWDUG87BEFz9lzxUtHUJU/yZDZFO7HLZmpvFLPUlLLa6c0q5S
	 rFocsHXwR/KDMNsbt5JRDQsgYP6aj1gbr0jUaxYKbrRcSqnXg8HL76phuqeRuSSVY5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386454;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M9+3KNNMmKSvbBLVD3HMCQ3HMwyyxig6b1SXy7zJfRU=;
	b=5qa3i4DVtNLymMrHR2KGTN5q54HYrkpSHA9yB9WwwPzgt6+n3zNXti0+2Ydu/RG3gB5R
	 UaATRZHD3noDd5x+rsX7sKw+764KNmR9tWqucQ8eyph07t94tzni7KXdFSHBHwTVzEXlT
	 BDtGSj8Y5cbZ9pIDTuxu2p13xKhyITBuY0mcWehemyUDkY/pd3c8iNFv6PoLG2GWIeXE/
	 bGNZXVYwZ5WmP/kAWyqgWRjQCSADx8uBaeaU2Y8bHCCjB76kEgS+GzLfCnHXzGH4p+sz6
	 qe0Yb+naRj59cxPbrcs3mhHIweQGsWZEB7R4PyPd1tyDhzUJziYvprtEzNyKrs6niYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IszognsE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE92D606A322;
	Fri,  4 Dec 2026 12:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IszognsE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6670E1F000C2;
	Fri,  4 Dec 2026 12:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386453;
	bh=M9+3KNNMmKSvbBLVD3HMCQ3HMwyyxig6b1SXy7zJfRU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IszognsEQCEeLqqvJxme2BqTMHmDoy0LgrIknfWgoO9oOh7wtKCQ26r3bY6BnrkCt
	 BTvWg+GbCEMM6fzOPhfOVWdvmkfSJtEtCzVUEi+JheJlWIO1slKQZrmGYs0PVVWq8W
	 K8ndtibLdhpzbjasmQKKMiB1mCfwHQ7ZkJSYiu8E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0968/1167] bpf: Fix reads past an enum in prints of BTF data
Date: Fri,  4 Dec 2026 19:06:35 +0900
Message-ID: <20261204100727.408183644@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 6c8d5a113c2341a9fc12a6550c0645d5cda0d56d ]

An enum has 1, 2, 4 or 8 bytes. It's read as int, enum64 as u64,
whatever the size is. The file of a map in bpffs shows what is behind
a key or a value that ends with a short enum.

Read as many bytes as the type has. The check of a member of a struct
with bitfields takes any enum for 4 bytes, so an enum of 8 bytes can
stick out of it. Use the size there too.

Short enums are printed by their names. BTF with an enum that sticks
out of its struct is refused, compilers don't make it.

Fixes: 9eea98497951 ("bpf: fix BTF verification of enums")
Fixes: 6089fb325cf7 ("bpf: Add btf enum64 support")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-24-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/btf.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index 8f211a63fa3f2..6d4ea11e68a55 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -4082,7 +4082,7 @@ static int btf_enum_check_kflag_member(struct btf_verifier_env *env,
 			return -EINVAL;
 		}
 
-		nr_bits = int_bitsize;
+		nr_bits = member_type->size * BITS_PER_BYTE;
 	} else if (nr_bits > int_bitsize) {
 		btf_verifier_log_member(env, struct_type, member,
 					"Invalid member bitfield_size");
@@ -4165,12 +4165,30 @@ static void btf_enum_log(struct btf_verifier_env *env,
 	btf_verifier_log(env, "size=%u vlen=%u", t->size, btf_type_vlen(t));
 }
 
+static s64 btf_enum_read(const struct btf_type *t, const void *data)
+{
+	bool sign = btf_type_kflag(t);
+
+	switch (t->size) {
+	case 1:
+		return sign ? *(s8 *)data : *(u8 *)data;
+	case 2:
+		return sign ? *(s16 *)data : *(u16 *)data;
+	case 4:
+		return sign ? (s64)*(s32 *)data : *(u32 *)data;
+	default:
+		return *(s64 *)data;
+	}
+}
+
 static void btf_enum_show(const struct btf *btf, const struct btf_type *t,
 			  u32 type_id, void *data, u8 bits_offset,
 			  struct btf_show *show)
 {
 	const struct btf_enum *enums = btf_type_enum(t);
 	u32 i, nr_enums = btf_type_vlen(t);
+	/* Old compilers don't set the flag for negative values */
+	u32 mask = t->size < 4 ? BIT(t->size * BITS_PER_BYTE) - 1 : U32_MAX;
 	void *safe_data;
 	int v;
 
@@ -4178,10 +4196,10 @@ static void btf_enum_show(const struct btf *btf, const struct btf_type *t,
 	if (!safe_data)
 		return;
 
-	v = *(int *)safe_data;
+	v = btf_enum_read(t, safe_data);
 
 	for (i = 0; i < nr_enums; i++) {
-		if (v != enums[i].val)
+		if ((v ^ enums[i].val) & mask)
 			continue;
 
 		btf_show_type_value(show, "%s",
@@ -4281,7 +4299,7 @@ static void btf_enum64_show(const struct btf *btf, const struct btf_type *t,
 	if (!safe_data)
 		return;
 
-	v = *(u64 *)safe_data;
+	v = btf_enum_read(t, safe_data);
 
 	for (i = 0; i < nr_enums; i++) {
 		if (v != btf_enum64_value(enums + i))
-- 
2.53.0



