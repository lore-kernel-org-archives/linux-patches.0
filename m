Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917707;
	b=FUGrY3sCLeOhIQQgmrXSLIH0W2W0W3x9V/wmzV5WbFrmrCRIrL9/ln7MKr5BQ6IJDsHC
	 YQM0LTp5rLHRPlS4seGtGFKm3qO1l9H6fj0TV4sYyUsRNU6ViAuIy+aE3RqaQZCAxSB3C
	 eEx4K6lokyQ3LQ3F2fhKEzXNlvqdPF9916dLaucVKvGiRQs9ttVCVuFyQkSlea1poB6hU
	 XnKRdcbX0nMPQ8ROpI6H5RO/Lgxr5osSS42FTA7dOTgBsKViSMJBfI9YEPzCy/cx/9/Fi
	 1NQjMSnXrNWObTHk6isdkoN1m3cDlHNWide7cmUNcaeG4WCaDxM8IOsQhog3XrXCfGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917707;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IEbhCdBcX/goRjJWooL0ciIkP50LEKuEhXwngtLhBoM=;
	b=clpVqhBXKfpUcZcFzLvd5LN9h0jP0LYMGAB0jni2PPjmCFHek+nQ7F/ajCBIfNMCXXWJ
	 PG1mpl/GM41r31vvC9lZDqfOMMV/miQSV2Jqc9YKeQaVVlbRQayhPjEOlvC0mbRrA8Efa
	 GiCo0iajh2DkDkCdXEfjJFascF+BGBYkYqeBFxHWBAtqXa+4oNt2ILWZ9QMkzkzXbn3Cq
	 O2aY4WksrMFg01hSoEp2xIkJcHRzXv71/9m39iGA1hcP04lKaMcF3kd0lkngo5FipYGe5
	 aFr5kWpYkrhwGzFCFoD/QRiz9JlWz8BzkLrFdEgQDuHzMmxlNZ0Y4stwzVL4/T4Kn0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yyk76uYP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A6D606A325;
	Thu, 10 Dec 2026 15:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yyk76uYP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E718C1F0092B;
	Thu, 10 Dec 2026 15:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917707;
	bh=IEbhCdBcX/goRjJWooL0ciIkP50LEKuEhXwngtLhBoM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yyk76uYPueB92afL+wfBmHJX2R7BaeIxGM7AFpEF6jSX5gWncf5cJ4GMYRAzltS4E
	 lt0yEjOkpmJWBhExzFyERghyuz9wGbnQ17IZbTnxa8/OduX2sl1Rtt8jU4Lnnq/gdN
	 h6R3IfF77JdNzgTqApoZp+vyXOtDWjzmbGhbJQ34=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 326/443] bpf: Check the attach type when a cgroup link gets another program
Date: Thu, 10 Dec 2026 14:38:49 +0100
Message-ID: <20261210134028.776496082@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

[ Upstream commit a5e757f6cb34e1be0700359a02567722bcbbf6e3 ]

BPF_LINK_UPDATE compares only the type of the program. A program that is
verified for one hook runs in another one. In setsockopt the result of
bpf_get_retval() is an errno, in getsockopt it is any int.

Check expected_attach_type, as the attach does.

Fixes: 0c991ebc8c69 ("bpf: Implement bpf_prog replacement for an active bpf_cgroup_link")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-18-alexei.starovoitov@gmail.com
[ sashal: Replaced link->link.attach_type with link->type, since struct bpf_link has no attach_type member here and the attach type lives in struct bpf_cgroup_link. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/cgroup.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
index 8247031f92141..5709cd50268fa 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -817,6 +817,24 @@ static bool cgroup_bpf_storages_compatible(struct bpf_prog *old_prog,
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
@@ -842,7 +860,8 @@ static int __cgroup_bpf_replace(struct cgroup *cgrp,
 
 	progs = &cgrp->bpf.progs[atype];
 
-	if (link->link.prog->type != new_prog->type)
+	if (link->link.prog->type != new_prog->type ||
+	    !prog_is_for_attach_type(new_prog, link->type))
 		return -EINVAL;
 
 	hlist_for_each_entry(pl, progs, node) {
-- 
2.53.0



