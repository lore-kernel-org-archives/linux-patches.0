Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914956;
	b=bovkI1OQlJvkn5FCBkEliHXwiLL724xYcm/9Jzg+Im0NkTXBiCou6+Wp7a9u5lQsOgva
	 F3j8PVXKbGbjHgbhoTcmQA8WArzaOtlsNcuiXUiIyHO2b/kYBtznl+OKG1gL9j6D4qFG/
	 ppelzIBnmPxrwWeLinu4cmO/q8Z4rvpskJdMF5Cs4erq5w2P/OfqTxbXodJ1fS4kgJG2Y
	 wfsWnNkE4RD4urQ24Mlah7PPjjWY21dAkwsS6kTdf1HZ33t5OQYGLAPlt5YgehyLH71Jf
	 SCyOXTCra5D+Ce6032eX/CU/+el95zpGU/brersBXaJxRerr9jgEJWnDjFZBMmpM0mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914956;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fw7L3MW+NvSqFSu8ZEqzdhKTDRgSmPoXQjhCTEWVj+k=;
	b=NuLA9MXLSANOGDXhfkRorduufVVPEyqrzEZS3bv7qN0BX++PqHCcxFAGPCYxCNKBY767
	 pQ9l04evn7JEs992THSOHFEJ2pkTvPvPZUMTpm5kKtkhnAVUCdFUYv4sJVqGZVmlXg6iv
	 yGsFaG2dg8b0QEZJYsTya6b7p1Dr27qawFOy8BFs/ZUzxfp42uF0/NtMKujf4XbZipwQt
	 Q6tXjIMxjm5vmEJxhw5BwGULRNHBN21GNtpI4TDKpcP0L5aM7f7ZKWHyrukwLFaPNmk0X
	 Miyl+pmj4XSZT4YWJg71dA4LD7uQ/z2YXf+JFp502P+x19Gzm9kifp8QVgAhWUGXNhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lv343NNI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE49606A327;
	Thu, 10 Dec 2026 15:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lv343NNI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CA881F00A12;
	Thu, 10 Dec 2026 15:02:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914956;
	bh=Fw7L3MW+NvSqFSu8ZEqzdhKTDRgSmPoXQjhCTEWVj+k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lv343NNIjCFwjJuvtfetHsc7mL2AiumdRdZMByrcxBJUgme7T5TLl5DMRaj+9v7di
	 Eoi6NGezOF8c/xZ0z7Xvm+W+Wd3bbrM3vDFIoDOmzzsYXS+JooWGDgoWALQzbB0eQo
	 qfA0o9LodvagMjAOB8piv3cNgG3kI0PQ5rqrJJHY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 452/592] bpf: Check the attach type when a cgroup link gets another program
Date: Thu, 10 Dec 2026 14:38:43 +0100
Message-ID: <20261210134043.723119834@linuxfoundation.org>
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

[ Upstream commit a5e757f6cb34e1be0700359a02567722bcbbf6e3 ]

BPF_LINK_UPDATE compares only the type of the program. A program that is
verified for one hook runs in another one. In setsockopt the result of
bpf_get_retval() is an errno, in getsockopt it is any int.

Check expected_attach_type, as the attach does.

Fixes: 0c991ebc8c69 ("bpf: Implement bpf_prog replacement for an active bpf_cgroup_link")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-18-alexei.starovoitov@gmail.com
[ sashal: Used link->type for the comparison because link->link.attach_type is unavailable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/cgroup.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
index 4439957fe8827..d445507f6682f 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -1015,6 +1015,23 @@ static int __cgroup_bpf_replace(struct cgroup *cgrp,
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



