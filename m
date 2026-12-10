Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910907;
	b=48Fb5ane5tPOUrzUC2UWrquzjF2JLfYSvl/lzt5pcg4/ecSc8lcDLRqz0hJdP/jPVokm
	 OvJIo7oXcRLgvFikeXeRwOsyu7WwvU1WojyaZ9EBzWeiqw4OD5Te/dTtrneI5GG7CAKN2
	 0eV7U4wY+nMtUftPLWoN7gj+ls907hbQ4+d3f1SmJy5EjDZhdZ6NDn5NlEd9Be7uGDe9e
	 ouAL1tQ/UieubbFHz5rbyzkTv/v0ecs2SB2p5JnXmVEfK53kyhc2TwFHC1DRJbnAXaMUP
	 KZteP9B9NIRcHzRbunkkfypg0rnnWFY5xh4f25mUcmG0+fkzM5X0Li5PevByyVmK0fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910907;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KaymYmn/Nu7a/nYEIlPR0DcXPzUdE4eAzezPyGY4YMs=;
	b=EsRyAPWwA3KY9eXDhwYDUCQYSnGqXy/CgLtVbHBNGqQaNOIMcQJL1UNuYMdG15JWCGTp
	 bxQatKQ/Mtf5WOYDGeKBjasimMkmrJmiciYjak2loPgWjJVbrHh93oO+hb7J2YsDGZV4F
	 ejjY3PfHnPE0IgViU7Rupkms7QQVsuXJgysohPX8XzjNFHw+tUkWIOYJ4fVzFhuTXKqiL
	 qpyR8yM9JXgMUyu7lFoFjr4t7Sb0dTCNSxXlC8U5itCZqD38Jh6RYWegRck88CoKVHlIB
	 CuT8Un0unKIciJqERHw1cXT9XUeLxfiRf8al54rzN2AZ57rpv+74ZwL06QDhoBpb5SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KXVgWKFo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5744C606A31A;
	Thu, 10 Dec 2026 13:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KXVgWKFo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5D791F00936;
	Thu, 10 Dec 2026 13:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910907;
	bh=KaymYmn/Nu7a/nYEIlPR0DcXPzUdE4eAzezPyGY4YMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KXVgWKFoegcdRw/LZUHhU2+kKO2BFmQUo4X+HLclzTnRVkb5BVDx9JZ2WWAAp59Q5
	 q2xyXPp/9OAFjv60R9mSZD+3uNVSJPt8PTbMyzf5NA+SmtBAAjJE2x1dPG8SblcmR1
	 lqKbU3IJNNkwZ4ATGg41P1SUkv6IRmceUF1qXp2k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 278/509] bpf: Prevent reopening BPF token inodes
Date: Thu, 10 Dec 2026 14:37:05 +0100
Message-ID: <20261210134030.716668030@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Avi Weiss <thnkslprpt@gmail.com>

[ Upstream commit 290165095b08c2245d751f9d4a188b5e602c2bb2 ]

bpf_token_create() assigns bpf_token_fops to the inode,
but initializes private_data only on the original token
file. Reopening the token through /proc/self/fd/N creates
another file with the same operations and NULL
private_data. Reading its fdinfo or using it as a BPF
token can dereference the NULL pointer.

Keep the inode's default file operations so fresh opens
fail with -ENXIO. The original token file continues to use
bpf_token_fops, while duplicated and transferred token
descriptors remain valid.

Reproduced on x86-64 using virtme-ng. The fresh open
succeeded before the change and returned -ENXIO afterward.
Also tested all three ordinary open modes, O_PATH,
dup(), SCM_RIGHTS and token FD lifetime.

Fixes: 35f96de04127 ("bpf: Introduce BPF token object")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261115082641.131459-1-thnkslprpt@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/token.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/kernel/bpf/token.c b/kernel/bpf/token.c
index 19660ef95ddbd..aea49f1a25938 100644
--- a/kernel/bpf/token.c
+++ b/kernel/bpf/token.c
@@ -163,7 +163,6 @@ int bpf_token_create(union bpf_attr *attr)
 		return PTR_ERR(inode);
 
 	inode->i_op = &bpf_token_iops;
-	inode->i_fop = &bpf_token_fops;
 	clear_nlink(inode); /* make sure it is unlinked */
 
 	FD_PREPARE(fdf, O_CLOEXEC,
-- 
2.53.0



