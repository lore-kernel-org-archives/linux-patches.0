Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444700;
	b=YYiR5WQhlGmvl1RUHh3NqyokpoBV7f0qQ4LDhzf1bLG+8zyHNhh+cKak3OLlEnXXhE5w
	 807L92xUrSVhrG/VLQ6ukhDoDXLTpkjiNBn/La3mWFhCCDru1BogkamvEx7DlBZ1WqHjO
	 JvwFbZC9rqwOYEsXPSnN5rB2Zqkf154hVsv3AhO/HBm8n5c+n3jr4hmiPNKKKN1ErzlKW
	 HzpXI/WBcGBPhEmhBhAak8zbx6zImONaUfQ+C1hk624UZLxewoYH9bd9ZA0/mlOcnxOIr
	 bpuyHAhTDr4b5EfgqoyBeHEepyNFraIA2XYaIolEWHZmC2BhsXWaTzl3rwtRuzAxk8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444700;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uV7coyXcFLRVSM2ELACuoFZ4pcgApbXUep0nB+wnpGc=;
	b=jwcnJWuBAvXpf2lS6C6Kvd7CyFdN1v+SA4BcypBEc4ftArZK+zkx2Pd2fp28M8tY6OCe
	 oxNN3UVmc2cfwiSypMkDnVw1T+ioerXtNDxFd8BDp2nwwdPGNK/nTj42nR8uZb971o2dh
	 6ODwZHj+PZKJ4d9o38W1SzE04AjB0cvi2jgvm29uHbVNlKC0cFA1kzbz9q9XCDgIc25L9
	 y0tF8HGPpNxdmprR4a1uR+BDp+ppO2vRpd2qStGUbnpELV3+yOKNpoBy9i7/3KCa9blFu
	 /qRmjUh8UB+0/y6CiMZizXmScrlsDcIzP9el54P1vZESNxMnVJYQWcfrd6Bh5zTIsCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="rn/LeHpu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F31606A321;
	Wed, 16 Dec 2026 18:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rn/LeHpu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77DBD1F00936;
	Wed, 16 Dec 2026 18:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444700;
	bh=uV7coyXcFLRVSM2ELACuoFZ4pcgApbXUep0nB+wnpGc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rn/LeHpum6aFTn7q80tGSYGKCE0xf7FWMA5VtgN1wx+O+DFVQJRTLjcINUfoiCXXO
	 DoyjlVfTCksQEkcc5Y/zlDYkpnQN4kMNNDxyik+p3Y8I6jiJR67NIB589lRngtUBwO
	 9Ry4MN3c0FqDMCm1ZMcaCp07hJbfIcytmY91ogXE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Levi Zim <rsworktech@outlook.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 163/540] tcp_bpf: Fix copied value in tcp_bpf_sendmsg
Date: Wed, 16 Dec 2026 15:47:00 +0100
Message-ID: <20261216145250.652032871@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Levi Zim <rsworktech@outlook.com>

[ Upstream commit 5153a75ef34b3f7478ca918044d0f05eed8fb3f9 ]

bpf kselftest sockhash::test_txmsg_cork_hangs in test_sockmap.c triggers a
kernel NULL pointer dereference:

BUG: kernel NULL pointer dereference, address: 0000000000000008
 ? __die_body+0x6e/0xb0
 ? __die+0x8b/0xa0
 ? page_fault_oops+0x358/0x3c0
 ? local_clock+0x19/0x30
 ? lock_release+0x11b/0x440
 ? kernelmode_fixup_or_oops+0x54/0x60
 ? __bad_area_nosemaphore+0x4f/0x210
 ? mmap_read_unlock+0x13/0x30
 ? bad_area_nosemaphore+0x16/0x20
 ? do_user_addr_fault+0x6fd/0x740
 ? prb_read_valid+0x1d/0x30
 ? exc_page_fault+0x55/0xd0
 ? asm_exc_page_fault+0x2b/0x30
 ? splice_to_socket+0x52e/0x630
 ? shmem_file_splice_read+0x2b1/0x310
 direct_splice_actor+0x47/0x70
 splice_direct_to_actor+0x133/0x300
 ? do_splice_direct+0x90/0x90
 do_splice_direct+0x64/0x90
 ? __ia32_sys_tee+0x30/0x30
 do_sendfile+0x214/0x300
 __se_sys_sendfile64+0x8e/0xb0
 __x64_sys_sendfile64+0x25/0x30
 x64_sys_call+0xb82/0x2840
 do_syscall_64+0x75/0x110
 entry_SYSCALL_64_after_hwframe+0x4b/0x53

This is caused by tcp_bpf_sendmsg() returning a larger value(12289) than
size (8192), which causes the while loop in splice_to_socket() to release
an uninitialized pipe buf.

The underlying cause is that this code assumes sk_msg_memcopy_from_iter()
will copy all bytes upon success but it actually might only copy part of
it.

This commit changes it to use the real copied bytes.

Signed-off-by: Levi Zim <rsworktech@outlook.com>
Signed-off-by: Daniel Borkmann <daniel@iogearbox.net>
Tested-by: Björn Töpel <bjorn@kernel.org>
Reviewed-by: John Fastabend <john.fastabend@gmail.com>
Link: https://lore.kernel.org/bpf/20241130-tcp-bpf-sendmsg-v1-2-bae583d014f3@outlook.com
Stable-dep-of: a912358996f8 ("bpf, sockmap: Don't copy 0 bytes into a full cork")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_bpf.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index bad979314486f..4c4cb9a034cb5 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -519,7 +519,7 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
 static int tcp_bpf_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 {
 	struct sk_msg tmp, *msg_tx = NULL;
-	int copied = 0, err = 0;
+	int copied = 0, err = 0, ret = 0;
 	struct sk_psock *psock;
 	long timeo;
 	int flags;
@@ -562,14 +562,14 @@ static int tcp_bpf_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 			copy = msg_tx->sg.size - osize;
 		}
 
-		err = sk_msg_memcopy_from_iter(sk, &msg->msg_iter, msg_tx,
+		ret = sk_msg_memcopy_from_iter(sk, &msg->msg_iter, msg_tx,
 					       copy);
-		if (err < 0) {
+		if (ret < 0) {
 			sk_msg_trim(sk, msg_tx, osize);
 			goto out_err;
 		}
 
-		copied += copy;
+		copied += ret;
 		if (psock->cork_bytes) {
 			if (size > psock->cork_bytes)
 				psock->cork_bytes = 0;
-- 
2.53.0



