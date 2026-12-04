Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387257;
	b=So5wga/QPHhd7K7MYOs7xDXs79khJkBiHhrnGsp6OGNfcnEPzOuUJBmGNnu/gGvIxPQy
	 N61HU8QwEs/T2FI/PsCz6SU4RaLjIepGbPNegCdnlqw5JXQMr0RtlNXaFHoRCDhoVRXxF
	 qUVDYgfNDwzhq8yO7kUA7wYxJeZqDZFkcemVRgOtCXuxB3fO1QisVfdcAZz5mZN5gEL/B
	 ATln59iQtM7LWtWMSQO8RyOw61A6NPArgOgZ69KoLbPETeEsOOSiwTr74nshOD4lISJ7t
	 B6lzZBs69qcp+zf77s/0aFGXZ4o3eo0ZPsEmAcyDbq/+qTydOYu5XImeYQhNMLnseHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387257;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FQrF126kg4ADBnd3QX0X2UQVnW+qQVPginM8fjdPwDk=;
	b=YwMWNDDz6hJpahKy4VpfkkGMF2jYT+5kDjTdnhUqGXozvVhh2oFfG+4GGgBokOB6ujvJ
	 UW8eas/kKcb4aXiDpvrSv/XgcLfq+Rkmt0h/hqjhTRbAUFbwz1WsTHJFjyBGkelCID8co
	 DUPCXaM/sIq/4Fi+phyWdgYjjYMlGK7nrIxU8lv8d8XSwzmPb+UhlaLIo974WbcxgYxGA
	 J5kzZsuoJfA0mSfUigvYk2k4qAEaKNvZc9lhUtiIlm0W/UhMtDdkS/SwK3yqWZUZh4ON0
	 jYXGNSdWM2G9f47/AmKZcRZTKI53/U3DksX0/vku5c3Fuc8r5u/JSpPN48vkslPgsDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wJBh3krF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9706E606A32C;
	Fri,  4 Dec 2026 12:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wJBh3krF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 104421F000C2;
	Fri,  4 Dec 2026 12:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387257;
	bh=FQrF126kg4ADBnd3QX0X2UQVnW+qQVPginM8fjdPwDk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wJBh3krFpQgh5MnVdzrx/vyb6T9zEBM11+4/7orkKHUIyGhQ6xkRQ6dPZXGbGvXne
	 dlqQ/sl4+9KEaxsrUTu+O9dZ/ZhRBIHuWr9YViM7MzQfbQ5phLykwdOqySaUKqM6YX
	 nNvsl/ZciFd1wy4Lw15xq3MRUTIhpgZJU1Bjvsuo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0169/1059] SUNRPC: preserve timeout policy when cloning clients
Date: Fri,  4 Dec 2026 18:55:00 +0900
Message-ID: <20261204100648.620494698@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Avi Weiss <thnkslprpt@gmail.com>

[ Upstream commit 5b0ac1f82201c2ab2d9c31ed568cc782bac6a399 ]

rpc_clone_client() and rpc_clone_client_set_auth() leave the
timeout argument unset, causing rpc_new_client() to use the
transport defaults instead of the parent's configured
timeout. This also affects pNFS data-server clients and
changes their request timeout and initial RTT calculations.

Use the parent's cl_timeout when no timeout is specified.
Preserve explicitly supplied timeout overrides.

Fixes: 1b63a75180c6 ("SUNRPC: Refactor rpc_clone_client()")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Signed-off-by: Anna Schumaker <anna.schumaker@hammerspace.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/sunrpc/clnt.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/sunrpc/clnt.c b/net/sunrpc/clnt.c
index 212e1a4705964..dac52a46c82e8 100644
--- a/net/sunrpc/clnt.c
+++ b/net/sunrpc/clnt.c
@@ -648,6 +648,8 @@ static struct rpc_clnt *__rpc_clone_client(struct rpc_create_args *args,
 	}
 	args->servername = xprt->servername;
 	args->nodename = clnt->cl_nodename;
+	if (!args->timeout)
+		args->timeout = clnt->cl_timeout;
 
 	new = rpc_new_client(args, xps, xprt, clnt);
 	if (IS_ERR(new))
-- 
2.53.0



