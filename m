Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914993;
	b=u3sLDph1wHkGw/ssI5W/i2qLdF0c2lTdblK98qXtb2wGbtnBzmHNnxqaHCuUH2yfSbzq
	 xQTmzSr/VYYmdI7CE1I3Gf2LM/jrl4a6g1kwTdLfi1K4tim/FnW/ubS8WtahVwcXawA/Z
	 Ph0KugQKXUH4URp21SneFWiRlVsCDjGXOdrAHYzGCsF+tjDGlX6rbKkk7nzb/qJKuN763
	 Hjod/5OACIVbRjEKB/NjnWrgFN1oel8yHDs1Zmtcf1ZrYaaLpGod+ns7dW/FtGd8/4Y0r
	 wJsi47Il8+sidJO2BFT21eZCrpvV+JUolf1PvQVJe1YNrnBXmogBFoYlK/mgU7PvSHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914993;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uFiAGf2ObFo20/S7Eqco2ePU0bPFEuh8OjlK2zjB84I=;
	b=wNZKZiYYzLiEp/ffUnLXL4Xzh9Dx9oXVEoHobA+sxRyoFvlnZVCaSRJiX33DOMbrHsCY
	 KWxmUZKerTRaY9ydAueqyCkBzVXaoyLqVce9tAYbZ8ILWBpATFPqHC8/umP/eU0YHydHG
	 AAFqdenA/KPaZQi0PHZIYnA0zHpB1PPwAWtUE9JsSdKc4kVkFCsVtXt4ulew7pej0WNcs
	 sjEs99pnqpGg7EL7KFmlp79DxQrosU9K/NLHiyHL4vS8Gz0jjgkLMFORx0jL1UgTmT/0L
	 kAGyxJ2SQ1UMQcH8mvv6IKUmwzsUXH7Wb12I56Zkg3yvFGJEDepc95lNOHMVR9o4BQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sZSkAQL1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22211606A31A;
	Thu, 10 Dec 2026 15:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sZSkAQL1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74E9E1F0092B;
	Thu, 10 Dec 2026 15:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914993;
	bh=uFiAGf2ObFo20/S7Eqco2ePU0bPFEuh8OjlK2zjB84I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sZSkAQL1KL5CRzgjP8O02m3jU6EbQa6y6X45uSRPuPlTkfy4ApF2rcPxuokk3ATc3
	 aQUV7c0Xkczkf1sU7eVo9IlT5HB6/kp/4GFpX/Z6kdw086U5Y4L0T9et9lcrrLED3x
	 7vxJct3EhEDJkQbeA3eAgQFuOXo/fppDQqzBx5kI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 464/592] libbpf: Fix struct_ops members 59-61 and optional struct_ops maps
Date: Thu, 10 Dec 2026 14:38:55 +0100
Message-ID: <20261210134044.029026682@linuxfoundation.org>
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
[ sashal: Omitted the program-type check in libbpf_prepare_prog_load() because the tracing-multi code is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/lib/bpf/libbpf.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 262da96f2ca3b..3dc69c2113079 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -1360,6 +1360,7 @@ static int init_struct_ops_maps(struct bpf_object *obj, const char *sec_name,
 	__s32 type_id, datasec_id;
 	const struct btf *btf;
 	struct bpf_map *map;
+	bool optional;
 	__u32 i;
 
 	if (shndx == -1)
@@ -1374,6 +1375,14 @@ static int init_struct_ops_maps(struct bpf_object *obj, const char *sec_name,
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
@@ -1409,14 +1418,8 @@ static int init_struct_ops_maps(struct bpf_object *obj, const char *sec_name,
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



