Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913161;
	b=ioHn1ql0LI3VQq2Bikfc8OiMgmNpHvqpsOSdaQ+q85ujtGVI507OexOGlzwcZZdZa9oy
	 vAoA2XacBYhtXL2FKcI0BH3qhOGRbxBIk0eJSgfL5yBtqhRsPbqPM0gZly/yvR8rJJyf8
	 b+8TbZ0gCyBjlUNqgEptA5UKRcbVD+rgyNyFTaE81py9UhB/AqozHk1JIgLC+UHYuTX5O
	 eCZUvHaSTTJ+OuGR2VBq9F3FKGKG6cqbDf+g0dv3KepPrGW+vouC6X4T+zA8Hjd1GNgEl
	 iGZTz8sVD2BIGBE03entfqZBnQCoemTiGOF5hCkHbqrOkIoGl7enUTNi2Kctsf0HX6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913161;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=00sGWJbnUSY7ugOxQf1YvE/lQwbAqC8WlRlcBnLagM4=;
	b=EquC+dD0X1Q2mS1xxmdS9lY+rI4Di6u1ZUF/uhX5mrTyJYLr03SHJpV2qpyRmZmF/XYW
	 MXcjqHQ1HFaGOEwV1meobUUll7n0xXYbJ2L6lTvda7qvW0Emn/CGmoL12Wt3ncrLaisKP
	 5+zL8j3dUxn4OGVbABJXg8a3amOyGDp/HfXReKXj7+yNlbAYeWGQfhoLDBuVgytwtDucg
	 5yUnIbt7bUoHb29QFtbAo5Tzkp/8BtTHquW1dUzMS4azTd855yv17bsraHxvu9MQxez3A
	 FhB5zJn1CKIIB7ybuyQy94GZ3U6AQbLkvIFP51H9lPZlIl5oxUVVc+9j3SNBATFlBLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HrE3DTdd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD46606A31A;
	Thu, 10 Dec 2026 14:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HrE3DTdd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B22841F00936;
	Thu, 10 Dec 2026 14:32:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913161;
	bh=00sGWJbnUSY7ugOxQf1YvE/lQwbAqC8WlRlcBnLagM4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HrE3DTddtyl1lXSdTcQAHXLpl2zO8+zVX57+Z4iOUh91mrnq1k1Ctc96oQHDlk9cv
	 2iS+XSiPkxELFYvmH4iuoAIkt1YopVjf3cpbeWZGlBZDlIMKZrnc+fo5RiGn6ZSRPm
	 60xcaDCxnj6xlDjrxdLsGVoreFAwzaHWW6rcChHg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 415/588] libbpf: Fix struct_ops members 59-61 and optional struct_ops maps
Date: Thu, 10 Dec 2026 14:38:07 +0100
Message-ID: <20261210134042.520276909@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 434ea9c5125a8c3ad16e241687e1983309f99d1c ]

expected_attach_type of a struct_ops program is the index of the member.
For members 59, 60 and 61 it is equal to an attach type of tracing
multi, and attach_btf_obj_fd is overwritten. The load fails when the
struct is in a module. Look at the type of the program too.

Only the first map of SEC("?.struct_ops") or SEC("?.struct_ops.link") is
not created by default. The '?' is skipped in the loop over the
variables, so the next ones do not see it. They are created, and their
programs are loaded. Look at it once.

Fixes: f2aa370dfe57 ("libbpf: Add support to create tracing multi link")
Fixes: 5ad0ecbe056a ("libbpf: Struct_ops in SEC("?.struct_ops") / SEC("?.struct_ops.link")")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-47-alexei.starovoitov@gmail.com
[ sashal: Only the struct_ops optional-map hunk was applied; the tracing-multi guard hunk was dropped because this tree has no tracing-multi code to patch. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/lib/bpf/libbpf.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index f6d29013d6697..e5927ac95aefb 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -1366,6 +1366,7 @@ static int init_struct_ops_maps(struct bpf_object *obj, const char *sec_name,
 	__s32 type_id, datasec_id;
 	const struct btf *btf;
 	struct bpf_map *map;
+	bool optional;
 	__u32 i;
 
 	if (shndx == -1)
@@ -1380,6 +1381,14 @@ static int init_struct_ops_maps(struct bpf_object *obj, const char *sec_name,
 		return -EINVAL;
 	}
 
+	/*
+	 * Follow same convention as for programs autoload:
+	 * SEC("?.struct_ops") means map is not created by default.
+	 */
+	optional = sec_name[0] == '?';
+	/* from now on forget there was ? in section name */
+	sec_name += optional;
+
 	datasec = btf__type_by_id(btf, datasec_id);
 	vsi = btf_var_secinfos(datasec);
 	for (i = 0; i < btf_vlen(datasec); i++, vsi++) {
@@ -1415,14 +1424,8 @@ static int init_struct_ops_maps(struct bpf_object *obj, const char *sec_name,
 			return -ENOMEM;
 		map->btf_value_type_id = type_id;
 
-		/* Follow same convention as for programs autoload:
-		 * SEC("?.struct_ops") means map is not created by default.
-		 */
-		if (sec_name[0] == '?') {
+		if (optional)
 			map->autocreate = false;
-			/* from now on forget there was ? in section name */
-			sec_name++;
-		}
 
 		map->def.type = BPF_MAP_TYPE_STRUCT_OPS;
 		map->def.key_size = sizeof(int);
-- 
2.53.0



