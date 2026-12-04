Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380468;
	b=aEGe7Bm2Zi4S6CbtrYN0HYa8rYRcCXDUJRGNQQwGY7XUYGk7rqyYD78kQeyTEkB0KJXN
	 4/NonwIjYLScf1V9tWj0CwjdeVfmQlfsTQywI7P7Bw6mFJulop5JWK4mdQWSVARVP2pw/
	 DzsgBgSHOaP1NQAt+6opZvoVfYCpjY3uOry1q+U7jwZu9kjDJzxA/ThD+/fZxFaFWNFrG
	 8blhiuto+en2YAwbuDpBHV58cXObriXCk93isMH0R5nTwTAFFVyQvREI7BkV+Pt3V1nM7
	 i9Yafh1iB7mrnR7NXOXU6yGJcMAi16w7XMHhZj5aaZZ170iUwRZZoisGkGQQ74ZYIVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FffAxfmNOof9mTNtviMTVWYQcwiNAZ0cILexSCx1YkI=;
	b=KIBOhLWEHrfOSPmSriAW74RHRwle4RUwqIX7hVf2J0Lul3lzgihY71W4sZknCvVU+JW1
	 Vf67F32gWkXmOKxnVr+VcHoU+u6qa6obIf0dqMN0GdkQlsUDXQMwIBXO0fpk1aa0SrUL0
	 L52yaRZ5XkHVqE1ZqAwSrVYrq2bFOOlvMfZBHHF6kUGE5/u4x0q3yNsOhrMwT89UXKVKl
	 prZA6jt5omowuwq2XUfS1lq7SSZ4JDyVsie/g9CwXcbZaZUqKfyJ2LVjLSIUNxY0Q/mpQ
	 lNtwVXfvluwQl9HPW2wyyJA4UxCFwyqqNWDug2+cNvfzrdpbwckFk2ElxapZSSfVxnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VsOLnR79;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B592606A684;
	Fri,  4 Dec 2026 10:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VsOLnR79
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A98D1F0092C;
	Fri,  4 Dec 2026 10:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380467;
	bh=FffAxfmNOof9mTNtviMTVWYQcwiNAZ0cILexSCx1YkI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VsOLnR79fXw53um1f2FmaMYu7UMF0cZsobpM/TMIc/q/CaCNjw0t4ur4mDmI6MEdm
	 CUMe1IBnoVfKxrsi6QNQKYRmVVfJX+RJg7C321sxiAWwGbyqH48PIrOa4jCPvYu6ah
	 GrugMyXElBpiRLSVvKINz5uvKG1ItrvtP7MN3uew=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 286/742] bpf: Fix reads past an enum in prints of BTF data
Date: Fri,  4 Dec 2026 19:02:30 +0900
Message-ID: <20261204100642.642833213@linuxfoundation.org>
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
index 4830d9e4ebf5b..bb91c39644320 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -4531,7 +4531,7 @@ static int btf_enum_check_kflag_member(struct btf_verifier_env *env,
 			return -EINVAL;
 		}
 
-		nr_bits = int_bitsize;
+		nr_bits = member_type->size * BITS_PER_BYTE;
 	} else if (nr_bits > int_bitsize) {
 		btf_verifier_log_member(env, struct_type, member,
 					"Invalid member bitfield_size");
@@ -4614,12 +4614,30 @@ static void btf_enum_log(struct btf_verifier_env *env,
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
 
@@ -4627,10 +4645,10 @@ static void btf_enum_show(const struct btf *btf, const struct btf_type *t,
 	if (!safe_data)
 		return;
 
-	v = *(int *)safe_data;
+	v = btf_enum_read(t, safe_data);
 
 	for (i = 0; i < nr_enums; i++) {
-		if (v != enums[i].val)
+		if ((v ^ enums[i].val) & mask)
 			continue;
 
 		btf_show_type_value(show, "%s",
@@ -4730,7 +4748,7 @@ static void btf_enum64_show(const struct btf *btf, const struct btf_type *t,
 	if (!safe_data)
 		return;
 
-	v = *(u64 *)safe_data;
+	v = btf_enum_read(t, safe_data);
 
 	for (i = 0; i < nr_enums; i++) {
 		if (v != btf_enum64_value(enums + i))
-- 
2.53.0



