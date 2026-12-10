Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913150;
	b=OMXMkC6VVkg0uTCqTN7Q8/fckiv0vbdvwAGSeEyVsF5OILXNXQqUtfR9On5tbgv4wMDz
	 fs4nRE00578RnAOv+5ws6rGxCgNsl/b/1Axd94wCSl+Hjt551MEhaRwdCf9tZ8UDBHSQL
	 LJcbuTC31YnNBZlIJvYh0I9Ekwi54y8gJF8Bw3v8ra4vIOOtlF7lXHwibKIDhJVwFyQ1A
	 jMJKCaLAkorRP53DM//Ji90OqD5TCxqyQVs0Hy/HfAUm9HxY2uJyDEPviMDt/OZnSRlfU
	 faDFT4I3/S+9rs+Ov0ZQffTD+5lqP0BcL/Sk0ClD07WQdI+zsPq+ryTHQ1ObW6vxFGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913150;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ISgzpcYgkpiowoS0lHfMKxAeOzeXBNY1ir+yEHBkaSY=;
	b=jRhQXAdINPDRdEoJDzEJ8p684PQUQMTs+ghXCPMWngkb8x6513piYyftQmTaTc1ZZhTz
	 ia+lgkkUxSFP7WAGZfPDMcWv//NOEf4hExqsgpyiZvB+fxSPWp6fKjJrTqZ1PEfmO9B1m
	 RGknhuduzbWlH2zKmHryNFPkG1DECFk2llXaW7NtQpfb9w+AthT73bnSkuSq+JioweKc/
	 6lldtwkAvAkH4FDv42Kb8mDHemXLec/ESay1c7X+k3Clw7+P0zHaAU72O+83P54V7OG/2
	 JYUqgbzsUiIDYEbljSVYkoG5GSD2iYD58++k50oL7ymxQJLrfYUS7lJI3pZEQNgwYGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TMGnaAvk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0AC606A31D;
	Thu, 10 Dec 2026 14:32:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TMGnaAvk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 486BB1F00936;
	Thu, 10 Dec 2026 14:32:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913149;
	bh=ISgzpcYgkpiowoS0lHfMKxAeOzeXBNY1ir+yEHBkaSY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TMGnaAvkz8V1m3FwEv3JV5rxHq9z6FWUnwu1R8lZBKqSlWj0sobxwHHGVBRcwd7Oy
	 NsZ2U0LY0tuMSMhfyb1M8NG9iLo1MdzCQxwsCb22pzb3yn0MGtoGSXK/xcwzrWNRdd
	 s6vNw14NcR+0+6k8yIr4cDw/KBpgnlKHGlT4Xy8o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 411/588] bpf: Require CAP_PERFMON for the dump of all storages of sockets
Date: Thu, 10 Dec 2026 14:38:03 +0100
Message-ID: <20261210134042.422228275@linuxfoundation.org>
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

[ Upstream commit f9e4fda5eb350f4a310eb266cad83d55c14b3e1c ]

inet_diag dumps values of all sk_storage maps when the request names no
map. It takes CAP_BPF and no fd. These are data of other programs, and
tracing programs keep addresses and memory of the kernel there.

Ask for CAP_PERFMON. "ss --bpf-maps" needs it then. A request with fds of
maps works as before.

Fixes: 2c78ee898d8f ("bpf: Implement CAP_BPF")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-34-alexei.starovoitov@gmail.com
[ sashal: Adjusted context because this tree allocates with kzalloc(struct_size(...), GFP_KERNEL) instead of kzalloc_flex(), so the CAP_PERFMON check was inserted before that call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/bpf_sk_storage.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
index 2696699608299..1cd35e973d27f 100644
--- a/net/core/bpf_sk_storage.c
+++ b/net/core/bpf_sk_storage.c
@@ -496,6 +496,10 @@ bpf_sk_storage_diag_alloc(const struct nlattr *nla_stgs)
 		nr_maps++;
 	}
 
+	/* It's a dump of all maps, see bpf_sk_storage_diag_put() */
+	if (!nr_maps && !perfmon_capable())
+		return ERR_PTR(-EPERM);
+
 	diag = kzalloc(struct_size(diag, maps, nr_maps), GFP_KERNEL);
 	if (!diag)
 		return ERR_PTR(-ENOMEM);
-- 
2.53.0



