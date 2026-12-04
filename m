Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380450;
	b=MD8kNEQpszlkzE4cHSUk05kEg9/weAnfO+HR2d5rtrXftDTwZwe/W6HDlm9JMvIQeZJ1
	 xex4MajcosVSnUa/TkdFNk8ffxIADXVx0GseP+Km9TfD2jew7YBKFKqdlcKk8/RwB+AC2
	 71KS/cazvPAPKr8km6v05jTCxV94uwsrF/3cDzHf+Dr4QMw8yQp1SVfbxNJHNd5JlHqVC
	 tYkD8hcfklYbLBiA6n3h9ZPtzK3IftiKKt+HkyRkZ/gSp5Elj/VcEQAEgj1YwKwBu5kTZ
	 QuX0MI80nS575fJ4oZzzZ+10NUwu4cxLtUGqQExca2bUP/LgNqjWquCPWGFtTXTStNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380450;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uWtc72uBsKpvx956i0SKyfFUwKPrwwVOm9AMq8P5Q4I=;
	b=KMulr+HLq+bFvX9GZJm+rzBM2uCQAwnXe50OOlMdWwTdGOuwoL8i5IWl04xdn7qpgOMB
	 DKz8QjAZaEh51vbKIHbxVosUcbTvQk8BaIs3n5SHOwqHHI+bcUDvY6l6nEStW5s/b3Ewl
	 VsPlLFxeiat99T0DiwtYDRMPJvjYuBTcOjGu/15arJz6P5VDau0d+Uem1a+LrrPwDzQ7y
	 Z2IpnfzvOna1MOh1BgJm0vjwnyMqFXFVd1E1yGHhwMKoop4TffezNTmwys3HU1WljuXyT
	 ETZIt8yLsIm9YEG3JeXfaiJnifUJGkwWr4CG4mzo6F/BNJ59h4aRH7JXDM0YY/QX4WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dlXvlxbt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99D9606A33C;
	Fri,  4 Dec 2026 10:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dlXvlxbt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3510F1F00939;
	Fri,  4 Dec 2026 10:34:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380449;
	bh=uWtc72uBsKpvx956i0SKyfFUwKPrwwVOm9AMq8P5Q4I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dlXvlxbtWi4TssLiM/SuZFcMbw5LnmU7CUW1mv0dsEojpSlHnKx/GbzaVojGIcpLe
	 L4G1+0tp5a8b1fWtIJNRGgRMie4lXhruw/+tVaMSCpgU1fmxhwol40LLGGUm6OarMr
	 33sO/azahydBUrlGocIm/mBKMg/Bq0uHt0IRCWj4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 279/742] bpf: Do not fill jited line info for a hidden subprog
Date: Fri,  4 Dec 2026 19:02:23 +0900
Message-ID: <20261204100642.461849214@linuxfoundation.org>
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

[ Upstream commit 2f2b119ea30dfba27563c1c939eb42b5298a391a ]

func_idx of the default exception callback is func_cnt, and the test
for hidden subprogs is off by one. The address of the callback goes to
jited_linfo[0]. libbpf and bpftool refuse the jited line info of the
prog.

Fixes: 335d1c5b5452 ("bpf: Implement support for adding hidden subprogs")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-16-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 6feb5d49e390c..e5c1bc0100036 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -236,7 +236,8 @@ void bpf_prog_fill_jited_linfo(struct bpf_prog *prog,
 	const struct bpf_line_info *linfo;
 	void **jited_linfo;
 
-	if (!prog->aux->jited_linfo || prog->aux->func_idx > prog->aux->func_cnt)
+	if (!prog->aux->jited_linfo ||
+	    (prog->aux->func_idx && prog->aux->func_idx >= prog->aux->func_cnt))
 		/* Userspace did not provide linfo */
 		return;
 
-- 
2.53.0



