Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379453;
	b=rNbr9pbFVvPptzJGNDPsrGtHjLbYkzNRwDfpl8mhp38ZvOXNpSyQq/fhqFDurEr1s8cM
	 pFzwz+3n6+C+J4EtIcQRjnQm/hlcqKREkZY1FnlLDhMH42mGSVR5xdTzIz5f2qaHrmM3D
	 2+R520yP33O4vs5SaF1GiDikNOHfrPlDRuG+MHmGaSPaTleFRkO3GtIRgUGhvtgjNZTBl
	 7piYNmfmQhkxIfYzkWWm07cjBmKBRWxGO6FHrwRUh2rHB0LLb7wuiNVjvmHKXXcYxvzQm
	 ST1tmeQle6qk3VFzjdhW8pqmr//4wigUDT6E12i2jgdOCP100ywieNXvMXZFyeezTCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379453;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6k8LnUXcJaubQs8dgULlGdMLWyBSyks5dhORQnm9fXU=;
	b=FW9VUdQmLDTkYmb814KUuZEmvF7wlIuacvy6qm9n/wrhN1BjCGS/b/3GAOfSJTAPrQEb
	 5Kmne/hKvqWb0RLwXNNsgDZkyMFq1uAPWb4bJIh0DCeqhd/dR7pluWLIOy0am7853z7L9
	 aDA5rhdzmRjqsvZIhvb/EBWrSbcbwiokyYzkedM9mBKVBVXij0UGRnUzVs+v3WCyAcdZz
	 rKn5bpFXenS08Z9tLHIiB/yjJdo4rketQn1SMkGqC9VX36NRNROeaKfHwHjobvqN1CoIn
	 Ckdx/6Bhlm3dnAwjvL7kKXT6Zlyr3N3inZH7jhBKxWplXWqXyRziQPfCGR7CRYyc+IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oAQHWxzt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F82606A322;
	Fri,  4 Dec 2026 10:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oAQHWxzt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56FA61F000CE;
	Fri,  4 Dec 2026 10:17:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379452;
	bh=6k8LnUXcJaubQs8dgULlGdMLWyBSyks5dhORQnm9fXU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oAQHWxztuSVrMHCKRcv9FURsZUggBmuhWB5zDZs5D9b4gwzVU9lFcdlKV4/kuWZHt
	 D2fM/3DScq5F2+0EjBLTU6p38FLSnoJzWtBzHOZT0Bpnss9nCwSWyoaJM4kCU+P3zo
	 5qCHaOXvQQ9PGo4KfJyWCBG4agOoXPDmH6NCgkHw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 034/555] tracing/probes: Fix missing BTF kind checks in char pointer/array helpers
Date: Fri,  4 Dec 2026 19:01:17 +0900
Message-ID: <20261204100606.679947677@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

[ Upstream commit c1e2c63e65421068566db3dde44dfd4fe7adb46d ]

In struct btf_type, the type ID and byte size share a union, and only
BTF_KIND_INT types are followed by a 32-bit integer encoding word.
Because btf_type_is_char_ptr() and btf_type_is_char_array() do not
verify that the outer type is BTF_KIND_PTR or that the resolved element
type is a non-NULL BTF_KIND_INT before inspecting it, non-pointer BTF
types can have their byte size misinterpreted as a BTF type ID, and
arrays of non-integer types read out-of-bounds or misinterpret trailing
BTF metadata as BTF_INT_* encoding bits.

Validate the BTF type kinds and NULL pointers before reading inner type
metadata in both helpers.

Link: https://lore.kernel.org/all/179455851632.403392.258264246782960594.stgit@devnote2/

Fixes: 27973e5c64b9 ("tracing/probes: Add string type check with BTF")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
[ sashal: Kept this branch's existing &tid argument to btf_type_skip_modifiers() where upstream passes NULL, resolving the context conflict in both helpers. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_probe.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/trace/trace_probe.c b/kernel/trace/trace_probe.c
index deb47ca572bd7..786552250ac13 100644
--- a/kernel/trace/trace_probe.c
+++ b/kernel/trace/trace_probe.c
@@ -326,6 +326,9 @@ static bool btf_type_is_char_ptr(struct btf *btf, const struct btf_type *type)
 	u32 intdata;
 	s32 tid;
 
+	if (BTF_INFO_KIND(type->info) != BTF_KIND_PTR)
+		return false;
+
 	real_type = btf_type_skip_modifiers(btf, type->type, &tid);
 	if (!real_type)
 		return false;
@@ -351,6 +354,11 @@ static bool btf_type_is_char_array(struct btf *btf, const struct btf_type *type)
 	array = (const struct btf_array *)(type + 1);
 
 	real_type = btf_type_skip_modifiers(btf, array->type, &tid);
+	if (!real_type)
+		return false;
+
+	if (BTF_INFO_KIND(real_type->info) != BTF_KIND_INT)
+		return false;
 
 	intdata = btf_type_int(real_type);
 	return !(BTF_INT_ENCODING(intdata) & BTF_INT_SIGNED)
-- 
2.53.0



