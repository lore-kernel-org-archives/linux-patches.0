Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389154;
	b=m4zWVujTpy/c4RYAx2IVvt29HFV+Vi8udz8+gq3TKDU8akFwlJ1uMHZoKd/DrCcR0DJH
	 obD7EFttXFNRO/fdM96tsJXCdhNn3htDxCxGlnEs1M0wk5pNQzPwdSlPejPFCCdUOn+sA
	 wQgjCQ1aEXFTNAkq3EEo62+iQHCvgSCfMSMIZtzexHeSWcwuRrKSmXcOYL76VFKrrO38+
	 Fbf9w2XtelTVaA+DN6sXCr3Hl4S8ro9zVOoyQgVJlvZ2qZjDRPGQhnZO/YOhHWmK4bUec
	 0Fxt2+22Rr9UEPUXiXyi0LCRu6JeDo5wUxALq3KgZOzwh4Dtajf6tTH8hfzG2K+MfaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AaM9ZI8L7UF1RWdpNFtfZwbinBm5S0dRaoNTTcqYDH0=;
	b=Jl8BogUhNeHrqYQe+k6zUr3/7NOunThVKa1eouBXa6lOjouUY07cAct874cJzPzol9hI
	 Zw7gTz74rzocm9C08Z0U745Z6GNBvvcqD/hb79KAkpVreP8I7HXxCdAERVODY7VVDZcWe
	 IfCmgIoFFfdEZHX56tS/qr6Dn2r/NJKYWe3fpa9CNTxMaFVUzHN3gM+I4WkGLqqR0GGq7
	 Kp/Azb/sB3TuJx0REb0rRSxNmpkhfMAGtwJRP7i16MdBaiHLPHZALSd4lYLkC0qsOP9bX
	 qorrxyA14/tR7wxHJdCT6fSTwmtgdo7ynYeINbY206rlplYso/hGXPOx3FdkLNbzzeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J2JbJmyB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5AB606A32F;
	Fri,  4 Dec 2026 12:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J2JbJmyB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90F701F00A0B;
	Fri,  4 Dec 2026 12:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389154;
	bh=AaM9ZI8L7UF1RWdpNFtfZwbinBm5S0dRaoNTTcqYDH0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J2JbJmyBBRsT3ZoUyKF/OAGIu2rWqrzYQOxwBnzEIY4vKQ8szt6MkDU8FzDzwUrGR
	 9xGMCcw1yiS2CbiPhovk0GDlT2FrFj96OalOyBFVnsJZSVfLoz7qaTLud/wpLFxLSd
	 hW1deZ5ELStuEIanjPVeN8d2rFpgYfODrm3lEV4Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0882/1059] bpf: Fix reads past an enum in prints of BTF data
Date: Fri,  4 Dec 2026 19:06:53 +0900
Message-ID: <20261204100706.861402597@linuxfoundation.org>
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
index d3934136af85a..44e23eb07d962 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -3688,7 +3688,7 @@ static int btf_enum_check_kflag_member(struct btf_verifier_env *env,
 			return -EINVAL;
 		}
 
-		nr_bits = int_bitsize;
+		nr_bits = member_type->size * BITS_PER_BYTE;
 	} else if (nr_bits > int_bitsize) {
 		btf_verifier_log_member(env, struct_type, member,
 					"Invalid member bitfield_size");
@@ -3771,12 +3771,30 @@ static void btf_enum_log(struct btf_verifier_env *env,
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
 
@@ -3784,10 +3802,10 @@ static void btf_enum_show(const struct btf *btf, const struct btf_type *t,
 	if (!safe_data)
 		return;
 
-	v = *(int *)safe_data;
+	v = btf_enum_read(t, safe_data);
 
 	for (i = 0; i < nr_enums; i++) {
-		if (v != enums[i].val)
+		if ((v ^ enums[i].val) & mask)
 			continue;
 
 		btf_show_type_value(show, "%s",
@@ -3887,7 +3905,7 @@ static void btf_enum64_show(const struct btf *btf, const struct btf_type *t,
 	if (!safe_data)
 		return;
 
-	v = *(u64 *)safe_data;
+	v = btf_enum_read(t, safe_data);
 
 	for (i = 0; i < nr_enums; i++) {
 		if (v != btf_enum64_value(enums + i))
-- 
2.53.0



