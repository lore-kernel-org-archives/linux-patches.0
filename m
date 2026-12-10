Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913286;
	b=VJ0C962nWtr3y6Uu0JxyLhYxksAOE4SJToZHx1/cnEnqTqy4gRHwSFiOWUNIngWokGa4
	 0nEyquEUSX2nikgcR5G0zdZDJkK2Uuz82oQc/OHDTXTVgvJYLCMH98bDCr7REIgq5tduH
	 QUMSAiqc1pDvTPAKAE8IQmrAu3ydF1k9Aovt4wbISnKhGiMUSf5l1CEfrQKfllbrb+AfH
	 GzNohYcahtIG69o8DX6zwdweONWoXmstaTvqqV9q0mG7A302RHGo7HkX50S6+YUOyk0Jo
	 I9XxQsoP2Wwn9yYU1DoEkCvHHGhsjQr50+kW2i1qScF1i/zqhnAVgwBM2RlXvKBUFXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913286;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1LmxvkvRdvc+nWuy0GZ7GQ9B5cl+RvVGKIvr43e2KXo=;
	b=HSsvZ7wqi/S15YpGRkjayfVjkcpCij+dC3axtlYvYr4T1mF6ad0QUzigpZImqETIV7B9
	 v/adWQ5iauRVxtxM3PpXd3WUd2oMq1wRTVn4XQMqiTXIIeJ6cEa+QFjhB2omGiNFFnq6P
	 nv9NYtE9UaHd/S500jdeUwbtk28T+LWmdZ4n7VdEgggrukueWHuBVsgoItvrczFeVRsjK
	 SrHpcuqVCCkieZ9eOahQP39I1AaNLOeiohy6ZUC84ZrOx7chzJlXiD0vX/JIw6BJkai0y
	 vLnTBlC4qDUF+r3RI6rAAPA8TRw8h8EzHPjmiX+WArMUoy43cA+l1e0rXF2OODlz5nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="DOAnm1R/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE3C1606A690;
	Thu, 10 Dec 2026 14:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DOAnm1R/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05DD31F00A04;
	Thu, 10 Dec 2026 14:34:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913285;
	bh=1LmxvkvRdvc+nWuy0GZ7GQ9B5cl+RvVGKIvr43e2KXo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DOAnm1R/EuZV9Fu04B/9ByJ3F6SUDYgF2+KNhLp1B0Zk5q29odJZP0BP7vat33Ghk
	 l5ElezLqhRMYwMwZYL1lazi7rWAqgS9vr3fhZ5OfeL1bH3AxLKnw8SNLS4jnlXa+CP
	 dplzya19xaygm3Xth1DM73CmX6mpZJDqJeTxOm88=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 443/588] bpf: Check that a program and a struct_ops map are for the same struct
Date: Thu, 10 Dec 2026 14:38:35 +0100
Message-ID: <20261210134043.191731828@linuxfoundation.org>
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
[ sashal: Omitted the hunks that depend on BPF_PROG_ASSOC_STRUCT_OPS because the feature is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/bpf_struct_ops.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/bpf_struct_ops.c b/kernel/bpf/bpf_struct_ops.c
index 472c93b3ff1b6..442c6ce5a31f6 100644
--- a/kernel/bpf/bpf_struct_ops.c
+++ b/kernel/bpf/bpf_struct_ops.c
@@ -806,6 +806,7 @@ static long bpf_struct_ops_map_update_elem(struct bpf_map *map, void *key,
 		}
 
 		if (prog->type != BPF_PROG_TYPE_STRUCT_OPS ||
+		    prog->aux->attach_btf != st_map->btf ||
 		    prog->aux->attach_btf_id != st_ops_desc->type_id ||
 		    prog->expected_attach_type != i) {
 			bpf_prog_put(prog);
-- 
2.53.0



