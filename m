Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380442;
	b=1NxSIhTQf2Czl1QYxQiTN79F0wfVcM+sI0+doPPj8JNIe9QTjxZ8WSE8EZq9AKWoDT25
	 Tz67vKJ6ytjklZCcKnwAbHZzm0Jx28GVjO9SDOC1ENCxOkpZKKyjB22xx3rsggFa6ssC+
	 auX8i4IkDi8rTrO9MCY12dk8JKoKaDgooLN4kskHWAoHqrTFrbi7zwibvMEygEBMzyD7x
	 XeIQlNzzIarjzX3oh+3To6AiYUb+Mzb6jnuubikQpvRcishkvaT98Bhao3sIw4TV8PYZF
	 3UN/SVj//XVLoMFKGpTIfZF5bpUHcABH3isbrqSR1WUmZMAdrkSEPaJ0FZ1F3FaXHEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380442;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WW0RLtv1aFc51BtDNAPNOz9OQawWQgLk6xUJlDkR9Fk=;
	b=hFjLzXuD2tM8qMh59RBgWXCQ30pxe9IiB17tI1RubG82FCdzG8zk0LuxspvJy/LXrsj8
	 4VrtfpIN/CaC6KBqSvFFYs3HMBqmEYB8GdxmP98PKqlAyLMCklc1TqHwiJ4Bv/vDeEYQG
	 qRNZWgGxX43eNbU31jZJiGUR2HdrtCZGWlKjThABQXefa/QwySKvVKpkT7VdZCv2hslMQ
	 PFiCWkNmkhpHv7XDMsKmpgAZcN6pqxtSfOPgfv65sDmoaLnSWOy1prtaSA66XJSooBpKn
	 4VoizPcogi5iS1YorhFPxPMioVWRm64FqS9YJfdQRQ0LxiPTozwgOwT/LlhKBdot7mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ixrqt9Nh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD4D606A684;
	Fri,  4 Dec 2026 10:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ixrqt9Nh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6858B1F00897;
	Fri,  4 Dec 2026 10:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380442;
	bh=WW0RLtv1aFc51BtDNAPNOz9OQawWQgLk6xUJlDkR9Fk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ixrqt9Nh4+UkYCpSOVUiR3KdBXHO2shXKqBg5u8ya+bBVCXhVSPPtjnhjt9lvUJnf
	 XsLbWNA9gj6GqMD6w26o3dhxx2EjWHClwJQ9cYQzfO/czR3HqvM5tNp/6YGf/Zzboq
	 SlOurowxXm9adlNyUepGv2LQlLUDeJglZFayzMRY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 276/742] bpf: Do not trust the neighbour of tp_btf/neigh_create
Date: Fri,  4 Dec 2026 19:02:20 +0900
Message-ID: <20261204100642.380601383@linuxfoundation.org>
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

[ Upstream commit 2c517088d2ef5f9b17fcb2e44a296e36c5a91843 ]

___neigh_create() calls the tracepoint before it tests the result of
neigh_alloc(). It is NULL when the table is full. The verifier takes it
for a trusted pointer, and a load through it oopses:

  BUG: kernel NULL pointer dereference, address: 000000000000013c
  RIP: 0010:bpf_prog_56e3384dcafb1b5b_on_create+0x61/0xc4

Mark it untrusted, loads through it are probed then. PTR_MAYBE_NULL
would refuse programs like bpftune, which pass &n->parms to
bpf_probe_read_kernel() without a check. The pointer cannot be passed
as memory or as a trusted argument any more.

Fixes: 838a10bd2ebf ("bpf: Augment raw_tp arguments with PTR_MAYBE_NULL")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-12-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/btf.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index e25e07825db8e..4830d9e4ebf5b 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -6911,6 +6911,7 @@ static const struct bpf_raw_tp_null_args raw_tp_null_args[] = {
 	/* iptfs */
 	{ "iptfs_ingress_postq_event", 0x1000 },
 	/* neigh */
+	{ "neigh_create", 0x4000 },
 	{ "neigh_update", 0x10 },
 	/* snd_firewire_lib */
 	{ "amdtp_packet", 0x100 },
@@ -7119,6 +7120,9 @@ bool btf_ctx_access(int off, int size, enum bpf_access_type type,
 			/* Is the current arg IS_ERR? */
 			if (raw_tp_null_args[i].mask & (0x2ULL << (arg * 4)))
 				ptr_err_raw_tp = true;
+			/* It can be NULL, and programs that do not check it have to load */
+			if (raw_tp_null_args[i].mask & (0x4ULL << (arg * 4)))
+				info->reg_type = PTR_TO_BTF_ID | PTR_UNTRUSTED;
 			break;
 		}
 		/* If we don't know NULL-ness specification and the tracepoint
-- 
2.53.0



