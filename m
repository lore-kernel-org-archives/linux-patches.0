Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917763;
	b=ldR2/xv40Rd76lJC/dC9DxDqRaK+oAwQUtSeogtUQUCXw3dkVhlUAJdiVLtrahcEkm38
	 acPBm7vksBds1eXep5g00sLo/3/raRoYCP9oWZbUKjULuWDAPpssG5RYCrZIVny/vqGSl
	 Nkc5/1lCIrnbJ9AYiknUgmjQfixFgNognS3odscEB3bZmweiswpaCBv8mhI59rnE4e6r0
	 +mcKF+hvhCOC/27k4YzHDRBUGTLjygj17nvY+MjKWf9ow0XJnjkfczN/+Hwp4grqnUp8Y
	 QbM/VviWCWMbKIo7sqtwJwbnUbDZRX51IbyaDrHm5gKc4crcZ3qBtliO5FjFxRWWd0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917763;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8Rypdh826Rj/enArWtTdjrKEMAmztgdPj1qZJ5ToVdU=;
	b=OLx7Q9qHLYg8qRxVKk/vDyE5EgdGpDbEMEt/Imxs7s2DPippDlIxkL7YlTNkiaePq68e
	 62e9/efRgulAYG1sFrC7toOP/d3pFyP4Gjb/wujIWxcM7+1K7gMkiebdlXMw/+GiN9wEF
	 Bxq8UMl20x1dVOwKXjgalDDVOqullwoUF88WNUKfRJAPQwd+BIfUP0MoETlep1H4MZ4s5
	 Nh+D9IlnwxJGV0elNcvAeQ55qYjiCahW1GtGyI2+Tj9QAraqYMcrC/DZsoGXrKKcaxH11
	 5U2UvN55kbLOcasV0CJkmgEvivyUUEe/FB4NAodhT6UQSLlGGP0sORhAGCR8LzjrDow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qpecr59P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0677606A31A;
	Thu, 10 Dec 2026 15:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qpecr59P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 184DB1F0092B;
	Thu, 10 Dec 2026 15:49:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917763;
	bh=8Rypdh826Rj/enArWtTdjrKEMAmztgdPj1qZJ5ToVdU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qpecr59PdrZ5mRP7sg7jfhZGh7IeESyDh9txBtj6OHf3le6j4+kHBublpf6EGmTwX
	 CX5dG4L8jm+iNvLUtM5Ajf6LxVYh68bTKZ2erhXvJU0otwQI6raVA5SuA8OpbAeMy2
	 GtfiqXX8NsoN9Ka5baI0SVTNkv7pWBvORihzLGtM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 344/443] bpf: Require CAP_PERFMON for the dump of all storages of sockets
Date: Thu, 10 Dec 2026 14:39:07 +0100
Message-ID: <20261210134029.244215045@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Adjusted the patch context to preserve the existing kzalloc(struct_size(...), GFP_KERNEL) call in place of upstream’s kzalloc_flex(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/bpf_sk_storage.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
index a1215f5cc2798..0858069a3f3aa 100644
--- a/net/core/bpf_sk_storage.c
+++ b/net/core/bpf_sk_storage.c
@@ -514,6 +514,10 @@ bpf_sk_storage_diag_alloc(const struct nlattr *nla_stgs)
 		}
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



