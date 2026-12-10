Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916443;
	b=XMoE0mFS0mlpfE5dFMJYwPHcB2Z0ilNG33i2JnA2fNx/sHe3TI7kqEWJAbxEO0D7uoAz
	 jz3R7zJjhApgRUqn3m+x1SUWIiyK4DmWiT7SRA+oL0cWiEZsc8GqcO45EC1ux9snZTV94
	 u/IPlAx3t9X+IRehED/DNb0LrG4jwacaU1JhHnqblObbrrRid5h7AdjQUVXBZJfJnI9rj
	 Sutc894up2LPmgbeZ7CECqDoZH0GAs/M7em2YrhgWuzdITZmZPd4W57x8zkjE/gwgpww3
	 GRrmby95sZDq/aJnP276v3mikeOJVbQgO5siyR6Hwyjl7nLjl4IYwmym4d5GOKYNavQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916443;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/Bq3//Z2VxldI4RPT0ygLKoh7qunWbmjMGz3cs+6PuM=;
	b=Y+qOuFwSGKQjxM7VDL9STTNvAXBvAExigv1hXIMvO6pIKdTjadESgRRZ3nnpgXr1es05
	 VImysnVrUbpDHnd5lK941aXFHbD5s3V+Z+/sKDPVH5eWLM5svZpk92ComjByLbnXN3FhH
	 mEW9Kw/1TIIRRfeRWlAqkStPtJdrKxxcyVj1TrYFMDdGj8Q1W3F6gah6tEZcsmbRAnChp
	 JCRHhPhTczKsPCJWx+MZVYG5AOQkZ3thj/PpMHdUItAsNqDpyndRUowXHRZr8dZf1rP/a
	 hsHInCQ/dkEO/ZLZSlO60kAedg5uGgsehjqZlR265ulSr/M6FiObDRMvzPqFVXA35ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PsGXS02e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 390C1606A31A;
	Thu, 10 Dec 2026 15:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PsGXS02e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 859F71F0092B;
	Thu, 10 Dec 2026 15:27:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916443;
	bh=/Bq3//Z2VxldI4RPT0ygLKoh7qunWbmjMGz3cs+6PuM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PsGXS02eh6sylET0A8GTuVQDhQ5HtlnJjBW06jfcB0XwheCj6dNs15JiyPvUzVjDI
	 tWSRGJIcDVrpIF6ya5E/mmROg27p2sykKxqpcywvsAEw+D09EtNv3OWxC50UERMHTm
	 Jth0MTRIjTCn3+pbL2MceLucca1P2RYw/WewfOmo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 377/502] bpf: Check the attach type when a cgroup link gets another program
Date: Thu, 10 Dec 2026 14:38:45 +0100
Message-ID: <20261210134033.160877325@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

[ Upstream commit a5e757f6cb34e1be0700359a02567722bcbbf6e3 ]

BPF_LINK_UPDATE compares only the type of the program. A program that is
verified for one hook runs in another one. In setsockopt the result of
bpf_get_retval() is an errno, in getsockopt it is any int.

Check expected_attach_type, as the attach does.

Fixes: 0c991ebc8c69 ("bpf: Implement bpf_prog replacement for an active bpf_cgroup_link")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-18-alexei.starovoitov@gmail.com
[ sashal: Placed the check directly in __cgroup_bpf_replace() using link->type instead of link->link.attach_type. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/cgroup.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
index 0e2e64ce2a630..84156a35a03d7 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -899,6 +899,23 @@ static int __cgroup_bpf_replace(struct cgroup *cgrp,
 	if (link->link.prog->type != new_prog->type)
 		return -EINVAL;
 
+	/* See bpf_prog_attach_check_attach_type() */
+	switch (new_prog->type) {
+	case BPF_PROG_TYPE_CGROUP_SKB:
+		if (!new_prog->enforce_expected_attach_type)
+			break;
+		fallthrough;
+	case BPF_PROG_TYPE_CGROUP_SOCK:
+	case BPF_PROG_TYPE_CGROUP_SOCK_ADDR:
+	case BPF_PROG_TYPE_CGROUP_SOCKOPT:
+	case BPF_PROG_TYPE_LSM:
+		if (new_prog->expected_attach_type != link->type)
+			return -EINVAL;
+		break;
+	default:
+		break;
+	}
+
 	hlist_for_each_entry(pl, progs, node) {
 		if (pl->link == link) {
 			found = true;
-- 
2.53.0



