Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382100;
	b=YaYDWMKy1D3iEFwEccDufYajLZ42L4xmfgpQfr8UGazWd6zvBbO1D5egO5yHc6FGo7aU
	 maCphA+Eqb08Oh+8BWfLraWxYdPxvgjv5+4QNjf50YXrs+fR8RL79jRgeZjbYNrN4K4yd
	 ge6gbXvG8D38N8aFhfYb/K3REWRHS3OehZb2+f/yneXdyFnlY+JG8P4Tpzb7tHOJCS+zP
	 dPgycr+ww3lRZ6XVw1hrlSPcXk5w8x6NT79OsrPUMycMlwH1rLru8ovN9pevh5cStq5gh
	 oCG1a7nxJYjwTBGsT4I1siaU/oEi1LNThaTLvvh6c8aC6A+QNZZPVvSOtRIm6eLPYfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382100;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nUYudu8UYLIRKl1OlTZmNNmsU982xzYfVoqAwMeD9oA=;
	b=FBaoJXNp7uQxpVg9QSQJvgVtazkUA18dR9jPnn5qsptpJfvfxX45N+VILIporUBwAhwF
	 vuDenwMR+RBHHE3/t/uKMl/BhN1oyIsQYyWvlEdSjydGnPvzdSX9F/5XD316wuqFZ60ED
	 TeMpfr73LVZ9/XcjQImwu8MXxQb//usGvyFtVJon7oFqI/PrmGFJ/u+4LUimXxWJtQikx
	 qpNeUnjsT3YOe4sWDtzAw5eLyXEyLTzXiT8jabvc/siWUTgKMImwDyAuRvfavRnSDSkrV
	 cAD3U6PRw7LNC/fQxgPaL99fuI4PGu+ldp9O1+zOKnKq3BToMUz2NGxD4YgNqi+jQCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XdOkWdeE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6E0606A32C;
	Fri,  4 Dec 2026 11:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XdOkWdeE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 698241F00897;
	Fri,  4 Dec 2026 11:01:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382099;
	bh=nUYudu8UYLIRKl1OlTZmNNmsU982xzYfVoqAwMeD9oA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XdOkWdeED99CJMdaJ6TOojZCKigTRFywb8gHPVvUqPZ8UATERtitXZzwlGUd+u2iW
	 wFh0u83atYkGrYq+Y2otvD1y3yr+iwcxxRqE3M2q4ZviW1/mZvGWMn0Y5WDVVJ+Gn6
	 TMZWXQSdYb92Zr6hYA0ZJz6dyS9JIU5rD1dLjrQo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 307/703] bpf: Check the attach type when a cgroup link gets another program
Date: Fri,  4 Dec 2026 19:03:26 +0900
Message-ID: <20261204100635.940090762@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

[ Upstream commit a5e757f6cb34e1be0700359a02567722bcbbf6e3 ]

BPF_LINK_UPDATE compares only the type of the program. A program that is
verified for one hook runs in another one. In setsockopt the result of
bpf_get_retval() is an errno, in getsockopt it is any int.

Check expected_attach_type, as the attach does.

Fixes: 0c991ebc8c69 ("bpf: Implement bpf_prog replacement for an active bpf_cgroup_link")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-18-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/cgroup.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
index 14521bd99c7a8..ab14b8bd17588 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -1040,6 +1040,24 @@ static bool cgroup_bpf_storages_compatible(struct bpf_prog *old_prog,
 	return true;
 }
 
+/* See bpf_prog_attach_check_attach_type() */
+static bool prog_is_for_attach_type(const struct bpf_prog *prog, enum bpf_attach_type type)
+{
+	switch (prog->type) {
+	case BPF_PROG_TYPE_CGROUP_SKB:
+		if (!prog->enforce_expected_attach_type)
+			return true;
+		fallthrough;
+	case BPF_PROG_TYPE_CGROUP_SOCK:
+	case BPF_PROG_TYPE_CGROUP_SOCK_ADDR:
+	case BPF_PROG_TYPE_CGROUP_SOCKOPT:
+	case BPF_PROG_TYPE_LSM:
+		return prog->expected_attach_type == type;
+	default:
+		return true;
+	}
+}
+
 /**
  * __cgroup_bpf_replace() - Replace link's program and propagate the change
  *                          to descendants
@@ -1066,7 +1084,8 @@ static int __cgroup_bpf_replace(struct cgroup *cgrp,
 
 	progs = &cgrp->bpf.progs[atype];
 
-	if (link->link.prog->type != new_prog->type)
+	if (link->link.prog->type != new_prog->type ||
+	    !prog_is_for_attach_type(new_prog, link->link.attach_type))
 		return -EINVAL;
 
 	hlist_for_each_entry(pl, progs, node) {
-- 
2.53.0



