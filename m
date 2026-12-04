Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380454;
	b=FkE++kb9UeUW+q2BYhEnphBgGTk5hsR9Tw1Iv86InMiX1M6ff5/wGE1V0CCYjA7vNz/v
	 35OYvEZsqEkmzGntI/mho/SEuK2xm6RJYdTSvmB3wGeRaPR9lZesWw8lLc2KGo1hZEI05
	 UOP3DjHNN76c8HqNglBqJVVVS8/IF5a4JbKw8j1BzuCyIZcHxRu96hn2925ezDniSGbEB
	 WDSJlkObDI4OZqu+OaqE2xv6ckudEpqaIr4fZHE+2dLockGPWCKogMBaV8c0U10P+hBuc
	 uxlsAJmOOz6hSHbS3LNWiJLtpVLfHpJJhG4ITggvncbz0sgl7Ll3BdJk7+nXePH/TFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380454;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GM+sNO46cm2UKQVa4EqI2kFnm7TevIG8AjHLkaXJ5X4=;
	b=jpScmDYl33PSjNpXGxpKj4NAPhwOxFN4HgoQFxOlozeHK/92M0IebV+WI32uVvTmKc0O
	 IG2spR9eEjmbx/4O1Z0aYJ4bEttP06wMK4ec903i9poJJgegXVUv1snKMb421QMaoN3N7
	 JeioDKlqnhODGpCze+qmxPAZIt+aK4SIFct7DZTrGbyEkGAt47A8aQV7Z0ShpBVZVS1b5
	 v74haE7iKd8vshRdLrizGEilAeSqQ/XDn2D85fYEiUMwevwYbs0ZDPODhYkzdLuDCb8/o
	 PT7IR24j9Ou2ptcP/XbgFCRyOh4eWxKee6xXIvowDuUiopX08WXxhvfbRbQ9qp1NI6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iX6FIrYB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39161606A68D;
	Fri,  4 Dec 2026 10:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iX6FIrYB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A97DF1F00931;
	Fri,  4 Dec 2026 10:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380454;
	bh=GM+sNO46cm2UKQVa4EqI2kFnm7TevIG8AjHLkaXJ5X4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iX6FIrYBKXw7Nc4jvFAuI4OcnFYHqQDG9/vlp1RORvEH+GEdhVl/gWkEL0bo/rVMM
	 /znrC/iEqvME7sbtNM6IENDOJp6zFbrUGuaotIk79GhvEd+DwIYu+nTw1sD3Fwf/dS
	 CZsI3uqjzQWxiqoMpEm5WbAZs+Lmhd79y3q/EWAg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 281/742] bpf: Check the attach type when a cgroup link gets another program
Date: Fri,  4 Dec 2026 19:02:25 +0900
Message-ID: <20261204100642.512745141@linuxfoundation.org>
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
index 59326938a01ea..7455d0b7d559c 100644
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



