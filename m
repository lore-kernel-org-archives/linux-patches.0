Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442799;
	b=nYgtM2IecosZPdmlHPdRNPAc1uC2narRBG4O3JI8lL+GOW3pJO84kovUm2g7fs2txrbR
	 bFubh2NAmRsTu4J4pRC92UcwL48uml7HrvdEu1v8sju3MBYALwW6fJ3+tFb8IG1M/6nYL
	 FZUXKV4LEPUxzgL4wWem/yMHJXeejJCKeMIq2xZVDK+k3mf4efqz10ROk49zWumbz5//6
	 sK7QKJgSd0EwePScYPxBdSDrlNS+A3D6jvegwqyZjpvJwpI1STNE4/LirZKC9qZlhucIj
	 mT9sKXlnx6RnqnO4/wfKa19WpxLaDI7vBJoQ0uNAJhQQpeC4RBrR0to/mLbELCAtuqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442799;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lY8bkMD9DEp3cmZPR/GYuwf7XzQh8oLe8mcfnKPUIhY=;
	b=POHQu29XKsiKwZTa8N68KqrXpRpoOuS2ZV4hNoDwMMeHlhoV3f5xVsBwDEMaG3hcC+fL
	 Y77LFYteU2uv8twQ5dPlQpVH2zLcACC/6ZyraRF8Jh3SPmktsmeE+YZcFKwO25k+fn4Mm
	 LC3+5nmfQEyPJZU1ffRpq0c0hUirBM1/istGm73oytsu6eC509rpBb3Qy10wlVqFDTL/G
	 XBniVNAIHGF45EOivHTYmgEZj8qpo2BRjSKNzkYv1SkRKP5Ujsaqw6O9qZvcyAAG7izZC
	 3XKLOI8ihRkgXqcctmqNkDyTdbtkGjUU7DbmA9hDCBOkmEaRrWXKgULD/GDKu2/+K0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cBWBX5UK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B4F5606A31D;
	Wed, 16 Dec 2026 17:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cBWBX5UK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D1ED1F00936;
	Wed, 16 Dec 2026 17:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442798;
	bh=lY8bkMD9DEp3cmZPR/GYuwf7XzQh8oLe8mcfnKPUIhY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cBWBX5UKQ1i4SzsRBVXO3lW3s2OuaJ46cy2zZecN9bdF5g/ptnOZxo/Mu5tv0N4aQ
	 SqILXubaBCpPdblNSO00N2kjPIktspJAuPEfko1MOc73up7mGOXuCAbJIHuMXlYnbC
	 PVI6vRteQGZv2CA4YU6dy90fCOr03QJhPi2AtJX8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 166/631] bpf, sockmap: Write sg.start when recvmsg() faults
Date: Wed, 16 Dec 2026 15:45:42 +0100
Message-ID: <20261216145258.552772540@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

[ Upstream commit b889ea1f6dbeab953a3b1e752cc1d4fda2c46927 ]

__sk_msg_recvmsg() copies an sk_msg to the user buffer and starts at
sg.start. After a full copy of an element it calls put_page(), unless an
skb owns the page. It handles 0 copied bytes as a fault. It writes the new
sg.start after the loop, but not when copy_page_to_iter() faults.

  element    0: length 0, put_page()   1: fault here   2: not copied
  sg.start   ^ today                   ^ this patch

Each subsequent call copies 0 bytes from element 0 and returns -EFAULT. The
user cannot read the rest of the data. sk_msg_free() starts at sg.start
too. It calls put_page() for element 0 again and can free a page in use.

Write sg.start in the fault path too. The commit in the Fixes tag removed
this write. Do not write it for MSG_PEEK, which changes no element.

Fixes: c9c89dcd872e ("bpf, sockmap: Fix partial copy_page_to_iter so progress can still be made")
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261102072112.4160195-2-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skmsg.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index eb0dc9e7aa976..3b7cd9b4577fb 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -443,6 +443,9 @@ int __sk_msg_recvmsg(struct sock *sk, struct sk_psock *psock, struct msghdr *msg
 			if (copy)
 				copy = copy_page_to_iter(page, sge->offset, copy, iter);
 			if (!copy) {
+				/* The elements in front of i are used up */
+				if (!peek)
+					msg_rx->sg.start = i;
 				copied = copied ? copied : -EFAULT;
 				goto out;
 			}
-- 
2.53.0



